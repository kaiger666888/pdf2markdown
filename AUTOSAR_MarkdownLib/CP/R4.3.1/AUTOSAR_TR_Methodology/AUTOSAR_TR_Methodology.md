AUTOSAR CP Release 4.3.1

**Document Title** Methodology

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

— AUTOSAR CONFIDENTIAL —

**Document Change History**

• Minor corrections due to the

• Editorial changes

added

changes

modification of one requirement

• Support for Data Exchange Points

• Minor corrections / clarifications /

• Minor corrections and editorial

• Support for Sender Receiver

• Alignment of the AUTOSAR Methodology to the System Description categories

• Harmonization between ECU Configuration specification and

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR Methodology

Serialization added

• Editorial changes

editorial changes; For details please refer to the ChangeDocumentation

• Support for Safety Extensions added • Support for Diagnostic Extract added • Support for Rapid Prototyping added

**Document Identification No** 068

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

AUTOSAR CP Release 4.3.1

• Allow the usage of requirement ID

items

links

model

elements

detailed

Description

A2L function

Name Conflicts

Consistency Needs

definition and tracing for specification

• Updated chapter 3.6 Ecu Integration and Configuration with support for

• Added chapter 2.14 How to resolve

• Added sections 3.4.1.15 Define Consistency Needs and 3.4.2.17

• Refine definition of Binding Times

• Readability improvement by

support, System Constraints

including the extension of

• Added SPEM diagrams

• Legal Disclaimer revised

• Document meta information

• Small layout adaptations made

version enhanced

extended

— AUTOSAR CONFIDENTIAL —

• Simplification of use case diagrams by removing task use and introducing deliverables on use cases level (see Methodology Concept chapter)

generation of tables with navigable

• Introduction of Variant Handling, E2E

• Refinement of Methodology Library,

deliverables in different use cases

• Changed tool platform for the SPEM

• Publish as pdf file instead of html • Used new table format for the model

• Methodology Concept chapter

• Memory Mapping use case added • Reworked and restructured use cases for more readability • Direct references to meta-model elements in figures and tables

• Subchapter limitations of the current

Document ID 068: AUTOSAR\_TR\_Methodology

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2 of 520

Administration

Administration

Administration

Administration

Administration

AUTOSAR CP Release 4.3.1

• Updated chapter 5 ECU-Design • Updated chapter 6.1 Relationship

with Services

• Legal disclaimer revised • Release Notes added • Advice for users revised • Revision Information added

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

3 of 520

Administration

Administration • Initial release

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR CP Release 4.3.1

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

4 of 520

writing from the publisher.

AUTOSAR CP Release 4.3.1

**Table of Contents**

5 of 520

[1 Introduction](#page-17-0) 18

[1.1 Objective](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [1.2 Document Conventions](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [1.3 Scope](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [1.4 Overview](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [1.5 Methodology Concepts](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [1.5.1 Methodology Library Elements](#page-19-1) . . . . . . . . . . . . . . . . . 20 [1.5.1.1 Task Definition](#page-20-0) . . . . . . . . . . . . . . . . . . . . . 21 [1.5.1.2 Work Product Definition](#page-22-0) . . . . . . . . . . . . . . . . 23 [1.5.1.3 Role Definition](#page-25-0) . . . . . . . . . . . . . . . . . . . . . 26 [1.5.1.4 Tool Definition](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . 28 [1.5.1.5 Guidance](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . 28 [1.5.2 Use Case Specifications](#page-28-0) . . . . . . . . . . . . . . . . . . . . 29 [1.5.2.1 Activity](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [1.5.2.2 Capability Pattern](#page-29-1) . . . . . . . . . . . . . . . . . . . . 30 [1.5.2.3 Description of Use Cases](#page-30-0) . . . . . . . . . . . . . . . 31

[1.6 Requirements Traceability](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . 33

[2.1 Overall View](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [2.1.1 Purpose](#page-41-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [2.1.2 Description](#page-41-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [2.1.2.1 Views on the System](#page-41-4) . . . . . . . . . . . . . . . . . . 42 [2.1.2.2 Overall Workflow](#page-42-0) . . . . . . . . . . . . . . . . . . . . 43 [2.1.3 Workflow](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [2.2 Develop an Abstract System Description](#page-49-0) . . . . . . . . . . . . . . . . . 50 [2.2.1 Purpose](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [2.2.2 Description](#page-49-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [2.2.3 Workflow](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [2.3 Develop a VFB System Description](#page-52-0) . . . . . . . . . . . . . . . . . . . . 53 [2.3.1 Purpose](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [2.3.2 Description](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [2.3.3 Workflow](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [2.4 Develop Software Components](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . 60 [2.4.1 Develop an Atomic Software Component](#page-59-1) . . . . . . . . . . . 60 [2.4.1.1 Purpose](#page-59-2) . . . . . . . . . . . . . . . . . . . . . . . . . 60 [2.4.1.2 Description](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . 61 [2.4.1.3 Workflow](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . . 61 [2.4.2 Develop Application Software](#page-66-0) . . . . . . . . . . . . . . . . . . 67 [2.4.2.1 Purpose](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . 67 [2.4.2.2 Description](#page-66-2) . . . . . . . . . . . . . . . . . . . . . . . 67 [2.4.2.3 Workflow](#page-66-3) . . . . . . . . . . . . . . . . . . . . . . . . 67 [2.4.3 Uses Cases for more Specialized Software Components](#page-67-0) . . 68 [2.4.3.1 Purpose](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . . 68

[2 Use Cases](#page-41-0) 42

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR CP Release 4.3.1

[2.4.3.2 Description](#page-67-2) . . . . . . . . . . . . . . . . . . . . . . . 68 [2.4.3.3 Workflow](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . 69

[2.5 Develop System and Subsystems](#page-73-0) . . . . . . . . . . . . . . . . . . . . . 74 [2.5.1 Overview](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [2.5.1.1 Purpose](#page-73-2) . . . . . . . . . . . . . . . . . . . . . . . . . 74 [2.5.1.2 Description](#page-73-3) . . . . . . . . . . . . . . . . . . . . . . . 74 [2.5.2 Design System](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [2.5.2.1 Purpose](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . 78 [2.5.2.2 Description](#page-77-2) . . . . . . . . . . . . . . . . . . . . . . . 78 [2.5.2.3 Workflow](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . 79 [2.5.3 Generate System Extract](#page-82-0) . . . . . . . . . . . . . . . . . . . . 83 [2.5.3.1 Purpose](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . . . . 83 [2.5.3.2 Description](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . 84 [2.5.3.3 Workflow](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . . 84 [2.5.4 Create ECU System Description](#page-83-2) . . . . . . . . . . . . . . . . 84 [2.5.4.1 Purpose](#page-83-3) . . . . . . . . . . . . . . . . . . . . . . . . . 84 [2.5.4.2 Description](#page-83-4) . . . . . . . . . . . . . . . . . . . . . . . 84 [2.5.4.3 Workflow](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . 85 [2.5.5 Design Sub-System](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . 86 [2.5.5.1 Purpose](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . . . . 86 [2.5.5.2 Description](#page-85-2) . . . . . . . . . . . . . . . . . . . . . . . 86 [2.5.5.3 Workflow](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . 88 [2.5.6 Generate ECU Extract](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . 88 [2.5.6.1 Purpose](#page-87-2) . . . . . . . . . . . . . . . . . . . . . . . . . 88 [2.5.6.2 Description](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . 89 [2.5.6.3 Workflow](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . . . 89 [2.5.7 Design Custom Transformer](#page-89-0) . . . . . . . . . . . . . . . . . . 90 [2.5.7.1 Purpose](#page-89-1) . . . . . . . . . . . . . . . . . . . . . . . . . 90 [2.5.7.2 Description](#page-89-2) . . . . . . . . . . . . . . . . . . . . . . . 90 [2.5.7.3 Workflow](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . 92 [2.5.8 Define System Safety Information](#page-91-1) . . . . . . . . . . . . . . . 92 [2.5.8.1 Purpose](#page-91-2) . . . . . . . . . . . . . . . . . . . . . . . . . 92 [2.5.8.2 Description](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . 93 [2.5.8.3 Workflow](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . . 93

[2.6 Develop Basic Software](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [2.6.1 Overview](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [2.6.1.1 Purpose](#page-93-2) . . . . . . . . . . . . . . . . . . . . . . . . . 94 [2.6.1.2 Description](#page-93-3) . . . . . . . . . . . . . . . . . . . . . . . 94 [2.6.1.3 Workflow](#page-93-4) . . . . . . . . . . . . . . . . . . . . . . . . 94 [2.6.2 Design BSW](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [2.6.2.1 Purpose](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . . . . 95 [2.6.2.2 Description](#page-94-2) . . . . . . . . . . . . . . . . . . . . . . . 95 [2.6.2.3 Workflow](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . 96 [2.6.3 Develop BSW Module](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . 98 [2.6.3.1 Purpose](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . . . . 98 [2.6.3.2 Description](#page-97-2) . . . . . . . . . . . . . . . . . . . . . . . 98

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR CP Release 4.3.1

[2.6.3.3 Workflow](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . 99

[2.7 Integrate Software for ECU](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . 101 [2.7.1 Description](#page-100-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [2.7.2 Overview](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 102 [2.7.2.1 Purpose](#page-101-1) . . . . . . . . . . . . . . . . . . . . . . . . . 102 [2.7.2.2 Description](#page-101-2) . . . . . . . . . . . . . . . . . . . . . . . 102 [2.7.2.3 Workflow](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . 105 [2.7.3 Prepare ECU Configuration](#page-105-0) . . . . . . . . . . . . . . . . . . . 106 [2.7.3.1 Description](#page-105-1) . . . . . . . . . . . . . . . . . . . . . . . 106 [2.7.3.2 Workflow](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . . 107 [2.7.4 Configure BSW and RTE](#page-107-0) . . . . . . . . . . . . . . . . . . . . 108 [2.7.4.1 Description](#page-107-1) . . . . . . . . . . . . . . . . . . . . . . . 108 [2.7.4.2 Workflow](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . 109 [2.7.5 Update ECU Configuration](#page-109-0) . . . . . . . . . . . . . . . . . . . 110 [2.7.5.1 Description](#page-109-1) . . . . . . . . . . . . . . . . . . . . . . . 110 [2.7.5.2 Workflow](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . . . 111 [2.7.6 Model ECU Timing](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . . 112 [2.7.6.1 Workflow](#page-111-1) . . . . . . . . . . . . . . . . . . . . . . . . 112 [2.7.7 Generate BSW and RTE](#page-111-2) . . . . . . . . . . . . . . . . . . . . 112 [2.7.7.1 Description](#page-111-3) . . . . . . . . . . . . . . . . . . . . . . . 112 [2.7.7.2 Workflow](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . . 113 [2.7.8 Build Executable](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . 116 [2.7.8.1 Description](#page-115-1) . . . . . . . . . . . . . . . . . . . . . . . 116 [2.7.8.2 Workflow](#page-116-0) . . . . . . . . . . . . . . . . . . . . . . . . 117 [2.7.9 Configuration Classes](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . 118 [2.7.9.1 Configuration Class: Pre-compile Time](#page-118-0) . . . . . . . . 119 [2.7.9.2 Configuration Class: Link Time](#page-122-0) . . . . . . . . . . . . 123 [2.7.9.3 Configuration Class: Post-build Time](#page-124-0) . . . . . . . . . 125

[2.7.9.4 Handling of different post-build variants in configura-](#page-128-0)

[2.8 Components and Services](#page-129-0) . . . . . . . . . . . . . . . . . . . . . . . . . 130 [2.8.1 Purpose](#page-129-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 130 [2.8.2 Description](#page-129-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 130 [2.8.3 Workflow](#page-129-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 130 [2.9 Calibration Overview](#page-135-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 136 [2.9.1 Purpose](#page-135-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 136 [2.9.2 Description](#page-135-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 136 [2.9.3 Workflow](#page-136-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 137 [2.10 Memory Mapping](#page-140-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 141 [2.10.1 Purpose](#page-140-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 141 [2.10.2 Description](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [2.10.3 Workflow](#page-141-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [2.11 E2E Protection](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 146 [2.11.1 Purpose](#page-145-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 146 [2.11.2 Description](#page-145-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 146 [2.11.3 Workflow](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 147

— AUTOSAR CONFIDENTIAL —

7 of 520

[tion classes](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . . 129

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR CP Release 4.3.1

[2.12 Diagnostic Extract](#page-146-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 147 [2.12.1 Purpose](#page-146-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 147 [2.12.2 Description](#page-146-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 147 [2.12.3 Workflow](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [2.13 Rapid Prototyping](#page-153-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 154 [2.13.1 Purpose](#page-153-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 154 [2.13.2 Description](#page-153-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 154 [2.13.3 Workflow](#page-155-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 156 [2.14 Safety Extensions](#page-158-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 159 [2.14.1 Purpose](#page-158-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 159 [2.14.2 Description](#page-158-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 159 [2.14.3 Workflow](#page-160-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 161 [2.15 Variant Handling](#page-162-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 163 [2.15.1 Overview](#page-162-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 163 [2.15.2 Binding Times](#page-162-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 163 [2.15.2.1 Latest Binding Time](#page-163-0) . . . . . . . . . . . . . . . . . . 164 [2.15.2.2 Actual Binding Time](#page-163-1) . . . . . . . . . . . . . . . . . . 164 [2.15.3 Defining Variants](#page-164-0) . . . . . . . . . . . . . . . . . . . . . . . . . 165 [2.15.4 Choosing Variants](#page-164-1) . . . . . . . . . . . . . . . . . . . . . . . . 165 [2.16 Definition of Binding Times](#page-165-0) . . . . . . . . . . . . . . . . . . . . . . . . . 166 [2.16.1 Overview](#page-165-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 166 [2.16.2 A Classification of Artifacts with respect to Binding Times](#page-168-0) . . 169 [2.16.3 Classification of Binding Times](#page-168-1) . . . . . . . . . . . . . . . . . 169 2.16.3.1 [BlueprintDerivationTime](#page-169-0) . . . . . . . . . . . . 170 2.16.3.2 [FunctionDesignTime](#page-169-1) . . . . . . . . . . . . . . . . 170 2.16.3.3 [InitialBindingTime](#page-170-0) . . . . . . . . . . . . . . . . 171 2.16.3.4 [SystemDesignTime](#page-170-1) . . . . . . . . . . . . . . . . . 171 2.16.3.5 [CodeGenerationTime](#page-170-2) . . . . . . . . . . . . . . . . 171 2.16.3.6 [PreCompileTime](#page-171-0) . . . . . . . . . . . . . . . . . . . 172 2.16.3.7 [CompileTime](#page-171-1) . . . . . . . . . . . . . . . . . . . . . 172 2.16.3.8 [LinkTime](#page-171-2) . . . . . . . . . . . . . . . . . . . . . . . . 172 2.16.3.9 [PostBuild](#page-172-0) . . . . . . . . . . . . . . . . . . . . . . . 173 2.16.3.10 [Runtime](#page-172-1) . . . . . . . . . . . . . . . . . . . . . . . . 173

[2.17 How to resolve Name Conflicts](#page-172-2) . . . . . . . . . . . . . . . . . . . . . . 173 [2.17.1 Reasons for Name Conflicts](#page-172-3) . . . . . . . . . . . . . . . . . . 173 [2.17.2 Points in the Methodology where Name Conflicts are resolved](#page-173-0) 174 [2.17.3 Mechanisms for resolving Name Conflicts](#page-174-0) . . . . . . . . . . . 175 [2.18 Data Exchange Points](#page-177-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 178 [2.18.1 Purpose](#page-177-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 178 [2.18.2 Description](#page-177-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 178 [2.18.3 Workflow](#page-178-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 179

[3 Methodology Library](#page-183-0) 184

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

8 of 520

[3.1 Common Elements](#page-183-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 184 [3.1.1 Work Product Kinds](#page-183-2) . . . . . . . . . . . . . . . . . . . . . . . 184 [3.1.2 Tasks](#page-185-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 186

AUTOSAR CP Release 4.3.1

[3.1.2.1 Add General Documentation](#page-185-1) . . . . . . . . . . . . . 186 [3.1.2.2 Define Admin Data](#page-185-2) . . . . . . . . . . . . . . . . . . . 186 [3.1.2.3 Define Alias Names](#page-186-0) . . . . . . . . . . . . . . . . . . 187 [3.1.2.4 Evaluate Variant](#page-188-0) . . . . . . . . . . . . . . . . . . . . 189 [3.1.2.5 Define Memory Addressing Modes](#page-189-0) . . . . . . . . . . 190 [3.1.2.6 Configure Memmap Allocation](#page-190-0) . . . . . . . . . . . . 191 [3.1.2.7 Generate BSW Memory Mapping Header](#page-192-0) . . . . . . 193 [3.1.2.8 Generate SWC Memory Mapping Header](#page-195-0) . . . . . . 196 [3.1.2.9 Configure Compiler Memory Classes](#page-197-0) . . . . . . . . . 198 [3.1.2.10 Generate Compiler Configuration](#page-199-0) . . . . . . . . . . . 200 [3.1.3 Work Products](#page-200-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 201 [3.1.3.1 General Documentation](#page-200-1) . . . . . . . . . . . . . . . . 201 [3.1.3.2 Alias Name Set](#page-201-0) . . . . . . . . . . . . . . . . . . . . . 202 [3.1.3.3 Evaluated Variant Set](#page-201-1) . . . . . . . . . . . . . . . . . 202 [3.1.3.4 Autosar Specification](#page-203-0) . . . . . . . . . . . . . . . . . . 204 [3.1.3.5 General Autosar Artifact](#page-203-1) . . . . . . . . . . . . . . . . 204 [3.1.3.6 General Deliverable](#page-204-0) . . . . . . . . . . . . . . . . . . 205 [3.1.3.7 General Non-Autosar Artifact](#page-205-0) . . . . . . . . . . . . . 206 [3.1.3.8 Postbuild Variant Set](#page-205-1) . . . . . . . . . . . . . . . . . . 206 [3.1.3.9 Predefined Variant](#page-206-0) . . . . . . . . . . . . . . . . . . . 207 [3.1.3.10 Standard Header Files](#page-208-0) . . . . . . . . . . . . . . . . . 209 [3.1.3.11 System Constant Value Set](#page-209-0) . . . . . . . . . . . . . . 210 [3.1.4 Roles](#page-210-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 211 [3.1.5 Tools](#page-221-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 222 [3.1.5.1 Compiler](#page-221-1) . . . . . . . . . . . . . . . . . . . . . . . . . 222 [3.1.5.2 Linker](#page-221-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 222 [3.1.6 Diagnostics](#page-222-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 223 [3.1.6.1 Work Products](#page-222-1) . . . . . . . . . . . . . . . . . . . . . 223 [3.1.7 Safety](#page-224-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 225 [3.1.7.1 Tasks](#page-224-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 225 [3.1.7.2 Work Products](#page-233-0) . . . . . . . . . . . . . . . . . . . . . 234 [3.1.8 Data Exchange Points](#page-237-0) . . . . . . . . . . . . . . . . . . . . . . 238 [3.1.8.1 Work Products](#page-237-1) . . . . . . . . . . . . . . . . . . . . . 238

[3.2 Virtual Functional Bus](#page-239-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 240 [3.2.1 Tasks](#page-239-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 240 [3.2.1.1 Define VFB Top Level](#page-239-2) . . . . . . . . . . . . . . . . . 240 [3.2.1.2 Define VFB Composition Component](#page-241-0) . . . . . . . . . 242 [3.2.1.3 Extend Composition](#page-242-0) . . . . . . . . . . . . . . . . . . 243 [3.2.1.4 Define VFB Component Constraints](#page-244-0) . . . . . . . . . 245 [3.2.1.5 Define VFB Application Software Component](#page-245-0) . . . . 246 [3.2.1.6 Define VFB Sensor or Actuator Component](#page-246-0) . . . . . 247 [3.2.1.7 Define VFB Parameter Component](#page-247-0) . . . . . . . . . . 248 [3.2.1.8 Define ECU Abstraction Component](#page-248-0) . . . . . . . . . 249 [3.2.1.9 Define Complex Driver Component](#page-249-0) . . . . . . . . . . 250 [3.2.1.10 Define VFB NvBlock Software Component](#page-250-0) . . . . . . 251

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR CP Release 4.3.1

[3.2.1.11 Define Wrapper Components to Integrate Legacy](#page-251-0)

[3.2.1.19 Translate Non-AUTOSAR Description to AUTOSAR](#page-260-0)

[3.2.2 Work Products](#page-261-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 262 [3.2.2.1 VFB System](#page-261-1) . . . . . . . . . . . . . . . . . . . . . . . 262 [3.2.2.2 Overall VFB System](#page-264-0) . . . . . . . . . . . . . . . . . . 265 [3.2.2.3 VFB System Extract](#page-265-0) . . . . . . . . . . . . . . . . . . 266 [3.2.2.4 VFB Top Level System Composition](#page-266-0) . . . . . . . . . 267 [3.2.2.5 VFB Composition Component](#page-266-1) . . . . . . . . . . . . . 267 [3.2.2.6 VFB AUTOSAR Standard Package](#page-268-0) . . . . . . . . . . 269 [3.2.2.7 AUTOSAR Specification of Application Interfaces](#page-270-0) . . 271 [3.2.2.8 VFB Atomic Software Component](#page-271-0) . . . . . . . . . . 272 [3.2.2.9 VFB Atomic Application Software Component](#page-273-0) . . . . 274 [3.2.2.10 Complex Driver Component](#page-273-1) . . . . . . . . . . . . . . 274 [3.2.2.11 ECU Abstraction Software Component](#page-274-0) . . . . . . . . 275 [3.2.2.12 VFB Parameter Component](#page-274-1) . . . . . . . . . . . . . . 275 [3.2.2.13 VFB Sensor Actuator Component](#page-275-0) . . . . . . . . . . . 276 [3.2.2.14 VFB NvBlock Software Component](#page-276-0) . . . . . . . . . . 277 [3.2.2.15 VFB Non AUTOSAR Component](#page-277-0) . . . . . . . . . . . 278 [3.2.2.16 VFB Interfaces](#page-277-1) . . . . . . . . . . . . . . . . . . . . . 278 [3.2.2.17 VFB Types](#page-279-0) . . . . . . . . . . . . . . . . . . . . . . . 280 [3.2.2.18 VFB Data Type Mapping Set](#page-281-0) . . . . . . . . . . . . . 282 [3.2.2.19 VFB Modes](#page-282-0) . . . . . . . . . . . . . . . . . . . . . . . 283 [3.2.2.20 VFB Constants](#page-283-0) . . . . . . . . . . . . . . . . . . . . . 284 [3.2.2.21 VFB Software Component Mapping Constraints](#page-283-1) . . . 284 [3.2.2.22 VFB Timing](#page-284-0) . . . . . . . . . . . . . . . . . . . . . . . 285 [3.2.2.23 Description of a Non-AUTOSAR System](#page-285-0) . . . . . . . 286 [3.2.2.24 Integration Connector](#page-286-0) . . . . . . . . . . . . . . . . . 287

[3.3 System](#page-286-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 287 [3.3.1 Tasks](#page-287-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 288 [3.3.1.1 Set System Root](#page-287-1) . . . . . . . . . . . . . . . . . . . . 288 [3.3.1.2 Assign Top Level Composition](#page-288-0) . . . . . . . . . . . . . 289 [3.3.1.3 Define ECU Description](#page-288-1) . . . . . . . . . . . . . . . . 289 [3.3.1.4 Define System Topology](#page-289-0) . . . . . . . . . . . . . . . . 290 [3.3.1.5 Deploy Software Component](#page-290-0) . . . . . . . . . . . . . 291 [3.3.1.6 Generate or Adjust System Flat Map](#page-291-0) . . . . . . . . . 292 [3.3.1.7 Derive Communication Needs](#page-292-0) . . . . . . . . . . . . . 293 [3.3.1.8 Define Signal Path Constraints](#page-293-0) . . . . . . . . . . . . 294

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

10 of 520

[3.2.1.12 Define VFB Interfaces](#page-252-0) . . . . . . . . . . . . . . . . . 253 [3.2.1.13 Define VFB Types](#page-253-0) . . . . . . . . . . . . . . . . . . . 254 [3.2.1.14 Define VFB Modes](#page-254-0) . . . . . . . . . . . . . . . . . . . 255 [3.2.1.15 Define VFB Constants](#page-255-0) . . . . . . . . . . . . . . . . . 256 [3.2.1.16 Define VFB Timing](#page-256-0) . . . . . . . . . . . . . . . . . . . 257 [3.2.1.17 Define VFB Variants](#page-257-0) . . . . . . . . . . . . . . . . . . 258 [3.2.1.18 Define VFB Integration Connector](#page-258-0) . . . . . . . . . . 259

[Software](#page-251-0) . . . . . . . . . . . . . . . . . . . . . . . . . 252

[Description](#page-260-0) . . . . . . . . . . . . . . . . . . . . . . . 261

AUTOSAR CP Release 4.3.1

[3.3.1.9 Define System Variants](#page-294-0) . . . . . . . . . . . . . . . . 295 [3.3.1.10 Define System Timing](#page-296-0) . . . . . . . . . . . . . . . . . 297 [3.3.1.11 Extend Topology](#page-297-0) . . . . . . . . . . . . . . . . . . . . 298 [3.3.1.12 Select Software Component Implementation](#page-298-0) . . . . . 299 [3.3.1.13 Select Design Time Variant](#page-299-0) . . . . . . . . . . . . . . 300 [3.3.1.14 Define System View Mapping](#page-300-0) . . . . . . . . . . . . . 301 [3.3.1.15 Create Transformer Specification](#page-301-0) . . . . . . . . . . . 302 [3.3.1.16 Define Rapid Prototyping Scenario](#page-302-0) . . . . . . . . . . 303 [3.3.2 Work Products](#page-303-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 304 [3.3.2.1 System Description](#page-303-1) . . . . . . . . . . . . . . . . . . . 304 [3.3.2.2 Abstract System Description](#page-307-0) . . . . . . . . . . . . . . 308 [3.3.2.3 Complete ECU Description](#page-309-0) . . . . . . . . . . . . . . 310 [3.3.2.4 System Description Root Element](#page-309-1) . . . . . . . . . . 310 [3.3.2.5 System Mapping Overview](#page-310-0) . . . . . . . . . . . . . . 311 [3.3.2.6 Data Mapping](#page-311-0) . . . . . . . . . . . . . . . . . . . . . . 312 [3.3.2.7 Mapping of Software Components to ECUs](#page-312-0) . . . . . 313 [3.3.2.8 Mapping of Software Components to Implementations](#page-313-0) 314 [3.3.2.9 Signal Path Constraints](#page-314-0) . . . . . . . . . . . . . . . . 315 [3.3.2.10 Topology](#page-315-0) . . . . . . . . . . . . . . . . . . . . . . . . . 316 [3.3.2.11 Ecu Resources Description](#page-315-1) . . . . . . . . . . . . . . 316 [3.3.2.12 System Signal](#page-316-0) . . . . . . . . . . . . . . . . . . . . . 317 [3.3.2.13 System Signal Group](#page-317-0) . . . . . . . . . . . . . . . . . . 318 [3.3.2.14 System Flat Map](#page-318-0) . . . . . . . . . . . . . . . . . . . . 319 [3.3.2.15 System Timing](#page-319-0) . . . . . . . . . . . . . . . . . . . . . 320 [3.3.2.16 System View Mapping](#page-320-0) . . . . . . . . . . . . . . . . . 321 [3.3.2.17 Transformer Design Bundle](#page-321-0) . . . . . . . . . . . . . . 322 [3.3.2.18 Custom Transformer Specification](#page-321-1) . . . . . . . . . . 322 [3.3.2.19 Rapid Prototyping Scenario](#page-322-0) . . . . . . . . . . . . . . 323 [3.3.3 Communication Matrix and Communication Layers](#page-322-1) . . . . . . 323 [3.3.3.1 Tasks](#page-323-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 324 [3.3.3.2 Work Products](#page-333-0) . . . . . . . . . . . . . . . . . . . . . 334 [3.3.4 ECU Extract](#page-338-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 339 [3.3.4.1 Tasks](#page-338-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 339 [3.3.4.2 Work Products](#page-346-0) . . . . . . . . . . . . . . . . . . . . . 347

[3.4 Software Component](#page-354-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 355 [3.4.1 Tasks](#page-354-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 355 [3.4.1.1 Define Software Component Internal Behavior](#page-354-2) . . . 355 [3.4.1.2 Define Partial Flat Map](#page-355-0) . . . . . . . . . . . . . . . . . 356 [3.4.1.3 Define Software Component Timing](#page-356-0) . . . . . . . . . 357 [3.4.1.4 Define SymbolProps for Types](#page-357-0) . . . . . . . . . . . . 358 [3.4.1.5 Add Documentation to the Software Component](#page-359-0) . . 360

[3.4.1.6 Generate Atomic Software Component Contract](#page-360-0)

— AUTOSAR CONFIDENTIAL —

11 of 520

[3.4.1.7 Generate Component Header File in Vendor Mode](#page-362-0) . 363 [3.4.1.8 Generate Component Prebuild Data Set](#page-364-0) . . . . . . . 365 [3.4.1.9 Implement Atomic Software Component](#page-365-0) . . . . . . . 366

[Header Files](#page-360-0) . . . . . . . . . . . . . . . . . . . . . . 361

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR CP Release 4.3.1

[3.4.1.10 Compile Atomic Software Component](#page-367-0) . . . . . . . . 368 [3.4.1.11 Map Software Component to BSW](#page-368-0) . . . . . . . . . . 369 [3.4.1.12 Measure Component Resources](#page-370-0) . . . . . . . . . . . 371 [3.4.1.13 Recompile Component in ECU Context](#page-371-0) . . . . . . . 372 [3.4.1.14 Define Consistency Needs](#page-372-0) . . . . . . . . . . . . . . . 373 [3.4.1.15 Generate Rapid Prototyping Wrapper](#page-373-0) . . . . . . . . 374 [3.4.2 Work Products](#page-375-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 376 [3.4.2.1 Delivered Atomic Software Components](#page-375-1) . . . . . . . 376 [3.4.2.2 Software Component Internal Behavior](#page-378-0) . . . . . . . . 379 [3.4.2.3 Atomic Software Component Implementation](#page-379-0) . . . . 380 [3.4.2.4 Software Component Documentation](#page-381-0) . . . . . . . . . 382 [3.4.2.5 Software Component Timing](#page-382-0) . . . . . . . . . . . . . 383 [3.4.2.6 Software Component to BSW Mapping](#page-382-1) . . . . . . . . 383 [3.4.2.7 Partial Flat Map](#page-383-0) . . . . . . . . . . . . . . . . . . . . . 384 [3.4.2.8 Application Header File](#page-385-0) . . . . . . . . . . . . . . . . 386 [3.4.2.9 Software Component Data Types Header](#page-385-1) . . . . . . 386 [3.4.2.10 Component RTE Prebuild Configuration Header](#page-386-0) . . . 387 [3.4.2.11 Atomic Software Component Source Code](#page-386-1) . . . . . 387 [3.4.2.12 Atomic Software Component Object Code](#page-387-0) . . . . . . 388 [3.4.2.13 Optimized Application Header File](#page-387-1) . . . . . . . . . . 388 [3.4.2.14 Optimized Software Component Object Code](#page-388-0) . . . . 389 [3.4.2.15 Consistency Needs](#page-388-1) . . . . . . . . . . . . . . . . . . . 389 [3.4.2.16 Rapid Prototyping Wrapper Header File](#page-389-0) . . . . . . . 390 [3.4.2.17 Rapid Prototyping Wrapper Source Code](#page-390-0) . . . . . . 391 [3.4.3 Tools](#page-390-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 391 [3.4.3.1 Component API Generator Tool](#page-390-2) . . . . . . . . . . . . 391

[3.5 Basic Software](#page-391-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 392 [3.5.1 Tasks](#page-392-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 393 [3.5.1.1 Define BSW Types](#page-392-1) . . . . . . . . . . . . . . . . . . . 393 [3.5.1.2 Define BSW Entries](#page-393-0) . . . . . . . . . . . . . . . . . . 394 [3.5.1.3 Define BSW Interfaces](#page-394-0) . . . . . . . . . . . . . . . . . 395 [3.5.1.4 Define Vendor Specific Module Definition](#page-395-0) . . . . . . 396 [3.5.1.5 Define BSW Behavior](#page-396-0) . . . . . . . . . . . . . . . . . 397 [3.5.1.6 Define BSW Module Timing](#page-397-0) . . . . . . . . . . . . . . 398 [3.5.1.7 Generate BSW Contract Header Files](#page-398-0) . . . . . . . . 399 [3.5.1.8 Implement a BSW Module](#page-399-0) . . . . . . . . . . . . . . . 400 [3.5.1.9 Develop BSW Module Generator](#page-401-0) . . . . . . . . . . . 402 [3.5.1.10 Create Library](#page-402-0) . . . . . . . . . . . . . . . . . . . . . . 403 [3.5.1.11 Compile BSW Core Code](#page-404-0) . . . . . . . . . . . . . . . 405 [3.5.1.12 Generate BSW Module Prebuild Dataset](#page-406-0) . . . . . . . 407 [3.5.2 Work Products](#page-407-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 408 [3.5.2.1 BSW Standard Package](#page-407-1) . . . . . . . . . . . . . . . . 408 [3.5.2.2 BSW Module Bundle](#page-409-0) . . . . . . . . . . . . . . . . . . 410 [3.5.2.3 BSW Design Bundle](#page-410-0) . . . . . . . . . . . . . . . . . . 411 [3.5.2.4 BSW Module ICS Bundle](#page-411-0) . . . . . . . . . . . . . . . 412 [3.5.2.5 BSW Module Delivered Bundle](#page-412-0) . . . . . . . . . . . . 413

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR CP Release 4.3.1

[3.5.2.6 AUTOSAR Software Module Specification](#page-414-0) . . . . . . 415 [3.5.2.7 AUTOSAR Standard Types](#page-415-0) . . . . . . . . . . . . . . 416 [3.5.2.8 AUTOSAR Platform Types](#page-415-1) . . . . . . . . . . . . . . . 416 [3.5.2.9 BSW Module Generator](#page-416-0) . . . . . . . . . . . . . . . . 417

[3.5.2.11 BSW Module Preconfigured Configuration](#page-417-0) . . . . . . 418 [3.5.2.12 BSW Module Recommended Configuration](#page-418-0) . . . . . 419

[3.5.2.14 BSW Types](#page-420-0) . . . . . . . . . . . . . . . . . . . . . . . 421 [3.5.2.15 Basic Software Entries](#page-420-1) . . . . . . . . . . . . . . . . . 421 [3.5.2.16 Basic Software Module Description](#page-420-2) . . . . . . . . . . 421 [3.5.2.17 Basic Software Module Internal Behavior](#page-421-0) . . . . . . 422 [3.5.2.18 Basic Software Module Implementation Description](#page-422-0) . 423 [3.5.2.19 Build Action Manifest](#page-423-0) . . . . . . . . . . . . . . . . . . 424 [3.5.2.20 Basic Software Module Timing](#page-424-0) . . . . . . . . . . . . 425 [3.5.2.21 Basic Software Module Core Header](#page-425-0) . . . . . . . . . 426 [3.5.2.22 Basic Software Module Core Source Code](#page-425-1) . . . . . . 426 [3.5.2.23 Basic Software Interlink Header](#page-426-0) . . . . . . . . . . . . 427 [3.5.2.24 Basic Software Interlink Types Header](#page-427-0) . . . . . . . . 428 [3.5.2.25 BSW RTE Prebuild Configuration Header](#page-427-1) . . . . . . 428 [3.5.2.26 Basic Software Module Object Code](#page-428-0) . . . . . . . . . 429 [3.5.2.27 Library Description](#page-428-1) . . . . . . . . . . . . . . . . . . . 429 [3.5.2.28 Library Header Files](#page-429-0) . . . . . . . . . . . . . . . . . . 430 [3.5.2.29 Library Object Code](#page-430-0) . . . . . . . . . . . . . . . . . . 431 [3.5.2.30 Custom Transformer](#page-430-1) . . . . . . . . . . . . . . . . . . 431

[eter Definition](#page-416-1) . . . . . . . . . . . . . . . . . . . . . . 417

[eter Definition](#page-419-0) . . . . . . . . . . . . . . . . . . . . . . 420

[3.5.2.10 AUTOSAR Standardized ECU Configuration Param-](#page-416-1)

[3.5.2.13 BSW Module Vendor Specific Configuration Param-](#page-419-0)

[3.6 ECU Integration and Configuration](#page-430-2) . . . . . . . . . . . . . . . . . . . . 431 [3.6.1 Tasks](#page-431-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 432 [3.6.1.1 Provide RTE Calibration Dataset](#page-431-1) . . . . . . . . . . . 432 [3.6.1.2 Define Integration Variant](#page-432-0) . . . . . . . . . . . . . . . 433 [3.6.1.3 Generate Base ECU Configuration](#page-433-0) . . . . . . . . . . 434 [3.6.1.4 Generate Updated ECU Configuration](#page-434-0) . . . . . . . . 435 [3.6.1.5 Define ECU Timing](#page-435-0) . . . . . . . . . . . . . . . . . . . 436 [3.6.1.6 Configure EcuC](#page-436-0) . . . . . . . . . . . . . . . . . . . . . 437 [3.6.1.7 Configure OS](#page-438-0) . . . . . . . . . . . . . . . . . . . . . . 439 [3.6.1.8 Configure RTE](#page-440-0) . . . . . . . . . . . . . . . . . . . . . 441 [3.6.1.9 Configure Watchdog Manager](#page-442-0) . . . . . . . . . . . . . 443 [3.6.1.10 Configure Mode Management](#page-443-0) . . . . . . . . . . . . . 444 [3.6.1.11 Configure NvM](#page-445-0) . . . . . . . . . . . . . . . . . . . . . 446 [3.6.1.12 Configure Diagnostics](#page-446-0) . . . . . . . . . . . . . . . . . 447 [3.6.1.13 Create Service Component](#page-447-0) . . . . . . . . . . . . . . 448 [3.6.1.14 Connect Service Component](#page-451-0) . . . . . . . . . . . . . 452 [3.6.1.15 Configure COM](#page-452-0) . . . . . . . . . . . . . . . . . . . . . 453 [3.6.1.16 Configure IO Hardware Abstraction](#page-454-0) . . . . . . . . . . 455 [3.6.1.17 Configure MCAL](#page-455-0) . . . . . . . . . . . . . . . . . . . . 456

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR CP Release 4.3.1

[3.6.1.18 Configure Debug](#page-456-0) . . . . . . . . . . . . . . . . . . . . 457 [3.6.1.19 Configure Transformer](#page-459-0) . . . . . . . . . . . . . . . . . 460

[3.6.1.21 Generate Local MC Data Support](#page-462-0) . . . . . . . . . . . 463 [3.6.1.22 Create MC Function Model](#page-463-0) . . . . . . . . . . . . . . 464 [3.6.1.23 Generate RTE](#page-465-0) . . . . . . . . . . . . . . . . . . . . . 466 [3.6.1.24 Generate Scheduler](#page-468-0) . . . . . . . . . . . . . . . . . . 469 [3.6.1.25 Generate OS](#page-469-0) . . . . . . . . . . . . . . . . . . . . . . 470 [3.6.1.26 Generate RTE Prebuild Dataset](#page-470-0) . . . . . . . . . . . . 471 [3.6.1.27 Compile ECU Source Code](#page-471-0) . . . . . . . . . . . . . . 472 [3.6.1.28 Generate ECU Executable](#page-473-0) . . . . . . . . . . . . . . . 474 [3.6.1.29 Generate RTE Postbuild Dataset](#page-475-0) . . . . . . . . . . . 476 [3.6.1.30 Generate A2L](#page-476-0) . . . . . . . . . . . . . . . . . . . . . . 477 [3.6.1.31 Measure Resources](#page-478-0) . . . . . . . . . . . . . . . . . . 479 [3.6.1.32 Refine Rapid Prototyping Scenario](#page-479-0) . . . . . . . . . . 480 [3.6.2 Work Products](#page-480-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 481 [3.6.2.1 BSW Module Integration Bundle](#page-480-1) . . . . . . . . . . . 481 [3.6.2.2 ECU Software Delivered](#page-481-0) . . . . . . . . . . . . . . . . 482 [3.6.2.3 Service Component Description](#page-482-0) . . . . . . . . . . . . 483 [3.6.2.4 ECU Service Connectors](#page-483-0) . . . . . . . . . . . . . . . 484 [3.6.2.5 ECU Timing](#page-483-1) . . . . . . . . . . . . . . . . . . . . . . . 484 [3.6.2.6 BSW Module Interface Extension](#page-484-0) . . . . . . . . . . . 485 [3.6.2.7 BSW Module Behavior Extension](#page-484-1) . . . . . . . . . . . 485 [3.6.2.8 BSW Module Implementation Extension](#page-485-0) . . . . . . . 486 [3.6.2.9 ECU Configuration Values](#page-485-1) . . . . . . . . . . . . . . . 486 [3.6.2.10 RTE Implementation Description](#page-488-0) . . . . . . . . . . . 489 [3.6.2.11 RTE Prebuild Configuration Header](#page-489-0) . . . . . . . . . . 490 [3.6.2.12 Calibration Parameter Value Set](#page-489-1) . . . . . . . . . . . 490 [3.6.2.13 MC Function Model](#page-490-0) . . . . . . . . . . . . . . . . . . . 491 [3.6.2.14 Local Measurement and Calibration Support Data](#page-491-0) . 492 [3.6.2.15 RTE Measurement and Calibration Support Data](#page-492-0) . . 493 [3.6.2.16 RTE Source Code](#page-494-0) . . . . . . . . . . . . . . . . . . . 495 [3.6.2.17 BSW Scheduler Code](#page-494-1) . . . . . . . . . . . . . . . . . 495 [3.6.2.18 OS Generated Code](#page-495-0) . . . . . . . . . . . . . . . . . . 496 [3.6.2.19 RTE Postbuild Variants Dataset](#page-495-1) . . . . . . . . . . . . 496 [3.6.2.20 ECU Object Code](#page-495-2) . . . . . . . . . . . . . . . . . . . 496 [3.6.2.21 ECU Executable](#page-496-0) . . . . . . . . . . . . . . . . . . . . 497 [3.6.2.22 Map of the ECU Executable](#page-496-1) . . . . . . . . . . . . . . 497 [3.6.2.23 A2L File](#page-497-0) . . . . . . . . . . . . . . . . . . . . . . . . . 498 [3.6.2.24 MC Driver Support Data](#page-497-1) . . . . . . . . . . . . . . . . 498 [3.6.2.25 MC Additional Config](#page-498-0) . . . . . . . . . . . . . . . . . . 499 [3.6.3 Tools](#page-498-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 499 [3.6.3.1 RTE Generator](#page-498-2) . . . . . . . . . . . . . . . . . . . . . 499 [3.6.3.2 BSW Generator Framework](#page-499-0) . . . . . . . . . . . . . . 500 [3.6.4 ECU Config Classes](#page-499-1) . . . . . . . . . . . . . . . . . . . . . . . 500

[tensions](#page-460-0) . . . . . . . . . . . . . . . . . . . . . . . . . 461

[3.6.1.20 Generate BSW Configuration Code and Model Ex-](#page-460-0)

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR CP Release 4.3.1

[3.6.4.1 Tasks](#page-499-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 500 [3.6.4.2 Work Products](#page-509-0) . . . . . . . . . . . . . . . . . . . . . 510

[A History of Constraints and Specification Items](#page-513-0) 514

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

15 of 520

[A.1 Constraint History of this Document according to AUTOSAR R4.1.1](#page-513-1) . . 514 [A.1.1 Added Specification Items in R4.1.1](#page-513-2) . . . . . . . . . . . . . . 514 [A.2 Constraint History of this Document according to AUTOSAR R4.1.2](#page-516-0) . . 517 [A.2.1 Added Specification Items in R4.1.2](#page-516-1) . . . . . . . . . . . . . . 517 [A.3 Constraint History of this Document according to AUTOSAR R4.1.3](#page-516-2) . . 517 [A.3.1 Added Specification Items in R4.1.3](#page-516-3) . . . . . . . . . . . . . . 517 [A.3.2 Changed Specification Items in R4.1.3](#page-516-4) . . . . . . . . . . . . 517 [A.4 Constraint History of this Document according to AUTOSAR R4.2.1](#page-516-5) . . 517 [A.4.1 Added Specification Items in R4.2.1](#page-516-6) . . . . . . . . . . . . . . 517 [A.4.2 Changed Specification Items in R4.2.1](#page-517-0) . . . . . . . . . . . . 518 [A.4.3 Deleted Specification Items in R4.2.1](#page-517-1) . . . . . . . . . . . . . 518 [A.5 Constraint History of this Document according to AUTOSAR R4.2.2](#page-518-0) . . 519 [A.6 Constraint History of this Document according to AUTOSAR R4.3.0](#page-518-1) . . 519 [A.6.1 Added Specification Items in R4.3.0](#page-518-2) . . . . . . . . . . . . . . 519 [A.6.2 Changed Specification Items in R4.3.0](#page-518-3) . . . . . . . . . . . . 519 [A.7 Constraint History of this Document according to AUTOSAR R4.3.1](#page-519-0) . . 520 [A.7.1 Added Specification Items in R4.3.1](#page-519-1) . . . . . . . . . . . . . . 520 [A.7.2 Changed Specification Items in R4.3.1](#page-519-2) . . . . . . . . . . . . 520 [A.7.3 Deleted Specification Items in R4.3.1](#page-519-3) . . . . . . . . . . . . . 520

AUTOSAR CP Release 4.3.1

**Bibliography**

<span id="page-15-0"></span>[1] Requirements on Methodology AUTOSAR\_RS\_Methodology

AUTOSAR\_TPS\_StandardizationTemplate

<http://www.omg.org/spec/SPEM/2.0/>

AUTOSAR\_TR\_FrancaIntegration

AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_SWS\_BSWGeneral

<span id="page-15-10"></span>[11] Specification of ECU Configuration

<span id="page-15-11"></span>[12] Specification of Memory Mapping

<span id="page-15-14"></span>[15] Diagnostic Extract Template

<span id="page-15-15"></span>[16] Specification of RTE Software AUTOSAR\_SWS\_RTE

16 of 520

<span id="page-15-16"></span>[17] Specifications of Safety Extensions AUTOSAR\_TPS\_SafetyExtensions

AUTOSAR\_TPS\_ECUConfiguration

AUTOSAR\_SWS\_MemoryMapping

AUTOSAR\_SWS\_CompilerAbstraction

AUTOSAR\_TPS\_DiagnosticExtractTemplate

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-15-13"></span>[14] Specification of Module E2E Transformer AUTOSAR\_SWS\_E2ETransformer

<span id="page-15-12"></span>[13] Specification of Compiler Abstraction

<span id="page-15-8"></span>[9] General Specification on Transformers AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-15-9"></span>[10] Basic Software Module Description Template

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-15-5"></span>[6] Software Component Template

<span id="page-15-2"></span>[3] Software Process Engineering Meta-Model Specification

AUTOSAR\_TPS\_SoftwareComponentTemplate

<span id="page-15-7"></span>[8] General Specification of Basic Software Modules

<span id="page-15-3"></span>[4] Integration of Franca IDL Software Component Descriptions

<span id="page-15-1"></span>[2] Standardization Template

<span id="page-15-4"></span>[5] Virtual Functional Bus AUTOSAR\_EXP\_VFB

<span id="page-15-6"></span>[7] System Template

AUTOSAR CP Release 4.3.1

<span id="page-16-0"></span>[18] ISO 26262 (Part 1-10) – Road vehicles – Functional Safety, First edition

<http://www.iso.org>

17 of 520

<span id="page-16-1"></span>[19] Generic Structure Template

<span id="page-16-2"></span>[20] Interoperability of AUTOSAR Tools

AUTOSAR\_TPS\_GenericStructureTemplate

AUTOSAR\_TR\_InteroperabilityOfAutosarTools

AUTOSAR\_TR\_InteroperabilityOfAutosarToolsSupplement

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-16-3"></span>[21] Interoperability Of Autosar Tools Supplement

AUTOSAR\_TPS\_ECUResourceTemplate

<span id="page-16-4"></span>[22] Specification of ECU Resource Template

AUTOSAR CP Release 4.3.1

AUTOSAR requires a common technical approach for some steps of system development. This approach is called the AUTOSAR methodology. This document defines and describes this AUTOSAR methodology. It covers all major steps of the development of a system with AUTOSAR: from the definition of the Virtual Functional

This document follows a list of document conventions, which are described in the fol-

Technical terms of AUTOSAR are typeset in mono spaced font, e.g. ECU. As a general rule, plural forms of technical terms are created by adding "s" to the singular form, e.g.

This document contains specification items in textual form that are distinguished from the rest of the text by a unique numerical ID, a headline, and the actual text starting after the d character and terminated by the c character. The conventions for requirements

<span id="page-17-4"></span>**[TR\_METH\_01003] Scope of the AUTOSAR methodology** d The AUTOSAR methodology is not a complete process description, but rather aggregates the various elements of AUTOSAR and shows how they are brought together to develop a complete system. Sample aggregations are provided as Use Cases in Chapter [2.](#page-41-0) c*[\(RS\\_METH\\_00006\)](#page-36-0)*

<span id="page-17-5"></span>**[TR\_METH\_01004] Support for various stakeholders by the AUTOSAR methodology** d The structure of the methodology was designed to help cover the needs of

• Organizations: Methodology is modeled in a modular format to allow organizations to tailor it and combine the Methodology within their own internal processes,

• Engineers: Methodology is scoped to allow engineers of various roles quickly find

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

while identifying points where they interact with other organizations.

AUTOSAR information that is relevant to their specific needs.

traceability follow [TPS\_STDT\_00080], see Standardization Template ([\[2\]](#page-15-1)).

The requirements for the methodology are defined in the document [\[1\]](#page-15-0).

<span id="page-17-0"></span>**1 Introduction**

Bus to the generation of an ECU executable.

<span id="page-17-2"></span>**1.2 Document Conventions**

<span id="page-17-1"></span>**1.1 Objective**

lowing.

ECUs.

<span id="page-17-3"></span>**1.3 Scope**

18 of 520

various AUTOSAR stakeholders:

AUTOSAR CP Release 4.3.1

• Tool Vendors: Methodology provides a common language to share among all AUTOSAR members and a common expectation of what capabilities tools should

<span id="page-18-4"></span>**[TR\_METH\_01005] Restrictions of AUTOSAR methodology** d Furthermore, the methodology does not prescribe a precise order in which activities should be carried out. The methodology is a mere work-product flow: it defines the dependencies of activities on work-products. This means that when the information specified in the methodology is available, an activity can be carried out to produce the output work-

This restriction implies that the AUTOSAR methodology does not define an overall timeline and does not define how and when iterations are carried out. For example during system and design, the same activity (namely configuring the system) will be carried out repeatedly with various levels of precision. There will be a first "rough" configuration and a final "precise" configuration which might depend on the feedback from the actual configuration or even implementation of ECUs. How and when such refinement steps

<span id="page-18-3"></span>**[TR\_METH\_01000] Domains of the AUTOSAR methodology** d The AUTOSAR

These domains are depicted in the methodology overview workflow Figure [2.9.](#page-48-0) c

**[TR\_METH\_01001] AUTOSAR methodology assets** d For each domain, relevant Work Product, Task, Role, and Tool elements are defined (see chapter [3\)](#page-183-0). In addition, there are elements that are common for all domains (see [3.1\)](#page-183-1). c

**[TR\_METH\_01002] AUTOSAR methodology use cases** d Use cases (see chapter [2\)](#page-41-0) show how these standard reusable elements are applied to support real-world development. The Overall View (see chapter [2.1\)](#page-41-1) provides an end to end view on the typical use cases of all domains. c*[\(RS\\_METH\\_00018,](#page-36-1) [RS\\_METH\\_00056,](#page-38-0) [RS\\_METH\\_00009\)](#page-36-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

are to be carried out is NOT defined in the methodology. c*[\(RS\\_METH\\_00047\)](#page-37-0)*

methodology is structured into several domains of development:

<span id="page-18-2"></span>*[\(RS\\_METH\\_00025,](#page-37-2) [RS\\_METH\\_00028,](#page-37-3) [RS\\_METH\\_00009\)](#page-36-2)*

c*[\(RS\\_METH\\_00018,](#page-36-1) [RS\\_METH\\_00056,](#page-38-0) [RS\\_METH\\_00009\)](#page-36-2)*

products. The set of activities is described in Chapter [3.](#page-183-0)

support.

<span id="page-18-0"></span>**1.4 Overview**

• System

• ECU

19 of 520

• Virtual Functional Bus

<span id="page-18-1"></span>*[\(RS\\_METH\\_00018,](#page-36-1) [RS\\_METH\\_00032\)](#page-37-1)*

• Software Component

• Basic Software

AUTOSAR CP Release 4.3.1

<span id="page-19-0"></span>**1.5 Methodology Concepts**

*[RS\\_METH\\_00056\)](#page-38-0)*

<span id="page-19-3"></span>*[RS\\_METH\\_00064\)](#page-38-2)*

the use case elements section (cf. section [1.5.2\)](#page-28-0).

<span id="page-19-1"></span>**1.5.1 Methodology Library Elements**

ogy Library Elements comprise:

organize tasks and to define processes.

20 of 520

• Task Definition (section [1.5.1.1\)](#page-20-0)

• Role Definition (section [1.5.1.3\)](#page-25-0)

• Work Product Definition (section [1.5.1.2\)](#page-22-0)

<span id="page-19-4"></span>*[RS\\_METH\\_00021,](#page-37-4) [RS\\_METH\\_00025,](#page-37-2) [RS\\_METH\\_00028\)](#page-37-3)*

<span id="page-19-5"></span>**[TR\_METH\_01006] General AUTOSAR methodology concepts** d The AUTOSAR methodology defines activities[1](#page-19-2) performed by roles that create work products as general reusable method patterns. The reusable method pattern elements are described in the methodology library elements section (cf. section [1.5.1\)](#page-19-1). The methodology also describes sample process patterns of typical use cases considered for the creation of AUTOSAR work products. The patterns use process elements that are described in

The definitions and the figures are made according to the Software Process Engineering Meta-Model Specification [\[3\]](#page-15-2). The symbols are taken from the Enterprise Architect modeling tool. c*[\(RS\\_METH\\_00018,](#page-36-1) [RS\\_METH\\_00021,](#page-37-4) [RS\\_METH\\_00047,](#page-37-0) [RS\\_METH\\_00048,](#page-37-5) [RS\\_METH\\_00025,](#page-37-2) [RS\\_METH\\_00061,](#page-38-1) [RS\\_METH\\_00028,](#page-37-3)*

<span id="page-19-6"></span>**[TR\_METH\_01007] Methodology Library** d The Methodology Library (see chapter [3\)](#page-183-0) defines the Methodology Library Elements of every method pattern such as Roles, Tasks, and Work Product Definitions. c*[\(RS\\_METH\\_00018,](#page-36-1)*

**[TR\_METH\_01008] Methodology Library Element** d A Methodology Library Element contains a description of the element to define its purpose in the methodology and thus provides the basic contents of the AUTOSAR methodology. The Methodology Library Elements are used for the description of the related development processes. These Methodology Library Elements can been seen as a standard. c*[\(RS\\_METH\\_00017,](#page-36-3) [RS\\_METH\\_00043,](#page-37-6) [RS\\_METH\\_00050,](#page-37-7)*

**[TR\_METH\_01009] Relation of Methodology Library and Methodology Library Element to the SPEM meta model** d The Methodology Library and the Methodology Library Elements correspond to the Method Content and Method Content Elements in the SPEM meta model [\[3\]](#page-15-2). c*[\(RS\\_METH\\_00009\)](#page-36-2)*

<span id="page-19-7"></span>**[TR\_METH\_01010] Overview of Methodology Library Elements** d Methodol-

<span id="page-19-2"></span><sup>1</sup>The RS\_Methodology document uses the term "Activity" when addressing process elements in general. In this document the atomic process elements are called "Tasks", whereas an "Activity" is used to

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR CP Release 4.3.1

Tool Definition

Document ID 068: AUTOSAR\_TR\_Methodology

• Tool Definition (section [1.5.1.4\)](#page-27-0)

The element symbols are shown in Figure [1.1.](#page-20-2)

Role Definition

<span id="page-20-2"></span>Work Product Definition (Artifact)

<span id="page-20-5"></span>detail. c*[\(RS\\_METH\\_00050,](#page-37-7) [RS\\_METH\\_00064\)](#page-38-2)*

c*[\(RS\\_METH\\_00067\)](#page-38-3)*

ments.

21 of 520

<span id="page-20-0"></span>**1.5.1.1 Task Definition**

[2](#page-20-1)

c*[\(RS\\_METH\\_00021,](#page-37-4) [RS\\_METH\\_00025,](#page-37-2) [RS\\_METH\\_00027,](#page-37-8) [RS\\_METH\\_00042,](#page-37-9)*

Task Definition

**Figure 1.1: Symbols of AUTOSAR Methodology Library Elements**

<span id="page-20-4"></span>**[TR\_METH\_01028] Usage of tables** d Beside the graphical visualization of the different SPEM diagrams, tables are used to specify and describe the model elements in

**[TR\_METH\_01113] Usage of hyperlinks** d Beside the conventional references to chapters, figures and sections the AUTOSAR methodology document utilizes hyperlinks to the used SPEM elements. These hyperlinks are used across the text and within the tables. Using the hyperlinks the reader can quickly navigate to the related elements such as Tasks, Activities, Roles, Work Products and Tools.

<span id="page-20-3"></span>**[TR\_METH\_01011] Task Definition** d According to the SPEM meta model, a Task Definition is an assignable unit of work that is being performed by specific Roles. The duration of a task is generally a few hours to a few days. Tasks usually generate one or more work products. Each Task is associated to input and output

<span id="page-20-1"></span><sup>2</sup>The Guidance is currently not used in the AUTOSAR Methodology. It may be used in future docu-

— AUTOSAR CONFIDENTIAL —

Deliverable1 Guidance

• Guidance (section [1.5.1.5\)](#page-27-1)

*[RS\\_METH\\_00028\)](#page-37-3)*

AUTOSAR CP Release 4.3.1

Work Products. Inputs are differentiated in *mandatory* and *optional* inputs. A Task is used as one element among others to define a Process. c*[\(RS\\_METH\\_00021\)](#page-37-4)*

<span id="page-21-1"></span>**[TR\_METH\_01012] Task semantics** d A Task has a clear purpose in which the performing roles achieve a well defined goal. It provides complete step-by-step explanations of doing all the work that needs to be done to achieve this goal. This description is completely independent of when in a process lifecycle the work would actually be done. It does not describe when what work is being done, but describes all the work

<span id="page-21-2"></span>**[TR\_METH\_01013] Task usage** d When a Task will be used in a development process, it provides the information which pieces of the Task will actually be performed at any particular point in time. This assumes that the Task will be performed in the process over and over again, but each time with a slightly different emphasis on different

For the AUTOSAR Methodology, a Task is a reusable element that is used across multiple methodology use cases. A Task is associated to at least one performing Role and may have several additional performers. Tasks use Tools to achieve their outputs. Optional performers and optional input and outputs to the task are described

**Figure 1.2: Task Definition Overview**

— AUTOSAR CONFIDENTIAL —

<span id="page-21-0"></span>Task Definition Work Product 2

«output»

«used tool»

Tool Definition

0..\*

Document ID 068: AUTOSAR\_TR\_Methodology

by the relationship's multiplicity. c*[\(RS\\_METH\\_00021,](#page-37-4) [RS\\_METH\\_00042\)](#page-37-9)*

«performs»

An overview of the Task as it is used in this document is given in Figure [1.2.](#page-21-0)

that gets done. c*[\(RS\\_METH\\_00021,](#page-37-4) [RS\\_METH\\_00056\)](#page-38-0)*

steps or aspects of the task description [\[3\]](#page-15-2).

Role Definition

0..\*

**1.5.1.1.1 Task Definition Tables**

*Brief Description* Short description *Description* Detailed description

*Task Definition* **Task**

22 of 520

«input»

*Package* Location in the MetaModel package

*Relation Type Related Element Mul. Note*

Work Product 1

AUTOSAR CP Release 4.3.1

Description of the specific role needed

Mult Explanation on why this Element is

Mult Explanation on why this Element is

Mult Explanation on why this Element is

needed.

needed.

needed.

*Relation Type Related Element Mul. Note*

form the Task

by the task

by the task

the task

<span id="page-22-3"></span>*[RS\\_METH\\_00052,](#page-38-4) [RS\\_METH\\_00061,](#page-38-1) [RS\\_METH\\_00054\)](#page-38-5)*

<span id="page-22-4"></span>A Work Product can be of type Artifact or Deliverable:

Task

and consumed by

Opt or not

Mult

**Table 1.1: Task**

<span id="page-22-2"></span>**[TR\_METH\_01014] Work Product Definition** d According to the SPEM meta model, a Work Product Definition is used, modified, and produced by Tasks (i.e. a task input and output). Work Products are in most cases tangible work products consumed, produced, or modified by Tasks. They may serve as a basis for defining reusable assets. A Work Product can be related to other work products by a kind of nesting relationship, but work products shall not have circular references with other work products. c*[\(RS\\_METH\\_00046,](#page-37-10) [RS\\_METH\\_00047,](#page-37-0) [RS\\_METH\\_00025,](#page-37-2)*

**[TR\_METH\_01015] Relationship between Roles and Work Products** d Roles use Work Products to perform Tasks and produce Work Products in the course of performing the Tasks. Work Products are in the responsibility of the associated Roles, thereby also defining a set of skills the performing Role should have. Even though one Role might own a specific type of Work Product, other Roles can still use the Work Product for their work, and update them [\[3\]](#page-15-2). c*[\(RS\\_METH\\_00052,](#page-38-4)*

• **[TR\_METH\_01017] Artifact Definition** d Artifact: A tangible Work Product that is consumed, produced, or modified by one or more Tasks. Artifacts may be composed of other Artifacts and may serve as a basis for defining reusable assets [\[3\]](#page-15-2). c*[\(RS\\_METH\\_00052,](#page-38-4) [RS\\_METH\\_00061,](#page-38-1) [RS\\_METH\\_00054\)](#page-38-5)*

<span id="page-22-1"></span>**[TR\_METH\_01018] Kinds of Artifacts** d For the AUTOSAR Methodology, typ-

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Performed by Which Roles per-

Consumes What is consumed

Produces What is produced

In/out What is produced

Used tool Tool used for that

<span id="page-22-0"></span>**1.5.1.2 Work Product Definition**

*[RS\\_METH\\_00061\)](#page-38-1)*

ical kinds of artifacts are:

**–** [AUTOSAR XML](#page-183-3)

**–** [Source Code](#page-183-4)

**–** [Object Code](#page-183-5)

AUTOSAR CP Release 4.3.1

**–** [Executable](#page-184-0)

**–** Separate versioning is needed

**–** Change in responsible roles

c*[\(RS\\_METH\\_00017,](#page-36-3) [RS\\_METH\\_00016\)](#page-36-5)*

**–** Change in multiplicities

*[\(RS\\_METH\\_00051\)](#page-37-11)*

*[RS\\_METH\\_00054\)](#page-38-5)*

24 of 520

**–** A dedicated life cycle has to be cared for

**–** Change in physical representation or format

**–** Different exchange requirements need to be fulfilled

**–** Separation of standardized from non-standardized parts

For more details see chapter [3.1.1.](#page-183-2) c*[\(RS\\_METH\\_00015,](#page-36-4) [RS\\_METH\\_00057\)](#page-38-6)*

ology will distinguish artifacts that have most of the following properties:

**–** One of the products may be a separate deliverable to another party

<span id="page-23-3"></span>**[TR\_METH\_01020] Relationship between Artifacts and meta-model elements** d To express a relationship between artifacts of the methodology model and any AUTOSAR meta-model element, a relationship with the stereotype «atpUseMetaModelElement» is used to express this "dependency". For AUTOSAR meta-model elements that are not directly related to methodology elements, there is usually an indirect relationship via a related meta-model element. The methodology can thus focus on the main elements of the meta-model. c

<span id="page-23-1"></span>• **[TR\_METH\_01021] Deliverable Definition** d Deliverable: Used to predefine typical or recommended content in the form of Work Products that would be packaged for delivery. Deliverables are used to represent an output from a process that has value, material or otherwise, to a client, customer, or other stakeholder. c*[\(RS\\_METH\\_00025,](#page-37-2) [RS\\_METH\\_00018,](#page-36-1) [RS\\_METH\\_00054\)](#page-38-5)*

<span id="page-23-2"></span>**[TR\_METH\_01022] Aggregation of Work Products** d A Deliverable is a Work Product that aggregates other Work Products. The Method Content maintains pre-configured potential Deliverables [\[3\]](#page-15-2). For the AUTOSAR Methodology, the aggregation relationship is used to indicate which Work Products are contained in a deliverable. c*[\(RS\\_METH\\_00025,](#page-37-2) [RS\\_METH\\_00018,](#page-36-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-23-0"></span>**[TR\_METH\_01019] Properties of Artifacts** d At a high level, an artifact is represented as a single conceptual file. As a rule of thumb, the AUTOSAR Method-

**–** [Text](#page-184-1)

AUTOSAR CP Release 4.3.1

«SPEM\_Aggregation»

0..\*

Mult Description of the context of the

Mult Description of the context of the Work

Mult Description of the context of the Work

Product production.

Product production and consumption.

Document ID 068: AUTOSAR\_TR\_Methodology

Aggregation.

Work Product Definition

PackageableElement ARPackage::ARElement

«AtpUseMetaModelElement»

**1.5.1.2.1 Work Product Kind Tables**

*Brief Description* Short Description *Description* Detailed Description

**1.5.1.2.2 Artifact Definition Tables**

*Artifact* **Artifact name**

*Brief Description* Short Description. *Description* Detailed Description *Kind* Work Product Kind

Aggregated by To which Deliver-

In/out Which task is pro-

Produced by Which task is pro-

*Category*

25 of 520

*(Work Product Kind)*

Deliverable2 Artifact

**Figure 1.3: Work Product Definition Overview**

**Table 1.2: Work Product Kind**

**Work Product Kind**

*Package* Location in the MetaModel package

*Package* Location in the MetaModel package

*Extended by* Artifacts which extend this Artifact

*Relation Type Related Element Mul. Note*

gated

Product

Product

*Extends* Artifacts which are extended by this Artifact

able is it aggre-

ducing and consuming the Work

ducing the Work

— AUTOSAR CONFIDENTIAL —

AUTOSAR CP Release 4.3.1

Mult Description of the context of the Work

Product consumption.

Mult Description of the context of the

Mult Description of the context of the

Mult Description of the context of the

Document ID 068: AUTOSAR\_TR\_Methodology

Mult Description of the Context of production

Aggregation.

production.

consumption.

and consumption.

*Relation Type Related Element Mul. Note*

Product

*Package* Location in the MetaModel package

*Extended by* Deliverables which extend this Deliverable

*Relation Type Related Element Mul. Note*

gated

able

able

able

Relationship

suming the Work

same as it can aggregate other Work Products or Deliverables.

*Extends* Deliverables which are extended by this Deliverable

Products are aggregated to it

able is it aggre-

ducing and consuming the deliver-

ducing the deliver-

suming the deliver-

Relationship

Mult

**Table 1.3: Artifact name**

It is the same structure of table as the Work Product, only the Aggregation is not the

Mult

Mult

**Table 1.4: Deliverable**

<span id="page-25-1"></span>**[TR\_METH\_01023] Role Definition** d According to the SPEM meta model, Role Definitions define responsibilities of an individual or a set of individuals and thereby define a set of related skills, competencies, and qualifications needed to perform a

— AUTOSAR CONFIDENTIAL —

Consumed by Which task is con-

Use meta model element MetamodelElement

**1.5.1.2.3 Deliverable Definition Tables**

*Deliverable* **Deliverable**

*Brief Description* Short Description. *Description* Detailed Description *Kind* Work Product Kind

Aggregates Which Work

Aggregated by To which Deliver-

In/out Which task is pro-

Produced by Which task is pro-

Consumed by Which task is con-

Use meta model element MetamodelElement

<span id="page-25-0"></span>**1.5.1.3 Role Definition**

AUTOSAR CP Release 4.3.1

Task. A Role can be filled by one person or multiple people, one person may fill

<span id="page-26-0"></span>**[TR\_METH\_01024] Role assignment** d Roles are not individuals or resources. Individual members of the development organization will wear different hats, or perform different Roles. The mapping from individual to Role, usually performed by the project manager when planning and staffing a project, allows different individuals to act as

In the AUTOSAR Methodology, a Role also assigns the responsibility of a Task and defines *optional* performers. Performers that are responsible for e.g. a Task have a multiplicity of 1 for the relationship to the Task, optional performers have optional multiplicity assigned. Role Definitions are usually generic and still provide sufficient level of detail for managers to organize a team. Examples of Roles are "System Engineer", "Safety Engineer", or "Software Developer". c*[\(RS\\_METH\\_00028,](#page-37-3)*

several different Roles, and for a Role to be taken by several individuals [\[3\]](#page-15-2).

Task Definition

**Figure 1.4: Role Definition Overview**

Mult

**Table 1.5: Role**

— AUTOSAR CONFIDENTIAL —

RoleDefinition (optional performer) «performs»

Document ID 068: AUTOSAR\_TR\_Methodology

0..\*

several Roles. Each Role performs Tasks. c*[\(RS\\_METH\\_00028\)](#page-37-3)*

*[RS\\_METH\\_00056\)](#page-38-0)*

RoleDefinition

**1.5.1.3.1 Role Definition Tables**

*Package* Meta-model Package Name

*Relation Type Related Element Mul. Note*

performer is acting

*Brief Description* Short Description. *Description* Detailed Description.

Performs In which task the

*Role* **Role**

27 of 520

 «performs» 1

AUTOSAR CP Release 4.3.1

Tool Definition

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-27-4"></span>**[TR\_METH\_01025] Tool Definition** d According to the SPEM meta model, Tool Definitions can be used to specify a tool's participation in a Task. A Tool Definition describes the capabilities of a CASE tool, general purpose tool, or any other automation unit that supports the associated Roles in performing the work defined by a Task. A Tool can identify a resource as *useful*, *recommended*, or *necessary* for a task's completion. A Tool can also be used to manage one or more Work Products

The AUTOSAR Methodology uses the Tool Definition to describe AUTOSAR specific (e.g. Software Component Contract Generator) and other general Tools (e.g. Compilers). The relationship of a Tool to a Task shows which Tools a Role will

«used tool»

Mult

**Table 1.6: Tool**

<span id="page-27-2"></span>**[TR\_METH\_01026] Guidance definition** d According to the SPEM meta model, a Guidance provides additional information related to e.g. Roles, Work Products, and Tasks. A Guidance is classified to indicate a specific type for which perhaps a

— AUTOSAR CONFIDENTIAL —

specific structure and type of content is assumed [\[3\]](#page-15-2). c*[\(RS\\_METH\\_00027\)](#page-37-8)*

<span id="page-27-3"></span>**[TR\_METH\_01027] Guidance kinds** d A Guidance can be a

**Figure 1.5: Tool Definition Overview**

need to perform the Task. c*[\(RS\\_METH\\_00066,](#page-38-7) [RS\\_METH\\_00042\)](#page-37-9)*

Task Definition

*Package* Meta-model Package name

*Relation Type Related Element Mul. Note*

is used

*Brief Description* Short Description *Description* Detailed Description

Used Task where the tool

**1.5.1.4.1 Tool Definition Tables**

*Tool* **Tool**

<span id="page-27-0"></span>**1.5.1.4 Tool Definition**

[\[3\]](#page-15-2).

*Kind*

28 of 520

<span id="page-27-1"></span>**1.5.1.5 Guidance**

AUTOSAR CP Release 4.3.1

Work Product Definition

Document ID 068: AUTOSAR\_TR\_Methodology

• Supporting Material: Supporting Material is a catch-all for other types of guidance not specifically defined elsewhere. It can be related to all kinds of Content Elements, i.e., including other guidance elements. The AUTOSAR Methodology uses the Supporting Material Guidance type to define title

• Tool Mentor: A Tool Mentor shows how to use a specific Tool to accomplish some piece of work either in the context of or independent from a Task or Activity. In the context of the AUTOSAR Methodology, a Tool Mentor is

• White Paper: White Papers are concept guidances that have been externally reviewed or published and can be read and understood in isolation from other Method Content. AUTOSAR documents are examples of White Pa-

Other Guidances such as Checklists, Concepts, Estimates, Guidelines, Practices, Reports, Reusable Assets, Roadmaps, or Templates as defined in [\[3\]](#page-15-2) are not used

**Figure 1.6: Guidance Overview**

This section explains how the use cases in chapter [2](#page-41-0) are specified. The first two subsections introduce the main constituents of the use cases. Afterwards, it is explained how these elements together with the Methodology Library elements are used for de-

<span id="page-28-1"></span>**[TR\_METH\_01031] Adaptability of the AUTOSAR methodology** d The main focus of this section is merely to provide a use case process flow that can be supported by an AUTOSAR tool chain rather than to define a complete process description. One reason for doing this is that the AUTOSAR methodology should be adaptable to development

<span id="page-28-2"></span>**[TR\_METH\_01032] Use case elements** d This section describes the main elements to build a use case, which are given by the Capability Pattern and the Activity. The element symbols are shown in Figure [1.7.](#page-29-2) Roles, Work Products, Deliver-

— AUTOSAR CONFIDENTIAL —

Guidance (Supporting Material, Tool Mentor, White

«refersTo»

Paper)

pages, change histories, disclaimers etc.

used in the same way as the Tool element.

within the AUTOSAR Methodology. c*[\(RS\\_METH\\_00027\)](#page-37-8)*

processes of different organizations. c*[\(RS\\_METH\\_00056\)](#page-38-0)*

«refersTo»

«refersTo»

pers.

Role Definition

<span id="page-28-0"></span>**1.5.2 Use Case Specifications**

scribing the use cases.

29 of 520

Task Definition

AUTOSAR CP Release 4.3.1

ables and Tasks are used directly to describe the details of an Activity. The SPEM meta model additionally defines the Role Use , the Work Product Use and the Task Use elements, which are not used in the AUTOSAR methodology. Whereas these are important elements when applying SPEM in an organization, the AUTOSAR methodology does not necessarily need these elements since no instantiation of the

<span id="page-29-2"></span>Capability Pattern Activity1

**Figure 1.7: Symbols of AUTOSAR Use Case Elements**

<span id="page-29-4"></span>**[TR\_METH\_01033] Definition of Activities** d In the SPEM meta model, an Activity is the main building block to define a process. An Activity is usually a defined task or work to be done that is commonly executed in one sequence. c

**[TR\_METH\_01034] Composition of Activities** d Activities can include other Activities and thereby often decompose a flow of work and show which Activity precedes other Activities [\[3\]](#page-15-2). At the lowest level, Activities are collections of work breakdown elements which in AUTOSAR methodology are Tasks, Roles, and Work Products. c*[\(RS\\_METH\\_00048,](#page-37-5) [RS\\_METH\\_00046,](#page-37-10) [RS\\_METH\\_00047,](#page-37-0)*

**[TR\_METH\_01035] Definition of Processes** d A Process is a special Activity in the SPEM meta model that describes a typical structure of development projects or parts of them. A Process focuses on the lifecycle and the sequencing of work in breakdown structures. Processes contain sequences of Task and Activities and thereby express a lifecycle of the product under development. Processes also define how to get from one milestone to the next by defining sequences of work, operations,

The methodology library elements (cf. Section [1.5.1\)](#page-19-1) are referenced in order to de-

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-29-3"></span>scribe together with activities the so-called Capability Patterns.

Enterprise Architect model is intended. c*()*

<span id="page-29-0"></span>**1.5.2.1 Activity**

<span id="page-29-5"></span>*[\(RS\\_METH\\_00021\)](#page-37-4)*

<span id="page-29-6"></span>*[RS\\_METH\\_00066\)](#page-38-7)*

or events [\[3\]](#page-15-2). c*[\(RS\\_METH\\_00056\)](#page-38-0)*

<span id="page-29-1"></span>**1.5.2.2 Capability Pattern**

AUTOSAR CP Release 4.3.1

**[TR\_METH\_01029] Capability Patterns definition** d A Capability Pat-

**[TR\_METH\_01030] Composition of Capability Patterns** d Capability Patterns can be assembled to larger Capability Patterns that describe development processes or parts of a development process including typical use cases. c

For the AUTOSAR Methodology, the main Use Cases are described with 3 types of

**[TR\_METH\_01036] Description of overall Use Cases** d In the first diagram, one Capability Pattern describes the overall Use Case, composing a set of Activities and their main outputs (Deliverables). In these diagrams, the predecessor relationship can be used in order to define a sequence of the Activities. However, the predecessor relationship can be skipped and Deliverables can be extended by

Activity 1 Activity 2

«output»

«nesting»

Deliverable2

Document ID 068: AUTOSAR\_TR\_Methodology

«extends»

<span id="page-30-2"></span>Deliverable3

**Figure 1.8: Activity Overview**

— AUTOSAR CONFIDENTIAL —

In Enterprise Architect a SPEM "Capability Pattern" is called "Process Pattern".

Capability Pattern

«nesting»

is a process pattern that contains a reusable set of activities. c

tern[3](#page-30-1)

<span id="page-30-4"></span>diagrams.

<span id="page-30-1"></span>3

31 of 520

<span id="page-30-3"></span>*[\(RS\\_METH\\_00018\)](#page-36-1)*

*[\(RS\\_METH\\_00018,](#page-36-1) [RS\\_METH\\_00056\)](#page-38-0)*

<span id="page-30-0"></span>**1.5.2.3 Description of Use Cases**

other Deliverables (see Figure [1.8\)](#page-30-2). c*()*

Deliverable1

AUTOSAR CP Release 4.3.1

Mult Context explanation

Deliverable

Deliverable

Mult Why this Activity needs to consume this

Work Product

Document ID 068: AUTOSAR\_TR\_Methodology

1

«input»

Work Product 1 «extends»

Mult Why this Activity is producing this

«output» <sup>1</sup>

The diagram is followed by its corresponding table as detailed hereunder:

*Process Pattern* **Capability Pattern**

*Brief Description* Short Description *Description* Detailed Description.

Aggregates Activity nested to

Consumes Deliverable con-

Produces Deliverable pro-

Activity 1

32 of 520

*Package* Meta-model Package name

*Relation Type Related Element Mul. Note*

Activity

Activity

Activity

cases will be not integrated in the table for readability. c*()*

+The task usage can be expressed by the role and the note of the aggregation

«nesting»

+The task usage can be expressed by the role and the note of the aggregation

The diagram is followed by its corresponding table as detailed hereunder:

«nesting»

the Capability Pattern or to another

sumed by the

duced by the

**Table 1.7: Capability Pattern**

<span id="page-31-1"></span>**[TR\_METH\_01037] Precise description of Use Cases** d The second type of diagram are Activities and Task Definition diagrams which precise the main Tasks and Work Products used for the Use Cases but are not as detailed as in the Methodology Library (see Figure [1.9\)](#page-31-0). The task usage in these diagrams can be expressed by the role and in the note of the aggregation. This information will be also visible in the generated table. The Work Products consumed or produced in the use

TaskDefinition1

<span id="page-31-0"></span>Task Definition

**Figure 1.9: Activity and Tasks Overview**

— AUTOSAR CONFIDENTIAL —

AUTOSAR CP Release 4.3.1

Mult Task usage description if needed

Mult Explanation on why this Element is

Mult Explanation on why this Element is

Mult Explanation on why this Element is

Mult Explanation on why the Predecessor is

Document ID 068: AUTOSAR\_TR\_Methodology

needed.

needed.

needed.

needed.

**Table 1.8: Activity**

<span id="page-32-1"></span>**[TR\_METH\_01038] Detailed description of the work flow** d The third type of diagram contains the Tasks and Work Products used by an Activity in order to show the detailed work flow but not the structure of Activities as seen in Section [1.5.1.1.](#page-20-0) As an example take Figure [2.16.](#page-64-0) The table generation is not done for this type of diagram.

This section states the response of this specification to the corresponding requirements

— AUTOSAR CONFIDENTIAL —

**Requirement Description Satisfied by**

*Activity* **Activity**

*Package* Meta-model Package Name

*Extended by* Activities which extend this Activity

*Relation Type Related Element Mul. Note*

tion

*Extends* Activities which are extended by this Activity

by the Activity

by the activity

the activity

activity

and consumed by

*Brief Description* Short Description *Description* Detailed Description

Aggregates Nested task defini-

Consumes What is consumed

Produces What is produced

In/out What is produced

Predecessor Predecessor of the

<span id="page-32-0"></span>**1.6 Requirements Traceability**

c*()*

document[\[1\]](#page-15-0).

AUTOSAR CP Release 4.3.1

[\[TR\\_METH\\_01047\]](#page-43-0) [\[TR\\_METH\\_01048\]](#page-43-1) [\[TR\\_METH\\_01050\]](#page-49-3) [\[TR\\_METH\\_01051\]](#page-49-4) [\[TR\\_METH\\_01052\]](#page-49-5) [\[TR\\_METH\\_01053\]](#page-50-0) [\[TR\\_METH\\_01054\]](#page-52-3) [\[TR\\_METH\\_01055\]](#page-52-4) [\[TR\\_METH\\_01056\]](#page-52-5) [\[TR\\_METH\\_01057\]](#page-53-0) [\[TR\\_METH\\_01058\]](#page-53-1) [\[TR\\_METH\\_01059\]](#page-53-2) [\[TR\\_METH\\_01060\]](#page-60-2) [\[TR\\_METH\\_01061\]](#page-66-4) [\[TR\\_METH\\_01065\]](#page-73-4) [\[TR\\_METH\\_01066\]](#page-73-5) [\[TR\\_METH\\_01067\]](#page-74-0) [\[TR\\_METH\\_01068\]](#page-77-3) [\[TR\\_METH\\_01071\]](#page-77-4) [\[TR\\_METH\\_01075\]](#page-85-3) [\[TR\\_METH\\_01076\]](#page-85-4) [\[TR\\_METH\\_01077\]](#page-86-0) [\[TR\\_METH\\_01078\]](#page-86-1) [\[TR\\_METH\\_01079\]](#page-86-2) [\[TR\\_METH\\_01080\]](#page-86-3) [\[TR\\_METH\\_01081\]](#page-86-4) [\[TR\\_METH\\_01082\]](#page-86-5) [\[TR\\_METH\\_01087\]](#page-101-3) [\[TR\\_METH\\_01088\]](#page-105-2) [\[TR\\_METH\\_01090\]](#page-107-2) [\[TR\\_METH\\_01091\]](#page-107-3) [\[TR\\_METH\\_01110\]](#page-44-0) [\[TR\\_METH\\_01112\]](#page-45-0) [\[TR\\_METH\\_01125\]](#page-83-5) [\[TR\\_METH\\_01126\]](#page-84-1) [\[TR\\_METH\\_01127\]](#page-84-2) [\[TR\\_METH\\_01132\]](#page-153-3) [\[TR\\_METH\\_01133\]](#page-154-0) [\[TR\\_METH\\_02000\]](#page-129-4) [\[TR\\_METH\\_02001\]](#page-135-3) [\[TR\\_METH\\_02002\]](#page-135-4) [\[TR\\_METH\\_02005\]](#page-141-2) [\[TR\\_METH\\_03000\]](#page-172-4) [\[TR\\_METH\\_03005\]](#page-174-1) [\[TR\\_METH\\_03006\]](#page-175-0) [\[TR\\_METH\\_03007\]](#page-175-1)

<span id="page-33-0"></span>**[RS\_METH\_00002]** No description [\[TR\\_METH\\_01044\]](#page-42-1)

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR CP Release 4.3.1

[\[TR\\_METH\\_01084\]](#page-95-1) [\[TR\\_METH\\_01085\]](#page-97-3) [\[TR\\_METH\\_01087\]](#page-101-3) [\[TR\\_METH\\_01088\]](#page-105-2) [\[TR\\_METH\\_01089\]](#page-107-4) [\[TR\\_METH\\_01090\]](#page-107-2) [\[TR\\_METH\\_01091\]](#page-107-3) [\[TR\\_METH\\_01092\]](#page-111-4) [\[TR\\_METH\\_01111\]](#page-45-1) [\[TR\\_METH\\_01112\]](#page-45-0) [\[TR\\_METH\\_01114\]](#page-102-0) [\[TR\\_METH\\_01115\]](#page-118-1) [\[TR\\_METH\\_01117\]](#page-106-1) [\[TR\\_METH\\_02002\]](#page-135-4) [\[TR\\_METH\\_02005\]](#page-141-2) [\[TR\\_METH\\_03000\]](#page-172-4) [\[TR\\_METH\\_03010\]](#page-176-0)

[\[TR\\_METH\\_01086\]](#page-100-2) [\[TR\\_METH\\_01087\]](#page-101-3) [\[TR\\_METH\\_01088\]](#page-105-2) [\[TR\\_METH\\_01089\]](#page-107-4) [\[TR\\_METH\\_01090\]](#page-107-2) [\[TR\\_METH\\_01091\]](#page-107-3) [\[TR\\_METH\\_01092\]](#page-111-4) [\[TR\\_METH\\_01095\]](#page-118-2) [\[TR\\_METH\\_01098\]](#page-122-1) [\[TR\\_METH\\_01103\]](#page-122-2) [\[TR\\_METH\\_01104\]](#page-124-1) [\[TR\\_METH\\_01112\]](#page-45-0) [\[TR\\_METH\\_01114\]](#page-102-0) [\[TR\\_METH\\_01115\]](#page-118-1) [\[TR\\_METH\\_01116\]](#page-103-0) [\[TR\\_METH\\_01117\]](#page-106-1) [\[TR\\_METH\\_01151\]](#page-109-2) [\[TR\\_METH\\_02005\]](#page-141-2) [\[TR\\_METH\\_03000\]](#page-172-4)

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-34-0"></span>**[RS\_METH\_00003]** No description [\[TR\\_METH\\_01083\]](#page-94-3)

<span id="page-34-1"></span>**[RS\_METH\_00004]** No description [\[TR\\_METH\\_01083\]](#page-94-3)

— AUTOSAR CONFIDENTIAL —

AUTOSAR CP Release 4.3.1

[\[TR\\_METH\\_01047\]](#page-43-0) [\[TR\\_METH\\_01048\]](#page-43-1) [\[TR\\_METH\\_01053\]](#page-50-0) [\[TR\\_METH\\_01065\]](#page-73-4) [\[TR\\_METH\\_01066\]](#page-73-5) [\[TR\\_METH\\_01067\]](#page-74-0) [\[TR\\_METH\\_01068\]](#page-77-3) [\[TR\\_METH\\_01070\]](#page-77-5) [\[TR\\_METH\\_01071\]](#page-77-4) [\[TR\\_METH\\_01075\]](#page-85-3) [\[TR\\_METH\\_01076\]](#page-85-4) [\[TR\\_METH\\_01077\]](#page-86-0) [\[TR\\_METH\\_01078\]](#page-86-1) [\[TR\\_METH\\_01079\]](#page-86-2) [\[TR\\_METH\\_01080\]](#page-86-3) [\[TR\\_METH\\_01081\]](#page-86-4) [\[TR\\_METH\\_01082\]](#page-86-5) [\[TR\\_METH\\_01087\]](#page-101-3) [\[TR\\_METH\\_01088\]](#page-105-2) [\[TR\\_METH\\_01090\]](#page-107-2) [\[TR\\_METH\\_01091\]](#page-107-3) [\[TR\\_METH\\_01092\]](#page-111-4) [\[TR\\_METH\\_01109\]](#page-44-1) [\[TR\\_METH\\_01112\]](#page-45-0) [\[TR\\_METH\\_01114\]](#page-102-0) [\[TR\\_METH\\_01125\]](#page-83-5) [\[TR\\_METH\\_01126\]](#page-84-1) [\[TR\\_METH\\_01127\]](#page-84-2) [\[TR\\_METH\\_01130\]](#page-89-3) [\[TR\\_METH\\_01153\]](#page-145-3) [\[TR\\_METH\\_01154\]](#page-145-4) [\[TR\\_METH\\_01155\]](#page-77-6) [\[TR\\_METH\\_01156\]](#page-78-1) [\[TR\\_METH\\_01157\]](#page-78-2) [\[TR\\_METH\\_02003\]](#page-135-5) [\[TR\\_METH\\_02006\]](#page-145-5) [\[TR\\_METH\\_02015\]](#page-164-2) [\[TR\\_METH\\_02016\]](#page-164-3) [\[TR\\_METH\\_02017\]](#page-164-4) [\[TR\\_METH\\_02018\]](#page-165-2) [\[TR\\_METH\\_03000\]](#page-172-4) [\[TR\\_METH\\_03008\]](#page-175-2)

<span id="page-35-0"></span>**[RS\_METH\_00005]** No description [\[TR\\_METH\\_01046\]](#page-43-2)

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR CP Release 4.3.1

[\[TR\\_METH\\_01003\]](#page-17-4) [\[TR\\_METH\\_01039\]](#page-41-5) [\[TR\\_METH\\_01044\]](#page-42-1) [\[TR\\_METH\\_01045\]](#page-42-2) [\[TR\\_METH\\_01046\]](#page-43-2) [\[TR\\_METH\\_01047\]](#page-43-0) [\[TR\\_METH\\_01048\]](#page-43-1) [\[TR\\_METH\\_01049\]](#page-43-3) [\[TR\\_METH\\_01061\]](#page-66-4) [\[TR\\_METH\\_01085\]](#page-97-3) [\[TR\\_METH\\_01087\]](#page-101-3) [\[TR\\_METH\\_01092\]](#page-111-4) [\[TR\\_METH\\_01093\]](#page-115-2) [\[TR\\_METH\\_01109\]](#page-44-1) [\[TR\\_METH\\_01110\]](#page-44-0) [\[TR\\_METH\\_01111\]](#page-45-1) [\[TR\\_METH\\_01112\]](#page-45-0) [\[TR\\_METH\\_01114\]](#page-102-0) [\[TR\\_METH\\_01134\]](#page-154-1) [\[TR\\_METH\\_01135\]](#page-154-2) [\[TR\\_METH\\_03002\]](#page-173-1) [\[TR\\_METH\\_03003\]](#page-174-2) [\[TR\\_METH\\_03004\]](#page-174-3)

[\[TR\\_METH\\_01002\]](#page-18-2) [\[TR\\_METH\\_01004\]](#page-17-5) [\[TR\\_METH\\_01009\]](#page-19-3)

[\[TR\\_METH\\_01018\]](#page-22-1)

[\[TR\\_METH\\_01019\]](#page-23-0) [\[TR\\_METH\\_01128\]](#page-50-1) [\[TR\\_METH\\_01129\]](#page-53-3)

[\[TR\\_METH\\_01019\]](#page-23-0)

[\[TR\\_METH\\_01000\]](#page-18-3) [\[TR\\_METH\\_01002\]](#page-18-2) [\[TR\\_METH\\_01004\]](#page-17-5) [\[TR\\_METH\\_01006\]](#page-19-5) [\[TR\\_METH\\_01007\]](#page-19-6) [\[TR\\_METH\\_01021\]](#page-23-1) [\[TR\\_METH\\_01022\]](#page-23-2) [\[TR\\_METH\\_01029\]](#page-29-3) [\[TR\\_METH\\_01030\]](#page-30-3) [\[TR\\_METH\\_01084\]](#page-95-1) [\[TR\\_METH\\_01110\]](#page-44-0)

[\[TR\\_METH\\_01071\]](#page-77-4) [\[TR\\_METH\\_01089\]](#page-107-4) [\[TR\\_METH\\_02004\]](#page-136-1)

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-36-0"></span>**[RS\_METH\_00006]** The methodology shall explain

system

how to build an AUTOSAR

<span id="page-36-2"></span>**[RS\_METH\_00009]** No description [\[TR\\_METH\\_01001\]](#page-18-1)

<span id="page-36-6"></span>**[RS\_METH\_00010]** No description [\[TR\\_METH\\_01121\]](#page-39-0)

building a system of both AUTOSAR and Non-AUTOSAR

<span id="page-36-3"></span>**[RS\_METH\_00017]** No description [\[TR\\_METH\\_01008\]](#page-19-4)

round-trip engineering

— AUTOSAR CONFIDENTIAL —

independent of programming

<span id="page-36-4"></span>**[RS\_METH\_00015]** The methodology shall be

<span id="page-36-1"></span>**[RS\_METH\_00018]** The methodology shall be

<span id="page-36-7"></span>**[RS\_METH\_00020]** The methodology shall support

37 of 520

<span id="page-36-5"></span>**[RS\_METH\_00016]** The methodology shall support

ECUs

modular

languages

AUTOSAR CP Release 4.3.1

[\[TR\\_METH\\_01007\]](#page-19-6) [\[TR\\_METH\\_01010\]](#page-19-7) [\[TR\\_METH\\_01011\]](#page-20-3) [\[TR\\_METH\\_01012\]](#page-21-1) [\[TR\\_METH\\_01013\]](#page-21-2) [\[TR\\_METH\\_01033\]](#page-29-4)

[\[TR\\_METH\\_01006\]](#page-19-5) [\[TR\\_METH\\_01007\]](#page-19-6) [\[TR\\_METH\\_01010\]](#page-19-7) [\[TR\\_METH\\_01014\]](#page-22-2) [\[TR\\_METH\\_01021\]](#page-23-1) [\[TR\\_METH\\_01022\]](#page-23-2)

[\[TR\\_METH\\_01026\]](#page-27-2) [\[TR\\_METH\\_01027\]](#page-27-3)

[\[TR\\_METH\\_01006\]](#page-19-5) [\[TR\\_METH\\_01007\]](#page-19-6) [\[TR\\_METH\\_01010\]](#page-19-7) [\[TR\\_METH\\_01023\]](#page-25-1) [\[TR\\_METH\\_01024\]](#page-26-0)

[\[TR\\_METH\\_01000\]](#page-18-3) [\[TR\\_METH\\_01040\]](#page-41-6)

[\[TR\\_METH\\_01039\]](#page-41-5) [\[TR\\_METH\\_01045\]](#page-42-2) [\[TR\\_METH\\_01054\]](#page-52-3) [\[TR\\_METH\\_02000\]](#page-129-4)

[\[TR\\_METH\\_01085\]](#page-97-3) [\[TR\\_METH\\_01093\]](#page-115-2) [\[TR\\_METH\\_02005\]](#page-141-2) [\[TR\\_METH\\_03001\]](#page-172-5)

[\[TR\\_METH\\_01071\]](#page-77-4)

[\[TR\\_METH\\_01010\]](#page-19-7) [\[TR\\_METH\\_01013\]](#page-21-2) [\[TR\\_METH\\_01025\]](#page-27-4) [\[TR\\_METH\\_01093\]](#page-115-2)

[\[TR\\_METH\\_01034\]](#page-29-5)

[\[TR\\_METH\\_01006\]](#page-19-5) [\[TR\\_METH\\_01014\]](#page-22-2) [\[TR\\_METH\\_01034\]](#page-29-5)

[\[TR\\_METH\\_01034\]](#page-29-5)

[\[TR\\_METH\\_01028\]](#page-20-4)

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-37-4"></span>**[RS\_METH\_00021]** No description [\[TR\\_METH\\_01006\]](#page-19-5)

<span id="page-37-2"></span>**[RS\_METH\_00025]** No description [\[TR\\_METH\\_01001\]](#page-18-1)

<span id="page-37-8"></span>**[RS\_METH\_00027]** No description [\[TR\\_METH\\_01010\]](#page-19-7)

<span id="page-37-3"></span>**[RS\_METH\_00028]** No description [\[TR\\_METH\\_01001\]](#page-18-1)

different levels of abstractions

support the VFB concept

<span id="page-37-13"></span>**[RS\_METH\_00038]** No description [\[TR\\_METH\\_01060\]](#page-60-2)

top-down and bottom-up

incorporate the usage of industry standard tools

<span id="page-37-10"></span><span id="page-37-6"></span>**[RS\_METH\_00043]** No description [\[TR\\_METH\\_01008\]](#page-19-4) **[RS\_METH\_00046]** No description [\[TR\\_METH\\_01014\]](#page-22-2)

<span id="page-37-0"></span>**[RS\_METH\_00047]** No description [\[TR\\_METH\\_01005\]](#page-18-4)

<span id="page-37-5"></span>**[RS\_METH\_00048]** No description [\[TR\\_METH\\_01006\]](#page-19-5)

<span id="page-37-7"></span>**[RS\_METH\_00050]** No description [\[TR\\_METH\\_01008\]](#page-19-4)

<span id="page-37-11"></span>**[RS\_METH\_00051]** No description [\[TR\\_METH\\_01020\]](#page-23-3)

— AUTOSAR CONFIDENTIAL —

<span id="page-37-1"></span>**[RS\_METH\_00032]** The methodology shall support

<span id="page-37-14"></span>**[RS\_METH\_00041]** The methodology shall support

<span id="page-37-9"></span>**[RS\_METH\_00042]** The methodology shall

38 of 520

approaches

<span id="page-37-12"></span>**[RS\_METH\_00033]** The methodology should

AUTOSAR CP Release 4.3.1

[\[TR\\_METH\\_01015\]](#page-22-3) [\[TR\\_METH\\_01017\]](#page-22-4)

[\[TR\\_METH\\_01017\]](#page-22-4) [\[TR\\_METH\\_01021\]](#page-23-1) [\[TR\\_METH\\_01022\]](#page-23-2) [\[TR\\_METH\\_01122\]](#page-40-0)

[\[TR\\_METH\\_01002\]](#page-18-2) [\[TR\\_METH\\_01004\]](#page-17-5) [\[TR\\_METH\\_01006\]](#page-19-5) [\[TR\\_METH\\_01012\]](#page-21-1) [\[TR\\_METH\\_01024\]](#page-26-0) [\[TR\\_METH\\_01030\]](#page-30-3) [\[TR\\_METH\\_01031\]](#page-28-1) [\[TR\\_METH\\_01035\]](#page-29-6)

[\[TR\\_METH\\_01123\]](#page-40-1)

[\[TR\\_METH\\_01014\]](#page-22-2) [\[TR\\_METH\\_01015\]](#page-22-3) [\[TR\\_METH\\_01017\]](#page-22-4)

[\[TR\\_METH\\_01086\]](#page-100-2) [\[TR\\_METH\\_01095\]](#page-118-2) [\[TR\\_METH\\_01098\]](#page-122-1) [\[TR\\_METH\\_01104\]](#page-124-1) [\[TR\\_METH\\_01108\]](#page-128-1) [\[TR\\_METH\\_01150\]](#page-128-2) [\[TR\\_METH\\_01151\]](#page-109-2)

[\[TR\\_METH\\_01028\]](#page-20-4)

[\[TR\\_METH\\_01025\]](#page-27-4) [\[TR\\_METH\\_01034\]](#page-29-5)

[\[TR\\_METH\\_01123\]](#page-40-1) [\[TR\\_METH\\_01124\]](#page-40-2)

[\[TR\\_METH\\_00001\]](#page-165-3) [\[TR\\_METH\\_00002\]](#page-166-0) [\[TR\\_METH\\_00003\]](#page-166-1) [\[TR\\_METH\\_02011\]](#page-162-3) [\[TR\\_METH\\_02012\]](#page-162-4) [\[TR\\_METH\\_02013\]](#page-163-2) [\[TR\\_METH\\_02014\]](#page-163-3) [\[TR\\_METH\\_02020\]](#page-169-2)

[\[TR\\_METH\\_00001\]](#page-165-3) [\[TR\\_METH\\_02016\]](#page-164-3)

[\[TR\\_METH\\_02016\]](#page-164-3) [\[TR\\_METH\\_02017\]](#page-164-4)

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-38-4"></span>**[RS\_METH\_00052]** No description [\[TR\\_METH\\_01014\]](#page-22-2)

<span id="page-38-5"></span>**[RS\_METH\_00054]** No description [\[TR\\_METH\\_01014\]](#page-22-2)

<span id="page-38-6"></span>**[RS\_METH\_00057]** No description [\[TR\\_METH\\_01018\]](#page-22-1)

<span id="page-38-1"></span>**[RS\_METH\_00061]** No description [\[TR\\_METH\\_01006\]](#page-19-5)

different binding time.

<span id="page-38-2"></span>**[RS\_METH\_00064]** No description [\[TR\\_METH\\_01008\]](#page-19-4)

<span id="page-38-3"></span>**[RS\_METH\_00067]** No description [\[TR\\_METH\\_01113\]](#page-20-5)

activities that reference tools

precise and human readable documentation to each work

the tasks of resolving variant

— AUTOSAR CONFIDENTIAL —

work product for values of

variant selectors

configuration of parameters with

life-cycle model

shall not be bound to a particular

<span id="page-38-0"></span>**[RS\_METH\_00056]** The AUTOSAR methodology

<span id="page-38-9"></span>**[RS\_METH\_00062]** The methodology shall support

<span id="page-38-7"></span>**[RS\_METH\_00066]** The methodology shall allow

<span id="page-38-8"></span>**[RS\_METH\_00069]** It shall be possible to add

product

binding times

<span id="page-38-10"></span>**[RS\_METH\_00074]** The methodology shall specify

<span id="page-38-11"></span>**[RS\_METH\_00075]** The methodology shall specify

<span id="page-38-12"></span>**[RS\_METH\_00076]** The methodology shall specify a

AUTOSAR CP Release 4.3.1

[\[TR\\_METH\\_01049\]](#page-43-3) [\[TR\\_METH\\_01076\]](#page-85-4) [\[TR\\_METH\\_01079\]](#page-86-2) [\[TR\\_METH\\_01080\]](#page-86-3) [\[TR\\_METH\\_01081\]](#page-86-4) [\[TR\\_METH\\_01082\]](#page-86-5) [\[TR\\_METH\\_01125\]](#page-83-5) [\[TR\\_METH\\_01126\]](#page-84-1) [\[TR\\_METH\\_01127\]](#page-84-2) [\[TR\\_METH\\_01130\]](#page-89-3) [\[TR\\_METH\\_01131\]](#page-90-0)

[\[TR\\_METH\\_01044\]](#page-42-1) [\[TR\\_METH\\_01050\]](#page-49-3) [\[TR\\_METH\\_01068\]](#page-77-3)

[\[TR\\_METH\\_01068\]](#page-77-3) [\[TR\\_METH\\_01079\]](#page-86-2) [\[TR\\_METH\\_01080\]](#page-86-3) [\[TR\\_METH\\_01081\]](#page-86-4) [\[TR\\_METH\\_01082\]](#page-86-5)

[\[TR\\_METH\\_01120\]](#page-39-1)

[\[TR\\_METH\\_01145\]](#page-159-0) [\[TR\\_METH\\_01146\]](#page-159-1) [\[TR\\_METH\\_01147\]](#page-159-2) [\[TR\\_METH\\_01148\]](#page-159-3) [\[TR\\_METH\\_01149\]](#page-54-0)

[\[TR\\_METH\\_01137\]](#page-147-1) [\[TR\\_METH\\_01138\]](#page-147-2) [\[TR\\_METH\\_01139\]](#page-148-0) [\[TR\\_METH\\_01140\]](#page-148-1) [\[TR\\_METH\\_01141\]](#page-148-2) [\[TR\\_METH\\_01142\]](#page-148-3) [\[TR\\_METH\\_01143\]](#page-149-0)

[\[TR\\_METH\\_01202\]](#page-177-3) [\[TR\\_METH\\_01204\]](#page-178-1) [\[TR\\_METH\\_01205\]](#page-178-2)

[\[TR\\_METH\\_01202\]](#page-177-3) [\[TR\\_METH\\_01204\]](#page-178-1) [\[TR\\_METH\\_01205\]](#page-178-2)

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-39-4"></span>**[RS\_METH\_00077]** The methodology shall support

<span id="page-39-3"></span>**[RS\_METH\_00078]** The methodology shall explain

<span id="page-39-6"></span>**[RS\_METH\_00079]** The methodology shall explain

<span id="page-39-2"></span>**[RS\_METH\_00080]** The AUTOSAR methodology

<span id="page-39-8"></span>**[RS\_METH\_00083]** The AUTOSAR methodology

<span id="page-39-9"></span>**[RS\_METH\_00084]** The AUTOSAR methodology

<span id="page-39-0"></span>sponding consistency needs. c*[\(RS\\_METH\\_00080\)](#page-39-2)*

40 of 520

Points

supplier

different views on the SW-C structure by OEMs and suppliers

the typical usage of different views on the system of the OEM

the typical usage of different views on the system of the

shall support the concept of implicit communication behavior

<span id="page-39-5"></span>**[RS\_METH\_00081]** No description [\[TR\\_METH\\_01144\]](#page-158-3)

<span id="page-39-7"></span>**[RS\_METH\_00082]** No description [\[TR\\_METH\\_01136\]](#page-147-0)

shall explain the description and handling of Data Exchange

Some input requirements cannot (or not completely) be traced down to single specification items found in this document. They are satisfied by the AUTOSAR methodology

<span id="page-39-1"></span>**[TR\_METH\_01120] Definition of [Consistency Needs](#page-389-1)** d The AUTOSAR methodology supports the exchange of implicit communication behavior description. Chapters [3.4.1.14](#page-372-0) and [3.4.2.15](#page-388-1) depict the task and the artifact which allow to define the corre-

— AUTOSAR CONFIDENTIAL —

shall relate templates to a distributed development process

in a general way together with other documents as listed in the following:

AUTOSAR CP Release 4.3.1

**[TR\_METH\_01121] Building the AUTOSAR methodology document** d All AUTOSAR methodology related model elements (see [1.5\)](#page-19-0) are consumed by an internal AUTOSAR tool that automatically produces the corresponding text, tables, and diagrams. These artifacts are included into a document which is automatically trans-

<span id="page-40-0"></span>**[TR\_METH\_01122] Relations between AUTOSAR Work Products** d Work Products (Deliverables and Artifacts) are designed in such a way that no circular

<span id="page-40-1"></span>**[TR\_METH\_01123] Traceability to external artifacts** d Artifacts considered in the Methodology model include external artifacts like c-code, libraries, documentation and generated artifacts (see e.g. [3.5.2.22,](#page-425-1) [3.4.2.4\)](#page-381-0). [General Non Autosar Artifact](#page-205-2) is a generic representation of non AUTOSAR artifacts. It is aggregated by the [General](#page-205-3) [Deliverable](#page-205-3) and allows linking and tracing of non AUTOSAR artifacts within the AUTOSAR context. Furthermore, several specific artifacts represent non AUTOSAR elements or allow referring to them. The [A2L File](#page-497-2) artifact is a representation of the measurement and calibration format that is defined by the ASAM and therefore out of scope of AUTOSAR. The description of the [Atomic Software Component](#page-380-0) [Implementation](#page-380-0) artifact explains how external artifacts can be referred from this

<span id="page-40-2"></span>**[TR\_METH\_01124] Documentation of Work Products** d In order to document design decisions or restrictions during the development process each Work Product can aggregate the corresponding documentation which is represented by the [Gen](#page-201-2)[eral Documentation](#page-201-2) artifact. The [General Documentation](#page-201-2) artifact is added to Work Products by processing the task [Add General Documentation](#page-185-3). c

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

formed into the final PDF file. c*[\(RS\\_METH\\_00010\)](#page-36-6)*

references with other Work Products exist. c*[\(RS\\_METH\\_00054\)](#page-38-5)*

ARXML artifact. c*[\(RS\\_METH\\_00057,](#page-38-6) [RS\\_METH\\_00069\)](#page-38-8)*

*[\(RS\\_METH\\_00069\)](#page-38-8)*

AUTOSAR CP Release 4.3.1

In the following, the main use cases for building an AUTOSAR system are described. Chapter [2.1](#page-41-1) gives an overall brief description of the main development steps. These steps are elaborated in detail in chapter [2.2](#page-49-0) to chapter [2.7.](#page-100-0) In addition, chapter [2.8](#page-129-0) to

This chapter provides a rough outline of the design steps to build an AUTOSAR system. The main activities are depicted in Figure [2.8.](#page-46-1) The overall workflow including relevant work products is given in Figure [2.9.](#page-48-0) A brief description of these main steps is given below in section [2.1.2.2.](#page-42-0) For a detailed description please refer to the relevant chapters

During the development of an AUTOSAR system different views on the system can exist. This allows to refine the system step by step as well as to concentrate on the

<span id="page-41-5"></span>**[TR\_METH\_01039] Virtual Functional Bus View** d The development of an AUTOSAR System is based on the definition of the Virtual Functional Bus (VFB). The VFB is an abstract communication mechanism that allows software components to interact. This view is independent of any ECUs and networks used. Based on the VFB the

<span id="page-41-6"></span>**[TR\_METH\_01040] Support of different system views** d The views on the system might further be restricted to e.g. the functionality only, or a subsystem. These views are described explicitly, whereas a mapping mechanism is used to express the relation

• **[TR\_METH\_01041] Abstract system** d The abstract system abstracts from the concrete software architecture and describes e.g. the functional view on the sys-

<span id="page-41-8"></span>• **[TR\_METH\_01042] Overall technical system** d The overall technical system is organized from the software architecture perspective including a topology of

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-41-0"></span>**2 Use Cases**

<span id="page-41-1"></span>**2.1 Overall View**

<span id="page-41-2"></span>**2.1.1 Purpose**

[2.2](#page-49-0) to [2.7.](#page-100-0)

<span id="page-41-3"></span>**2.1.2 Description**

<span id="page-41-4"></span>**2.1.2.1 Views on the System**

relevant parts during the development.

between them. c*[\(RS\\_METH\\_00032\)](#page-37-1)*

tem. c*()*

<span id="page-41-9"></span>ECUs. c*()*

42 of 520

system is designed. c*[\(RS\\_METH\\_00006,](#page-36-0) [RS\\_METH\\_00033\)](#page-37-12)*

<span id="page-41-7"></span>In the following, three different views on the system are distinguished:

[2.17](#page-172-2) decribe general topics of interest.

AUTOSAR CP Release 4.3.1

• **[TR\_METH\_01043] Subsystem** d The subsystem is a reduced part of the overall technical system and describes relevant aspects for a dedicated subsystem. c*()*

The main activities in order to develop an AUTOSAR system are described briefly in the following. The first step focuses on the development of an abstract system, followed by the description of the VFB development and finally the activities for refining and

**[TR\_METH\_01044] Development of a functional view on the system** d The overall workflow starts with an optional activity. In this activity, the [Abstract System](#page-308-0) [Description](#page-308-0) is developed in advance, which represents the overall system from a functional or abstract view (functional architecture). On the one hand, this [Ab](#page-308-0)[stract System Description](#page-308-0) might contain VFB-related parts. This information might serve as an input for the development of the VFB later and a mapping between those two views might be established. Please note that during this step the functionality including ports is mapped to software components. Therefore some ports used in the abstract view might not be used in the subsequent development, see Figure [2.1.](#page-42-3) On the other hand, the [Abstract System Description](#page-308-0) might contain information regarding the topology and the mapping to ECUs. This is then the basis for the development of the concrete [System Description](#page-304-0). The development of the [Abstract System Description](#page-308-0) is detailed in chapter [2.2.](#page-49-0) c*[\(RS\\_METH\\_00006,](#page-36-0)*

<span id="page-42-3"></span>**Figure 2.1: Abstract view on the system (top) and exemplary mapping to the SW-Cs of**

<span id="page-42-2"></span>**[TR\_METH\_01045] Development of the [Overall VFB System](#page-264-1)** d In case of omitting the optional first step, the development directly starts with the definition of the [Overall](#page-264-1) [VFB System](#page-264-1). The VFB is an abstraction of the communication between software components. It provides a dedicated view of all the software components the system contains, see Figure [2.2,](#page-43-4) independent of any ECUs and networks. See chapter [2.3](#page-52-0) for

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-42-0"></span>**2.1.2.2 Overall Workflow**

<span id="page-42-1"></span>developing the system further.

*[RS\\_METH\\_00002,](#page-33-0) [RS\\_METH\\_00078\)](#page-39-3)*

more details. c*[\(RS\\_METH\\_00006,](#page-36-0) [RS\\_METH\\_00033\)](#page-37-12)*

**the VFB View (bottom)**

AUTOSAR CP Release 4.3.1

<span id="page-43-4"></span>**Figure 2.2: VFB View**

<span id="page-43-2"></span>**[TR\_METH\_01046] Development of the system** d The VFB is refined into a system by defining a topology of ECUs and networks and deploying software components to the ECUs, see Figure [2.3.](#page-43-5) Additionally, the communication matrices, which are required to interconnect the distributed features, are derived. As a part of the communication development, a custom transformation technology can be specified for transforming the data in case of inter-ECU communication. This transformer specification is the basis for the implementation of the corresponding basic software module. The development of the system can be achieved directly in one phase or in several phases. c

<span id="page-43-5"></span>**Figure 2.3: Scope of the system**

<span id="page-43-0"></span>**[TR\_METH\_01047] Two phase development approach** d The two phase approach is used when there is an organizational separation of responsibility, where the primary organization (usually OEM) defines the overall system in the first phase, and several other organizations (usually suppliers) define the subsystems in parallel during the second phase. In this case, the primary organization hands over [System Extract](#page-306-0)s, which represent the subsystems of the whole system. These subsystems contain subsystem VFBs, which are parts of the overall VFB. c*[\(RS\\_METH\\_00006,](#page-36-0) [RS\\_METH\\_00002,](#page-33-0)*

**[TR\_METH\_01048] The overall system** d The overall system defines the major public ECUs and topologies, and the subsystem design contributes by adding private ECUs and networks to the system. Please note that portions defined within a subsystem are not directly visible to any other subsystem or to the overall system. c

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-43-3"></span>*[\(RS\\_METH\\_00006,](#page-36-0) [RS\\_METH\\_00005,](#page-35-0) [RS\\_METH\\_00002\)](#page-33-0)*

*[\(RS\\_METH\\_00006,](#page-36-0) [RS\\_METH\\_00005\)](#page-35-0)*

<span id="page-43-1"></span>*[RS\\_METH\\_00005\)](#page-35-0)*

AUTOSAR CP Release 4.3.1

**[TR\_METH\_01049] Interaction between organizations** d Additionally, the software component structure of the [System Extract](#page-306-0)s delivered by the primary organization can be transformed into a different structure for each ECU by the receiving organization ([ECU System Description](#page-307-1)). In this case the [System Extract](#page-306-0) of the primary organization can be considered as a requirement and the subsystem of the receiving organization represented by one or more [ECU System Description](#page-307-1)s can be seen as a solution, which has to fulfill the delivered requirements. See Figure [2.4](#page-44-2) for the scope of the [System Extract](#page-306-0) and the [ECU System Description](#page-307-1) and sections

<span id="page-44-2"></span>**Figure 2.4: Scope of System Extract and ECU System Description**

<span id="page-44-1"></span>**[TR\_METH\_01109] Producing ECU-specific deliverables** d After the system design is complete, the portions that are related to a specific ECU are extracted producing a deliverable for each ECU, the so-called [ECU Extract](#page-346-1). Compared to the previous descriptions of the system or the ECU, the [ECU Extract](#page-346-1) is fully decomposed and contains atomic software components only. It is the basis for ECU configuration. The activities for creating this deliverable are elaborated further in section [2.5.6.](#page-87-1) c

**[TR\_METH\_01110] Development of Software Components** d In parallel to the system design, the software components ([Delivered Atomic Software Compo](#page-376-0)[nents](#page-376-0)) are implemented according to the definitions required by the abstract VFB, the VFB or the subsystem VFB. Based on the external interfaces defined by the VFB, the internal behavior can be defined and finally the software component can be implemented, see Figure [2.5.](#page-45-2) The software components are delivered to be integrated in the ECUs, where they are deployed. Please note that the implementation of a software component is to a great extent independent from the configuration of the ECU. This is a key feature of the AUTOSAR methodology. See chapter [2.4](#page-59-0) for more details. c

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

[2.5.3](#page-82-0) to [2.5.5](#page-85-0) for details. c*[\(RS\\_METH\\_00006,](#page-36-0) [RS\\_METH\\_00077\)](#page-39-4)*

<span id="page-44-0"></span>*[\(RS\\_METH\\_00006,](#page-36-0) [RS\\_METH\\_00005\)](#page-35-0)*

45 of 520

*[\(RS\\_METH\\_00006,](#page-36-0) [RS\\_METH\\_00002,](#page-33-0) [RS\\_METH\\_00018\)](#page-36-1)*

AUTOSAR CP Release 4.3.1

<span id="page-45-2"></span>**Figure 2.5: Development of a SW-C**

<span id="page-45-1"></span>**[TR\_METH\_01111] Development of Basic Software modules** d Since the Basic Software modules are independent of the VFB, they can be developed at any time before ECU integration. See Figure [2.6](#page-45-3) and chapter [2.6](#page-93-0) for more details. c

<span id="page-45-3"></span>**Figure 2.6: Development of BSW**

<span id="page-45-0"></span>**[TR\_METH\_01112] Integration of AUTOSAR ECUs** d The integration for an AUTOSAR ECU commences when the [BSW Module Delivered Bundle](#page-412-1)s, [ECU](#page-346-1) [Extract](#page-346-1), and the implementation of all [Delivered Atomic Software Compo](#page-376-0)[nents](#page-376-0) are available. At this stage, the ECU is configured. The execution order is defined by scheduling tasks, and assigning Software Component Runnables to these tasks. Finally, the Basic Software Modules are configured. After the RTE is generated, the complete code is compiled and linked into an executable, see Figure [2.7.](#page-46-2) This step is elaborated in detail in chapter [2.7.](#page-100-0) c*[\(RS\\_METH\\_00006,](#page-36-0)*

*[RS\\_METH\\_00002,](#page-33-0) [RS\\_METH\\_00003,](#page-34-0) [RS\\_METH\\_00004,](#page-34-1) [RS\\_METH\\_00005\)](#page-35-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

*[\(RS\\_METH\\_00006,](#page-36-0) [RS\\_METH\\_00003\)](#page-34-0)*

AUTOSAR CP Release 4.3.1

<span id="page-46-2"></span>**Figure 2.7: Integrate Software for one ECU**

Methodology Overview

«nesting» «nesting»

**Figure 2.8: Methodology Overview: Overall Structure**

— AUTOSAR CONFIDENTIAL —

Develop Sub-System

«nesting»

«nesting»

«nesting»

Develop Application Software

> Develop Basic Software

Document ID 068: AUTOSAR\_TR\_Methodology

Integrate Software for ECU

<span id="page-46-0"></span>**2.1.3 Workflow**

47 of 520

Develop a VFB System Description

Develop System

«nesting»

«nesting»

<span id="page-46-1"></span>Develop an Abstract System Description

AUTOSAR CP Release 4.3.1

*Process Pattern* **Methodology Overview**

Aggregates [Develop Applica-](#page-67-3)

Aggregates [Develop Basic](#page-94-4)

Aggregates [Develop Sub-Sys-](#page-76-0)

Aggregates [Develop an Ab-](#page-51-1)

Aggregates [Integrate Software](#page-105-3)

48 of 520

Aggregates [Develop System](#page-75-0) 1 Aggregates [Develop a VFB](#page-56-0)

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High

*Description* This Process Patterns contains the typical activities to develop an

1

1

1

1

1

1

**Table 2.1: Methodology Overview**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Level::Methodology Overview

*Brief Description* High level view of the AUTOSAR Methodology

AUTOSAR system.

[System Descrip-](#page-56-0)

[stract System](#page-51-1)

[Description](#page-51-1)

[for ECU](#page-105-3)

[tion Software](#page-67-3)

[Software](#page-94-4)

[tem](#page-76-0)

[tion](#page-56-0)

*Relation Type Related Element Mul. Note*

AUTOSAR CP Release 4.3.1

-

«input»

1

 «output» 1

VFB AUTOSAR Standard Package

1..\* «input»

Overall VFB System

-

1

System Constraint Description

Develop System

0..1 «input»

0..1 «input»

«input» 0..1

«output»

Transformer Design Bundle

0..\*

«input»

BSW Standard Package

Develop Basic Software

 «output» 1..\*

0..\* «input»

BSW Module Delivered Bundle

49 of 520

1..\*

-

Develop an Abstract System Description

> Integrate Software for ECU

«input»

ECU Extract

Develop Sub-System

Abstract System Description

«input»

1..\*

«input»

0..\* «input»

1..\*

System Extract

 «output» 1..\*

«output»

1..\*

1 «input» «output»

0..\* «input»

«output»

0..\*

1 «input»

<span id="page-48-0"></span>ECU Software Delivered

**Figure 2.9: Methodology Overview: Workflow**

— AUTOSAR CONFIDENTIAL —

 «output» 1

 --

Develop Application Software

 

Delivered Atomic Software Components

Document ID 068: AUTOSAR\_TR\_Methodology

1..\*

 «output» 1..\* Develop a VFB System Description

AUTOSAR CP Release 4.3.1

<span id="page-49-0"></span>**2.2 Develop an Abstract System Description**

software architecture. c*[\(RS\\_METH\\_00002,](#page-33-0) [RS\\_METH\\_00078\)](#page-39-3)*

Figure [2.10\)](#page-51-2) that are in detail described in Chapter [2.3](#page-52-0) and [2.5.2:](#page-77-0)

• [Integrate Non AUTOSAR System at VFB level](#page-59-3)

• [Data Model Development](#page-57-0)

• [VFB Timing Development](#page-58-1)

• [Define VFB Top Level](#page-240-0)

• [Design System](#page-81-0)

<span id="page-49-4"></span>well.

50 of 520

• [Component Model Development](#page-58-0)

• [Define VFB Component Constraints](#page-244-1)

as well in this abstract VFB view. c*[\(RS\\_METH\\_00002\)](#page-33-0)*

This Activity provides a rough outline of the creation of the [Abstract System](#page-308-0)

<span id="page-49-3"></span>**[TR\_METH\_01050] [Abstract System Description](#page-308-0) activity** d Due to the fact that the overall view on vehicle functions can differ from the actual technical definition of the software architectures of individual ECUs, the optional activity [Develop an Ab](#page-51-1)[stract System Description](#page-51-1) allows to define a view on the overall system from an abstract or functional perspective. This view describes a dedicated abstract VFB. During the further activities this abstract view is refactored into a technical view of the

For the purpose of this use case, this activity is split into sub-activities and tasks (see

In the [Data Model Development](#page-57-0) activity, the set of VFB Interfaces, VFB Modes, and VFB Types that are used throughout the abstract VFB are defined. Please note, that these objects can be used in later steps by the VFB and the subsystem VFB as

**[TR\_METH\_01051] Creation of an overall abstract system** d In the [Component](#page-58-0) [Model Development](#page-58-0) activity, a component model is created which represents the overall system from a functional point of view, e.g. from a customer related perspective of vehicle functions, independent of a concrete vehicle platform design. During this process compositions might be modeled, which are not further refined into Atomic Software Components. However it is also possible to define atomic software components

<span id="page-49-5"></span>**[TR\_METH\_01052] Definition of a constraints in the context of an abstract system** d In the context of the abstract VFB, the task [Define VFB Component Con](#page-244-1)[straints](#page-244-1) defines constraints w.r.t. software components of the abstract VFB. These

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-49-1"></span>**2.2.1 Purpose**

[Description](#page-308-0).

<span id="page-49-2"></span>**2.2.2 Description**

AUTOSAR CP Release 4.3.1

constraints have to be considered when the abstract VFB is transformed into the con-

**[TR\_METH\_01128] Integration of Non AUTOSAR Systems in the context of an abstract system** d In parallel with the development of the [Abstract System De](#page-308-0)[scription](#page-308-0) within an AUTOSAR process there may be functions that are developed based on another approach. The functionality of in-vehicle infotainment systems for instance is usually not covered in an AUTOSAR development process. Rather, development methods and platforms such as GENIVI (http://www.genivi.org/) for instance are employed that address the specific needs and conditions of infotainment system development. The integration of these functions into the overall system should be addressed as early as possible. For that purpose first a description of the non-AUTOSAR functionality ([Description of a Non-AUTOSAR System](#page-285-1)) is needed, which must be provided by the non-AUTOSAR approach. Within the development of the [Abstract](#page-308-0) [System Description](#page-308-0) the functional interaction of the non-AUTOSAR functions and the AUTOSAR functions has to be specified that is based on the given descriptions of both parts. Since the non-AUTOSAR part is typically specified in a non-AUTOSAR format it must be translated to the corresponding AUTOSAR format (task [Trans](#page-260-1)[late Non-Autosar Description to Autosar Description](#page-260-1)). Moreover, the information on the functional interaction must be incorporated in order to obtain one common view of the integrated system. The "Integration of Franca IDL Software Component Descriptions" document ([\[4\]](#page-15-3)) defines a format for a VFB [Integration Con](#page-286-2)[nector](#page-286-2) and a translation of Franca Interface Definitions - that are used in GENIVI - to AUTOSAR. It can be used for the development of an abstract description of an

integrated AUTOSAR and GENIVI system. c*[\(RS\\_METH\\_00016\)](#page-36-5)*

*[RS\\_METH\\_00005\)](#page-35-0)*

51 of 520

<span id="page-50-0"></span>**[TR\_METH\_01053] Definition of a [System Description](#page-304-0) in the context of an abstract system** d Additionally to the definition of the abstract VFB, parts of the [System](#page-304-0) [Description](#page-304-0) can already be defined in the [Design System](#page-81-0) activity, e.g. the topology and ECUs where SWCs of the abstract VFB are mapped to. This SW-C mapping from the abstract VFB to ECUs can be used as a methodological step to the definition of the concrete VFB. Please note that not all tasks of the [Design System](#page-81-0) activity have to be performed in the context of an abstract system. c*[\(RS\\_METH\\_00002,](#page-33-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-50-1"></span>crete, technical VFB. c*[\(RS\\_METH\\_00002\)](#page-33-0)*

AUTOSAR CP Release 4.3.1

<span id="page-51-0"></span>**2.2.3 Workflow**

Develop an Abstract System Description

«output»

1..\*

Abstract System Description

Consumes [System Constraint](#page-305-0)

Consumes [VFB AUTOSAR](#page-268-1)

Produces [Abstract System](#page-308-0)

Aggregates [Component Model](#page-58-0)

Aggregates [Data Model Devel-](#page-57-0)

Aggregates [Define VFB Com-](#page-244-1)

Aggregates [Define VFB Top](#page-240-0)

52 of 520

VFB AUTOSAR Standard Package

1..\*

«input»

«input»

Data Model Development

System Constraint Description

0..1

Component Model Development

«nesting» «predecessor»

«nesting»

Define VFB Top Level

**Figure 2.10: Develop an Abstract System Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::System::

*Description* This activity defines an abstract view on the overall system from an

«nesting»

<span id="page-51-2"></span>Constraints Design

Define VFB Component

*Activity* **Develop an Abstract System Description**

Develop System

*Relation Type Related Element Mul. Note*

[Description](#page-305-0)

[Description](#page-308-0)

[Development](#page-58-0)

[opment](#page-57-0)

[Level](#page-240-0)

[Standard Package](#page-268-1)

[ponent Constraints](#page-244-1)

*Brief Description* Develop an abstract or functional view on the system.

«nesting»

«nesting»

«nesting»

VFB Timing Development

«predecessor»

<span id="page-51-1"></span>Integrate Non AUTOSAR System at VFB level

0..1 In the context of the "Develop an

Abstract System Description" activity, the constraints for the abstract or functional view on the system can be provided by the "System Constraint Description".

Document ID 068: AUTOSAR\_TR\_Methodology

System

abstract or functional point of view. This activity is optional.

1..\*

1..\*

1

1

1

1

— AUTOSAR CONFIDENTIAL —

«nesting»

AUTOSAR CP Release 4.3.1

Abstract System Description" activity, not

all tasks have to be performed.

*Relation Type Related Element Mul. Note*

[FB level](#page-59-3)

[opment](#page-58-1)

<span id="page-52-0"></span>**2.3 Develop a VFB System Description**

Aggregates [Integrate Non AUT](#page-59-3)

Aggregates [VFB Timing Devel-](#page-58-1)

c*[\(RS\\_METH\\_00033,](#page-37-12) [RS\\_METH\\_00002\)](#page-33-0)*

• [Data Model Development](#page-57-0)

• [VFB Timing Development](#page-58-1)

meta-model parts relevant for the VFB see [\[6\]](#page-15-5).

• [Component Model Development](#page-58-0)

• [Define VFB Safety Information](#page-59-4)

• [Integrate Non AUTOSAR System at VFB level](#page-59-3)

by AUTOSAR (so-called "blueprints"), see [3.2.2.7](#page-270-0) c*[\(RS\\_METH\\_00002\)](#page-33-0)*

<span id="page-52-1"></span>**2.3.1 Purpose**

Bus view of a System. [\[3\]](#page-15-2)

<span id="page-52-2"></span>**2.3.2 Description**

53 of 520

Aggregates [Design System](#page-81-0) 1 In the context of the "Develop an

1

1

**Table 2.2: Develop an Abstract System Description**

This Activity provides a rough outline of the creation of a Virtual Functional

<span id="page-52-3"></span>**[TR\_METH\_01054] Virtual Functional Bus** d The Virtual Functional Bus (VFB) view of a System shows how the Systems software functions interact independently of any network topology or deployment of features across multiple ECUs.

For more information on the VFB concept see [\[5\]](#page-15-4). For detailed information on the

For the purpose of this use case, this Activity is split into the following sub-activities:

<span id="page-52-4"></span>**[TR\_METH\_01055] [Data Model Development](#page-57-0) activity** d In the [Data Model De](#page-57-0)[velopment](#page-57-0), the set of [VFB Interfaces](#page-277-2), [VFB Modes](#page-282-1), and [VFB Types](#page-279-1) that are used throughout the VFB are defined. Some of these have already been pre-defined

<span id="page-52-5"></span>**[TR\_METH\_01056] Definition of the VFB** d In the [Component Model Develop](#page-58-0)[ment](#page-58-0) activity, the VFB is defined. This can either be done by the use of the abstract VFB as a basis, or is done directly by defining the software components. In case of

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

[OSAR System at V](#page-59-3)

AUTOSAR CP Release 4.3.1

using the abstract VFB as a basis, a mapping between the abstract and the concrete VFB can be established by performing the tasks [Define System View Mapping](#page-300-1)

• **[TR\_METH\_01057] Top-Down approach** d Following a Top-Down approach, the highest level [VFB Composition Component](#page-267-0)s are created, and these are iteratively broken down to smaller components. At the leaves of the hierarchy the [VFB](#page-271-1) [Atomic Software Component](#page-271-1) are defined. Note that the activity can be even finished with empty [VFB Composition Component](#page-267-0)s, allowing the detailing of

<span id="page-53-1"></span>• **[TR\_METH\_01058] Bottom-Up approach** d If a Bottom-Up approach is used, then the [VFB Atomic Software Component](#page-271-1)s are first defined, and aggre-

<span id="page-53-2"></span>**[TR\_METH\_01059] Kinds of [VFB Atomic Software Component](#page-271-1)s** d Several special kinds of [VFB Atomic Software Component](#page-271-1)s can be modeled in this activity:

• [VFB Atomic Application Software Component](#page-273-2)s are the core elements.

• [VFB Parameter Component](#page-275-1) are used to provide characteristic values, such

• [VFB Sensor Actuator Component](#page-276-1)s provide the connection between physical sensors/actuators and the [VFB Atomic Application Software Com-](#page-273-2)

• [ECU Abstraction Software Component](#page-274-2)s can be modeled at this level as well in oder to model the ECU input and output interfaces which are used by

• [Complex Driver Component](#page-273-3)s also have to be modeled here, though their implementation is ECU specific, because their ports need to be connected at the

• [VFB NvBlock Software Component](#page-276-2) can be modeled at this level if applica-

• Empty [VFB Composition Component](#page-267-0)s can be provided in case the detailed structure of the desired solution is not in the scope of this activity and will be left

<span id="page-53-3"></span>**[TR\_METH\_01129] [Integrate Non AUTOSAR System at VFB level](#page-59-3) activity** d In addition to the components that are specified with an AUTOSAR SwComponent Description there may be application components that are specified in other formats because they are developed within another application domain. In-vehicle infotainment components for instance are usually not developed with AUTOSAR means.

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

gated into [VFB Composition Component](#page-267-0)s. c*[\(RS\\_METH\\_00002\)](#page-33-0)*

(see Section [3.3.1.14](#page-300-0) for more details). c*[\(RS\\_METH\\_00002\)](#page-33-0)*

the further structure at a later stage. c*[\(RS\\_METH\\_00002\)](#page-33-0)*

They are used to implement the feature algorithms.

as calibration parameters, to software components.

tion software accesses non-volatile data via ports.

open to a later stage in the development.

[ponent](#page-273-2)s.

VFB level.

c*[\(RS\\_METH\\_00002\)](#page-33-0)*

54 of 520

sensors and actuators.

<span id="page-53-0"></span>Two general approaches can be separated:

AUTOSAR CP Release 4.3.1

Rather, development methods and platforms such as GENIVI (http://www.genivi.org/) are employed that address the specific needs and conditions of infotainment system development. The integration of these components into the overall system should be addressed as early as possible. For that purpose the [Description](#page-285-1) [of a Non-AUTOSAR System](#page-285-1) must be incorporated into the VFB system description ([VFB System](#page-262-0)). Since the non-AUTOSAR components are typically specified in a non-AUTOSAR format their descriptions must be translated to the corresponding AUTOSAR format (Task [Translate Non-Autosar Description to Autosar](#page-260-1) [Description](#page-260-1)). Moreover, the information on the interconnection of the components must be incorporated in order to obtain one common view of the integrated system. The document "Integration of Franca IDL Software Component Descriptions" ([\[4\]](#page-15-3)) defines a format for a VFB [Integration Connector](#page-286-2) and a translation of Franca Interface Definitions - that are used in GENIVI - to AUTOSAR. It can be used for the development of a VFB description of an integrated AUTOSAR-and-GENIVI system. c

<span id="page-54-0"></span>**[TR\_METH\_01149] Definition of VFB relevant safety information** d In the optional activity [Define VFB Safety Information](#page-59-4) the VFB relevant safety information is defined. Safety requirements and safety measures created at this development stage may be detailed (refined, decomposed, allocated, mapped, etc.) later on in the process

After these activities are completed, the Virtual Functional Bus view of the System is defined. At this point, some [VFB Software Component Mapping Con](#page-284-1)[straints](#page-284-1) may already be known by design, or based on an analysis such as [De](#page-256-1)[fine VFB Timing](#page-256-1). These can be described to provide guidance to the downstream

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

*[\(RS\\_METH\\_00016\)](#page-36-5)*

activities.

55 of 520

(See chapter [2.14\)](#page-158-0). c*[\(RS\\_METH\\_00081\)](#page-39-5)*

AUTOSAR CP Release 4.3.1

Define VFB Interfaces

Define VFB Types

Define VFB Constants

Define VFB Application Software Component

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

Define VFB Composition Component

Define VFB Sensor or Actuator Component

> Define VFB Parameter Component

Define Wrapper Components to Integ Legacy Software

Define Complex Drive Component

Define ECU Abstraction Component

Define VFB Variants

Define VFB NvBlock Software Component

Document ID 068: AUTOSAR\_TR\_Methodology

Component Model Development

Data Model Development

Define VFB Component Constraints

**Figure 2.11: Develop a VFB System Description**

— AUTOSAR CONFIDENTIAL —

Define VFB Timing

«nesting»

«predecessor»

«nesting»

«predecessor»

Define VFB Top Level

«nesting»

Define System View Mapping

Standard Package Define VFB Modes

VFB Timing Development

«nesting»

Integrate Non AUTOSAR System at VFB level

Define VFB Safety Information

Overall VFB System

1 «output»

«nesting»

VFB AUTOSAR

1..\*

<span id="page-55-0"></span>**2.3.3 Workflow**

Abstract System Description

> 0..\* «input»

> > Develop a VFB System Description

«input»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

AUTOSAR CP Release 4.3.1

Integrate Non AUTOSAR System at VFB level

«predecessor»

**Figure 2.12: Integrate Non AUTOSAR System at VFB level**

VFB System Define VFB Safety VFB Safety Extensions Information

**Figure 2.13: Define VFB Safety Information**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::VFB::

Activity is split into three sub-activities: • Data Model Development

• Timing Model Development

• Component Model Development

• Define VFB Safety Information.

— AUTOSAR CONFIDENTIAL —

• Integrate Non AUTOSAR System at VFB level

*Brief Description* This pattern describes the methodology to develop the Virtual Functional Bus view of the System. *Description* The Virtual Functional Bus (VFB) view of a System shows how the

<span id="page-56-0"></span>«input» «output»

Define Safety Information

«nesting» «nesting»

Translate Non-Autosar Description to Autosar Description

Systems software and hardware functions interact independent of any network topology or deployment of features across muliple ECUs. This

Document ID 068: AUTOSAR\_TR\_Methodology

Define VFB Integration Connector

*Activity* **Develop a VFB System Description**

*Relation Type Related Element Mul. Note*

57 of 520

Develop VFB

AUTOSAR CP Release 4.3.1

0..\* The abstract System Description is an

VFB System Description". The

two views can be established.

optional input for the activity "Develop a

VFB-related part of the Abstract System Description can be than refined to the concrete "Overall VFB System". Additionally, a mapping between those

*Relation Type Related Element Mul. Note*

[Description](#page-308-0)

[Standard Package](#page-268-1)

[Development](#page-58-0)

[View Mapping](#page-300-1)

[Information](#page-59-4)

[Level](#page-240-0)

[FB level](#page-59-3)

[opment](#page-58-1)

Develop VFB

*Relation Type Related Element Mul. Note*

[stants](#page-255-1)

[faces](#page-252-1)

[ponent Constraints](#page-244-1)

[OSAR System at V](#page-59-3)

[opment](#page-57-0)

1..\*

1

1

1

1

1

1

1

1

<span id="page-57-0"></span>1

1

1

**Table 2.4: Data Model Development**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

**Table 2.3: Develop a VFB System Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::VFB::

Consumes [Abstract System](#page-308-0)

Consumes [VFB AUTOSAR](#page-268-1)

Produces [Overall VFB Sys-](#page-264-1)

Aggregates [Component Model](#page-58-0)

Aggregates [Data Model Devel-](#page-57-0)

Aggregates [Define System](#page-300-1)

Aggregates [Define VFB Com-](#page-244-1)

Aggregates [Define VFB Safety](#page-59-4)

Aggregates [Define VFB Top](#page-240-0)

Aggregates [Integrate Non AUT](#page-59-3)

Aggregates [VFB Timing Devel-](#page-58-1)

Aggregates [Define VFB Con-](#page-255-1)

Aggregates [Define VFB Inter-](#page-252-1)

Aggregates [Define VFB Modes](#page-254-1) 1 Aggregates [Define VFB Types](#page-253-1) 1

*Brief Description Description*

58 of 520

*Activity* **Data Model Development**

[tem](#page-264-1)

<span id="page-58-0"></span>AUTOSAR CP Release 4.3.1

*Activity* **Component Model Development**

*Relation Type Related Element Mul. Note*

[ponent](#page-248-1)

[nent](#page-241-1)

[nent](#page-247-1)

[ants](#page-257-1)

*Activity* **VFB Timing Development**

Aggregates [Define VFB Timing](#page-256-1) 1 Predecessor [Component Model](#page-58-0)

Predecessor [Data Model Devel-](#page-57-0)

*Brief Description Description*

59 of 520

[Software](#page-251-1)

Develop VFB

[Development](#page-58-0)

*Relation Type Related Element Mul. Note*

[opment](#page-57-0)

[Component](#page-245-1)

[Component](#page-250-1)

[Component](#page-246-1)

Aggregates [Define Complex](#page-249-1)

Aggregates [Define ECU](#page-248-1)

Aggregates [Define VFB Ap-](#page-245-1)

Aggregates [Define VFB Com-](#page-241-1)

Aggregates [Define VFB Nv](#page-250-1)

Aggregates [Define VFB Pa-](#page-247-1)

Aggregates [Define VFB Sen-](#page-246-1)

Aggregates [Define VFB Vari-](#page-257-1)

Aggregates [Define Wrapper](#page-251-1)

*Brief Description Description*

Develop VFB

[Driver Component](#page-249-1)

[Abstraction Com-](#page-248-1)

[plication Software](#page-245-1)

[position Compo-](#page-241-1)

[Block Software](#page-250-1)

[rameter Compo-](#page-247-1)

[sor or Actuator](#page-246-1)

[Components to](#page-251-1) [Integrate Legacy](#page-251-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::VFB::

1

1

1

1

1

1

1

1

<span id="page-58-1"></span>1

**Table 2.5: Component Model Development**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::VFB::

1

1

**Table 2.6: VFB Timing Development**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-59-3"></span>AUTOSAR CP Release 4.3.1

*Activity* **Integrate Non AUTOSAR System at VFB level**

methodology activities.

[gration Connector](#page-259-0)

[Autosar Descrip](#page-260-1)[tion to Autosar](#page-260-1)

[Description](#page-260-1)

Develop VFB

*Brief Description* Defines all required safety information at VFB level.

*Activity* **Define VFB Safety Information**

*Extends* [Define Safety Information](#page-161-0)

Consumes [VFB System](#page-262-0) 1 Produces [VFB Safety Exten-](#page-234-0)

<span id="page-59-0"></span>**2.4 Develop Software Components**

<span id="page-59-2"></span>**2.4.1.1 Purpose**

Component.

60 of 520

<span id="page-59-1"></span>**2.4.1 Develop an Atomic Software Component**

*Relation Type Related Element Mul. Note*

[sions](#page-234-0)

Develop VFB

*Relation Type Related Element Mul. Note*

Aggregates [Define VFB Inte-](#page-259-0)

Aggregates [Translate Non-](#page-260-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::VFB::

*Description* Based on the description of the non-AUTOSAR system its connection

1

<span id="page-59-4"></span>1

**Table 2.7: Integrate Non AUTOSAR System at VFB level**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::VFB::

*Description* In this activity, the safety information at VFB level is defined. The safety

**Table 2.8: Define VFB Safety Information**

This Activity provides a rough outline of the creation of an Atomic Software

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

1

connection with the AUTOSAR system into the AUTOSAR

with the AUTOSAR system is defined and specified using the VFB Integration Connector format. This is translated into an AUTOSAR description that becomes part of the VFB system description.

information can be refined or completed in further development phases.

*Brief Description* Incorporate the description of the non-AUTOSAR system and its

AUTOSAR CP Release 4.3.1

<span id="page-60-2"></span>**[TR\_METH\_01060] [Develop an Atomic Software Component](#page-62-0) activity** d This is the generic Activity valid for several kinds of Atomic Software Components. The first step is to create design, including the runnables, events, interrunnable variables, etc. Once this is complete, the contract header files can be created and the software

Optionally, the safety relevant information for the software component and all contained elements can be defined (See chapter [2.14\)](#page-158-0). If the software component is developed as a SEooC (Safety Element out of Context) and the safety requirements are not fully known at development time, the ASIL attribute can be set to indicate the integrity level the component was developed for, i.e. in the development process all development process related requirements of ISO 26262 for the specified ASIL have been applied.

Note that the method of implementation, quality, testing, etc. are beyond the scope of

After the component is implemented and successfully compiled, its resources are measured and stored as part of the software component description for further usage by

The pattern also includes the optional tasks of creating a timing model, binding prebuild-variants and evaluating variants, all in the scope of the atomic software component. Note that the sequence of these optional tasks within the Activity is only one

Figure [2.14](#page-61-0) shows the work breakdown assumed for this use case. The next two figures [2.16](#page-64-0) and [2.17](#page-65-0) show all the tasks and work products of the method library involved

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-60-0"></span>**2.4.1.2 Description**

this activity.

downstream processes.

possible example.

<span id="page-60-1"></span>**2.4.1.3 Workflow**

in this use case.

61 of 520

component can be implemented.

c*[\(RS\\_METH\\_00002,](#page-33-0) [RS\\_METH\\_00038\)](#page-37-13)*

AUTOSAR CP Release 4.3.1

Evaluate Variant

Measure Component Resources

Compile Atomic Software Component

Software Component Safety

Document ID 068: AUTOSAR\_TR\_Methodology

«nesting»

«nesting»

Define Software Component Safety Information

Develop an Atomic Software

Component

Implement Atomic Software Component

«nesting»

Generate Atomic Software Component Contract Header Files

Overall VFB System

VFB Safety Extensions

Software Component Internal Behavior

62 of 520

Define Atomic Software Component Internal Behavior

Define Consistency Needs

«nesting»

«nesting»

«nesting»

Define SymbolProps for Types

Define Software Component

Define Software Extensions

«output»

Generate Component Prebuild Data Set

«nesting»

«nesting»

Timing

**Figure 2.14: Develop an Atomic Software Component**

<span id="page-61-0"></span>Define Safety Information

Component Safety Information

**Figure 2.15: Define Software Component Safety Information**

— AUTOSAR CONFIDENTIAL —

«input»

«input»

«input»

«nesting» «nesting»

«nesting»

<span id="page-62-0"></span>AUTOSAR CP Release 4.3.1

*Activity* **Develop an Atomic Software Component**

can be implemented.

*Relation Type Related Element Mul. Note*

[nent](#page-367-1)

[Behavior](#page-355-1)

[tency Needs](#page-372-1)

[Information](#page-63-0)

[Software Compo-](#page-367-1)

[Software Com](#page-355-1)[ponent Internal](#page-355-1)

[Component Safety](#page-63-0)

[Component Timing](#page-357-1)

[Software Com](#page-360-1)[ponent Contract](#page-360-1) [Header Files](#page-360-1)

[nent Prebuild Data](#page-364-1)

[Props for Types](#page-358-0)

Aggregates [Compile Atomic](#page-367-1)

Aggregates [Define Atomic](#page-355-1)

Aggregates [Define Consis-](#page-372-1)

Aggregates [Define Software](#page-63-0)

Aggregates [Define Software](#page-357-1)

Aggregates [Define Symbol](#page-358-0)

Aggregates [Generate Compo-](#page-364-1)

63 of 520

Aggregates [Evaluate Variant](#page-188-1) 1 Aggregates [Generate Atomic](#page-360-1)

[Set](#page-364-1)

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Software

*Description* This is the generic pattern valid for several kinds of Atomic Software

beyond the scope of this capability pattern.

for further usage by downstream processes.

capability pattern is only one possible example.

1

1

1

1

1

1

— AUTOSAR CONFIDENTIAL —

*Extended by* [Develop Application Software,](#page-67-3) [Develop a Complex Driver Component,](#page-70-0)

[Software Component for a Specific Target](#page-72-0)

Components. The first step is to create design, including the

Note that the method of implementation, quality, testing, etc. are

After the component is implemented and successfully compiled, its resources are measured and stored as part of the software component

The pattern also includes the optional tasks of creating a timing model, defining safety relevant information, binding prebuild-variants and evaluating variants, all in the scope of the Atomic Software

Component. Note that the sequence of these optional tasks within the

[Develop a Sensor Actuator Component,](#page-68-1) [Develop an ECU Abstraction](#page-69-0) [Component,](#page-69-0) [Develop an NvBlock Software Component,](#page-71-0) [Optimize a](#page-72-0)

> 1 Used for defining the consistency relations between a group of RunnableEntitys and a group of

1 Used for solving name conflicts on the level of component or data types.

Document ID 068: AUTOSAR\_TR\_Methodology

DataPrototypes.

runnables, events, interrunnable variables, etc. Once this is complete, the contract header files can be created and the software component

Component::Develop Atomic SWC

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[nent](#page-366-0)

[Software Compo-](#page-366-0)

[nent Resources](#page-370-1)

*Activity* **Define Software Component Safety Information**

[nent Internal Be-](#page-378-1)

[nent Safety Exten-](#page-234-1)

1

<span id="page-63-0"></span>1

**Table 2.9: Develop an Atomic Software Component**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Software

1

1

1

1

**Table 2.10: Define Software Component Safety Information**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Component::Develop Atomic SWC *Brief Description* Defines all required safety information for a software component.

Aggregates [Implement Atomic](#page-366-0)

Aggregates [Measure Compo-](#page-370-1)

*Extends* [Define Safety Information](#page-161-0)

Consumes [Overall VFB Sys-](#page-264-1)

Consumes [Software Compo-](#page-378-1)

Consumes [VFB Safety Exten-](#page-234-0)

Produces [Software Compo-](#page-234-1)

*Relation Type Related Element Mul. Note*

[tem](#page-264-1)

[havior](#page-378-1)

[sions](#page-234-0)

[sions](#page-234-1)

*Description*

AUTOSAR CP Release 4.3.1

Software Component Internal

1 «input»

Behavior

1

1

«input»

«output»

«output»

0..1 «input»

«output» 1

Define Software Component Timing

Software Component Data Ty

Component RTE Prebuild Configuration Header

1

Application Header File

1

1

Software Component Timing

«output»

1

Header

«output»

Document ID 068: AUTOSAR\_TR\_Methodology

Define Atomic Software Component Internal Behavior

«input»

Predefined Variant

**(1)**

65 of 520

System Constant Value Set

1..\*

0..1

<span id="page-64-0"></span>0..1

0..\*

«input»

«input»

«input»

«input»

Postbuild Variant Set

VFB Data Type Mapping Set

0..1

0..1

0..1

0..\*

0..\*

«input»

0..\*

0..\*

1

1

0..\*

0..\*

«input»

«input»

«input»

«input»

«input»

«input»

«input»

VFB Atomic Software Component

1 «input»

«input»

VFB Types

 «output» +symbolProps 0..\*

«output»

Define SymbolProps for Types

+symbolProps 0..\*

VFB Modes

VFB Interfaces

Generate Atomic Software Component Contract Header Files

> Generate Component Prebuild Data Set

**Figure 2.16: Develop an Atomic Software Component - Detailed view with work products**

— AUTOSAR CONFIDENTIAL —

«input»

VFB AUTOSAR Standard Package

0..1

«input»

«input»

0..1

AUTOSAR CP Release 4.3.1

Atomic Software Component Source Code

Atomic Software Component Implementation

Atomic Software Component Object Code

1

1

1

1

«output» <sup>1</sup>

1

«input»

«inoutput»

«output»

Implement Atomic Software

«output»

«input»

Component

Component RTE Prebuild Configuration Header

Software Component Internal

Behavior

«input»

1

«input»

«input»

«input»

Compile Atomic Software Component

«input»

«input»

**Figure 2.17: Develop an Atomic Software Component - Detailed view with work products**

— AUTOSAR CONFIDENTIAL —

«input»

«input»

«input»

«input»

«input»

«input»

«input»

0..1

«input»

«input»

General Autosar Artifact

1..\*

0..1 «input»

«input» 0..\*

<span id="page-65-0"></span>Predefined Variant

System Constant Value Set

0..\*

0..\*

**(2)**

66 of 520

Postbuild Variant Set

Library Description

Application Header

1

1

0..\*

File

Software Component Data Types Header

Standard Header Files

1

1

1

0..1

Library Header Files

0..\*

0..1

0..\*

Software Component Timing

Measure Component Resources

Evaluated Variant Set

 «input» 0..1

Evaluate Variant

«output»

Document ID 068: AUTOSAR\_TR\_Methodology

1

AUTOSAR CP Release 4.3.1

<span id="page-66-0"></span>**2.4.2 Develop Application Software**

This Activity provides a rough outline of the creation of one or more Application

<span id="page-66-4"></span>**[TR\_METH\_01061] [Develop Application Software](#page-67-3) activity** d This Activity describes the work flow and the necessary activities in terms of the AUTOSAR methodology to develop one or more Application Software Components. The work flow shall allow a more or less independent development of the software components core functionality. These activities have to be performed for each Application

The detailed workflow can be derived from the generic activity [Develop an Atomic](#page-62-0)

«extends»

Diagnostic System Extract

**Figure 2.18: Develop Application Software**

— AUTOSAR CONFIDENTIAL —

0..\*

 «output» 0..\*

«input»

Develop Application Software

Component

Develop an Atomic Software

«output» 1..\*

Delivered Atomic Software Components

Document ID 068: AUTOSAR\_TR\_Methodology

Software Component. c*[\(RS\\_METH\\_00002,](#page-33-0) [RS\\_METH\\_00006\)](#page-36-0)*

<span id="page-66-1"></span>**2.4.2.1 Purpose**

Software Components.

<span id="page-66-2"></span>**2.4.2.2 Description**

<span id="page-66-3"></span>**2.4.2.3 Workflow**

67 of 520

[Software Component](#page-62-0).

Overall VFB System

<span id="page-67-3"></span>AUTOSAR CP Release 4.3.1

*Activity* **Develop Application Software**

*Extends* [Develop an Atomic Software Component](#page-62-0) *Relation Type Related Element Mul. Note*

[Software Compo-](#page-376-0)

<span id="page-67-0"></span>**2.4.3 Uses Cases for more Specialized Software Components**

ponents and of the ECU specific optimization of a software component.

**Table 2.11: Develop Application Software**

These Activities provides a rough outline of the creation of more specialized com-

These Activities describe the work flow and the necessary activities in terms of the AUTOSAR methodology to develop more specialized components, which could be

— AUTOSAR CONFIDENTIAL —

[Extract](#page-223-0)

[tem](#page-264-1)

[nents](#page-376-0)

[Extract](#page-223-0)

Consumes [Diagnostic System](#page-223-0)

Consumes [Overall VFB Sys-](#page-264-1)

Produces [Delivered Atomic](#page-376-0)

Produces [Diagnostic System](#page-223-0)

*Brief Description*

<span id="page-67-1"></span>**2.4.3.1 Purpose**

<span id="page-67-2"></span>**2.4.3.2 Description**

68 of 520

partially hardware or ECU dependent.

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Software Component::Develop Application SWC

terms of the AUTOSAR methodology for the development of

performed for every application software component.

The workflow shall allow a more or less independent development of the software component core functionality. These activities have to be

Data Types.

code files)

service needs.

0..\* The Diagnostic System Extract contains diagnostic information that serves as a requirement for the software developer.

1 The application software needs to refer to the relevant elements of the overall

Component Types, Port Interfaces and

AtomicSoftwareComponents including implementation (incl. source or object

Document ID 068: AUTOSAR\_TR\_Methodology

VFB system such as Software

0..\* Diagnostic information relevant to the SW-Cs is provided as a part of the Diagnostic System Extract and can contain relationships to the SW-C's

1..\* Complete description of a set of

*Description* This pattern describes the workflow and the necessary activities in

application software components.

AUTOSAR CP Release 4.3.1

These work flows are for the most part derived from the generic activity [Develop an](#page-62-0)

Note the development of a Service Component does not fall into this category of use

For the development of a [VFB Parameter Component](#page-275-1) refer to the calibration use

Develop a Sensor Actuator Component

[Atomic Software Component](#page-62-0). The diagrams show the required extensions.

cases, because it is for the most part generated during integration time.

Develop an Atomic Software

**Figure 2.19: Develop a Sensor or Actuator Component**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Software

**Table 2.12: Develop a Sensor Actuator Component**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Component::Develop Sensor-Actuator Component

component that represents a physical sensor or actuator.

«extends»

<span id="page-68-1"></span>Component

*Brief Description* Show how to develop a Sensor Actuator Component

*Description* Activities to develop a VFB Sensor Actuator Component, i.e.

*Activity* **Develop a Sensor Actuator Component**

*Extends* [Develop an Atomic Software Component](#page-62-0) *Relation Type Related Element Mul. Note*

<span id="page-68-0"></span>**2.4.3.3 Workflow**

case [2.9.](#page-135-0)

AUTOSAR CP Release 4.3.1

Define BSW Module Timing

Map Software Component

Map Software Component

Document ID 068: AUTOSAR\_TR\_Methodology

to BSW

<span id="page-69-0"></span>to BSW

**Figure 2.20: Develop an ECU Abstraction Component**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Software Component::Develop Ecuabs Component

*Description* Activities to develop an ECU Abstraction Software Component, i.e. a

component that implements an ECU Abstraction..

1

1

**Table 2.13: Develop an ECU Abstraction Component**

**Figure 2.21: Develop a Complex Driver Component**

— AUTOSAR CONFIDENTIAL —

Develop a Complex Driver Component

«extends» «nesting»

«nesting»

Develop an Atomic Software

Develop an ECU Abstraction

«extends» «nesting»

*Activity* **Develop an ECU Abstraction Component**

*Extends* [Develop an Atomic Software Component](#page-62-0) *Relation Type Related Element Mul. Note*

[ule Timing](#page-397-1)

Develop an Atomic Software

Component

70 of 520

[W](#page-369-0)

[Component to BS](#page-369-0)

*Brief Description* Show how to develop an ECU Abstraction Component.

Component

Component

Aggregates [Define BSW Mod-](#page-397-1)

Aggregates [Map Software](#page-369-0)

<span id="page-70-0"></span>AUTOSAR CP Release 4.3.1

*Activity* **Develop a Complex Driver Component**

*Extends* [Develop an Atomic Software Component](#page-62-0) *Relation Type Related Element Mul. Note*

[W](#page-369-0)

Aggregates [Map Software](#page-369-0)

71 of 520

*Brief Description* Show how to develop a Complex Driver Component *Description* Show how to develop a Complex Driver Component

[Component to BS](#page-369-0)

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Software Component::Develop CDD Component

1

**Table 2.14: Develop a Complex Driver Component**

Develop an NvBlock Software

Develop an Atomic Software

**Figure 2.22: Develop an NvBlock Software Component**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

«extends»

Component

Component

<span id="page-71-0"></span>AUTOSAR CP Release 4.3.1

*Activity* **Develop an NvBlock Software Component**

*Brief Description*

72 of 520

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Software

*Description* Activities to develop an NvBlock Software Component. An

following differences:

activity.

*Extends* [Develop an Atomic Software Component](#page-62-0) *Relation Type Related Element Mul. Note*

finally designed.

client-server ports) to the NvM.

ServiceComponentType for this use case.

**Table 2.15: Develop an NvBlock Software Component**

— AUTOSAR CONFIDENTIAL —

Component::Develop NvBlock Software Component

NvBlockSoftwareComponentType (designed as part of activity Component Model Development) allows the application software to access non-volatile data in a convenient way via ports. The NvBlock Software Component takes over the management and buffering of data

within blocks including data exchange with the underlying basic software (NvM). Optionally, it implements special writing strategies (e.g. cyclic writing). The development activities are similar to the generic activity Develop an Atomic Software Component with the

> NvBlockSoftwareComponentType is done in response to requirements given by the application software as part of their

Component Internal Behavior which means that this level must be available when the NvBlockSoftwareComponentType is

• The creation of an Software Component Internal Behavior within NvBlockSoftwareComponentType is optional. This artifact is only needed if special writing strategies have to implemented by the RTE or if the application software needs a direct access (via

• The source code of an NvBlockSoftwareComponentType will be generated during integration as part of the artifact RTE Source Code. Therefore no source code and no Atomic Software Component Implementation needs to be created during this

Note that if non-volatile data are accessed by the application software via an NvBlockSoftwareComponentType, it is not required to define a

Document ID 068: AUTOSAR\_TR\_Methodology

own NvBlockNeeds. These are part of their Software

• The description of the NvBlockNeeds within a

AUTOSAR CP Release 4.3.1

Re-compile Component in ECU context

Generate Component Header File in Vendor

<span id="page-72-0"></span>Mode

+Compile Atomic SWC ECU Specific

Optimize a Software Component for a Specific Target

«nesting»

«nesting»

Generate Base Ecu Configuration

consider some optimizations to meet performance or resource requirements. The Component API might be much more efficient, if it

configuration, e.g. via using macro definitions instead of function calls

That means now we have a different set of component headers, which

recompilation with the optimized header file can be done. It does not

Document ID 068: AUTOSAR\_TR\_Methodology

will be generated particularly adapted to the concrete ECU

for some RTE interaction. In fact this should not change the

Note: This use case shows the typical steps needed until the

Component Implementation (i.e. the C-sources).

include the ECU-configuration-specific optimizations.

show all the other steps needed for the ECU build.

1

1

1

— AUTOSAR CONFIDENTIAL —

**Figure 2.23: Optimize Software Component**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::Software Component::Optimize Software Component

*Brief Description* Show how to optimize a software component for a specific target. *Description* In practice the integration of an application software component has to

*Activity* **Optimize a Software Component for a Specific Target**

*Extends* [Develop an Atomic Software Component](#page-62-0) *Relation Type Related Element Mul. Note*

[Component](#page-449-0)

[Ecu Configuration](#page-433-1)

[nent Header File in](#page-362-1) [Vendor Mode](#page-362-1)

Aggregates [Create Service](#page-449-0)

Aggregates [Generate Base](#page-433-1)

Aggregates [Generate Compo-](#page-362-1)

73 of 520

«nesting»

Develop an Atomic Software Component

> Create Service Component

«extends»

«nesting»

AUTOSAR CP Release 4.3.1

1 Compile Atomic SWC ECU Specific:

*Relation Type Related Element Mul. Note*

[context](#page-371-1)

<span id="page-73-0"></span>**2.5 Develop System and Subsystems**

produced during this activity can be used as a basis

ment as sub-systems (see [2.5.5\)](#page-85-0)

be integrated on an ECU (see [2.5.6\)](#page-87-1)

<span id="page-73-1"></span>**2.5.1 Overview**

<span id="page-73-2"></span>**2.5.1.1 Purpose**

<span id="page-73-3"></span>**2.5.1.2 Description**

74 of 520

already been pointed out in [2.1.2.](#page-41-3)

[ponent in ECU](#page-371-1)

**Table 2.16: Optimize a Software Component for a Specific Target**

The Activities to develop the artifacts on the system level include the optional development of the abstract system (see Chapter [2.2\)](#page-49-0), the development of an overall (technical) system and optionally the refinement into one or more subsystems. The reason for this split is, that the latter may be done by another organization, as has

<span id="page-73-4"></span>**[TR\_METH\_01065] [Develop System](#page-75-0) and [Develop Sub-System](#page-76-0) activities** d Figures [2.24](#page-74-1) and [2.25](#page-74-2) show the main inputs and outputs of these two major activities and how they are refined into sub-activities. Note that the activity [Generate ECU](#page-88-2) [Extract](#page-88-2) and [Define System Safety Information](#page-92-2) can be performed as part of [Develop System](#page-75-0) and [Develop Sub-System](#page-76-0) as well. Optionally a mapping between two different system views represented by different [System Description](#page-304-0)s can be added (see Section [3.3.1.14\)](#page-300-0) and a specification of the transformer technology

for the communication can be defined. c*[\(RS\\_METH\\_00005,](#page-35-0) [RS\\_METH\\_00002\)](#page-33-0)*

<span id="page-73-5"></span>**[TR\_METH\_01066] Creation of a [System Extract](#page-306-0) and an [ECU Extract](#page-346-1)** d Depending on the intended work split, the [System Configuration Description](#page-306-1)

1. to create one or more so-called [System Extract](#page-306-0)s as a basis for further refine-

2. or to generate [ECU Extract](#page-346-1)s which directly contain all relevant information to

In the first case, only an outer system is defined. Based on the outer system, one or more [System Extract](#page-306-0)s can be delivered. The [System Extract](#page-306-0) is not fully decomposed and still needs to be refined before it forms the basis for the ECU configuration. In order to distinguish between the delivered [System Ex](#page-306-0)[tract](#page-306-0)s and the refined sub-system, one or more [ECU System Description](#page-307-1)s are [c](#page-85-5)reated as a basis for further refinement (See activity [Create ECU System De-](#page-85-5)

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Aggregates [Re-compile Com-](#page-371-1)

AUTOSAR CP Release 4.3.1

System Extract

Transformer Design Bundle

Define System View Mapping

System Configuration Description

1..\*

0..\*

0..\*

1..\*

0..1

Generate System Extract

Generate ECU Extract

Document ID 068: AUTOSAR\_TR\_Methodology

1..\*

«nesting»

0..\*

«output»

«output»

«output»

«output»

Generate ECU Extract

1..\*

«nesting»

«output» 1..\*

«nesting»

[scription](#page-85-5)). Atomic Software Components, additional ECUs, Networks and the resulting communication will be added during the refinement step in the activity

[Design Sub-System](#page-87-3). c*[\(RS\\_METH\\_00005,](#page-35-0) [RS\\_METH\\_00002\)](#page-33-0)*

Design System

75 of 520

System Constraint Description

1

0..1

0..1

System

Abstract System Description

0..\*

Develop System

<span id="page-74-1"></span>Design Custom Transformer

> <span id="page-74-2"></span>Design Sub-System

1..\*

«nesting»

0..\* «nesting»

Define System Safety Information

Create ECU System Description

1

related and how they refer to artifacts describing the software.

«nesting»

1 «input»

«nesting»

«input»

«input»

0..1

«nesting»

«input»

Overall VFB ECU Extract

«nesting»

**Figure 2.24: Structure of Activity: Develop System**

Develop Sub-System

System Extract ECU Extract

**Figure 2.25: Structure of Activity: Develop Subsystem**

Figure [2.26](#page-75-1) shows how the major deliverables produced during these activities are

<span id="page-74-0"></span>**[TR\_METH\_01067] [Abstract System Description](#page-308-0) deliverable** d The [Ab](#page-308-0)[stract System Description](#page-308-0) extends the general [System Description](#page-304-0). The [System View Mapping](#page-320-1) maps the different views on the system together, e.g. dif[f](#page-306-1)erent overall VFB systems (e.g. [Abstract System Description](#page-308-0) with [System](#page-306-1)

— AUTOSAR CONFIDENTIAL —

Define System Safety Information

0..1 «nesting»

AUTOSAR CP Release 4.3.1

ECU Extract of VFB System

«SPEM\_Aggregation»

1

1 «SPEM\_Aggregation»

[Configuration Description](#page-306-1)), or the overall VFB system with the VFB System

System

«extends»

Software

<span id="page-75-1"></span>System Flat Map ECU Flat Map

**Figure 2.26: Overview on the different roles of deliverables based on System Description**

Note that all the deliverables based on the generic deliverable [System Description](#page-304-0) as well as the [ECU Extract](#page-346-1) consist of ARXML files that are using the meta-model element System as the root element, from where the other information can be traced

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::System::

*Description* Develop the description of an overall AUTOSAR System as a basis to deliver System and/or ECU extracts.

— AUTOSAR CONFIDENTIAL —

0..1

VFB System Extract

0..1 «SPEM\_Aggregation»

1 «SPEM\_Aggregation»

> System View Mapping

Description System Extract ECU Extract

«extends»

ECU System Description

0..\* The abstract System Description is an optional input for the activity "Develop System". Please note, that in this step the Abstract System Description is refined to a System Description.

Document ID 068: AUTOSAR\_TR\_Methodology

System Configuration

«SPEM\_Aggregation»

«SPEM\_Aggregation»

<span id="page-75-0"></span>Develop System

*Relation Type Related Element Mul. Note*

[Description](#page-308-0)

«SPEM\_Aggregation»

Extract description. c*[\(RS\\_METH\\_00005,](#page-35-0) [RS\\_METH\\_00002\)](#page-33-0)*

System Description

Overall VFB System

1

1 «SPEM\_Aggregation»

*Activity* **Develop System**

Consumes [Abstract System](#page-308-0)

0..1 «SPEM\_Aggregation»

Abstract System Description

«extends» «extends» «extends»

System Constraint Description

0..1 «SPEM\_Aggregation»

down.

76 of 520

*Brief Description*

0..1

0..1

«SPEM\_Aggregation»

AUTOSAR CP Release 4.3.1

0..1 Usually the System refers to elements of an overall VFB descriptions. But for the description of a legacy system, this input

might be empty.

0..1

1..\*

0..\*

0..1

0..1

0..\*

1..\*

<span id="page-76-0"></span>0..\*

**Table 2.17: Develop System**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::System::

1

0..1

1..\*

1..\*

**Table 2.18: Develop Sub-System**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

*Description* Develop the description of a sub-system based on a given System

*Relation Type Related Element Mul. Note*

[tem](#page-264-1)

[Description](#page-305-0)

[tion Description](#page-306-1)

[Safety Information](#page-92-2)

[View Mapping](#page-300-1)

[Transformer](#page-91-3)

[sign Bundle](#page-321-2)

Consumes [Overall VFB Sys-](#page-264-1)

Consumes [System Constraint](#page-305-0)

Produces [System Configura-](#page-306-1)

Produces [Transformer De-](#page-321-2)

Aggregates [Define System](#page-92-2)

Aggregates [Define System](#page-300-1)

Aggregates [Design Custom](#page-91-3)

Aggregates [Generate System](#page-83-6)

*Activity* **Develop Sub-System**

Consumes [System Extract](#page-306-0) 1 Produces [ECU Extract](#page-346-1) 1..\*

Aggregates [Create ECU Sys-](#page-85-5)

Aggregates [Define System](#page-92-2)

Aggregates [Design Sub-Sys-](#page-87-3)

Aggregates [Generate ECU Ex-](#page-88-2)

[tem](#page-87-3)

[tract](#page-88-2)

*Brief Description*

77 of 520

Aggregates [Design System](#page-81-0) 1 Aggregates [Generate ECU Ex-](#page-88-2)

[tract](#page-88-2)

[Extract](#page-83-6)

Extract. *Relation Type Related Element Mul. Note*

Develop System

[tem Description](#page-85-5)

[Safety Information](#page-92-2)

Produces [ECU Extract](#page-346-1) 1..\*

Produces [System Extract](#page-306-0) 0..\*

AUTOSAR CP Release 4.3.1

This Activity provides a rough outline of the design steps leading to an AUTOSAR [System Configuration Description](#page-306-1) and the system-specific part of the [Ab](#page-308-0)[stract System Description](#page-308-0), including its topology, deployment, communication

<span id="page-77-3"></span>**[TR\_METH\_01068] Inputs and Output of the [Design System](#page-81-0) activity** d The design of an AUTOSAR [System Configuration Description](#page-306-1) and the system-specific part of the [Abstract System Description](#page-308-0) uses input information from a [Sys](#page-305-0)[tem Constraint Description](#page-305-0) and is based on an [Overall VFB System](#page-264-1) for the software part. Optionally, the [Abstract System Description](#page-308-0) that represents the functional view on the system can be used as an input. Please note that the inputs and output are depicted in the top-level activities which aggregates the activity [Design](#page-81-0)

The activity involves the creation of a [Topology](#page-315-2), [ECU Resources Descrip](#page-316-1)[tion](#page-316-1)s, and the interconnection between ECU instances. c*[\(RS\\_METH\\_00005,](#page-35-0)*

<span id="page-77-7"></span>**[TR\_METH\_01069] Deployment of AUTOSAR Software Components** d The AUTOSAR Software Components defined within the [VFB Top Level System Com-](#page-266-2)

**[TR\_METH\_01070] Description of network signals** d The required network signals are identified and a mapping is done to [System Signal](#page-317-1)s to implement the VFB. [System Signal Group](#page-318-1)s, are defined to keep certain signals grouped together for consistent transmission. [System Signal](#page-317-1)s are then defined and form the initial input

<span id="page-77-4"></span>**[TR\_METH\_01071] Description of design constraints** d During this stage, design constraints can also be defined [Mapping of Software Components to Im](#page-313-1)[plementations](#page-313-1), [Mapping of Software Components to ECUs](#page-312-1) and [Signal](#page-314-1) [Path Constraints](#page-314-1). These constraints serve many purposes including the ability for tools to use them to optimization a system, to interface with legacy ECUs, and to "lock" design decision between iterations. c*[\(RS\\_METH\\_00005,](#page-35-0) [RS\\_METH\\_00002,](#page-33-0)*

Note: The mapping of software components to implementations is optional and needed

**[TR\_METH\_01155] Definition of serialization** d There are two approaches possible for defining the serialization. The first approach provides the necessary information

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-77-6"></span>only if those components are specifically required to be used in an ECU.

*[RS\\_METH\\_00002,](#page-33-0) [RS\\_METH\\_00078,](#page-39-3) [RS\\_METH\\_00079\)](#page-39-6)*

<span id="page-77-5"></span>[position](#page-266-2) are then deployed to the ECU instances. c*()*

to design the Communication. c*[\(RS\\_METH\\_00005\)](#page-35-0)*

*[RS\\_METH\\_00041,](#page-37-14) [RS\\_METH\\_00020\)](#page-36-7)*

<span id="page-77-0"></span>**2.5.2 Design System**

<span id="page-77-1"></span>**2.5.2.1 Purpose**

<span id="page-77-2"></span>**2.5.2.2 Description**

matrix, etc.

[System](#page-81-0).

AUTOSAR CP Release 4.3.1

based on the network representation, the second approach based on implementation data types. For details of these two approaches, please see [\[7\]](#page-15-6). c*[\(RS\\_METH\\_00005\)](#page-35-0)*

<span id="page-78-1"></span>**[TR\_METH\_01156] Use case: Serialization based on network representation** d The OEM defines the network representation on network signal (ISignal) level. This network representation is used by the [Serializer Transformer](#page-337-0) to create the byte stream. If not provided by the OEM, the Tier1s are free to choose implementation data

**[TR\_METH\_01157] Use case: Serialization based on implementation data types** d The OEM defines the same implementation data types for the root software composition of communicating Ecu instances. These implementation data types are used by the [Serializer Transformer](#page-337-0) to create the byte stream. Tier1s are free to use arbitrary implementation data types for the application SW inside the root software

> Design Communication

«nesting»

**Figure 2.27: Structure overview: Design System**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Design System

<span id="page-78-2"></span>types for the application software. c*[\(RS\\_METH\\_00005\)](#page-35-0)*

composition. c*[\(RS\\_METH\\_00005\)](#page-35-0)*

<span id="page-78-0"></span>**2.5.2.3 Workflow**

AUTOSAR CP Release 4.3.1

Set System Root

«nesting»

Define System Variants

«nesting»

«nesting»

«nesting»

**Figure 2.28: Nesting relationship: Design System**

— AUTOSAR CONFIDENTIAL —

Define System Timing

«nesting»

«nesting»

«nesting»

Define Network Define PDU Gateway Define RTE Fan-out

«nesting»

Define Signal Gateway

«nesting»

Assign Top Level Composition

«nesting»

Define Signal Path Constraints

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

Management

Define Transformation

«nesting»

«nesting»

«nesting»

Chain

Define ECU Description

Define System Topology

Deploy Software Component

Generate or Adjust System Flat Map

Define Communication Matrix

Define Frames

Define Signal PDUs

Define Transformation Technology

Define E2E Transformer Technology

80 of 520

Define Secured PDUs

Define TP

Derive Communication Needs

Design System

«nesting»

Select Software Component Implementation

«nesting»

Document ID 068: AUTOSAR\_TR\_Methodology

«nesting»

Design Communication

Mapping of Software Components to ECUs

1

1 1

1

Data Mapping

1..\*

1..\*

AUTOSAR CP Release 4.3.1

VFB Software Component Mapping Constraints

Deploy Software Component

0..1 «input»

Derive Communication Needs

VFB Top Level System Composition

1

System Signal

Document ID 068: AUTOSAR\_TR\_Methodology

1..\*

Set System Root

1

Define System Topology

Topology

1

1

1

1

1

System Description Root Element

Communication Layers

Define Signal Path

1..\*

Generate or Adjust System

1 1

1

Flat Map System Flat

Map

**Figure 2.29: Detailed work flow for: Design System**

— AUTOSAR CONFIDENTIAL —

1

ECU Resources Description

1..\*

Constraints Signal Path

1

Constraints

1

Assign Top Level Composition

81 of 520

Define ECU Description

AUTOSAR CP Release 4.3.1

*Activity* **Design System**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::System::

input to design the Communication Matrix.

design decision between iterations.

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

1

Document ID 068: AUTOSAR\_TR\_Methodology

— AUTOSAR CONFIDENTIAL —

to be used in an ECU.

*Relation Type Related Element Mul. Note*

[Composition](#page-288-2)

[scription](#page-289-1)

[Timing](#page-296-1)

[Topology](#page-290-1)

[Variants](#page-294-1)

[cation](#page-82-2)

[mentation](#page-298-1)

[Component](#page-290-2)

[cation Needs](#page-292-1)

[System Flat Map](#page-291-1)

[Component Imple-](#page-298-1)

[Constraints](#page-293-1)

Aggregates [Assign Top Level](#page-288-2)

Aggregates [Define ECU De-](#page-289-1)

Aggregates [Define Signal Path](#page-293-1)

Aggregates [Define System](#page-296-1)

Aggregates [Define System](#page-290-1)

Aggregates [Define System](#page-294-1)

Aggregates [Deploy Software](#page-290-2)

Aggregates [Derive Communi-](#page-292-1)

Aggregates [Design Communi-](#page-82-2)

Aggregates [Generate or Adjust](#page-291-1)

Aggregates [Select Software](#page-298-1)

82 of 520

determine the ECU resources each ECU needs.

Composition are then deployed to the ECU instances.

Topology, ECU Resources Descriptions, and the interconnection

The software components defined within the VFB Top Level System

The required network signals are identified and a mapping is done to System Signals to implement the VFB. System Signal Groups, are defined to keep certain signals grouped together for atomic transmission. System Signals are then defined and form the initial

During this stage, design constraints can also be defined (Mapping of Software Components to Implementations, Mapping of Software Components to ECUs, Signal Path Constraint). These constraints serve many purposes including the ability for tools to use them to optimization a system, to interface with legacy ECUs, and to "lock"

Notes: The mapping of software components to implementations is optional and needed only if those components are specifically required

*Brief Description* Initial work to create a topology, map a VFB onto that topology and

*Description* The design of an AUTOSAR System involves the creation of a

between ECU instances.

<span id="page-81-0"></span>Design System

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

*Relation Type Related Element Mul. Note*

[cation Matrix](#page-323-1)

[Management](#page-328-0)

[way](#page-329-0)

[out](#page-330-0)

[DUs](#page-326-0)

[Us](#page-325-0)

Aggregates [Define TP](#page-327-0) 1 Aggregates [Define Transfor-](#page-332-1)

[Gateway](#page-330-1)

[mation Chain](#page-332-1)

[mation Technology](#page-331-0)

[former Technology](#page-332-0)

Aggregates [Define Communi-](#page-323-1)

Aggregates [Define E2E Trans-](#page-332-0)

Aggregates [Define PDU Gate-](#page-329-0)

Aggregates [Define RTE Fan-](#page-330-0)

Aggregates [Define Secured P](#page-326-0)

Aggregates [Define Signal](#page-330-1)

Aggregates [Define Signal PD](#page-325-0)

Aggregates [Define Transfor-](#page-331-0)

<span id="page-82-0"></span>**2.5.3 Generate System Extract**

<span id="page-82-1"></span>**2.5.3.1 Purpose**

83 of 520

Aggregates [Define Frames](#page-324-0) 1 Aggregates [Define Network](#page-328-0)

Design System

<span id="page-82-2"></span>**Table 2.19: Design System**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::System::

triggering elements within the Physical Channels to the communication

Because the triggering elements are aggregated as splitable elements within the Physical Channels it is possible to define them in an artifact

*Description* Describe all communication layers. and define the mapping of the

separated from the Topology.

connector ports for the individual ECUs.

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

**Table 2.20: Design Communication**

This Activity provides an extract of the system description for a specific sub-system.

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Aggregates [Set System Root](#page-287-2) 1

*Activity* **Design Communication**

*Brief Description*

AUTOSAR CP Release 4.3.1

System Extract

<span id="page-83-0"></span>**2.5.3.2 Description**

<span id="page-83-1"></span>**2.5.3.3 Workflow**

subsystem in question.

*Brief Description*

<span id="page-83-3"></span>**2.5.4.1 Purpose**

<span id="page-83-4"></span>**2.5.4.2 Description**

84 of 520

Generate a [System Extract](#page-306-0) which is a basis to develop a sub-system.

System Generate System Extract

Detailed tasks are not modeled.

**Figure 2.30: Generate the System Extract**

The detailed tasks of [Generate System Extract](#page-83-6) are not modeled since they are considered as trivial - it just means to reduce the content of the input description to the

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::System::

*Description* Generate for further development, a System Extract which represents

**Table 2.21: Generate System Extract**

Based on a [System Extract](#page-306-0), this Activity creates [ECU System Descrip-](#page-307-1)

<span id="page-83-5"></span>**[TR\_METH\_01125] [Create ECU System Description](#page-85-5) activity** d Based on the delivered [System Extract](#page-306-0), the receiving organization creates one or more ECU De-

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-83-6"></span>1

the description of a part of the system (sub-system). This allows a start of work on ECU's even if the system is not completely described.

Generate System Extract

1 «input» «output» 0..\*

Configuration Description

*Activity* **Generate System Extract**

*Relation Type Related Element Mul. Note*

[tion Description](#page-306-1)

[tion](#page-307-1)s which are refined during the design of the sub-system.

Consumes [System Configura-](#page-306-1)

<span id="page-83-2"></span>**2.5.4 Create ECU System Description**

Produces [System Extract](#page-306-0) 0..\*

AUTOSAR CP Release 4.3.1

scriptions. The ECU Descriptions are used for designing the sub-system artifacts (See activity [Design Sub-System](#page-87-3)). c*[\(RS\\_METH\\_00002,](#page-33-0) [RS\\_METH\\_00005,](#page-35-0)*

From the methodological point of view there are two choices for creating the [ECU Sys-](#page-307-1)

**[TR\_METH\_01126] Using the [System Extract](#page-306-0) as the structural basis for the ECU development** d The [System Extract](#page-306-0) is taken as the structural basis for the ECU development. In this case the [System Extract](#page-306-0) becomes an [ECU System](#page-307-1)

<span id="page-84-2"></span>**[TR\_METH\_01127] Creating a new structure for the ECU development** d A new structure is created as a basis for the ECU development. The newly created [ECU](#page-307-1) [System Description](#page-307-1) is mapped to the initial [System Extract](#page-306-0). For this purpose the task [Define System View Mapping](#page-300-1) creates the initial [System View Map](#page-320-1)[ping](#page-320-1) artifact which is refined during the sub-system design. c*[\(RS\\_METH\\_00002,](#page-33-0)*

System Extract ECU System Description

«output»

1..\*

Document ID 068: AUTOSAR\_TR\_Methodology

Create ECU System Description

Define System View Mapping

**Figure 2.31: Create ECU System Description**

— AUTOSAR CONFIDENTIAL —

0..\*

«nesting»

[Description](#page-307-1). c*[\(RS\\_METH\\_00002,](#page-33-0) [RS\\_METH\\_00005,](#page-35-0) [RS\\_METH\\_00077\)](#page-39-4)*

*[RS\\_METH\\_00077\)](#page-39-4)*

<span id="page-84-1"></span>[tem Description](#page-307-1).

<span id="page-84-0"></span>**2.5.4.3 Workflow**

85 of 520

*[RS\\_METH\\_00005,](#page-35-0) [RS\\_METH\\_00077\)](#page-39-4)*

1

<span id="page-85-5"></span>AUTOSAR CP Release 4.3.1

*Activity* **Create ECU System Description**

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::System::

received System Extract so that valid ECU Extracts can be generated. The refinement of the System Extract is done using the ECU System Description. Therefore, this activity creates one or more ECU System Descriptions based on the System Extract. The sub-system artifacts are designed in the ECU System Description during the activity

From the methodological point of view there are two choices for

1) The System Extract is taken as the structural basis for the ECU development. In this case the System Extract becomes an ECU

2) A new structure is created as a basis for the ECU development. The newly created ECU System Description is mapped to the initial System Extract. For this purpose the task "Define System View Mapping" is

Create ECU System Description

*Description* During the Develop Sub-System activity the supplier refines the

creating the ECU System Description.

1..\*

0..\*

**Table 2.22: Create ECU System Description**

This Activity details a given [ECU System Description](#page-307-1) (previously created from

<span id="page-85-3"></span>**[TR\_METH\_01075] [Design Sub-System](#page-87-3) activity** d Based on the [ECU System](#page-307-1) [Description](#page-307-1), the description of a sub-system is defined. c*[\(RS\\_METH\\_00002,](#page-33-0)*

**[TR\_METH\_01076] Collaboration between different organizations** d Additionally, the software component structure of the [System Extract](#page-306-0)s, delivered by the primary organization can be transformed into a different structure by the receiving organization

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

the delivered [System Extract](#page-306-0)) with additional ECUs and networks.

"Design Sub-System".

System Description.

performed. *Relation Type Related Element Mul. Note*

[scription](#page-307-1)

[View Mapping](#page-300-1)

Consumes [System Extract](#page-306-0) 1 Produces [ECU System De-](#page-307-1)

Aggregates [Define System](#page-300-1)

<span id="page-85-0"></span>**2.5.5 Design Sub-System**

<span id="page-85-1"></span>**2.5.5.1 Purpose**

<span id="page-85-2"></span>**2.5.5.2 Description**

<span id="page-85-4"></span>*[RS\\_METH\\_00005\)](#page-35-0)*

AUTOSAR CP Release 4.3.1

([ECU System Description](#page-307-1)). In this case the [System Extract](#page-306-0) of the primary organization can be considered as a requirement and the sub-system of the receiving organization can be seen as a solution which has to fulfill the delivered requirements. Thus here again a mapping activity can be defined which maps the newly introduced solution sub-system to the provided requirement sub-system from the primary organi-

<span id="page-86-0"></span>**[TR\_METH\_01077] Transformation changes during the [Design Sub-System](#page-87-3) activity** d During this transformation the hierarchical SWC-structure can be changed, some SWCs can be replaced by other SWCs, some can remain in the resulting view.

<span id="page-86-1"></span>**[TR\_METH\_01078] Mapping of different views** d The different views are mapped by

• **[TR\_METH\_01079] Use Case: Substitution of existing components** d The secondary organization has an existing software architecture. By software sharing some of the existing components are substituted by the delivered software components. c*[\(RS\\_METH\\_00002,](#page-33-0) [RS\\_METH\\_00005,](#page-35-0) [RS\\_METH\\_00077,](#page-39-4)*

<span id="page-86-3"></span>• **[TR\_METH\_01080] Use Case: Mapping of requirements to the solution** d The secondary organization develops one ECU for different primary organizations and therefore has to map the requirements of different primary organizations to its solution. c*[\(RS\\_METH\\_00002,](#page-33-0) [RS\\_METH\\_00005,](#page-35-0) [RS\\_METH\\_00077,](#page-39-4)*

<span id="page-86-4"></span>• **[TR\_METH\_01081] Use Case: Reorganization of the software structure** d The primary organization delivers a sub-system description which defines one ECU. The secondary organization decides to use two ECUs. Therefore the software structure has to be reorganized by the second organization. c *[\(RS\\_METH\\_00002,](#page-33-0) [RS\\_METH\\_00005,](#page-35-0) [RS\\_METH\\_00077,](#page-39-4) [RS\\_METH\\_00079\)](#page-39-6)*

<span id="page-86-5"></span>• **[TR\_METH\_01082] Use Case: Description of changes between different versions of [System Description](#page-304-0)s** d Additionally the mapping can be used to formally describe changes between different versions of [System Description](#page-304-0)s. c*[\(RS\\_METH\\_00002,](#page-33-0) [RS\\_METH\\_00005,](#page-35-0) [RS\\_METH\\_00077,](#page-39-4) [RS\\_METH\\_00079\)](#page-39-6)*

Finally all Atomic Software Components in the resulting sub-system scope are

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

zation. c*[\(RS\\_METH\\_00002,](#page-33-0) [RS\\_METH\\_00005,](#page-35-0) [RS\\_METH\\_00077\)](#page-39-4)*

the [System View Mapping](#page-320-1). c*[\(RS\\_METH\\_00002,](#page-33-0) [RS\\_METH\\_00005\)](#page-35-0)*

c*[\(RS\\_METH\\_00002,](#page-33-0) [RS\\_METH\\_00005\)](#page-35-0)*

*[RS\\_METH\\_00079\)](#page-39-6)*

*[RS\\_METH\\_00079\)](#page-39-6)*

included in this sub-system description.

87 of 520

<span id="page-86-2"></span>Typical use-cases for this transformation steps are:

AUTOSAR CP Release 4.3.1

Design Sub-System

ECU System Description

**Figure 2.32: Overview: Design Sub-System**

Note that the [ECU System Description](#page-307-1) appears as input and output of this Activity

As the detailed work flow for this Activity uses the same elements from the methodology library as the one described in [2.5.2.3,](#page-78-0) the breakdown into tasks is not modeled here.

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::System::

*Description* Design the sub-system artifacts based on an ECU System Description

**Table 2.23: Design Sub-System**

This Activity provides an extract of the System description for setting up an ECU

— AUTOSAR CONFIDENTIAL —

ECU extracts can be generated.

which was previously created from the delivered ECU Extract. It consists of the same tasks as the activity Design System.

The description must be completed down to the ECU level, so that valid

outer system.

Extract(s).

1 System Extract as generated from the

1 System Extract refined during design of the corresponding sub-system with elements needed to generate ECU

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-87-3"></span>Design Sub-System

*Relation Type Related Element Mul. Note*

[scription](#page-307-1)

[scription](#page-307-1)

«input» «output»

1

1

<span id="page-87-0"></span>**2.5.5.3 Workflow**

because it is refined.

*Brief Description*

*Activity* **Design Sub-System**

Consumes [ECU System De-](#page-307-1)

Produces [ECU System De-](#page-307-1)

<span id="page-87-1"></span>**2.5.6 Generate ECU Extract**

Configuration for specific ECU.

<span id="page-87-2"></span>**2.5.6.1 Purpose**

AUTOSAR CP Release 4.3.1

ECU Flat Map

«output»

«output»

ECU Extract for Communication

<span id="page-88-2"></span>ECU Extract of Rapid Prototyping Scenario

Document ID 068: AUTOSAR\_TR\_Methodology

«output» 1..\*

ECU Extract of Data Mapping

1

1

ECU Extract of VFB System

Generate an [ECU Extract](#page-346-1) basis for setting up the ECU configuration and further

Extract ECU Topology

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«input»

Extract ECU Rapid Prototyping Scenario

Generate Ecu Extract

ECU System Description

0..1

Generate or Adjust ECU Flat Map

**Figure 2.33: Generate the ECU Extract**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::System::

*Brief Description* Generate the ECU Extract out of the System Description in order to be

— AUTOSAR CONFIDENTIAL —

*Description* Generate the ECU extract which is a basis for setting up the ECU

1

1..\*

«output»

«inoutput»

Flatten Software Composition

Extract the ECU Communication

delivered for integration for further development on ECU level.

It can be generated either from a full system (System Configuration Description), a System Extract or a ECU System Description.

configuration and further development on ECU level.

ECU Extract of Topology

1

«input»

1

«output»

1

<span id="page-88-0"></span>**2.5.6.2 Description**

<span id="page-88-1"></span>**2.5.6.3 Workflow**

System Configuration

Description System Extract

0..1

«input»

0..1

«input»

development on ECU level.

Generate ECU Extract

ECU Extract

«output»

1

*Activity* **Generate ECU Extract**

*Relation Type Related Element Mul. Note*

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[nario](#page-345-0)

[ogy](#page-338-2)

[scription](#page-307-1)

[tion Description](#page-306-1)

[Prototyping Sce-](#page-345-0)

[Communication](#page-342-0)

[Composition](#page-341-0)

[ECU Flat Map](#page-339-0)

[totyping Scenario](#page-302-1)

0..1

0..1

1

1

1

1

1

1

**Table 2.24: Generate ECU Extract**

This Activity specifies the functional aspects of a transformation technology used

Transformer enable AUTOSAR systems to use a data transformation mechanism to linearize and transform data. They can be concatenated to transformer chains and are executed by the RTE for inter-ECU communication which is configured to be trans-

The transformation technology (which transformer should be used for which communication) is defined in the context of the [Design Communication](#page-82-2) activity (task [De](#page-331-0)[fine Transformation Technology](#page-331-0)). For the transformation of communication data standardized transformers (e.g. SOME/IP transformer) or custom transformers

**[TR\_METH\_01130] [Design Custom Transformer](#page-91-3) activity** d In case of custom transformers the [Design Custom Transformer](#page-91-3) activity has to be performed to define the functional specification of the custom transformation mechanism ([Cus](#page-322-2)[tom Transformer Specification](#page-322-2)) and the corresponding configuration parame-

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Consumes [ECU System De-](#page-307-1)

Consumes [System Configura-](#page-306-1)

Aggregates [Extract ECU Topol-](#page-338-2)

Aggregates [Extract the ECU](#page-342-0)

Aggregates [Flatten Software](#page-341-0)

Aggregates [Generate or Adjust](#page-339-0)

Predecessor [Define Rapid Pro-](#page-302-1)

<span id="page-89-0"></span>**2.5.7 Design Custom Transformer**

for the serialization of selected system signals.

<span id="page-89-1"></span>**2.5.7.1 Purpose**

<span id="page-89-2"></span>**2.5.7.2 Description**

formed.

<span id="page-89-3"></span>can be used.

90 of 520

Consumes [System Extract](#page-306-0) 0..1 Produces [ECU Extract](#page-346-1) 1 Aggregates [Extract ECU Rapid](#page-345-0)

AUTOSAR CP Release 4.3.1

ters ([BSW Module Vendor- Specific Configuration Parameter Defini](#page-419-1)[tion](#page-419-1)). The [Design Custom Transformer](#page-91-3) activity is done during the [Develop](#page-75-0) [System](#page-75-0) activity because it produces a definition what a transformer does and therefore significantly affects the corresponding communication. c*[\(RS\\_METH\\_00005,](#page-35-0)*

The specified transformer is then implemented ([Develop Basic Software](#page-94-4)) and can be used in the [Design Communication](#page-82-2) activity. There, inter-ECU communi-

<span id="page-90-0"></span>**[TR\_METH\_01131] Output of [Design Custom Transformer](#page-91-3) activity** d The [Design Custom Transformer](#page-91-3) activity shall result in a set of complete and unambiguous written [Custom Transformer Specification](#page-322-2)s and the corresponding [BSW Module Vendor- Specific Configuration Parameter Def](#page-419-1)[inition](#page-419-1). A specification of a specific transformer shall adhere to [\[8,](#page-15-7) SWS BSW Gen-

• Functional specification of the transformer. See [\[9,](#page-15-8) ASWS Transformer General]

• Definition of Development Errors, Production Errors and Extended Production

• Extension of the transformer EcuC if necessary for the specific transformer

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

*[RS\\_METH\\_00077\)](#page-39-4)*

cation can be marked for being transformed.

eral] and [\[9,](#page-15-8) ASWS Transformer General].

**–** Transformer class

**–** Transformer errors

Errors.

c*[\(RS\\_METH\\_00077\)](#page-39-4)*

91 of 520

• Transformer APIs

A specification of a transformer shall contain:

for details. The most important issue are:

**–** Specification of the transformers output

AUTOSAR CP Release 4.3.1

Transformer Design Bundle

<span id="page-91-0"></span>**2.5.7.3 Workflow**

*Brief Description*

<span id="page-91-2"></span>**2.5.8.1 Purpose**

92 of 520

Design Custom Transformer

Create Transformer Specification Define Vendor Specific

Design Custom Transformer

communication is required.

<span id="page-91-3"></span>«nesting»

**Figure 2.34: Design Custom Transformer activity**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::System::

*Description* In this activity the functional specification of the custom transformer

«output» 1

module is created and the corresponding parameter definition is specified. The creation of the functional specification of the Transformer can be seen as a part of the communication design.

This activity is performed only if a custom transformer for the

1

1

1

**Table 2.25: Design Custom Transformer**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Module Definition

«nesting»

*Activity* **Design Custom Transformer**

*Relation Type Related Element Mul. Note*

[tion](#page-301-1)

[Definition](#page-395-1)

[sign Bundle](#page-321-2)

[former Specifica-](#page-301-1)

[Specific Module](#page-395-1)

This Activity allows specifying safety information at system level.

Produces [Transformer De-](#page-321-2)

Aggregates [Create Trans-](#page-301-1)

Aggregates [Define Vendor](#page-395-1)

<span id="page-91-1"></span>**2.5.8 Define System Safety Information**

AUTOSAR CP Release 4.3.1

<span id="page-92-2"></span>System Safety Extensions

Document ID 068: AUTOSAR\_TR\_Methodology

«output»

safety information can be refined or completed in further development

In this activity, the safety information at system or sub-system level is defined. Obviously, the safety information defined in previous development stages is detailed. (For

> Define Safety Information

Define System Safety Information

**Figure 2.35: Define System Safety Information**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::System::

*Description* In this activity, the safety information at system level is defined. The

1

1

1

1

**Table 2.26: Define System Safety Information**

— AUTOSAR CONFIDENTIAL —

«input»

«input»

«input»

*Activity* **Define System Safety Information**

phases.

*Relation Type Related Element Mul. Note*

[sions](#page-234-1)

[tion](#page-304-0)

[sions](#page-234-0)

[tensions](#page-234-2)

*Extends* [Define Safety Information](#page-161-0)

Consumes [Software Compo-](#page-234-1)

Consumes [System Descrip-](#page-304-0)

Consumes [VFB Safety Exten-](#page-234-0)

Produces [System Safety Ex-](#page-234-2)

93 of 520

Develop System

[nent Safety Exten-](#page-234-1)

*Brief Description* Defines all required safety information at system level.

<span id="page-92-0"></span>**2.5.8.2 Description**

<span id="page-92-1"></span>**2.5.8.3 Workflow**

detailed tasks see chapter [2.14\)](#page-158-0).

System Description

VFB Safety Extensions

Software Component Safety

Extensions

AUTOSAR CP Release 4.3.1

<span id="page-93-0"></span>**2.6 Develop Basic Software**

This Activity provides an overall use case how to the develop AUTOSAR Basic

Design Basic Software

Generate BSW Module Prebuild Data Set

**Figure 2.36: Nesting relationship: Develop Basic Software**

— AUTOSAR CONFIDENTIAL —

«nesting»

«nesting»

Define BSW Entries

«nesting»

«nesting»

«nesting»

Define Vendor Specific Module Definition

«nesting»

«nesting»

Define BSW Interfaces

> Define BSW Behavior

> > Generate BSWM Contract Header Files

Implement a BSW Module

Develop BSW Module Generator

Define BSW Module Timing

Document ID 068: AUTOSAR\_TR\_Methodology

Compile BSW Core Code

«nesting»

«nesting»

Define BSW Types

«nesting»

«predecessor»

1 «nesting»

1

Develop BSW Module

1..\*

<span id="page-93-1"></span>**2.6.1 Overview**

<span id="page-93-2"></span>**2.6.1.1 Purpose**

<span id="page-93-3"></span>**2.6.1.2 Description**

BSW Standard Package

Transformer Design Bundle

0..\*

«nesting»

«nesting»

«input»

Develop Basic Software

«input»

BSW Module Delivered Bundle

94 of 520

«output»

1..\*

<span id="page-93-4"></span>**2.6.1.3 Workflow**

Software.

<span id="page-94-4"></span>AUTOSAR CP Release 4.3.1

*Activity* **Develop Basic Software**

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::BS

*Description* Describes the overall activities to develop Basic Software, starting from the design down to delivery of modules.

1

0..\*

0..\*

1..\*

0..\*

1

1..\*

**Table 2.27: Develop Basic Software**

This Activity provides a rough outline for the Basic Software design for an ECU or

<span id="page-94-3"></span>**[TR\_METH\_01083] [Design Basic Software](#page-96-0) activity** d Design the Basic Software for an ECU or a set of ECUs. This shall result in a set of complete and unambiguous [Basic Software Module Description](#page-421-1)s. c*[\(RS\\_METH\\_00003,](#page-34-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

In case of custom transformer module development, the Transformer

Design Bundle containing the functional specification and the parameter definition is taken as a basis for all required activities.

W::develop\_bsw

*Relation Type Related Element Mul. Note*

[Package](#page-408-0)

[Extract](#page-223-0)

[Extract](#page-223-0)

[ware](#page-96-0)

[Module](#page-100-3)

[sign Bundle](#page-321-2)

[livered Bundle](#page-412-1)

Consumes [BSW Standard](#page-408-0)

Consumes [Diagnostic System](#page-223-0)

Consumes [Transformer De-](#page-321-2)

Produces [BSW Module De-](#page-412-1)

Produces [Diagnostic System](#page-223-0)

Aggregates [Design Basic Soft-](#page-96-0)

Aggregates [Develop BSW](#page-100-3)

• [Design Basic Software](#page-96-0)

• [Develop BSW Module](#page-100-3)

It consists of two parts:

<span id="page-94-0"></span>**2.6.2 Design BSW**

<span id="page-94-2"></span>**2.6.2.2 Description**

*[RS\\_METH\\_00004\)](#page-34-1)*

95 of 520

<span id="page-94-1"></span>**2.6.2.1 Purpose**

a set of ECUs.

AUTOSAR CP Release 4.3.1

BSW Design Bundle

Document ID 068: AUTOSAR\_TR\_Methodology

«nesting»

Note that existing descriptions, especially standardized ones, can be reused, eventu-

**[TR\_METH\_01084] Separation of design and development of basic software** d This Activity is conceptually separated from [Develop BSW Module](#page-100-3), because it might be performed by a [Basic Software Designer](#page-211-0) responsible for the complete Basic Software Design on a given ECU, which may be different in general from the Basic Software Module Developer who develops or delivers the single modules. c

Design Basic Software

«output» 1 «input» 1..\*

«nesting»

Define BSW Entries Define BSW Interfaces Define Vendor Specific Module Definition

**Figure 2.37: Nesting Relationship : Design Basic Software**

— AUTOSAR CONFIDENTIAL —

«nesting»

<span id="page-95-1"></span>ally setting only optional elements or user specific extension.

*[\(RS\\_METH\\_00003,](#page-34-0) [RS\\_METH\\_00018\)](#page-36-1)*

BSW Standard Package

«nesting»

Define BSW Types

<span id="page-95-0"></span>**2.6.2.3 Workflow**

AUTOSAR CP Release 4.3.1

Basic Software Entries

Basic Software

«output» <sup>1</sup>

«output» 1

1

«input»

«output» 1

Document ID 068: AUTOSAR\_TR\_Methodology

BSW Module Vendor-Specific Configuration Parameter Definition

Define BSW Entries

«input»

«input»

«input»

1

1

BSW Types

«input»

**Figure 2.38: Design Basic Software**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::BS

*Description* Design the Basic Software for an ECU or a set of ECUs. This shall

1

1..\*

1

1

— AUTOSAR CONFIDENTIAL —

*Brief Description* Design the Basic Software for an ECU or a set of ECUs.

W::develop\_bsw

specific extension.

*Relation Type Related Element Mul. Note*

[dle](#page-410-1)

[tries](#page-393-1)

[faces](#page-394-1)

[Package](#page-408-0)

Consumes [BSW Standard](#page-408-0)

Produces [BSW Design Bun-](#page-410-1)

Aggregates [Define BSW En-](#page-393-1)

Aggregates [Define BSW Inter-](#page-394-1)

97 of 520

0..1 «input»

Description

1 «input»

*Activity* **Design Basic Software**

BSW Standard Package

«inoutput»

0..1

0..1

AUTOSAR Standardized ECU Configuration Parameter Definition

1

«SPEM\_Aggregation»

Define BSW Interfaces

Module Description ECU Resources

<span id="page-96-0"></span>Define Vendor Specific Module Definition

result in a set of complete and unambiguous Basic Software Module Description. Note that existing descriptions, especially standardized ones, can be reused, eventually setting only optional elements or user

This activity is conceptually separated from the activity Develop Basic Software Module, because it might be performed by a Basic Software Designer responsible for the complete Basic Software Design on a given ECU, which may be different (in general) from the Basic Software Module Developer who develops and/or delivers the single modules.

Define BSW Types

«input»

0..1

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[Definition](#page-395-1)

[Specific Module](#page-395-1)

1

**Table 2.28: Design Basic Software**

This Activity provides a rough outline for a single Basic Software module or cluster

<span id="page-97-3"></span>**[TR\_METH\_01085] [Develop BSW Module](#page-100-3) activity** d To develop the core code (i.e. the code not generated during integration) of a single BSW module or cluster prior to ECU integration. This Activity focuses on the tasks which are common for most BSW modules. It is not valid for those modules (RTE, BSW Scheduler) which are completely generated at integration time. c*[\(RS\\_METH\\_00003,](#page-34-0) [RS\\_METH\\_00006,](#page-36-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Aggregates [Define BSW Types](#page-392-2) 1 Aggregates [Define Vendor](#page-395-1)

<span id="page-97-0"></span>**2.6.3 Develop BSW Module**

development prior to an ECU integration.

<span id="page-97-1"></span>**2.6.3.1 Purpose**

<span id="page-97-2"></span>**2.6.3.2 Description**

*[RS\\_METH\\_00038\)](#page-37-13)*

AUTOSAR CP Release 4.3.1

BSW Module Delivered Bundle

Compile BSW Core Code

Document ID 068: AUTOSAR\_TR\_Methodology

«nesting»

«output» 1

Develop BSW Module Generator

**Figure 2.39: Nesting relationship : Develop Basic Software Module**

— AUTOSAR CONFIDENTIAL —

«nesting» «nesting»

«nesting»

Generate BSW Module Prebuild Data Set

Develop BSW Module

<span id="page-98-0"></span>**2.6.3.3 Workflow**

Define BSW Behavior

99 of 520

BSW Standard Package

1

1..\*

BSW Design Bundle

Define BSW Module Timing

> Generate BSWM Contract

Header Files Implement a BSW

«nesting»

«input»

«input»

«nesting»

«nesting»

Module

AUTOSAR CP Release 4.3.1

BSW RTE Prebuild Configuration Header

 «output» 1

Generate BSW Module Prebuild

0..1

1

0..1 «input»

«input»

Basic Software Module Core Header

Basic Software Module Core Source Code

1

Compile BSW Core Code

«input»

1

 «output» 1

Basic Software Module Object Code

BSW Module Generator

«output» 1

Document ID 068: AUTOSAR\_TR\_Methodology

Define BSW Behavior

1

1

1

1

Basic Software Module Description

«input»

BSW Standard Package

100 of 520

0..1

Generate BSWM Contract Header Files

«input»

0..1

1

0..1

«output»

Define BSW Module Timing

> Module Internal Behavior

1

1

«output»

1

1

Basic Software Module Interlink Header

1

1

1

0..\* «input»

«input»

BSW Module Vendor-Specific Configuration Parameter Definition

Implement a BSW Module

«input»

0..1

«output»

«output»

0..1

Build Action Manifest

Develop BSW Module Generator

**Figure 2.40: Develop Basic Software Module**

— AUTOSAR CONFIDENTIAL —

«input»

Basic Software Module Timing

Data Set Basic Software

1

1

Basic Software Module Implementation Description

1

«input»

1

1

<span id="page-100-3"></span>AUTOSAR CP Release 4.3.1

*Activity* **Develop BSW Module**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::BS

*Brief Description* Develop a single BSW module or cluster prior to ECU integration. *Description* Develop a single BSW module or cluster prior to ECU integration.

To develop the core code (i.e. the code not generated during

including vendor specific configuration parameters and module generators. This activity focuses on the tasks which are common for most BSW modules. It is not valid for those modules (RTE, BSW Scheduler) which are completely generated at integration time.

1..\*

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

1

**Table 2.29: Develop BSW Module**

<span id="page-100-2"></span>In this chapter, the integration for an AUTOSAR ECU is described. In the AUTOSAR sense an ECU means a microcontroller plus peripherals and the according software/ configuration. Therefore, each microcontroller requires its own ECU Configuration.

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

integration) of a single BSW module or cluster prior to ECU integration

W::develop\_bsw

*Relation Type Related Element Mul. Note*

[Package](#page-408-0)

[livered Bundle](#page-412-1)

[Core Code](#page-404-1)

[ule Timing](#page-397-1)

[Data Set](#page-406-1)

[Files](#page-398-1)

[ware](#page-96-0)

[ware](#page-96-0)

[Module](#page-400-0)

[Module Generator](#page-401-1)

[Module Prebuild](#page-406-1)

[Contract Header](#page-398-1)

[havior](#page-396-1)

[dle](#page-410-1)

Consumes [BSW Design Bun-](#page-410-1)

Consumes [BSW Standard](#page-408-0)

Produces [BSW Module De-](#page-412-1)

Aggregates [Compile BSW](#page-404-1)

Aggregates [Define BSW Be-](#page-396-1)

Aggregates [Define BSW Mod-](#page-397-1)

Aggregates [Develop BSW](#page-401-1)

Aggregates [Generate BSW](#page-406-1)

Aggregates [Generate BSWM](#page-398-1)

Aggregates [Implement a BSW](#page-400-0)

Predecessor [Design Basic Soft-](#page-96-0)

Predecessor [Design Basic Soft-](#page-96-0)

<span id="page-100-0"></span>**2.7 Integrate Software for ECU**

<span id="page-100-1"></span>**2.7.1 Description**

. All three activi-

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR CP Release 4.3.1

**[TR\_METH\_01086] [Integrate Software for ECU](#page-105-3) activity** d The main activities include configuring and/or generating the BSW modules (including the RTE) and building the executable. The BSW configuration can be done during different steps of development. The detailed use cases for these different ways of configuration are introduced

This Activity is showing the high level view how to integrate AUTOSAR Software for

<span id="page-101-3"></span>**[TR\_METH\_01087] Scope of [Integrate Software for ECU](#page-105-3) activity** d The de-

In addition, the optional activity [Model ECU Timing](#page-111-5) is shown. The ECU timing model depends on ECU configuration details (BSW and RTE), but the results shall help to optimize the configuration in an iterative approach. c*[\(RS\\_METH\\_00005,](#page-35-0)*

The ECU configuration plays a significant role during the integration of the soft-

ties ([Prepare ECU Configuration](#page-106-2), [Configure BSW and RTE](#page-108-1), [Generate BSW](#page-115-3) [and RTE](#page-115-3)) use the work product [ECU Configuration Values](#page-486-0) which contains (i.e. references) all the configuration information for all BSW modules on the ECU. In order to better understand the three different activities an introduction to configuration

<span id="page-101-4"></span>In order to be more comprehensible, this figure hides some outputs of the activity [Generate BSW](#page-115-3)

— AUTOSAR CONFIDENTIAL —

*[RS\\_METH\\_00003,](#page-34-0) [RS\\_METH\\_00004,](#page-34-1) [RS\\_METH\\_00002,](#page-33-0) [RS\\_METH\\_00006\)](#page-36-0)*

ware for an ECU. The relevant workflow is depicted in figure [2.42](#page-104-1)[1](#page-101-4)

[and RTE](#page-115-3). For more details see the outputs of all aggregated tasks.

velopment of an AUTOSAR ECU consists of four main activities:

later in the chapter, thanks to the Configuration Classes definition :

• Pre-compile time

• Post-build time

c*[\(RS\\_METH\\_00004,](#page-34-1) [RS\\_METH\\_00062\)](#page-38-9)*

• [Prepare ECU Configuration](#page-106-2)

• [Configure BSW and RTE](#page-108-1)

• [Generate BSW and RTE](#page-115-3)

• [Build Executable](#page-117-1)

classes is given in chapter [2.7.9.](#page-117-0)

1

102 of 520

• Link time

<span id="page-101-0"></span>**2.7.2 Overview**

<span id="page-101-1"></span>**2.7.2.1 Purpose**

<span id="page-101-2"></span>**2.7.2.2 Description**

an ECU.

AUTOSAR CP Release 4.3.1

One can measure resources used by the various BSW modules and applications and save that information within the [Basic Software Module Implementation De-](#page-422-1)

One can also generate an [A2L File](#page-497-2) processing the [Generate A2L](#page-477-0) task at this point.

<span id="page-102-0"></span>**[TR\_METH\_01114] Input sources for ECU Configuration** d ECU Configuration has two input sources (see figure [2.42\)](#page-104-1). First of all, all configuration that must be agreed across ECUs is defined in the System Configuration, which results in a [System](#page-306-1) [Configuration Description](#page-306-1) (and the resulting [ECU Extract](#page-346-1) for the individual

Secondly, the ECU BSW is built using BSW modules. The specifics of these module implementation are defined in the BSW Module descriptions covered by the [BSW Module](#page-412-1) [Delivered Bundle](#page-412-1). c*[\(RS\\_METH\\_00003,](#page-34-0) [RS\\_METH\\_00004,](#page-34-1) [RS\\_METH\\_00005,](#page-35-0)*

The latter is described in [\[10\]](#page-15-9) in more detail. The concept of the [ECU Extract](#page-346-1) is

ECU Configuration can only be started once a plausible [System Configuration](#page-306-1) [Description](#page-306-1) and the corresponding [ECU Extract](#page-346-1) has been generated (see figure [2.42\)](#page-104-1). Details on the [System Configuration Description](#page-306-1) can be found

The [System Configuration Description](#page-306-1) contains all relevant system-wide con-

• Communication systems interconnecting those ECUs and their configuration

• Communication matrices (frames sent and received) for those communication

• Definition of Software Components with their ports and interfaces and connections (defined in the SWC Description and referenced in the [System Configu-](#page-306-1)

The [ECU Extract](#page-346-1) is a description in the same format as the [System Configura](#page-306-1)[tion Description](#page-306-1), but with only those elements included that are relevant for the

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

[scription](#page-422-1) or [Atomic Software Component Implementation](#page-380-0).

**2.7.2.2.1 Inputs to ECU Configuration**

ECUs).

*[RS\\_METH\\_00006\)](#page-36-0)*

depicted below:

**ECU Extract**

figuration, such as

systems

103 of 520

• ECUs present in the system

[ration Description](#page-306-1)).

• Mapping of SWCs to ECUs

configuration of one specific ECU.

in [\[7\]](#page-15-6).

AUTOSAR CP Release 4.3.1

**2.7.2.2.2 ECU Configuration Value description**

more configuration information must be provided.

<span id="page-103-0"></span>[ECU Configuration Values](#page-486-0).

that single format. c*[\(RS\\_METH\\_00004\)](#page-34-1)*

ECU.

cess.

104 of 520

The [ECU Extract](#page-346-1) only defines the configuration elements that must be agreed between ECUs. In order to generate a working executable that runs on the ECU, much

The remaining part of the configuration is about configuring all BSW modules within the ECU. Typical BSW modules within an ECU can be: RTE, Com, Can, OS, NVRAM etc. There are also dependencies between BSW modules to consider when configuring the

When the configuration is done, the generation of configuration data takes place. I.e. there are both configuration editors and configuration generators involved in the pro-

In order to obtain consistency within the overall configuration of the ECU, AUTOSAR has defined a single format, the ECU Configuration Value description to be used for all BSW modules within an ECU. Both configuration editors and configuration generators are working toward ECU Configuration Value descriptions. In the AUTOSAR Methodology the ECU Configuration Value descriptions is represented by the artifact

**[TR\_METH\_01116] ECU Configuration Value description contains the configuration of all BSW modules in a single ECU** d This one description ([ECU Configura](#page-486-0)[tion Values](#page-486-0)) collects the complete configuration of BSW modules in a single ECU. Each module generator may then extract the subset of configuration data it needs from

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR CP Release 4.3.1

Prepare ECU Configuration

Diagnostic ECU Extract

«nesting»

«nesting»

«input»

1

0..1

«nesting»

**Figure 2.41: Integrate Software for ECU Overview**

ECU Configuration Values

1

<span id="page-104-1"></span>Configure BSW and RTE

**Figure 2.42: ECU Configuration Overview**

— AUTOSAR CONFIDENTIAL —

 «inoutput» 1

1

«input»

«nesting»

Generate BSW and RTE

«nesting»

«nesting»

Configure BSW and RTE

Update ECU Configuration

Model ECU Timing

Generate BSW and RTE

Build Executable

«output»

Document ID 068: AUTOSAR\_TR\_Methodology

«output»

«output»

1

1

1

BSW Module Configuration Data Source Code

BSW Module Configuration Header File

RTE Source Code

<span id="page-104-0"></span>**2.7.2.3 Workflow**

BSW Module Delivered Bundle

1..\*

ECU Extract Prepare ECU

1 «input»

1..\* «input»

BSW Module Delivered Bundle

105 of 520

Configuration

«input»

Integrate Software for ECU

ECU Software Delivered

«output»

«output»

1

ECU Extract Delivered Atomic Software

«input»

Components

1..\*

<span id="page-105-3"></span>AUTOSAR CP Release 4.3.1

*Activity* **Integrate Software for ECU**

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::ECU::

*Description* This activity contains all typical sub-activities required to integrate the

software components and modules on an AUTOSAR ECU.

1..\*

1..\*

1

1

1

1

1

**Table 2.30: Integrate Software for ECU**

<span id="page-105-2"></span>**[TR\_METH\_01088] [Prepare ECU Configuration](#page-106-2) activity** d During the [Prepare](#page-106-2) [ECU Configuration](#page-106-2) activity, the information available in [ECU Extract](#page-346-1) for the specific ECU is extended by implementing the Service Needs required by the Software Components and BSW Modules and by including their initial configurations as provided in the [BSW Module Preconfigured Configuration](#page-417-1) or [BSW Module](#page-419-2) [Recommended Configuration](#page-419-2). The result of this activity is the base ECU Con-

In addition, the [BSW Module Vendor- Specific Configuration Parameter](#page-419-1) [Definition](#page-419-1), which defines all possible configuration parameters and their structure, is incorporated into the ECU Configuration. This is necessary because the

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

ECU in this context means processor, so if an electronic control unit consists of several processors, one "ECU Delivered" will be needed for

0..1 complete DE:

Integrate Software for ECU

each processor.

[livered Bundle](#page-412-1)

[Software Compo-](#page-376-0)

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

[Extract](#page-224-2)

[livered](#page-482-1)

[and RTE](#page-108-1)

[and RTE](#page-115-3)

[figuration](#page-106-2)

[figuration](#page-110-1)

Consumes [BSW Module De-](#page-412-1)

Consumes [Delivered Atomic](#page-376-0)

Consumes [Diagnostic ECU](#page-224-2)

Consumes [ECU Extract](#page-346-1) 1 Produces [ECU Software De-](#page-482-1)

Aggregates [Build Executable](#page-117-1) 1 Aggregates [Configure BSW](#page-108-1)

Aggregates [Model ECU Timing](#page-111-5) 1 Aggregates [Prepare ECU Con-](#page-106-2)

Aggregates [Generate BSW](#page-115-3)

Aggregates [Update ECU Con-](#page-110-1)

<span id="page-105-0"></span>**2.7.3 Prepare ECU Configuration**

<span id="page-105-1"></span>**2.7.3.1 Description**

figuration.

AUTOSAR CP Release 4.3.1

Generate Base Ecu Configuration

Document ID 068: AUTOSAR\_TR\_Methodology

Postbuild Variant Set

«nesting»

<span id="page-106-2"></span>Predefined Variant

ECU Configuration Values

«output»

1

output ECU Configuration has a flexible structure which does not define a fixed number of configuration parameters a priori. c*[\(RS\\_METH\\_00005,](#page-35-0) [RS\\_METH\\_00003,](#page-34-0)*

**[TR\_METH\_01117] BSW implementation shall be chosen for each BSW module that is present in the ECU** d For each BSW module that shall be present in the ECU, the implementation must be chosen. This is done by referencing the BSW Module description delivered with the BSW module ([BSW Module Delivered Bundle](#page-412-1)). c

The rules that must be followed when building the base ECU Configuration Value

Prepare ECU Configuration

«input»

«input»

«inoutput»

«output»

**Figure 2.43: Prepare ECU Configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::ECU::

1..\*

— AUTOSAR CONFIDENTIAL —

0..\*

1

<span id="page-106-1"></span>*[RS\\_METH\\_00004,](#page-34-1) [RS\\_METH\\_00002\)](#page-33-0)*

*[\(RS\\_METH\\_00003,](#page-34-0) [RS\\_METH\\_00004\)](#page-34-1)*

<span id="page-106-0"></span>**2.7.3.2 Workflow**

*Brief Description*

107 of 520

ECU Extract

1

1

0..1

0..1

1

Diagnostic ECU Extract

description are available in [\[11\]](#page-15-10) chapter 4.2.

Define Integration Variant

*Activity* **Prepare ECU Configuration**

*Relation Type Related Element Mul. Note*

[livered Bundle](#page-412-1)

Consumes [BSW Module De-](#page-412-1)

«nesting»

«input»

«input»

«input»

Evaluated Variant Set

Integrate Software for ECU

*Description* Initial actions required to create the initial ECU Configuration.

 «output» 0..1

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[Extract](#page-224-2)

[Values](#page-486-0)

[Variant](#page-432-1)

[Ecu Configuration](#page-433-1)

[totyping Scenario](#page-479-1)

0..1

1

1

1

1

**Table 2.31: Prepare ECU Configuration**

<span id="page-107-4"></span>**[TR\_METH\_01089] [Configure BSW and RTE](#page-108-1) activity** d Once there is a base ECU Configuration, the complete configuration can be performed. This is mainly editing work on the ECU Configuration which is typically supported by an editing tool. In practice this will require iterations and/or parallel work to configure the RTE and all participating BSW modules. c*[\(RS\\_METH\\_00003,](#page-34-0) [RS\\_METH\\_00004,](#page-34-1) [RS\\_METH\\_00020\)](#page-36-7)*

The methodology does not prescribe a certain order of these configuration steps. The ECU Configuration description (e.g. [ECU Configuration Values](#page-486-0)) which was produced by one activity can be read by another activity (e.g. [Configure RTE](#page-441-0) generates a description and [Configure Com](#page-453-0) reads this). Usually the configuration activities for the BSW modules (e.g. COM and OS) read and write the ECU Configuration.

<span id="page-107-2"></span>**[TR\_METH\_01090] [Configure RTE](#page-441-0) task** d The [Configure RTE](#page-441-0) task is more complex as this additionally needs all the [Atomic Software Component Implemen](#page-380-0)[tation](#page-380-0)s required for that ECU. Whenever these change, e.g. because software components have been moved to or from other ECUs, or simply another implementation of a software component has been selected, the [Configure RTE](#page-441-0) task must be repeated as well. c*[\(RS\\_METH\\_00005,](#page-35-0) [RS\\_METH\\_00003,](#page-34-0) [RS\\_METH\\_00004,](#page-34-1)*

**[TR\_METH\_01091] [Configure Debug](#page-457-0) task** d Finally the [Configure Debug](#page-457-0) task can be completed. Since this configuration depends on previous configuration results, it should be completed last. c*[\(RS\\_METH\\_00005,](#page-35-0) [RS\\_METH\\_00003,](#page-34-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Consumes [Diagnostic ECU](#page-224-2)

Aggregates [Define Integration](#page-432-1)

Aggregates [Generate Base](#page-433-1)

Predecessor [Refine Rapid Pro-](#page-479-1)

<span id="page-107-0"></span>**2.7.4 Configure BSW and RTE**

<span id="page-107-1"></span>**2.7.4.1 Description**

<span id="page-107-3"></span>*[RS\\_METH\\_00002\)](#page-33-0)*

108 of 520

*[RS\\_METH\\_00004,](#page-34-1) [RS\\_METH\\_00002\)](#page-33-0)*

Consumes [ECU Extract](#page-346-1) 1 Produces [ECU Configuration](#page-486-0)

AUTOSAR CP Release 4.3.1

Create Service Component

Connect Service Component

Configure Transformer

Configure Com

«nesting»

«nesting»

«nesting»

«nesting»

Configure MCAL

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-108-0"></span>**2.7.4.2 Workflow**

Configure ECUC

Configure Memmap Allocation

Configure OS

Configure RTE

Configure Watchdog Manager

> Configure Mode Management

*Brief Description*

109 of 520

Configure Diagnostics

*Activity* **Configure BSW and RTE**

Aggregates [Configure Com](#page-453-0) 1 Aggregates [Configure Debug](#page-457-0) 1 Aggregates [Configure Diag-](#page-447-1)

Aggregates [Configure ECUC](#page-437-0) 1 Aggregates [Configure IO Hard-](#page-454-1)

Aggregates [Configure MCAL](#page-455-1) 1

*Relation Type Related Element Mul. Note*

[nostics](#page-447-1)

[ware abstraction](#page-454-1)

Configure BSW and RTE

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

Configure NvM

Integrate Software for ECU

<span id="page-108-1"></span>Configure IO Hardware abstraction

Configure Debug

**Figure 2.44: Configure BSW and RTE**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::ECU::

*Description* All the tasks used to configure the Basic Software Modules on an ECU.

1

1

— AUTOSAR CONFIDENTIAL —

«nesting» «nesting»

«nesting»

«nesting»

«nesting»

AUTOSAR CP Release 4.3.1

usually has impact on the data to be stored in NvM, the task Configure Diagnostics is assumed to precede the

Document ID 068: AUTOSAR\_TR\_Methodology

task Configure NvM.

*Relation Type Related Element Mul. Note*

[cation](#page-191-0)

[former](#page-459-1)

[dog Manager](#page-442-1)

[Component](#page-451-1)

[Component](#page-449-0)

[figuration](#page-106-2)

[Values](#page-486-0)

[Memmap Allo-](#page-191-0)

[Management](#page-444-0)

1

1

1

1

1

1

1

1

**Table 2.32: Configure BSW and RTE**

In a post-build scenario, there are two loadable files generated in the end - one of them containing the application software, basic software and the pre-compile and link time configuration of the basic software (referred to as [ECU Executable](#page-496-2)) and the other one containing only the post-build time configuration of the basic software ([BSW](#page-512-0) [Module Configuration Data Loadable to ECU Memory](#page-512-0)). These two loadable files represent the initial configuration. This initial configuration can be updated in post-build time by generating two new loadable files. In this update, the [ECU Exe-](#page-496-2)

**[TR\_METH\_01151] [Update ECU Configuration](#page-110-1) activity** d The update of the [BSW](#page-512-0) [Module Configuration Data Loadable to ECU Memory](#page-512-0) is usually done by importing the updated EcuExtract containing the needed post-build updates to the ECU configuration tool which already contains the initial ECU configuration. Based on these updates in the EcuExtract and everything else from the initial ECU configuration, an updated ECU configuration shall be created (therefore we have both input and

— AUTOSAR CONFIDENTIAL —

Aggregates [Configure NvM](#page-445-1) 1 Since the configuration of the DEM

Aggregates [Configure](#page-191-0)

Aggregates [Configure Mode](#page-444-0)

Aggregates [Configure OS](#page-439-0) 1 Aggregates [Configure RTE](#page-441-0) 1 Aggregates [Configure Trans-](#page-459-1)

Aggregates [Configure Watch-](#page-442-1)

Aggregates [Connect Service](#page-451-1)

Aggregates [Create Service](#page-449-0)

Predecessor [Prepare ECU Con-](#page-106-2)

In/out [ECU Configuration](#page-486-0)

<span id="page-109-0"></span>**2.7.5 Update ECU Configuration**

<span id="page-109-1"></span>**2.7.5.1 Description**

<span id="page-109-2"></span>[cutable](#page-496-2) is not modified.

AUTOSAR CP Release 4.3.1

ECU Configuration Values

1

output relations between the [ECU Configuration Values](#page-486-0) and the [Update ECU](#page-110-1)

«nesting»

Generate Updated ECU Configuration

«nesting»

Postbuild Variant Set

<span id="page-110-1"></span>Predefined Variant

Document ID 068: AUTOSAR\_TR\_Methodology

Update ECU Configuration

«inoutput»

[Configuration](#page-110-1) activity). c*[\(RS\\_METH\\_00004,](#page-34-1) [RS\\_METH\\_00062\)](#page-38-9)*

Define Integration Variant

«input»

«input»

0..1 «input»

«input»

*Activity* **Update ECU Configuration**

Consumes [Diagnostic ECU](#page-224-2)

Aggregates [Generate Updated](#page-434-1)

111 of 520

Consumes [ECU Extract](#page-346-1) 1 Aggregates [Define Integration](#page-432-1)

*Relation Type Related Element Mul. Note*

[Extract](#page-224-2)

[Variant](#page-432-1)

[ECU Configuration](#page-434-1)

«input»

Evaluated Variant Set

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::ECU::

0..1

1

1

**Table 2.33: Update ECU Configuration**

— AUTOSAR CONFIDENTIAL —

Integrate Software for ECU *Brief Description* Tasks required to create the updated ECU Configuration. *Description* Tasks required to create the updated ECU Configuration.

**Figure 2.45: Update ECU Configuration**

 «output» 0..1 «output»

«inoutput»

1

0..\*

<span id="page-110-0"></span>**2.7.5.2 Workflow**

ECU Extract

1

Diagnostic ECU Extract

0..1

1

1

AUTOSAR CP Release 4.3.1

ECU Timing

Document ID 068: AUTOSAR\_TR\_Methodology

«output» <sup>1</sup>

RTE) but the result of the ECU timing model shall help to optimize ECU configuration. The relation between "Configure BSW and RTE" and

"Model ECU Timing" must be seen as an iterative work.

1

1

**Table 2.34: Model ECU Timing**

<span id="page-111-4"></span>**[TR\_METH\_01092] Generating BSW modules, RTE, and OS source files** d After the ECU Configuration is completed, the BSW modules, RTE, and OS source

— AUTOSAR CONFIDENTIAL —

Model ECU Timing

«nesting»

Define ECU Timing

1..\*

«input»

<span id="page-111-5"></span>ECU Service Connectors

**Figure 2.46: Model ECU Timing**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::ECU::

*Description* ECU timing model depends on ECU configuration data (BSW and

Integrate Software for ECU

<span id="page-111-0"></span>**2.7.6 Model ECU Timing**

ECU Extract

ECU Extract of System Timing

*Activity* **Model ECU Timing**

Aggregates [Define ECU Tim-](#page-435-1)

Predecessor [Configure BSW](#page-108-1)

<span id="page-111-2"></span>**2.7.7 Generate BSW and RTE**

<span id="page-111-3"></span>**2.7.7.1 Description**

112 of 520

*Brief Description*

0..1 «SPEM\_Aggregation»

0..1

0..1

Basic Software Module Timing

*Relation Type Related Element Mul. Note*

[and RTE](#page-108-1)

[ing](#page-435-1)

0..1

«input»

«input»

«input»

<span id="page-111-1"></span>**2.7.6.1 Workflow**

AUTOSAR CP Release 4.3.1

files are generated. c*[\(RS\\_METH\\_00005,](#page-35-0) [RS\\_METH\\_00003,](#page-34-0) [RS\\_METH\\_00004,](#page-34-1)*

Generation is the process of applying the tailored ECU Configuration Value description to the software modules. This can be performed in different ways, and is dependent on the configuration classes chosen for the different modules (see [2.7.9\)](#page-117-0),

For each BSW module, a generator reads the relevant parameters from the ECU Configuration Value description and creates code that implements the specified

In this generation step, the abstract parameters of the ECU Configuration Value description are translated to hardware and implementation-specific data structures that fit to the implementation of the corresponding software module. The AUTOSAR

It is assumed however that generators perform error, consistency and completeness

There are some alternative approaches when it comes to generation of configuration

«nesting»

Methodology specification does not specify the generator tools in detail.

Generate BSW and RTE

«nesting»

Generate RTE

**Figure 2.47: Generate BSW and RTE**

— AUTOSAR CONFIDENTIAL —

Generate RTE Prebuild Dataset

«nesting»

Generate BSW Memory Mapping Header

Document ID 068: AUTOSAR\_TR\_Methodology

Generate Compiler Configuration

Generate BSW Configuration Code

«nesting»

«nesting»

«nesting»

checks on the part of the configuration they require for generation.

data. See chapter A.1.2 in [\[11\]](#page-15-10) for more details.

«nesting»

«nesting»

*[RS\\_METH\\_00006\)](#page-36-0)*

configuration.

<span id="page-112-0"></span>**2.7.7.2 Workflow**

Generate OS

113 of 520

Generate SWC Memory Mapping Header

> Generate Local MC Data Support

and on implementers choices.

AUTOSAR CP Release 4.3.1

BSW Module Behavior Extension

BSW Module Implementation Extension

BSW Module Configuration Data Source Code

BSW Module Generator

> BSW Module Interface Extension

> > BSW Module Configuration Header

Document ID 068: AUTOSAR\_TR\_Methodology

File

Generate BSW Configuration Code

Generate BSW Memory Mapping Header

Generate Compiler Configuration

BSW Module Vendor-Specific Configuration Parameter Definition

Build Action Manifest

**Figure 2.48: Generate BSW and RTE (Part 1)**

— AUTOSAR CONFIDENTIAL —

Standard Header Files

BSW Module Preconfigured Configuration

Generate SWC Memory Mapping Header

Atomic Software Component Implementation

Basic Software Module Implementation Description

114 of 520

VFB Types

ECU Configuration Values

AUTOSAR CP Release 4.3.1

OS Generated Code

1

RTE Source Code

1

RTE Measurement and Calibration Support Data

1

BSW Scheduler Code

Generate RTE

> BSW Module Integration Bundle

0..\*

Software Component Internal Behavior

0..\*

0..1

1..\*

Delivered Atomic Software Components

> Basic Software Module Internal Behavior

0..1

**Figure 2.49: Generate BSW and RTE(Part 2)**

— AUTOSAR CONFIDENTIAL —

Generate RTE Prebuild Dataset

ECU Extract

1

0..\*

1

ECU Service Connectors

Service Component Description

115 of 520

0..\*

0..\*

Generate OS

ECU Configuration Values

0..1

1

0..1

1

Calibration Parameter Value Set

RTE Prebuild Configuration Header

1

1

Generate Local MC Data Support

Document ID 068: AUTOSAR\_TR\_Methodology

Local Measurement and Calibration Support Data

RTE Implementation Description

1

0..1

0..\*

1

BSW Module Behavior Extension

0..\*

0..1

<span id="page-115-3"></span>AUTOSAR CP Release 4.3.1

*Activity* **Generate BSW and RTE**

*Relation Type Related Element Mul. Note*

[Values](#page-486-0)

[File](#page-510-0)

[Code](#page-461-0)

[Header](#page-193-0)

[Configuration](#page-199-1)

[C Data Support](#page-462-1)

[Prebuild Dataset](#page-470-1)

[Memory Mapping](#page-196-0)

[Header](#page-196-0)

[and RTE](#page-108-1)

Produces [RTE Source Code](#page-494-2) 1 Aggregates [Generate BS](#page-461-0)

[figuration Data](#page-511-0) [Source Code](#page-511-0)

[figuration Header](#page-510-0)

[W Configuration](#page-461-0)

[Memory Mapping](#page-193-0)

Consumes [ECU Configuration](#page-486-0)

Produces [BSW Module Con-](#page-511-0)

Produces [BSW Module Con-](#page-510-0)

Aggregates [Generate BSW](#page-193-0)

Aggregates [Generate Compiler](#page-199-1)

Aggregates [Generate Local M](#page-462-1)

Aggregates [Generate SWC](#page-196-0)

Predecessor [Configure BSW](#page-108-1)

<span id="page-115-0"></span>**2.7.8 Build Executable**

<span id="page-115-1"></span>**2.7.8.1 Description**

116 of 520

Aggregates [Generate OS](#page-469-1) 1 Aggregates [Generate RTE](#page-466-0) 1 Aggregates [Generate RTE](#page-470-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::ECU::

*Brief Description* High Level view showing how to build an AUTOSAR ECU software. *Description* There are many possibilities how to run the configuration of the

different modules in detail (see the detailed use cases for the

generic task to generate local calibration support data.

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

**Table 2.35: Generate BSW and RTE**

<span id="page-115-2"></span>**[TR\_METH\_01093] Building [ECU Executable](#page-496-2)** d After BSW and RTE have been generated, all the source code is compiled and linked along with all the applications,

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

This overall use case shows the generation of RTE, OS and Memory Mapping explicitly, for the other modules it shows as an example the generic task required for link time configuration of the modules plus the

Integrate Software for ECU

configuration classes).

AUTOSAR CP Release 4.3.1

Executable

1

Atomic Software Component Implementation

«input»

0..\*

«output»

«output»

«output» <sup>1</sup>

Document ID 068: AUTOSAR\_TR\_Methodology

0..\*

A2L File

BSW Module Implementation Extension

Map of the ECU Executable

«output» 1

1

0..1

 «output» 1

«input»

libraries, object code etc. to build the [ECU Executable](#page-496-2). The details of the various compiling and linking options are explained in the chapters [2.7.9.1,](#page-118-0) [2.7.9.2,](#page-122-0) [2.7.9.3](#page-124-0)

> ECU Executable

RTE Postbuild Variants Dataset

«input»

**Figure 2.50: Build Executable**

— AUTOSAR CONFIDENTIAL —

«output» 1

ECU Object Code ECU

«input»

Measure Resources

Generate A2L

and [2.7.9.4.](#page-128-0) c*[\(RS\\_METH\\_00006,](#page-36-0) [RS\\_METH\\_00042,](#page-37-9) [RS\\_METH\\_00038\)](#page-37-13)*

Source Code Generate

«output» 1..\* 1..\* «input»

«input»

Generate RTE Postbuild Dataset

«input»

1

0..1

Generation of the executable for Postbuild Configuration Data is not modeled here.

«input»

ECU Configuration Values

«input»

<span id="page-116-0"></span>**2.7.8.2 Workflow**

0..1

117 of 520

0..1

Compile ECU

Build Action Manifest

0..1

0..1 «input»

AUTOSAR CP Release 4.3.1

*Activity* **Build Executable**

Aggregates [Compile ECU](#page-472-0)

Aggregates [Generate RTE](#page-475-1)

Aggregates [Measure Re-](#page-478-1)

Predecessor [Generate BSW](#page-115-3)

<span id="page-117-0"></span>**2.7.9 Configuration Classes**

ration classes are categorized as below

freedom regarding the configuration.

even post-build time.

• link time

more.

118 of 520

• pre-compile time

• post-build time

Aggregates [Generate A2L](#page-477-0) 1 Aggregates [Generate ECU Ex-](#page-474-0)

*Relation Type Related Element Mul. Note*

[Source Code](#page-472-0)

[Postbuild Dataset](#page-475-1)

[ecutable](#page-474-0)

[sources](#page-478-1)

[and RTE](#page-115-3)

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::ECU::

*Description* Describes how to build one executable and related artifacts (A2L file)

starting from the source code (and delivered object code).

1

1

1

1

1

**Table 2.36: Build Executable**

The development of BSW modules involve the following development cycles: compiling, linking and downloading of the executable to ECU memory. Configuration of parameters can be done in any of these process-steps: pre-compile time, link time or

According to the process-step that does the configuration of parameters, the configu-

The configuration in different process-steps has some consequences for the handling of ECU configuration parameters. If a configuration parameter is defined as precompile time, after compilation this configuration parameter can not be changed any

Or if a configuration parameter is defined at post-build time the configuration parameter has to be stored at a known memory location. Also, the format in which the BSW module is delivered determines in what way parameters are changeable. A source code delivery or an object code delivery of a BSW module has different degrees of

The configuration class of a parameter depends on the chosen implementation variants of the BSW module it belongs to. However once the module is implemented, the

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-117-1"></span>Integrate Software for ECU

AUTOSAR CP Release 4.3.1

configuration class for each of the parameters is fixed. Choosing the right implementation variant for a module depends on the type of application and the design decisions

Different configuration classes can be combined within one module. For example, for post-build time configurable BSW implementations only a subset of the parameters might be configurable post-build time. Some parameters might be configured as pre-

• .hex (A binary file that can be downloaded to an ECU , but it can not execute by

• .c (A C-source file containing either source code or configuration data.)

<span id="page-118-1"></span>**[TR\_METH\_01115] A mix of parameters with different configuration classes within a BSW module is allowed** d In a real implementation of a BSW module all configuration parameters are most likely not in the same configuration class. I.e it will be a mix of parameters with different configuration classes within a BSW module. c

<span id="page-118-2"></span>**[TR\_METH\_01095] Configuration Class: Pre-compile Time** d ([TPS\_ECUC\_01031], see [\[11\]](#page-15-10)) This type of configuration is a standalone configuration done before compiling the source code. That means parameter values for those configurable elements are selected before compiling and will be effective after compilation time. The value of the configurable parameter is decided in earlier stage of software development process and any changes in the parameter value calls for a re-compilation. The contents of pre-compile time parameters can not be changed at the subsequent development steps like link time or post-build time. c

<span id="page-118-3"></span>**[TR\_METH\_01096] Generating header files only** d The first approach is to generate a [BSW Module Configuration Header File](#page-510-0), then compile the module core code

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

taken by the module implementer.

*[\(RS\\_METH\\_00003,](#page-34-0) [RS\\_METH\\_00004\)](#page-34-1)*

*[\(RS\\_METH\\_00004,](#page-34-1) [RS\\_METH\\_00062\)](#page-38-9)*

**2.7.9.1.1 Description**

119 of 520

<span id="page-118-0"></span>**2.7.9.1 Configuration Class: Pre-compile Time**

The work breakdown structure shows two approaches:

File formats used for describing the configuration classes:

• .arxml (An xml file standardized by AUTOSAR.)

• .exe (An executable that can be downloaded to an ECU.)

• .h (A header file for either source code or configuration data.)

• .obj (A object file for either source code or configuration data.)

compile time or link time.

its own.)

AUTOSAR CP Release 4.3.1

using this header file. In this case the module core code is not touched by the BSW

<span id="page-119-0"></span>**[TR\_METH\_01097] Generating header and source files** d An alternative approach, in which the BSW Configuration Generator generates the complete, configuration-specific [BSW Module Configuration Header File](#page-510-0)s plus [BSW Module Completely Generated Source Code](#page-510-1). In this case, no core code

Whenever the decision of parameter value must be taken before the selection of other dependable parameters, pre-compile time configuration is the right choice. For example, the algorithm choice for CRC initial checksum parameter is based on the selection of CRC type (CRC16 or CRC32). When CRC16 is selected, there will be increase in processing time but reduction in memory usage. Whereas when CRC32 is selected, there will be decrease in processing time but increase in memory usage. The correct choice should be made by the implementer before compilation of source code based

• Configure the number of memory tables and block descriptor table of NVRAM

• Enable the macro for the development error tracing of the software modules.

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Sample cases where pre-compile time configuration can be adopted are:

Configuration Generator. c*()*

Both approaches are equally valid.

on the requirement and resource availability.

exist. c*()*

manager.

AUTOSAR CP Release 4.3.1

No existence of unbound Pre-Compile time variation points. Link-time and postbuild variation points may still be unbound.

Basic Software Module Object Code

1..\*

«input»

1

1

Link ECU Code after Precompile Configuration

«output»

1

ECU Executable

Document ID 068: AUTOSAR\_TR\_Methodology

Compile Configured BSW

Compile Generated BSW

«output»

«output»

«input»

«input»

All Pre-compile time variation points are bound.

BSW Module Completely Generated Source Code

1

BSW Module Configuration Header File

1

1

1

1

1

1

«input»

«input»

Basic Software Module Core Source Code

<span id="page-120-0"></span>**Figure 2.51: Pre-compile time configuration overview**

Further description of the PreCompile binding time can be found in Section [2.16.3.6.](#page-171-0)

— AUTOSAR CONFIDENTIAL —

**2.7.9.1.2 Workflow**

Source code is completely generated

1

1

«input»

«input»

Only Configuration header is generated

Generate BSW Source Code

Possible existence of unbound Pre-Compile time variation points.

«output»

«output»

«output»

Generate BSW Precompile Configuration Header

Possible existence of unbound Pre-Compile time variation points.

ECU Configuration Values

AUTOSAR CP Release 4.3.1

Generate BSW Source Code

> Compile Generated BSW

Link ECU Code after Precompile Configuration

configuration done before compiling the source code. That means parameter values for those configurable elements are defined before compiling and will be effective after compilation time. The value of the configurable parameter is decided in an earlier stage of software development process and any changes in the parameter value calls for a re-compilation. The contents of pre-compile time parameters cannot be changed at the subsequent development steps like link time or

Do Pre Compile Configuration

*Activity* **Do Pre Compile Configuration**

*Brief Description*

122 of 520

Pre Compile Conf

post-build time.

*Relation Type Related Element Mul. Note*

[ured BSW](#page-501-0)

[ated BSW](#page-503-0)

[Source Code](#page-504-0)

[Precompile Con](#page-503-1)[figuration Header](#page-503-1)

[after Precompile](#page-507-0) [Configuration](#page-507-0)

Aggregates [Compile Config-](#page-501-0)

Aggregates [Compile Gener-](#page-503-0)

Aggregates [Generate BSW](#page-503-1)

Aggregates [Generate BSW](#page-504-0)

Aggregates [Link ECU Code](#page-507-0)

Compile Configured BSW

«nesting»

Generate BSW Precompile Configuration Header

«nesting»

«nesting»

«nesting»

«nesting»

**Figure 2.52: Pre compile time configuration activities**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::ECU::

1

1

1

1

1

**Table 2.37: Do Pre Compile Configuration**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

*Description* [from ecuc sws 1031] This type of configuration is a standalone

AUTOSAR CP Release 4.3.1

<span id="page-122-0"></span>**2.7.9.2 Configuration Class: Link Time**

*[RS\\_METH\\_00062\)](#page-38-9)*

c*()*

**2.7.9.2.1 Description**

<span id="page-122-2"></span>external references. c*()*

Management.

123 of 520

<span id="page-122-1"></span>**[TR\_METH\_01098] Configuration Class: Link Time** d ([TPS\_ECUC\_01032], see [\[11\]](#page-15-10)) This type of configuration is done for the BSW module during link time. That means the object code of the BSW module receives parts of its configuration from another object code file or it is defined by linker options. Link time parameters are typically used when delivering object code to the integrator. c*[\(RS\\_METH\\_00004,](#page-34-1)*

This configuration class provides a modular approach to the configuration process. A separate module will handle the configuration details and those parameter values will

<span id="page-122-3"></span>**[TR\_METH\_01099] Generation and compilation of BSW Configuration Code** d The first step is to [Generate BSW Configuration Code](#page-461-0), which produces the [BSW](#page-511-0) [Module Configuration Data Source Code](#page-511-0) and the [BSW Module Configu](#page-510-0)[ration Header File](#page-510-0). These are compiled along with the [Basic Software Mod](#page-425-2)[ule Core Header](#page-425-2) into the [BSW Module Configuration Data Object Code](#page-511-1).

<span id="page-122-4"></span>**[TR\_METH\_01100] Definition of configuration data** d The configuration parameter data is defined in a common header file [Basic Software Module Core Header](#page-425-2) and included by both [Basic Software Module Core Source Code](#page-426-1) and [BSW](#page-511-0) [Module Configuration Data Source Code](#page-511-0). The module source file needs this header file to resolve the references and module configuration source file will need it in

**[TR\_METH\_01101] Separate compilation of module source and configuration file** d Both module source file and module configuration source file are compiled separately to generate [Basic Software Module Object Code](#page-428-2) and [BSW Module Config-](#page-511-1)

<span id="page-122-6"></span>**[TR\_METH\_01102] Linking process** d During the linking process, the configuration data will be available to [Basic Software Module Object Code](#page-428-2) by resolving the

**[TR\_METH\_01103] Re-generation in case of configuration value changes** d When the values of configuration parameters change the [Basic Software Module Ob-](#page-428-2)

• Unique channel identifier configured for the respective instance of the Network

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-122-5"></span>order to cross check the declaration of data type against the definition. c*()*

[uration Data Object Code](#page-511-1) respectively. c*()*

• Initial value and invalid value of signal

[ject Code](#page-428-2) needs to be re-generated. c*[\(RS\\_METH\\_00004\)](#page-34-1)*

Sample cases where Link time configuration can be adopted are:

be made available to the other modules during the linking process.

AUTOSAR CP Release 4.3.1

Basic Software Module Object Code 1..\*

«input»

Possible existence of unbound Link time variation points.

> BSW Module Configuration Data Object Code

«output» 1

1..\*

«input»

Link ECU Code during Link Time Configuration

ECU Executable

Document ID 068: AUTOSAR\_TR\_Methodology

 «output» 1

• Logical handle of CAN network.

• Definition of ComFilterAlgorithm.

• Handle for CAN interface.

nal.

**2.7.9.2.2 Workflow**

ECU Configuration Values

124 of 520

1 «input»

Basic Software Module Core Header

1

1

Basic Software Module Core Source Code

> Generate BSW Configuration Code

• Identifier and type of Hardware Reception Handle and Hardware Transmission

• COM callback function to indicate RTE about the reception of an invalidated sig-

Compile Unconfigured

Compile BSW Configuration Data

No existence of unbound Link time variation points. Postbuild variation points may still be unbound.

All Link time variation points are bound.

No existence of unbound Link time variation points. Unbound Post-build variation points may still exist.

BSW

1 «input» «output» 1

«input»

1 «input»

1

<span id="page-123-0"></span>**Figure 2.53: Overview Link Time Configuration**

— AUTOSAR CONFIDENTIAL —

Further description of the LinkTime binding time can be found in Section [2.16.3.8.](#page-171-2)

«input»

BSW Module Configuration Header File

«output» 1

«input»

«output»

1

BSW Module Configuration Data Source Code

AUTOSAR CP Release 4.3.1

Do Link Time Configuration

*Activity* **Do Link Time Configuration**

*Relation Type Related Element Mul. Note*

[ured BSW](#page-500-0)

[Code](#page-461-0)

Aggregates [Compile BSW](#page-502-0)

Aggregates [Compile Unconfig-](#page-500-0)

Aggregates [Generate BS](#page-461-0)

Aggregates [Link ECU Code](#page-508-0)

<span id="page-124-0"></span>**2.7.9.3 Configuration Class: Post-build Time**

*Brief Description*

125 of 520

Link Time Conf

[Configuration Data](#page-502-0)

[W Configuration](#page-461-0)

[during Link Time](#page-508-0) [Configuration](#page-508-0)

Compile Unconfigured BSW

> Link ECU Code during Link Time Configuration

Compile BSW Configuration Data

module during link time. That means the object code of the BSW module receives parts of its configuration from another object code file or it is defined by linker options. Link time parameters are typically

Generate BSW Configuration Code

«nesting»

**Figure 2.54: Link time configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::ECU::

*Description* [from ecuc sws 1032] This type of configuration is done for the BSW

used when delivering object code to the integrator.

1

1

1

1

**Table 2.38: Do Link Time Configuration**

<span id="page-124-1"></span>**[TR\_METH\_01104] Configuration Class: Post-build Time** d ([TPS\_ECUC\_04006], see [\[11\]](#page-15-10)) This type of configuration is possible after building the BSW module or the ECU software. The BSW module gets the parameters of its configuration by download-

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

«nesting»

«nesting»

«nesting»

AUTOSAR CP Release 4.3.1

ing a separate file to the ECU memory, avoiding a re-compilation and re-build of the

<span id="page-125-0"></span>**[TR\_METH\_01105] Generate BSW Postbuild Configuration Code** d In order to make the post-build time re-configuration possible, the re-configurable parameters shall be stored at a known memory location of the ECU memory. In this approach the [Basic](#page-426-1) [Software Module Core Source Code](#page-426-1) is compiled and linked independently of its configuration data. The BSW Configuration Generator generates the configuration data as [BSW Module Configuration Data Source Code](#page-511-0) that is compiled

The generation of the post-build configuration is a process that can be done multiple times. The first time it is done during the creation of the initial ECU configuration which includes the generation of both [ECU Executable](#page-496-2) and [BSW Module Config](#page-512-0)[uration Data Loadable to ECU Memory](#page-512-0) binary files. This approach is shown in Figure [2.55.](#page-126-0) After this, the post-build configuration may be updated (the updates usually originate from the [ECU Extract](#page-346-1)) separately from the [ECU Executable](#page-496-2) as

many times as needed according to the process shown in Figure [2.56.](#page-127-0)

Sample cases where post-build time configuration can be adopted are:

• COM transmission mode, transmission mode time offset and time period

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

BSW module. c*[\(RS\\_METH\\_00004,](#page-34-1) [RS\\_METH\\_00062\)](#page-38-9)*

and linked independently of the core source code. c*()*

• CAN driver baudrate and propagation delay

• Enabling/disabling signal transmission

• Identifiers of the CAN frames

• Frame packing

• Signal gateway

126 of 520

• LIN/FlexRay schedule

**2.7.9.3.1 Description**

AUTOSAR CP Release 4.3.1

BSW Module Configuration Data Object Code

1..\*

«input»

«output»

1

Link ECU Code during Post-Build Time

> BSW Module Configuration Data Loadable to ECU Memory

Compile BSW Configuration Data

«input» «output» <sup>1</sup>

**2.7.9.3.2 Workflow**

1 «input»

Generate BSW Postbuild

Compile Unconfigured

BSW

«input»

Basic Software Module Core Header

1

1

Basic Software Module Core Source Code

127 of 520

1 «input» Configuration Code BSW Module

«output»

«output» 1

1

Configuration Header File

1

1

«input»

BSW Module Configuration Data Source Code

«input»

Basic Software Module Object Code

<span id="page-126-0"></span>**Figure 2.55: Overview of initial Post-Build Configuration**

— AUTOSAR CONFIDENTIAL —

«output» 1

0..\* «input»

> Generate ECU

Possible existence of unbound Post-build time variation points.

Executable ECU Executable

Document ID 068: AUTOSAR\_TR\_Methodology

1

«output»

ECU Configuration Values

AUTOSAR CP Release 4.3.1

BSW Module Configuration Data Object Code

«output» 1

Link ECU Code during Post-Build Time

> BSW Module Configuration Data Loadable to ECU Memory

«output»

1..\*

«input»

1

Compile BSW Configuration Data

Possible existence of unbound Post-build time variation points.

> Link ECU Code during Post-Build Time

Generate ECU Executable

Document ID 068: AUTOSAR\_TR\_Methodology

ECU Configuration Values

> Basic Software Module Core Header

128 of 520

1

Generate BSW Postbuild

Configuration Code BSW Module

«output» 1 «input» 1 1

«output»

1

Configuration Header File

«input»

«input»

BSW Module Configuration Data Source Code

1

«input»

<span id="page-127-0"></span>**Figure 2.56: Update of the Post-Build Configuration**

Compile BSW Configuration Data

«nesting»

«nesting»

Further description of the PostBuild binding time can be found in Section [2.16.3.9.](#page-172-0)

«nesting» «nesting»

Compile Unconfigured BSW

**Figure 2.57: Work Flow for Post-Build Configuration**

— AUTOSAR CONFIDENTIAL —

«nesting»

Do Post Build Configuration

Generate BSW Postbuild Configuration Code

AUTOSAR CP Release 4.3.1

*Activity* **Do Post Build Configuration**

*Brief Description*

Post Build Conf

[Configuration Data](#page-502-0)

[Postbuild Configu-](#page-507-1)

[during Post-Build](#page-509-1)

data without re-building the entire executable. c*[\(RS\\_METH\\_00062\)](#page-38-9)*

module. *Relation Type Related Element Mul. Note*

[ured BSW](#page-500-0)

[ration Code](#page-507-1)

[ecutable](#page-474-0)

[Time](#page-509-1)

Aggregates [Compile BSW](#page-502-0)

Aggregates [Compile Unconfig-](#page-500-0)

Aggregates [Generate BSW](#page-507-1)

Aggregates [Generate ECU Ex-](#page-474-0)

Aggregates [Link ECU Code](#page-509-1)

**2.7.9.4.1 Description**

*[\(RS\\_METH\\_00062\)](#page-38-9)*

129 of 520

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::ECU::

1

1

1

1

1

**Table 2.39: Do Post Build Configuration**

<span id="page-128-1"></span>**[TR\_METH\_01108] Generating multiple post-build configuration variants** d In this use case, the BSW Configuration Generator generates two or more variants of configuration parameters within [BSW Module Configuration Header File](#page-510-0)s and [BSW Module Configuration Data Source Code](#page-511-0). The configuration data is compiled and linked together with the [Basic Software Module Core Source](#page-426-1) [Code](#page-426-1). The resulting ECU Executable includes all configuration variants as well as the source code of the BSW module. I.e. it is not possible to exchange the configuration

<span id="page-128-2"></span>**[TR\_METH\_01150] Including different post-build variants** d Different post-build variants are included in the configuration by specifying different variation points which shall be bound at post-build time. This can be done regardless of the configuration class, as shown in the notes of [2.51,](#page-120-0) Figure [2.53](#page-123-0) and Figure [2.55.](#page-126-0) c

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-128-0"></span>**2.7.9.4 Handling of different post-build variants in configuration classes**

building the BSW module or the ECU software. The BSW module gets the parameters of its configuration by downloading a separate file to the ECU memory, avoiding a re-compilation and re-build of the BSW

*Description* [from ecuc sws 4006] This type of configuration is possible after

AUTOSAR CP Release 4.3.1

<span id="page-129-0"></span>**2.8 Components and Services**

This use case focuses on the activities required to use and configure AUTOSAR Ser-

<span id="page-129-4"></span>**[TR\_METH\_02000] Use of AUTOSAR Services** dAtomic Software Components can use AUTOSAR Services. In order to do so, two things have to be defined on the VFB

• The ports which are to be connected to the Service during ECU integration (this is a sub-task of [Define VFB Application Software Component](#page-245-1)). The port

• The needs to configure the Service (for example NvM blocks or symbolic names for diagnostic events) from the perspective of the single Software Component (this is a sub-task of [Define Atomic Software Component Inter-](#page-355-1)

The service ports have impact on the component API just like any other port, so there is no difference between service ports and "normal" ports with respect to API generation.

When the Application Software Components are mapped to an ECU their description is put into the corresponding [ECU Extract](#page-346-1). These activities belong to the System

As part of the ECU integration, additional artifacts are generated to connect the service ports over the RTE: [Service Component Description](#page-482-2)s, including their mapping to the Basic Software Modules, and the connectors between their ports and the service

The use case shows also the creation of ECU configuration of the corresponding Basic Software Module (e.g. DEM, DCM, Watchdog Manager etc.). This must be done with respect to the service ports and the Service Needs of all Application Software Components connected to the corresponding Service Component (the diagram shows

Figure [2.58](#page-130-0) shows the work sequence assumed for this use case. The next two figures [2.59](#page-132-0) and [2.60](#page-134-0) show the tasks and work products of the method library involved in

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

vices. It is therefore a subset of the overall use case (see [2.1\)](#page-41-1).

interfaces used for service ports should be standardized.

domain (see [2.5.6\)](#page-87-1) and are not explicitly shown in this use case.

ports of the Application Software Components.

only the configuration activity of diagnostics as an example).

the activities on the VFB and Component resp. the ECU level.

<span id="page-129-1"></span>**2.8.1 Purpose**

<span id="page-129-2"></span>**2.8.2 Description**

and Software Component level:

[nal Behavior](#page-355-1).)

<span id="page-129-3"></span>**2.8.3 Workflow**

130 of 520

c*[\(RS\\_METH\\_00002,](#page-33-0) [RS\\_METH\\_00033\)](#page-37-12)*

AUTOSAR CP Release 4.3.1

Define VFB Application Software Component

Define Atomic Software Component Internal Behavior

+Add Service Needs to Atomic Component

+Re-generate Contract Header Files with Service Intefaces

+Add Service Ports to Atomic Software Component

«nesting»

«nesting»

+Re-Implement Atomic Software Component with Service Ports

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

Generate Atomic Software Component Contract Header Files

Implement Atomic Software Component

Generate Base Ecu Configuration

Generate BSW Source Code

Create Service Component

Generate RTE

Document ID 068: AUTOSAR\_TR\_Methodology

Components and Services

«nesting»

131 of 520

«nesting»

Add Service Ports and Service Needs

<span id="page-130-0"></span>**Figure 2.58: Use Case: Components and Services**

— AUTOSAR CONFIDENTIAL —

Connect and Configure Service Module on ECU

«predecessor»

AUTOSAR CP Release 4.3.1

*Process Pattern* **Components and Services**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Components and Services

*Brief Description* This use case focuses on the activities required to use and configure

*Description* Atomic Software Components can use AUTOSAR Services. In order to

"normal" ports with respect to API generation.

(Methodology Overview).

Software Component.

Methodology Overview).

connected to that Service.

[and Service Needs](#page-133-0)

[figure Service](#page-134-1) [Module on ECU](#page-134-1)

*Relation Type Related Element Mul. Note*

Aggregates [Add Service Ports](#page-133-0)

Aggregates [Connect and Con-](#page-134-1)

132 of 520

Appplication Software Components.

1

1

**Table 2.40: Components and Services**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR Services. It is therefore a subset of the overall use case

do so, two things have to be defined: The ports which are to be connected to the Service during ECU integration and in addition the needs to configure the Service (for example NvM blocks or symbolic names for diagnostic events) from the perspecive of the single

The service ports have impact on the component API just like any other port, so there is no difference between service ports and

Afterwards the Application Software Components are mapped to an ECU and their description is put into the corresponding ECU extract (deliverable Complete ECU Description). These activities belong to the system domain and are not explictly shown in this use case (see

As part of the ECU integration, additional artifacts are generated to connect the service ports over the RTE: Service Component

Descriptions, including their mapping to the Basic Software Modules, and the connectors between their ports and the service ports of the

The ECU configuration of the Basic Software Module (e.g. DEM, DCM, Watchdog Manager etc.) is then created with respect to the service ports and the SeviceNeeds of the Application Software Components

AUTOSAR CP Release 4.3.1

Generate Atomic Software Component Contract

Document ID 068: AUTOSAR\_TR\_Methodology

Define VFB Application Software Component

> Define Atomic Software Component Internal Behavior

<span id="page-132-0"></span>Implement Atomic Software Component

133 of 520

«output»

«input»

«output»

1

«input» 1

VFB Atomic Application Software Component

1

1

Header Files Software Component Internal

«input»

«input»

«output»

Atomic Software Component

Source Code

**Figure 2.59: Add Service Ports and Service Needs - Detailed view with work products**

— AUTOSAR CONFIDENTIAL —

Application Header File

1

VFB Atomic Software Component

«extends»

Behavior

1

1

«output»

1

<span id="page-133-0"></span>AUTOSAR CP Release 4.3.1

*Activity* **Add Service Ports and Service Needs**

*Relation Type Related Element Mul. Note*

[Behavior](#page-355-1)

[Component](#page-245-1)

[nent](#page-366-0)

[Software Com](#page-355-1)[ponent Internal](#page-355-1)

[plication Software](#page-245-1)

[Software Com](#page-360-1)[ponent Contract](#page-360-1) [Header Files](#page-360-1)

[Software Compo-](#page-366-0)

Aggregates [Define Atomic](#page-355-1)

Aggregates [Define VFB Ap-](#page-245-1)

Aggregates [Generate Atomic](#page-360-1)

Aggregates [Implement Atomic](#page-366-0)

134 of 520

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Components and Services

*Description* Atomic Software Components can use AUTOSAR Services. In order to do so, two things have to be defined:

ports should be standardized.

"normal" ports with respect to API generation.

**Table 2.41: Add Service Ports and Service Needs**

— AUTOSAR CONFIDENTIAL —

• The ports which are to be connected to the Service during ECU integration (this is a sub-task of Define VFB Application Software Component). The port interfaces used for service

• The needs to configure the Service (for example NvM blocks or symbolic names for diagnostic events) from the perspecive of the single Software Component (this is a sub-task of Define

1 Add Service Needs to Atomic

1 Add Service Ports to Atomic Software

1 Re-generate Contract Header Files with

Document ID 068: AUTOSAR\_TR\_Methodology

Atomic Software Component Internal Behavior)

The service ports have impact on the component API just like any other port, so there is no difference between service ports and

Component:

Component:

Service Intefaces:

1 Re-Implement Atomic Software Component with Service Ports:

AUTOSAR CP Release 4.3.1

<span id="page-134-1"></span>Generate BSW Source Code

Document ID 068: AUTOSAR\_TR\_Methodology

ECU Configuration Values

1

1

0..1

1

«input»

1

0..1

«output»

Create Service Component

0..1 «input»

Connect Service Component

 «output» 1..\*

0..\*

«input»

*Activity* **Connect and Configure Service Module on ECU**

completeness.

*Relation Type Related Element Mul. Note*

ECU Service Connectors

Configure Diagnostics

Diagnosis is used as an example here.

<span id="page-134-0"></span>«input»

ECU Extract

1

1

1

«input»

«input»

«input»

«input»

1

**products**

135 of 520

*Brief Description*

Generate Base Ecu Configuration

«output»

Service Component Description

0..\*

«output»

«input»

«output»

«inoutput» 1

1

1 «input»

Generate RTE

**Figure 2.60: Connect and Configure Service Module on ECU - Detailed view with work**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Components and Services

*Description* As part of the ECU integration, additional artifacts are generated to

Appplication Software Components.

— AUTOSAR CONFIDENTIAL —

connect the service ports over the RTE: Service Component

Descriptions, including their mapping to the Basic Software Modules, and the connectors between their ports and the service ports of the

The ECU configuration of the Basic Software Module (e.g. DEM, DCM, Watchdog Manager etc.) is then created with respect to the service ports and the SeviceNeeds of the Application Software Components connected to that Service (the diagram shows only the configuration activity of diagnostics as an example). The code gneration of the service module (e.g. DEM, DCM) and of the RTE is shown for

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[Component](#page-449-0)

[Source Code](#page-504-0)

[Ecu Configuration](#page-433-1)

[and Service Needs](#page-133-0)

1

1

1

1

**Table 2.42: Connect and Configure Service Module on ECU**

This use case describes the typical activities required from the creation or update of

The use cases assumes, that calibration parameters are changed in an already existing system, thus the tasks required to define and build a new system are omitted, only the

In addition, the use case includes the (optional) task of updating a set of calibration

As far as AUTOSAR artifacts are involved, this use case can be divided into four major

**[TR\_METH\_02001] [Define Cross-component Calibration Parameters](#page-138-0) activity** d [Define Cross-component Calibration Parameters](#page-138-0): Contains the tasks used to define or update cross-component calibration parameters. These parameters have to be provided via ports by Parameter Components. c

**[TR\_METH\_02002] [Define Local Calibration Parameters](#page-139-0) activity** d [De](#page-139-0)[fine Local Calibration Parameters](#page-139-0): Contains the tasks used to define or update component-local calibration parameters or calibration parameters defined within a BSW module. These parameters are declared within the Internal Behavior of the component (or the BSW module) which uses them. c*[\(RS\\_METH\\_00002,](#page-33-0)*

**[TR\_METH\_02003] [Provide Unique Parameter Names](#page-139-1) activity** d [Provide](#page-139-1) [Unique Parameter Names](#page-139-1): Contains the tasks used to provide unique names for

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

calibration parameters down to the creation or update of the [A2L File](#page-497-2)s.

Aggregates [Create Service](#page-449-0)

Aggregates [Generate BSW](#page-504-0)

Aggregates [Generate Base](#page-433-1)

<span id="page-135-0"></span>**2.9 Calibration Overview**

calibration relevant steps are shown.

parameter values as input for the RTE.

<span id="page-135-1"></span>**2.9.1 Purpose**

<span id="page-135-2"></span>**2.9.2 Description**

<span id="page-135-4"></span>*[\(RS\\_METH\\_00002\)](#page-33-0)*

<span id="page-135-5"></span>*[RS\\_METH\\_00003\)](#page-34-0)*

136 of 520

<span id="page-135-3"></span>activities:

Aggregates [Generate RTE](#page-466-0) 1 Predecessor [Add Service Ports](#page-133-0)

AUTOSAR CP Release 4.3.1

calibration parameters. A Flat Map is used to provide unique names for MCD tools. An [Alias Name Set](#page-201-3) can be provided additionally in cases, where this is not suffi-

<span id="page-136-1"></span>**[TR\_METH\_02004] [Re-generate RTE and Calibration Support](#page-140-2) activity** d [Re-generate RTE and Calibration Support](#page-140-2): Contains the tasks used to regenerate relevant artifacts during ECU integration (before the final build) after an up-

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

cient. c*[\(RS\\_METH\\_00005\)](#page-35-0)*

<span id="page-136-0"></span>**2.9.3 Workflow**

137 of 520

date of calibration parameters. c*[\(RS\\_METH\\_00020\)](#page-36-7)*

Figure [2.61](#page-137-0) shows the work sequence assumed for this use case.

AUTOSAR CP Release 4.3.1

Define VFB Interfaces

Define VFB Composition Component

+Define Calibration Parameters in Internal Behavior

+Define local Calibration Parameters in BSW

Define Atomic Software Component Internal Behavior

Define Partial Flat Map

Define BSW Behavior

Define VFB Parameter Component

Generate ECU Extract

Generate BSW Configuration Code

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

«nesting»

Provide RTE Calibration

Create MC Function Model

Generate Local MC Data Support

Dataset

Document ID 068: AUTOSAR\_TR\_Methodology

Define Alias Names

Generate or Adjust System Flat Map

Calibration Overview

«predecessor»

«nesting»

«predecessor»

«nesting»

«nesting»

«nesting»

«nesting»

138 of 520

Define Local Calibration Parameters

«predecessor»

Define VFB Types

«nesting»

+Define VFB types for Local Calibration

 «nesting» «nesting»

+Define VFB Types for Parameter Interfaces

«nesting» «nesting»

Provide Unique Parameter Names

Re-generate RTE and Calibration Support

Generate ECU Executable

<span id="page-137-0"></span>Generate A2L Generate RTE

**Figure 2.61: Use Case: Calibration Overview**

— AUTOSAR CONFIDENTIAL —

«nesting»

«nesting»

Define Cross-component Calibration Parameters

«nesting»

AUTOSAR CP Release 4.3.1

*Process Pattern* **Calibration Overview**

*Relation Type Related Element Mul. Note*

[ecutable](#page-474-0)

[Support](#page-140-2)

[component Cali](#page-138-0)[bration Parameters](#page-138-0)

[bration Parameters](#page-139-0)

[Parameter Names](#page-139-1)

[E and Calibration](#page-140-2)

*Activity* **Define Cross-component Calibration Parameters**

Components.

[position Compo-](#page-241-1)

[rameter Compo-](#page-247-1)

*Relation Type Related Element Mul. Note*

[nent](#page-241-1)

[faces](#page-252-1)

[nent](#page-247-1)

Aggregates [Define VFB Com-](#page-241-1)

Aggregates [Define VFB Inter-](#page-252-1)

Aggregates [Define VFB Pa-](#page-247-1)

Level::Calibration Overview

*Description* Contains the tasks used to define or update cross-component

Aggregates [Define VFB Types](#page-253-1) 1 Define VFB Types for Parameter

**Table 2.44: Define Cross-component Calibration Parameters**

— AUTOSAR CONFIDENTIAL —

Aggregates [Define Cross-](#page-138-0)

Aggregates [Define Local Cali-](#page-139-0)

Aggregates [Provide Unique](#page-139-1)

Aggregates [Re-generate RT](#page-140-2)

*Brief Description*

139 of 520

Aggregates [Generate A2L](#page-477-0) 1 Aggregates [Generate ECU Ex-](#page-474-0)

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High

*Brief Description* Describe the required steps to update the calibrations data down to an

*Description* This use case shows the typical steps required from an updated design

of calibration parameter values as input for the RTE.

1

1

1

1

<span id="page-138-0"></span>1

1

1

1

**Table 2.43: Calibration Overview**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High

of calibration data down to an update of the A2L file. The use cases assumes, that calibration parameters are changed in an already existing system, thus the steps required to define and build a new system are omitted, only the calibration relevant steps are shown.

In addition, the use case includes the (optional) task of updating a set

calibration parameters. These parameters are provided by Parameter

Interfaces: Use this task to define VFB

Document ID 068: AUTOSAR\_TR\_Methodology

Types for Parameter Interfaces

Level::Calibration Overview

update of the A2L files.

<span id="page-139-0"></span>AUTOSAR CP Release 4.3.1

*Activity* **Define Local Calibration Parameters**

uses them. *Relation Type Related Element Mul. Note*

[Behavior](#page-355-1)

[havior](#page-396-1)

[Map](#page-356-1)

*Activity* **Provide Unique Parameter Names**

sufficient. *Relation Type Related Element Mul. Note*

[Names](#page-187-0)

[System Flat Map](#page-291-1)

[component Cali](#page-138-0)[bration Parameters](#page-138-0)

[bration Parameters](#page-139-0)

[tract](#page-88-2)

[Software Com](#page-355-1)[ponent Internal](#page-355-1)

Aggregates [Define Atomic](#page-355-1)

Aggregates [Define BSW Be-](#page-396-1)

Aggregates [Define Partial Flat](#page-356-1)

Aggregates [Define Alias](#page-187-0)

Aggregates [Generate ECU Ex-](#page-88-2)

Aggregates [Generate or Adjust](#page-291-1)

Predecessor [Define Cross-](#page-138-0)

Predecessor [Define Local Cali-](#page-139-0)

*Brief Description*

*Brief Description*

140 of 520

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High

*Description* Contains the tasks used to define or update component-local (or

Aggregates [Define VFB Types](#page-253-1) 1 Define VFB types for Local Calibration:

**Table 2.45: Define Local Calibration Parameters**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High

*Description* Contains the tasks used to provide unique names for calibration

1

1

1

**Table 2.46: Provide Unique Parameter Names**

— AUTOSAR CONFIDENTIAL —

Level::Calibration Overview

module-local) calibration parameters. These parameters are declared within the Internal Behavior of the component (or BSW module) which

component.

<span id="page-139-1"></span>Local Calibration.

parameters. A Flat Map is used to provide unique names for MCD tools. An Alias Name Set can be provided in cases, where this is not

1 Define Calibration Parameters in Internal Behavior: Use this task to define local calibration parameters as part of the Internal Behavior of a software

1 Define local Calibration Parameters in BSW: Use this task to define local calibration parameters as part of the Internal Behavior of a BSW module.

1 Define (optionally) a Partial Flat Map for one or more delivered components.

Use this task to define VFB types for

1 Use this activity to update the ECU

1 Use this task if parameter names are defined on system level.

Document ID 068: AUTOSAR\_TR\_Methodology

level have changed.

Extract. This includes updating the ECU Flat Map if parameter names on ECU

Level::Calibration Overview

<span id="page-140-2"></span>AUTOSAR CP Release 4.3.1

1 This use case shows the creation of an

that generates also the RTE and

This is only one possibility. It is also possible to create an MC Function Model earlier in the process (as part of the design activities) or later (shortly before

1 Use this task to generate the description of calibration parameters in BSW that are

> Such parameters will be described within the artifact BSW Module Behavior

calibration data that are not handled via

calibration data that are handled over the

calibration as well as local calibration (in SWC and BSW) that needs emulation

Document ID 068: AUTOSAR\_TR\_Methodology

a result of ECU configuration.

1 Use this task to generate support for

This includes cross-component

support by the RTE.

calibration support data.

the A2L is generated).

Extension.

the RTE.

RTE.

MC Function Model as part of the activity

*Activity* **Re-generate RTE and Calibration Support**

parameters. *Relation Type Related Element Mul. Note*

[tion Model](#page-464-0)

[W Configuration](#page-461-0)

[C Data Support](#page-462-1)

[bration Dataset](#page-431-2)

[Parameter Names](#page-139-1)

Aggregates [Generate RTE](#page-466-0) 1 Use this task to generate support for

1

1

**Table 2.47: Re-generate RTE and Calibration Support**

This use case gives a comprehensive view on the tasks required to define, configure and generate header files for memory mapping and for the compiler abstraction related

— AUTOSAR CONFIDENTIAL —

to memory aspects. The underlying concepts are specified in [\[12\]](#page-15-11) and [\[13\]](#page-15-12).

[Code](#page-461-0)

Aggregates [Create MC Func-](#page-464-0)

Aggregates [Generate BS](#page-461-0)

Aggregates [Generate Local M](#page-462-1)

Aggregates [Provide RTE Cali-](#page-431-2)

Predecessor [Provide Unique](#page-139-1)

<span id="page-140-0"></span>**2.10 Memory Mapping**

<span id="page-140-1"></span>**2.10.1 Purpose**

141 of 520

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High

*Description* Contains the tasks used to re-generate relevant artifacts during ECU

integration (before the final build) after an update of calibration

Level::Calibration Overview

AUTOSAR CP Release 4.3.1

<span id="page-141-2"></span>**[TR\_METH\_02005] Memory sections for data and code** d AUTOSAR basic software as well as application software use a standardized preprocessor mechanism in order to define memory sections for their data and code as well as compiler memory classes[2](#page-141-3) defined globally or per section. The goal of this mechanism is to maintain the compiler specific statements and the ECU specific mappings separately from the main code. c

With AUTOSAR it is possible to derive (i.e. generate) the content of these header files from XML artifacts. This use case shows how the required artifacts and tasks are

Figure [2.62](#page-142-0) shows the work sequence assumed for this use case. The next figures [2.63](#page-143-0)

Note that this use case ends with compilation of the code. The assignment of memory sections to the actual hardware (which is typically done by the configuration of the

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

and [2.64](#page-144-0) show the involved tasks and work products of the method library.

linker) is currently not considered to be part of the AUTOSAR methodology.

<span id="page-141-3"></span><sup>2</sup>This determines far and near addressing on certain platforms.

*[\(RS\\_METH\\_00002,](#page-33-0) [RS\\_METH\\_00003,](#page-34-0) [RS\\_METH\\_00004,](#page-34-1) [RS\\_METH\\_00038\)](#page-37-13)*

<span id="page-141-0"></span>**2.10.2 Description**

related.

142 of 520

<span id="page-141-1"></span>**2.10.3 Workflow**

AUTOSAR CP Release 4.3.1

Define Memory Addressing Modes

Generate Compiler Configuration

Generate BSW Memory Mapping Header

> Compile BSW Core Code

Compile ECU Source

Document ID 068: AUTOSAR\_TR\_Methodology

Code

Memory Mapping Overview

«nesting»

«nesting»

«nesting»

«nesting»

143 of 520

Configure Memmap Allocation

«nesting»

«nesting»

«nesting»

«nesting»

Configure Compiler Memory Classes

<span id="page-142-0"></span>Compile Atomic Software Component

Generate SWC Memory Mapping Header

**Figure 2.62: Use Case: Memory Mapping**

— AUTOSAR CONFIDENTIAL —

«nesting»

AUTOSAR CP Release 4.3.1

Basic Software Module Implementation Description

+DependencyOnArtifact 1

BSW Module Preconfigured Configuration

+MemorySections

1..\*

1..\*

0..\*

+MemMapAddressingModeSet

Compile Atomic Software Component

Compile BSW Core Code

Per BSW module/cluster and build environment.

«input»

«input»

+MemorySections 1

Compile ECU Source

Document ID 068: AUTOSAR\_TR\_Methodology

Code

«input»

«input»

«input»

Define Memory Addressing Modes

«input»

 «output» +MemMapAllocation 1

> Generate BSW Memory Mapping Header

«input»

+moduleDescription 0..1

+MemMapAllocation

«input»

+MemMapAddressingModeSet

+MemMapAddressingModeSet 1..\*

+MemMapAddressingModeSet

1..\*

«output»

«input»

«input»

«input»

«output»

+BSW\_MemMap

1

Standard Header Files 1

<span id="page-143-0"></span>**Figure 2.63: Memory Mapping - Detailed view with work products**

— AUTOSAR CONFIDENTIAL —

1

1

1

Configure Memmap Allocation

Per build environment.

«input»

1

«input»

Per compiler platform

«input»

ECU Configuration Values

Generate SWC Memory Mapping Header

+SwAddrMethod 1..\*

+SwAddrMethods 0..\*

«output»

+MemMapAllocation

«input»

+SWC\_MemMap

1

«input»

+RteImplementationRef 0..1

Per component and build environment.

144 of 520

«input»

VFB Types

Atomic Software Component Implementation

+SwAddrMethod 1..\*

1

+MemorySections 0..\*

+MemorySections

AUTOSAR CP Release 4.3.1

Basic Software Module Implementation Description

+MemorySections 1..\*

Compile Atomic Software Component

Compile BSW Core Code

Compile ECU Source

Code

Document ID 068: AUTOSAR\_TR\_Methodology

BSW Module Preconfigured Configuration

«output»

+ModuleDescription

+CompilerMemClassConfiguration 1..\*

+MemMap config for compiler memclasses 1..\*

«input»

«input»

Generate Compiler Configuration

1

<span id="page-144-0"></span>**Figure 2.64: Compiler Configuration - Detailed view with work products**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Memory Mapping Overview

*Description* Overview of the work sequence for defining and configuration of

1

1

— AUTOSAR CONFIDENTIAL —

memory sections.

[Software Compo-](#page-367-1)

1

«input»

1 «input»

«input»

«input»

Standard Header Files

«output»

+Compiler\_Cfg

Configure Compiler Memory Classes

> ECU Configuration Values

> > 0..1

0..1

+RteImplementationRef

«input»

*Activity* **Memory Mapping Overview**

*Relation Type Related Element Mul. Note*

[nent](#page-367-1)

[Core Code](#page-404-1)

Aggregates [Compile Atomic](#page-367-1)

Aggregates [Compile BSW](#page-404-1)

«input»

«input»

Per compiler platform

+MemorySections 0..\*

VFB Types

+SwAddrMethod 1..\*

Atomic Software Component Implementation

Per build environment.

*Brief Description*

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[Classes](#page-198-0)

[cation](#page-191-0)

[Header](#page-193-0)

[Header](#page-196-0)

communication flow in an AUTOSAR Architecture. [\[14\]](#page-15-13)

<span id="page-145-5"></span>to be protected at runtime against communication link faults.

using the plain RTE API. c*[\(RS\\_METH\\_00005\)](#page-35-0)*

[Configuration](#page-199-1)

[Source Code](#page-472-0)

[piler Memory](#page-198-0)

[Memmap Allo-](#page-191-0)

[Addressing Modes](#page-189-1)

[Memory Mapping](#page-193-0)

[Memory Mapping](#page-196-0)

1

1

1

1

1

1

1

**Table 2.48: Memory Mapping Overview**

This Activity provides a rough outline of the creation of E2E Protection to secure

E2E Protection mechanisms are needed when safety related data exchanges need

**[TR\_METH\_02006] E2E Protection** d The E2E Protection in AUTOSAR is realized as an E2E Transformer Module [\[14\]](#page-15-13) which is invoked by the RTE. First of all, the Serializer Transformer serializes the data and then the RTE invokes E2E Transformer to protect the communication. The software component communicates through RTE

<span id="page-145-3"></span>**[TR\_METH\_01153] Configuration and Generation of the E2E Transformer** d According to the generic transformer approach, the E2E Transformer can be configured at the system level (Inter-ECU communication). The generation of the E2E Transformer module is done based on the System Description. No ECU configuration is needed. c

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Aggregates [Compile ECU](#page-472-0)

Aggregates [Configure Com-](#page-198-0)

Aggregates [Define Memory](#page-189-1)

Aggregates [Generate BSW](#page-193-0)

Aggregates [Generate Compiler](#page-199-1)

Aggregates [Generate SWC](#page-196-0)

<span id="page-145-0"></span>**2.11 E2E Protection**

<span id="page-145-1"></span>**2.11.1 Purpose**

<span id="page-145-2"></span>**2.11.2 Description**

<span id="page-145-4"></span>*[\(RS\\_METH\\_00005\)](#page-35-0)*

146 of 520

Aggregates [Configure](#page-191-0)

AUTOSAR CP Release 4.3.1

**[TR\_METH\_01154] [Define E2E Transformer Technology](#page-332-0) Task** d The task [De](#page-332-0)[fine E2E Transformer Technology](#page-332-0) is needed to define all information required for the generation of the E2E transformer module like pre-defined Profiles and state

Figure [2.65](#page-146-4) shows the [Define E2E Transformer Technology](#page-332-0) task which is

1

«performs»

System Engineer

 «output» +E2ETransformerTechnology

1

Document ID 068: AUTOSAR\_TR\_Methodology

Define E2E Transformer Technology

Interaction Layer E2E Transformer

**Figure 2.65: Task Define E2E Transformer Technology**

This use case provides a rough outline of the diagnostics configuration using the Diagnostic Extract Template [\[15\]](#page-15-14). The involved activities and deliverables will be refined

The distributed nature of an AUTOSAR ECU development requires an optimized capturing of information. In particular, diagnostic information (i.e. DEM and DCM configuration) shall be captured only once by the person with the best knowledge and therefore being able to take responsibility better than one centralized individual. ECU configuration is not suitable to be exchanged between partners in an ECU development project. Therefore, AUTOSAR defines the Diagnostic Extract Template that represents a standardized exchange format on diagnostic functionality. The Diagnostic Extract Template allows the decentralized configuration of diagnostic aspects. The basic usage of the Diagnostic Extract Template is the exchange of diagnostic data between the different

— AUTOSAR CONFIDENTIAL —

machine configuration. c*[\(RS\\_METH\\_00005\)](#page-35-0)*

+ISignals 1

<span id="page-146-1"></span>**2.12 Diagnostic Extract**

<span id="page-146-2"></span>**2.12.1 Purpose**

<span id="page-146-3"></span>**2.12.2 Description**

147 of 520

mainly processed in the activity [Design Communication](#page-82-2).

<span id="page-146-4"></span>«input»

based on the experience in the field in next AUTOSAR releases.

<span id="page-146-0"></span>**2.11.3 Workflow**

AUTOSAR CP Release 4.3.1

parties involved in the diagnostic development process to allow the configuration of the DCM and the DEM and to provide the description of corresponding application interfaces to implement diagnostic services and fault handling. In the AUTOSAR Methodology the Diagnostic Extract is represented by the deliverable [Diagnostic Extract](#page-222-2)

**[TR\_METH\_01136] Content of [Diagnostic Extract](#page-222-2)** d The deliverable [Diagnos-](#page-222-2)

<span id="page-147-1"></span>**[TR\_METH\_01137] [Diagnostic Extract](#page-222-2) category** d Depending on the phase in the process, the [Diagnostic Extract](#page-222-2) can have several categories that are repre-

• [Diagnostic Abstract System Description](#page-223-1): This deliverable represents a high-level definition that can be taken as a template for creating concrete [Di-](#page-223-0)

• [Diagnostic System Extract](#page-223-0): This deliverable represents the diagnostic as-

• [Diagnostic ECU Extract](#page-224-2): This deliverable represents the diagnostic as-

<span id="page-147-2"></span>**[TR\_METH\_01138] Decentralized configuration** d The timing and frequency of exchanges and the content in each of these exchanged files is highly dependent on the individual project setup and situation. The Diagnostic Extract Template has been designed to support the decentralized and independent definition of diagnostic requirements that can be linked together at a late point during the development process. The approach of decentralized configuration is met in the Diagnostic Extract Template

• Separation of elements over several physical files: Most elements of the Diagnostic Extract template can be split over several physical files. Therefore, parts of these elements (e.g. certain attributes) can be defined by, for example, an OEM

• Usage of self-contained mappings: Many diagnostic requirements are established by mappings between diagnostic elements (e.g., DTC to DemEvent mapping). However, the "'decentralized configuration"' approach requires that these mappings can be flexibly defined at almost any time within the ECU development process and by any of the involved companies respectively roles. Therefore, the Diagnostic Extract Template defines self-contained mapping elements that have

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

and other parts of these elements by, for example, an ECU supplier.

[agnostic System Extract](#page-223-0)s or [Diagnostic ECU Extract](#page-224-2)s.

[tic Extract](#page-222-2) contains all relevant diagnostics aspects.

• Diagnostic Services (e.g. IOControl, MemoryByAddress)

• Mappings (Service Mappings, Diagnostic Mappings, etc.)

• Diagnostic Event Handling (e.g. events, trouble codes, conditions)

<span id="page-147-0"></span>and its sub-deliverables.

c*[\(RS\\_METH\\_00082\)](#page-39-7)*

c*[\(RS\\_METH\\_00082\)](#page-39-7)*

mainly in two ways:

148 of 520

sented as specialized deliverables:

pects for several ECUs.

pects for a single ECUs.

AUTOSAR CP Release 4.3.1

references to two (or potentially more) diagnostic elements to define a mapping. The usage of the Diagnostic Extract Template will be restricted by the appropriate

application of the "'roles and rights"' concepts in next AUTOSAR releases.

<span id="page-148-0"></span>**[TR\_METH\_01139] Roles** d The relevant activities of the Diagnostic Extract use case are logically grouped to the following roles (see diagram [2.67\)](#page-151-0): Diagnostic Requester, Software Developer and Diagnostic Integrator. Obviously, the OEM acts as a diagnostic requester and the ECU supplier as the diagnostic integrator. Nevertheless, in several situations (e.g. in-house development of application software components), the OEM may act as the diagnostic integrator and performs collecting and merging tasks. c

<span id="page-148-1"></span>**[TR\_METH\_01140] [Develop Diagnostic Abstract System Description](#page-152-0) activity** d The basic workflow for the configuration of the diagnostic aspects may start with the optional activity [Develop Diagnostic Abstract System Descrip](#page-152-0)[tion](#page-152-0). This activity defines diagnostic requirements at abstract level. The resulting [Diagnostic Abstract System Description](#page-223-1) may be used by the following activity as a basis for the [Diagnostic System Extract](#page-223-0) or the [Diagnostic ECU](#page-224-2)

<span id="page-148-2"></span>**[TR\_METH\_01141] Development of diagnostic requirements** d In the activity [De](#page-152-1)[velop Diagnostic Requirements](#page-152-1) the requester of diagnostic data defines the diagnostic interfaces of one or multiple ECUs. The following tasks may be performed:

• Define the required events needed by a specific composition implemented by an

During this activity, several [Develop Diagnostic Requirements](#page-152-1) from different

<span id="page-148-3"></span>**[TR\_METH\_01142] Diagnostic information in the context of SW-C development** d The purpose of the [Diagnostic Extract](#page-222-2) during the development of software components is basically twofold: On the one side the [Diagnostic System Extract](#page-223-0) may serve as a requirement for the software developer. The diagnostic requester can

• Definition of the content of a specific ReadDataByIdentifier which has to be im-

On the other side the application developer has the possibility to provide diagnostic information relevant to the SW-Cs as a part of the [Diagnostic System Extract](#page-223-0) and/or using Service Needs. The Service Needs within the SW-C Description are still to be used along with the [Diagnostic System Extract](#page-223-0) in order to annotate the

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

• Define the UDS services and sub-services supported by the ECUs

parties may be collected and merged. c*[\(RS\\_METH\\_00082\)](#page-39-7)*

• Definition of the events needed for a certain SW-C

c*[\(RS\\_METH\\_00082\)](#page-39-7)*

*[\(RS\\_METH\\_00082\)](#page-39-7)*

[Extract](#page-224-2). c*[\(RS\\_METH\\_00082\)](#page-39-7)*

• Define the values of the DTCs

Application Developer

specify e.g. the following issues:

149 of 520

plemented by a specific SW-C

AUTOSAR CP Release 4.3.1

SW-C ports which are relevant for further mapping and handling as defined by the

<span id="page-149-0"></span>**[TR\_METH\_01143] Integration of diagnostic information** d In activity [Integrate](#page-153-4) [Diagnostic Information](#page-153-4), the integrator receives one or several [Diagnostic](#page-223-0) [System Extract](#page-223-0)s (or [Diagnostic ECU Extract](#page-224-2)s) from the diagnostic requester and from multiple application software or basic software developers. The main goal of the integration activity is to integrate and merge all delivered [Diagnostic Extract](#page-222-2)s so that the configuration of the corresponding basic software modules (DCM, DEM)

Since the AUTOSAR Methodology does not restrict the definition of elements like DIDs, parameters of a UDS service, Events, Sessions, etc. in activity [Integrate Diag](#page-153-4)[nostic Information](#page-153-4) the integrator has to ensure that the complete information is

During the integration activity the following issues and conflicts may be considered:

developer the integrator has to ensure that both are mapped together.

• Some DTCs may already be mapped to events - especially in cases where both come from the same party. But if the DTCs are defined by the OEM and the software components are implemented by other supplier acting as an application

• In some cases, an diagnostic event may be defined multiple times. An diagnostic requester defines the events which shall be implemented by an application developer. A supplier implements a software component which will be used in multiple projects and which also detects this type of error and also defines this same event. Both events may have different naming but the same meaning. The integrator has to detect this redundancy during the integration and merge them

• The diagnostic requester requires a specific ReadDataByIdentifier and an application developer implements it. If the implementation is performed for one specific project only, the application developer may map the DID from the diagnostic requester to the already defined job in their software component. In other cases in which the application developer implements a generic diagnostic job, it will be a task of the diagnostic integrator to merge this information and to map the jobs

After all issues and conflicts are resolved and the inputs are merged, the final complete [Diagnostic ECU Extract](#page-224-2) is produced. Based on this deliverable, the initial configuration of the relevant basic software modules is generated (activity [Integrate](#page-105-3)

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

[Diagnostic System Extract](#page-223-0). c*[\(RS\\_METH\\_00082\)](#page-39-7)*

can be generated (activity [Integrate Software for ECU](#page-105-3)).

• Mapping of DTCs (Diagnostic Trouble Code) to events

• Merge of events

together.

c*[\(RS\\_METH\\_00082\)](#page-39-7)*

[Software for ECU](#page-105-3)).

150 of 520

to the corresponding DID.

• Mapping of services

still valid after merging it. Usually, the following task may be performed:

AUTOSAR CP Release 4.3.1

<span id="page-150-0"></span>**2.12.3 Workflow**

151 of 520

Diagnostic Extract Overview

Develop Diagnostic Abstract System Description

«nesting»

«nesting»

«nesting»

«nesting»

Integrate Software for ECU

**Figure 2.66: Diagnostic Extract Overview**

— AUTOSAR CONFIDENTIAL —

«nesting»

«nesting»

Develop Diagnostic Requirements

Develop Application Software

Develop Basic Software

Document ID 068: AUTOSAR\_TR\_Methodology

Integrate Diagnostic Information

AUTOSAR CP Release 4.3.1

Develop Application Software

Develop Basic Software

Diagnostics Integrator

Diagnostic System Extract

«input»

0..\* «input»

0..\*

«input»

0..\*

«output»

«output» 0..\* «output»

0..\*

0..\*

Integrate Diagnostic Information

Diagnostic Requester Software Developer

Develop Diagnostic Abstract System Description

*Brief Description Description*

152 of 520

Develop Diagnostic Requirements

0..\*

 «output» 1

Diagnostic Abstract System

«output»

+complete DE 0..1

*Process Pattern* **Diagnostic Extract Overview**

*Relation Type Related Element Mul. Note*

[tion Software](#page-67-3)

[tic Abstract System](#page-152-0)

[tic Requirements](#page-152-1)

[tic Information](#page-153-4)

[Software](#page-94-4)

[Description](#page-152-0)

Aggregates [Develop Applica-](#page-67-3)

Aggregates [Develop Basic](#page-94-4)

Aggregates [Develop Diagnos-](#page-152-0)

Aggregates [Develop Diagnos-](#page-152-1)

Aggregates [Integrate Diagnos-](#page-153-4)

Description

Diagnostic ECU Extract

<span id="page-151-0"></span>Integrate Software for ECU

«input»

0..\*

0..\* «output» +complete DE 1..\*

+partially filled DE

«input»

**Figure 2.67: Diagnostic Extract Workflow**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Diagnostic Extract Overview

1

1

1

1

1

Document ID 068: AUTOSAR\_TR\_Methodology

— AUTOSAR CONFIDENTIAL —

0..\* «input»

<span id="page-152-0"></span>AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[for ECU](#page-105-3)

*Relation Type Related Element Mul. Note*

[stract System](#page-223-1)

[Description](#page-223-1)

*Activity* **Develop Diagnostic Requirements**

developer.

*Relation Type Related Element Mul. Note*

[Extract](#page-223-0)

[Extract](#page-224-2)

[Extract](#page-223-0)

Consumes [Diagnostic System](#page-223-0)

Produces [Diagnostic ECU](#page-224-2)

Produces [Diagnostic System](#page-223-0)

ECUs

Produces [Diagnostic Ab-](#page-223-1)

*Activity* **Develop Diagnostic Abstract System Description**

1

level. The resulting Diagnostic Abstract System Description may be used by the following activity as a basis for the Diagnostic System

**Table 2.49: Diagnostic Extract Overview**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Diagnostic Extract Overview

*Description* This activity defines diagnostic requirements at functional/abstract

Extract or the Diagnostic ECU Extract.

**Table 2.50: Develop Diagnostic Abstract System Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Diagnostic Extract Overview

*Description* In this activity the OEM or diagnostic requirer defines the diagnostic

The following tasks may be relevant:

• Define the values of the DTCs

information into one Diagnostic Extract.

0..\*

0..\*

0..\*

— AUTOSAR CONFIDENTIAL —

interfaces of one or multiple ECUs. It may also define some

InternalBehaviors as requirements for the ECU-Supplier or application

• Define the UDS services and sub-services supported by the

• Define the required events needed by a specific composition

Document ID 068: AUTOSAR\_TR\_Methodology

Additionally, the OEM may also collect Diagnostic Extracts from different departments as well as from SW-C developers and merge the

<span id="page-152-1"></span>1

Aggregates [Integrate Software](#page-105-3)

*Brief Description*

*Brief Description*

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

*Activity* **Integrate Diagnostic Information**

generated. *Relation Type Related Element Mul. Note*

[Extract](#page-224-2)

[Extract](#page-223-0)

[Extract](#page-224-2)

and test new software control algorithms for various functions.

Consumes [Diagnostic ECU](#page-224-2)

Consumes [Diagnostic System](#page-223-0)

Produces [Diagnostic ECU](#page-224-2)

<span id="page-153-0"></span>**2.13 Rapid Prototyping**

<span id="page-153-1"></span>**2.13.1 Purpose**

<span id="page-153-2"></span>**2.13.2 Description**

<span id="page-153-3"></span>algorithm under test.

154 of 520

*Brief Description*

[Description](#page-223-1)

[Diagnostic Ab](#page-223-1)[stract System](#page-223-1) <span id="page-153-4"></span>0..\*

**Table 2.51: Develop Diagnostic Requirements**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Diagnostic Extract Overview

*Description* The main goal of this activity is to integrate all parts of the Diagnostic

0..\*

**Table 2.52: Integrate Diagnostic Information**

This use case describes usual activities to enable rapid prototyping in AUTOSAR.

Rapid prototyping can be used during electronic control unit development to evaluate

With Fullpass technology the original ECU is totally replaced by a Rapid Prototyping Unit (RPU). With Bypass technology the original ECU and software stays in the control loop to supports the majority of the control algorithms and interface with sensors, actuators and communication buses: only the specific control algorithm that shall be prototyped is deported into the RPU (external bypass) or even directly executed in the original ECU (internal bypass). Bypass mainly consists in replacing at run time inputs and/or outputs of the original software algorithms by value computed by the prototype

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Description received from the OEM and from the application developer. Based on the complete Diagnostic Extract the initial ECUC can be

0..\* partially filled DE:

1..\* complete DE:

AUTOSAR CP Release 4.3.1

**[TR\_METH\_01132] Definition of a [Rapid Prototyping Scenario](#page-322-3)** d In order to enable rapid prototyping, first of all the initial [Rapid Prototyping Scenario](#page-322-3) is defined (task [Define Rapid Prototyping Scenario](#page-302-1)). After the generation of the [ECU Extract](#page-346-1) the [ECU Extract of Rapid Prototyping Scenario](#page-354-3) should be refined to achieve a complete rapid prototyping scenario (task [Refine Rapid Pro-](#page-479-1)

<span id="page-154-0"></span>**[TR\_METH\_01133] Content of [Rapid Prototyping Scenario](#page-322-3) artifact** d A RPT Scenario consist out of two main aspects: The description of the bypass points and the relation to a hook. A bypass point describes the required preparation of the host ECU. At a bypass point the host ECU shall be capable to communicate with a RPT system in order to support the execution of the rapid prototyping algorithms with the original data calculated by the host system and to replace dedicated results of the host system by the results of the rapid prototyping algorithm. The hook represents the link between a

Obviously, the bypass point and the hook reference aspects like parameterAccess (dataWriteAccess, dataReadAccess, dataSendPoint, dataReceivePointByValue, dataReceivePointByArgument, writtenLocalVariable, readLocalVariable). For more de-

Currently, AUTOSAR supports two approaches for Rapid Prototyping: Component

**[TR\_METH\_01134] Component wrapper method** d The component wrapper method consists in wrapping the original software component implementation with an integration code ([Rapid Prototyping Wrapper Header File](#page-389-2) and [Rapid Prototyp](#page-390-3)[ing Wrapper Source Code](#page-390-3)) that implements the bypass. With this method the integration code is able to take the control of the AUTOSAR interfaces of the software component because there is no more direct call between RTE and the SW-C but ev-

In order to use this method, the RTE has to be configured properly (task [Configure](#page-441-0) [RTE](#page-441-0), for configuration details see AUTOSAR\_SWS\_RTE [\[16\]](#page-15-15), section 4.9.2). Furthermore, based on the complete [ECU Extract of Rapid Prototyping Scenario](#page-354-3) artifact the corresponding wrapper code has to be generated and compiled (activity [Encapsulate SW-C](#page-157-0)). Depending on the development strategy the wrapper code gen-

The RTE supports the component wrapper method by generating the SW-C interfaces with a c-namespace including an additional [Byps\_] infix for the bypassed SW-C (task [Generate RTE](#page-466-0), for details see AUTOSAR\_SWS\_RTE [\[16\]](#page-15-15), section 4.9.2). c

**[TR\_METH\_01135] Direct buffer access method** d The direct buffer access method provides runtime direct read and write access to the RTE buffers that implement the ECU communication infrastructure. If the direct buffer access method for bypass support is enabled for a software component type, the [Generate RTE](#page-466-0) task produces [RTE](#page-493-0) [Measurement and Calibration Support Data](#page-493-0) with mcDataAccessDetails for

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

eration may be processed in different stages of the development process.

[totyping Scenario](#page-479-1)). c*[\(RS\\_METH\\_00002\)](#page-33-0)*

bypass point and the rapid prototyping algorithm.

<span id="page-154-1"></span>wrapper method and direct buffer access method.

erything go through the integration code.

<span id="page-154-2"></span>*[\(RS\\_METH\\_00006\)](#page-36-0)*

155 of 520

tails see SW-C Template [\[6\]](#page-15-5) (constr\_2055). c*[\(RS\\_METH\\_00002\)](#page-33-0)*

AUTOSAR CP Release 4.3.1

each preemption area specific buffer that implements the implicit communication for this software component type (For details see AUTOSAR\_SWS\_RTE [\[16\]](#page-15-15), section 4.9.3). For this method no wrapper code has to be generated. c*[\(RS\\_METH\\_00006\)](#page-36-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Figure [2.68](#page-156-0) shows the work sequence for this use case.

<span id="page-155-0"></span>**2.13.3 Workflow**

AUTOSAR CP Release 4.3.1

Extract ECU Rapid Prototyping

Scenario

Generate RTE

Generate Rapid Prototyping

Compile Atomic Software Component

Wrapper

Document ID 068: AUTOSAR\_TR\_Methodology

Configure RTE

Define Rapid Prototyping Scenario

«nesting»

Generate ECU Extract

«predecessor»

«predecessor»

Refine Rapid Prototyping Scenario

Generate BSW and RTE

> Generate ECU Executable

«predecessor»

«nesting»

«nesting»

Encapsulate SW-C

<span id="page-156-0"></span>Generate A2L

**Figure 2.68: Rapid Prototyping Overview**

— AUTOSAR CONFIDENTIAL —

Configure BSW and RTE

«nesting»

«nesting»

Prepare ECU Configuration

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

Rapid Prototyping Overview

AUTOSAR CP Release 4.3.1

*Process Pattern* **Rapid Prototyping Overview**

*Relation Type Related Element Mul. Note*

[and RTE](#page-108-1)

[and RTE](#page-115-3)

[ecutable](#page-474-0)

[figuration](#page-106-2)

*Relation Type Related Element Mul. Note*

[nent](#page-367-1)

[per](#page-374-0)

[Software Compo-](#page-367-1)

[Prototyping Wrap-](#page-374-0)

[totyping Scenario](#page-479-1)

[tract](#page-88-2)

[totyping Scenario](#page-302-1)

Aggregates [Configure BSW](#page-108-1)

Aggregates [Define Rapid Pro-](#page-302-1)

Aggregates [Generate ECU Ex-](#page-474-0)

Aggregates [Generate ECU Ex-](#page-88-2)

Aggregates [Prepare ECU Con-](#page-106-2)

Aggregates [Refine Rapid Pro-](#page-479-1)

*Activity* **Encapsulate SW-C**

Aggregates [Compile Atomic](#page-367-1)

Aggregates [Generate Rapid](#page-374-0)

*Brief Description*

158 of 520

Aggregates [Encapsulate SW-C](#page-157-0) 1 Aggregates [Generate A2L](#page-477-0) 1 Aggregates [Generate BSW](#page-115-3)

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Rapid Prototyping Overview

*Description* This use case shows the typical steps required from an updated rapid

calibration relevant steps are shown.

prototyping scenario down to an update of the generated RTE and the produced A2L file. The use cases assumes, that rapid prototyping scenario is changed in an already existing system, thus the steps required to define and build a new system are omitted, only the

In addition, the use case includes the (optional) task of updating a set

of calibration parameter values as input for the RTE.

1

1

1

1

1

1

<span id="page-157-0"></span>1

During this activity the wrapper code is generated based on the Rapid Prototyping Scenario and the software component is compiled and

Document ID 068: AUTOSAR\_TR\_Methodology

**Table 2.53: Rapid Prototyping Overview**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Rapid Prototyping Overview

*Description* Encapsulate the software component to enable rapid prototyping.

linked with the generated wrapper.

1

1

**Table 2.54: Encapsulate SW-C**

— AUTOSAR CONFIDENTIAL —

AUTOSAR CP Release 4.3.1

<span id="page-158-0"></span>**2.14 Safety Extensions**

This use case provides an overview of the usage of the Safety Extensions (see [\[17\]](#page-15-16)).

ISO 26262 [\[18\]](#page-16-0) is the applicable standard for functional safety of electronic and software based systems in road vehicles which impacts almost all development activities, including software specifications, design and implementation. The Safety Extensions enable a standardized exchange of the safety information in an AUTOSAR context and provide the basis for consistent management as required by ISO 26262. The additional safety related information can be used e.g. for generation of the documentation or the checking of ASIL constraints (w.r.t. allocation, mapping, decomposition and hierarchy), which are prescribed by the ISO 26262. The AUTOSAR Methodology focuses on the creation and refinement of the information. The corresponding analysis is out of scope

According to the ISO 26262, the Safety Extensions provide the following means to

• Safety integrity levels: attribute of [Safety Requirement](#page-235-0), [Safety Measure](#page-236-0)

• Decomposition of Safety Requirements: reference between the original and the

• Refinement of Safety Requirements: reference between the original and the re-

• Allocation of Safety Requirements: reference between of Safety Requirement

• Allocation of Safety Measures: reference between Safety Measure and an

• Mapping between Safety Requirements and Safety Measures (Task [Map](#page-231-0)

• Independence relation between Safety Requirements (Task [Add Indepen-](#page-232-0)

The safety relevant information can be exchanged independently and are therefore

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

decomposed requirement (Task [Decompose Safety Requirement](#page-228-0))

and an AUTOSAR element (Task [Allocate Safety Requirement](#page-230-0))

fined requirement (Task [Refine Safety Requirement](#page-227-0))

AUTOSAR element (Task [Allocate Safety Measure](#page-229-0))

[Safety Requirement to Safety Measure](#page-231-0))

<span id="page-158-3"></span>consolidated in a separate deliverable [Safety Extensions](#page-233-1).

express safety information (for more details see TPS\_SafetyExtension [\[17\]](#page-15-16)):

• Safety Requirements (Artifact [Safety Requirement](#page-235-0))

• Safety Measures (Artifact [Safety Measure](#page-236-0))

and any AUTOSAR element

[dence Relation](#page-232-0))

159 of 520

<span id="page-158-1"></span>**2.14.1 Purpose**

<span id="page-158-2"></span>**2.14.2 Description**

of this document.

AUTOSAR CP Release 4.3.1

**[TR\_METH\_01144] Activity [Define Safety Information](#page-161-0)** d The activity [Define](#page-161-0) [Safety Information](#page-161-0) (see Figure [2.69\)](#page-160-1) represents a generic pattern for defining safety relevant information. The safety extensions are not restricted to specific AUTOSAR elements so that safety relevant information can be added and modified in several stages of the AUTOSAR Methodology in an iterative way. Thus, the AUTOSAR elements consumed by some of the nested tasks are modeled using the [General](#page-203-2) [Autosar Artifact](#page-203-2). The AUTOSAR Methodology does not prescribe an explicit execution order of the tasks. The only restrictions with respect to the execution order are given by the input and output relations (E.g. obviously, before a [Safety Require-](#page-235-0)

<span id="page-159-0"></span>**[TR\_METH\_01145] Creation of [Safety Requirement](#page-235-0)s** d Naturally, the process starts with the task [Define Safety Requirement](#page-225-0). This task creates a [Safety](#page-235-0) [Requirement](#page-235-0) and assigns the required attributes such as ASIL. The top level [Safety](#page-235-0) [Requirement](#page-235-0) is a safety goal and obviously results from the hazard analysis and risk assessment. If [Safety Requirement](#page-235-0)s are not detailed enough to allocate them directly to appropriate AUTOSAR elements, it is necessary to refine them first (task [Refine Safety Requirement](#page-227-0)). The refinement will add new [Safety Require](#page-235-0)[ment](#page-235-0)s which are in a hierarchy relation to existing [Safety Requirement](#page-235-0)s. The ASIL is maintained as attribute at each safety goal and inherited consistently through the subsequent levels of functional safety requirements (as part of the Functional Safety Concept) and technical safety requirements (as part of the Technical Safety Concept). The latter will be refined into SW and HW safety requirements. c*[\(RS\\_METH\\_00081\)](#page-39-5)*

<span id="page-159-1"></span>**[TR\_METH\_01146] Allocation of [Safety Requirement](#page-235-0)s** d Each [Safety Re](#page-235-0)[quirement](#page-235-0) must be allocated properly to an element of the system architecture, i.e. component, HW, SW or both (HW and SW). Hence, an AUTOSAR element might receive an ASIL which indicates that it is in the scope of an ISO 26262 development. The allocation is done by task [Allocate Safety Requirement](#page-230-0). If safety requirements are not available or will not be exchanged together with a specification, the AUTOSAR implementation must at least be aware that the element is used in a safety context. Hence, the task [Define ASIL For AUTOSAR Element](#page-226-0) directly assigns the ASIL attribute to an AUTOSAR element (independent of an allocation). Especially in cases of a SEooC (Safety Element out of Context) development, where the safety requirements are not fully known at development time, the ASIL attribute supports the integration and verification of such parts in a later stage of development by matching

the assumptions against the finalized safety requirements. c*[\(RS\\_METH\\_00081\)](#page-39-5)*

*[\(RS\\_METH\\_00081\)](#page-39-5)*

160 of 520

<span id="page-159-2"></span>**[TR\_METH\_01147] Decomposition of [Safety Requirement](#page-235-0)s** d In order to tailor the ASIL of [Safety Requirement](#page-235-0)s, ASIL decomposition may be applied. The decomposition is done by task [Decompose Safety Requirement](#page-228-0). According to the ISO 26262 a requirement can be decomposed into two requirements. In the context of ASIL decomposition the independence (freedom of interference) for the resulting requirements has to be demonstrated (Task [Add Independence Relation](#page-232-0)). c

<span id="page-159-3"></span>**[TR\_METH\_01148] Definition of [Safety Measure](#page-236-0)s** d Safety of a system is achieved by means of safety measures that are applied at various stages of the development pro-

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

[ment](#page-235-0) can be decomposed, it has to be defined). c*[\(RS\\_METH\\_00081\)](#page-39-5)*

AUTOSAR CP Release 4.3.1

cess and safety mechanisms which are implemented in a number of technologies into the system. Safety measures and safety mechanisms are represented by the artifact [Safety Measure](#page-236-0) which is created by the task [Define Safety Measure](#page-225-1). In task [Allocate Safety Measure](#page-229-0) the [Safety Measure](#page-236-0)s which are safety mechanisms realized in AUTOSAR are allocated to AUTOSAR elements in order to describe what elements are involved in the provision of a safety measure. The task [Map Safety Re](#page-231-0)[quirement to Safety Measure](#page-231-0) creates a mapping between the [Safety Mea-](#page-236-0)

The following specialized activities demonstrate the usage of the Safety Extensions in different development stages and are integrated into the corresponding use cases:

> Define Safety Measure

> > «nesting» «nesting»

«nesting»

«nesting»

[sure](#page-236-0) and the [Safety Requirement](#page-235-0). c*[\(RS\\_METH\\_00081\)](#page-39-5)*

Define Safety Requirement

• [Define Software Component Safety Information](#page-63-0)

Define Safety

«nesting»

«nesting»

<span id="page-160-1"></span>Add Independence Relation

**Figure 2.69: Safety Extensions Overview**

— AUTOSAR CONFIDENTIAL —

Information Map Safety Requirement

«nesting»

Allocate Safety Requirement

Define ASIL For AUTOSAR Element

«nesting»

«nesting»

«nesting»

to Safety Measure

Document ID 068: AUTOSAR\_TR\_Methodology

Allocate Safety Measure

Refine Safety Requirement

Decompose Safety Requirement

• [Define VFB Safety Information](#page-59-4)

Safety Extensions Overview

<span id="page-160-0"></span>**2.14.3 Workflow**

161 of 520

• [Define System Safety Information](#page-92-2)

AUTOSAR CP Release 4.3.1

*Process Pattern* **Safety Extensions Overview**

*Relation Type Related Element Mul. Note*

[formation](#page-161-0)

*Brief Description* Defines all required safety information.

*Relation Type Related Element Mul. Note*

[Relation](#page-232-0)

[Measure](#page-229-0)

[Requirement](#page-230-0)

[Requirement](#page-228-0)

[Measure](#page-225-1)

[quirement](#page-225-0)

[quirement](#page-227-0)

[UTOSAR Element](#page-226-0)

[quirement to](#page-231-0) [Safety Measure](#page-231-0)

Aggregates [Add Independence](#page-232-0)

Aggregates [Allocate Safety](#page-229-0)

Aggregates [Allocate Safety](#page-230-0)

Aggregates [Decompose Safety](#page-228-0)

Aggregates [Define ASIL For A](#page-226-0)

Aggregates [Define Safety](#page-225-1)

Aggregates [Define Safety Re-](#page-225-0)

Aggregates [Map Safety Re-](#page-231-0)

Aggregates [Refine Safety Re-](#page-227-0)

162 of 520

Aggregates [Define Safety In-](#page-161-0)

*Activity* **Define Safety Information**

*Brief Description Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Safety Extensions Overview

<span id="page-161-0"></span>1

**Table 2.55: Safety Extensions Overview**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Safety Extensions Overview

*Description* This activity represents a generic pattern for defining safety relevant

modeled using the "General Autosar Artifact". *Extended by* [Define Software Component Safety Information,](#page-63-0) [Define System Safety](#page-92-2) [Information,](#page-92-2) [Define VFB Safety Information](#page-59-4)

1

1

1

1

1

1

1

1

1

**Table 2.56: Define Safety Information**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

information. The safety extensions are not restricted to specific AUTOSAR elements so that safety relevant information can be added and modified in several stages of the AUTOSAR Methodology. Thus, the AUTOSAR elements consumed by some of the nested tasks are

AUTOSAR CP Release 4.3.1

, but are used in different contexts. c

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-162-0"></span>**2.15 Variant Handling**

<span id="page-162-7"></span>Second, there are *predefined variants*.

Each predefined variant describes such a variant. c*()*

*ing time*. They have the same kinds of values[3](#page-162-5)

• BlueprintDerivationTime

an AUTOSAR system. c*[\(RS\\_METH\\_00074\)](#page-38-10)*

Structure Template Template [\[19\]](#page-16-1) are more details.

• SystemDesignTime

• PreCompileTime

• LinkTime

• PostBuild

<span id="page-162-4"></span>only for completeness.

163 of 520

• CodeGenerationTime

<span id="page-162-6"></span>**[TR\_METH\_02009] Variation points in Variant Handling** d Variant Handling for AUTOSAR is defined in the Generic Structure Template Template [\[19\]](#page-16-1). First, this concept defines means to designate certain locations in the AUTOSAR meta-model as *variation points*. A point roughly consists of a condition (under which conditions is this variation active?) and a binding time (when should this variation be resolved?). c*()*

**[TR\_METH\_02010] Predefined variants in Variant Handling** d A typical AUTOSAR model may contain a large number of variation points. However, usually only a relatively small number of variants (i.e., combinations of "active" variation points) is actively used.

<span id="page-162-3"></span>**[TR\_METH\_02011] Types of binding times** d The AUTOSAR variant handling defines two kinds of binding times for AUTOSAR: the *latest binding time* and the *actual bind-*

AUTOSAR defines the following binding times (presented here in chronological order):

The Generic Structure Template mentions two more binding times. First, there is FunctionDesignTime, which comes before SystemDesignTime, but is independent of BluePrintDerivationTime. Second, there is Runtime, which comes after PostBuild. These binding times are not covered by AUTOSAR and mentioned here

**[TR\_METH\_02012] Definition of a binding time** d It should also be noted that a binding "time" is not really a point in time, but rather denotes a phase in the development of

<span id="page-162-5"></span><sup>3</sup>BlueprintDerivationTime and PostBuild are not part of the actual enum that is used in the meta-model, but they are implied by the structure of the variation point. See chapter 7 in the Generic

— AUTOSAR CONFIDENTIAL —

<span id="page-162-1"></span>**2.15.1 Overview**

<span id="page-162-2"></span>**2.15.2 Binding Times**

*[\(RS\\_METH\\_00074\)](#page-38-10)*

AUTOSAR CP Release 4.3.1

<span id="page-163-0"></span>**2.15.2.1 Latest Binding Time**

SystemDesignTime.

whether a software component is active or not.

can obviously be done at PrecompileTime the latest.

PostBuild, but makes use of software component A.

the variation point must not be bound at a later stage.

a case. bindingTime should state an earlier binding time.

<span id="page-163-1"></span>**2.15.2.2 Actual Binding Time**

Time.

164 of 520

<span id="page-163-2"></span>**[TR\_METH\_02013] Latest Binding Time** d In the AUTOSAR meta model, every variation point has a latest binding time, which is implemented by the tag Vh.LatestBindingTime. As the name suggests, the latest binding time of a particular variation point puts an upper limit on *when* this point can be bound. A variation

For example, the latest binding time for a software component which is part of a composition is PostBuild. In other words, an ECU can be configured to decide at startup

However, it is not always possible to bind a variant at the latest *possible* time. To continue the above example, making all software components PostBuild means that an executable always contains code and other resources for all software components, regardless whether it gets activated or not. Because of this, it may happen that the executable becomes too large to fit onto its designated ECU. If this is the case, the software component needs to be bound earlier, typically at PreCompileTime or even at

This is not the only scenario that leads to this decision. For example, a software component might contain two or more subcomponents each of which is specific to a certain vendor. In this case, before delivering the software component to a specific vendor, it is custom to remove the subcomponents that are targeted at the other vendor(s). This

There are also cases where there is an implicit (i.e., not stated of the meta-model) lower limit for the binding time of a variation point. For example, if a variant in software component A uses a variant in software component B, then the binding times need to be coordinated. Component A cannot be SystemDesignTime if component B is

<span id="page-163-3"></span>**[TR\_METH\_02014] Actual Binding Time** d This brings us to the actual binding time of a variation point, which is stored in an attribute[4](#page-163-4) of the variation point. Again, it is not mandatory that the variation point is bound exactly at this stage; it rather states that

This binding time may be earlier than the latest binding time. c*[\(RS\\_METH\\_00074\)](#page-38-10)*

As explained in the previous section, composition of software components can be bound at PostBuild, but it is not always desirable or even feasible to do so. In such

<span id="page-163-4"></span><sup>4</sup>The attribute is named bindingTime and is located at the ConditionByformula element of a variation point. For an AttributeValueVariationPoint, it is contained in the attribute binding-

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

may be bound earlier than this time, but not later. c*[\(RS\\_METH\\_00074\)](#page-38-10)*

AUTOSAR CP Release 4.3.1

Also, unlike the latest binding time, which is a *meta model* element and is stated on M2 level, this binding time is a *model* element associated with a variation point and is

That is, the binding time of a variation point limits the point at which a *particular* variation point has to be bound, but this binding time is again constrained by the *latest*

<span id="page-164-2"></span>**[TR\_METH\_02015] Definition of variants** d A variant is almost always more than a single variant point or a single system constant. Typically, a variant is a list of value assignments to system constants or postbuild variant conditions. In an AUTOSAR model, such a list is represented by an instance of the meta-class PredefinedVariant, see

<span id="page-164-3"></span>**[TR\_METH\_02016] [Evaluated Variant Set](#page-202-0)** d Similarly, an instance of the metaclass EvaluatedVariantSet is a set of PredefinedVariants that are known to work (or not to work) for a certain element of the meta-model, for example a specific software component. Evaluated variants may be used to exchange information about known variants between different vendors, for example to document which variants of

In the Methodology SPEM model, the variant selectors are represented by the [Eval](#page-202-0)[uated Variant Set](#page-202-0) artifact which is created by the [Evaluate Variant](#page-188-1) task. c

This information is necessary because there is a extremely high number of *possible*

<span id="page-164-4"></span>**[TR\_METH\_02017] Use of [Predefined Variant](#page-207-0)** d The set of system constants that are contained in an instance of PredefinedVariant usually affect a number of variation points, which are at different locations in the model and have different binding

Hence, a predefined variant cannot be directly associated with a specific location in the meta-model, or a certain binding time. On the contrary, a Predefined-Variant is used for several meta-model elements and at different binding times. c

Whether a variation point is included in a system or not is determined by one or more variables. If the binding time of a variation point is anywhere from SystemDesignTime to LinkTime, then the variation point contains an expression that is based on system constants (see artifact [System Constant Value Set](#page-210-1)). If this expression evaluates to true, then the variation point is included in the system. PostBuild uses a simplified

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

definition of artifact [Predefined Variant](#page-207-0). c*[\(RS\\_METH\\_00005\)](#page-35-0)*

a software component have been tested and are known to work.

*[\(RS\\_METH\\_00005,](#page-35-0) [RS\\_METH\\_00075,](#page-38-11) [RS\\_METH\\_00076\)](#page-38-12)*

variants, but only a very small subset of them are feasible.

*[\(RS\\_METH\\_00005,](#page-35-0) [RS\\_METH\\_00076\)](#page-38-12)*

<span id="page-164-1"></span>**2.15.4 Choosing Variants**

stated on M1 level.

<span id="page-164-0"></span>**2.15.3 Defining Variants**

*binding time*.

times.

AUTOSAR CP Release 4.3.1

scheme that allows only a single comparison with a PostBuildVariantCriterion

<span id="page-165-2"></span>**[TR\_METH\_02018] Choosing variants** d So, a variant is *chosen* as soon as the values for the respective system constants or postbuild variant conditions have been determined. This is usually done by selecting a PredefinedVariant, which contains the respective values. This selection must obviously happen before a variation point is bound. But, it does not need to happen *immediately* before a variation point is bound.

For example, the system constants that determine a PreCompileTime variation point may already have been chosen at SystemDesignTime, but the actual binding has to be delayed to PreCompileTime because of a dependency on another software components that have the binding time PreCompileTime, as described in Sec-

Furthermore, since PredefinedVariant spans several variation points, which may have different binding times, some might have a binding time (latest or even actual) immediately after the PredefinedVariant has been chosen, and the others might

Finally, the decision to go for a particular variant is often tied to vendor specific pro-

Hence, the time at which a particular variant is chosen is often not the same as the time when the associated variation points are bound. In summary, a variant must be chosen some time before it is bound, but the actual time when this is happening is not

A binding time is not (as the name probably suggests) a precise point in time, but rather a classification of processing steps. For example, the binding time CodeGenerationTime refers to a transformation step from an *AUTOSAR model* in ARXML format

In this section, we define binding times for artifacts and tasks in the methodology.

<span id="page-165-3"></span>**[TR\_METH\_00001] Definition of Binding Time for Tasks** d A task has binding time

• Any task that works on the model *may* bind variation points that have the binding

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

(technically, an ARElement).

c*[\(RS\\_METH\\_00005\)](#page-35-0)*

have a later binding time.

<span id="page-165-1"></span>**2.16.1 Overview**

This means in particular:

to *code*.

166 of 520

cesses that follow their own timeline.

<span id="page-165-0"></span>**2.16 Definition of Binding Times**

X if it binds variation points of binding time X.

time SystemDesignTime.

determined by AUTOSAR, and is also quite vendor specific.

tion [2.15.2.2.](#page-163-1)

AUTOSAR CP Release 4.3.1

[5](#page-166-2) All variation points with earlier binding

• Any task that *generates* code needs to bind open variation points that have the binding time CodeGenerationTime. All variation points with earlier binding

• Similarly, any task that *compiles* code needs to bind open variation points that

At this time, the *values* for PostBuildVariantConditions of variation points must also be bound. These values have a latest binding time of PreCompile-

In all these cases, the system constants that are needed by the condition of a variation

In the Methodology library, the binding time of a task is indicated by a value of the tag Meth.bindingTime for those tasks which *always* can be associated with this binding time. It is *not* indicated for tasks that only optionally bind variations. This typically is the case for all tasks that only work on the ARXML model, for example, it is up to the concrete process whether a task like [Extract ECU Topology](#page-338-2) shall bind any

<span id="page-166-0"></span>**[TR\_METH\_00002] Definition of Binding Time for Artifacts** d In an artifact with bind-

We do not denote such a binding time for artifacts in the Methodology library, because their binding time typically depends on the context. However, this definition could be used to assign a binding time to an artifact as part of a specific use case. c

**[TR\_METH\_00003] Definition of Binding Time for Artifacts in the context of particular tasks** d If an artifact of binding time X is used as input or output of a particular task, then all variation points *related to that task* with binding time up to X shall be

This in particular means that if the artifact is input to the task, then binding time variation

If the artifact is output to the task, it is granted that the such created artifact has all

In the Methodology library, this is indicated by a value of the tag Meth.bindingTime attached to a Consumes/ConsumedBy resp. Produces/ProducedBy relationship.

<span id="page-166-2"></span><sup>5</sup>Note that in case of the RTE code, the technical step of binding PreCompileTime variants is partially done by a preparatory task which runs before the actual compilation, see [Generate RTE](#page-470-1) [Prebuild Dataset](#page-470-1). That means in particular, the relevant system constants must be defined before executing this preparatory task. The binding time of actual compilation task [Compile ECU Source](#page-472-0)

<span id="page-166-3"></span><sup>6</sup>The variation point is still PostBuild: the PostBuildVariantCondition is fixed at PreCompile-Time, but the comparison with the associated PostBuildVariantCriterion occurs at PostBuild-

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

point obviously must be defined before the variation point is bound.

ing time X, all variation points up to binding time X shall be bound.

times must have been bound by then.

times must have been bound by then.

Time[6](#page-166-3) .

<span id="page-166-1"></span>*[\(RS\\_METH\\_00074\)](#page-38-10)*

bound.

167 of 520

have the binding time PreCompileTime.

variations. c*[\(RS\\_METH\\_00074,](#page-38-10) [RS\\_METH\\_00075\)](#page-38-11)*

points X shall be bound and the task relies on this.

variation points of binding time X bound.

[Code](#page-472-0) is indicated as CompileTime in this case.

VariantCriterion. See the Generic Structure Template [\[19\]](#page-16-1) for details

AUTOSAR CP Release 4.3.1

Note that the tag Meth.bindingTime is not applicable to inout relationships, as the binding time values according to the above definition are usually different for the inputs and outputs of a particular task. If it is important to express these binding times, the inout relation must be split into an input (i.e. ConsumedBy) and output (i.e. Pro-

Figure [2.70](#page-167-0) presents an overview of binding times as used in the AUTOSAR methodology. Boxed elements in this figure correspond to binding times, and the connections

Model + Requirements

BluePrintDerivationTime FunctionDesignTime

InitialBindingTime

ARXML Function Model

ARXML

CodeGenerationTime

Source Code

PreCompileTime

Bound Source Code

CompileTime

Object Code

LinkTime

Executable, Configuration Data Set

PostBuild

<span id="page-167-0"></span>RunTime

**Figure 2.70: Overview of Binding Times**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

duces) relation. c*[\(RS\\_METH\\_00074\)](#page-38-10)*

between them characterize artifacts.

AUTOSAR CP Release 4.3.1

<span id="page-168-0"></span>**2.16.2 A Classification of Artifacts with respect to Binding Times**

a requirements document.

language, for example such as C or C++.

unbound precompile variation points.

means for execution on an ECU.

BuildVariantCriterion.

<span id="page-168-1"></span>**2.16.3 Classification of Binding Times**

• BlueprintDerivationTime

169 of 520

schema.

ator.

XML.

**Model, Requirements, Functional Model** These refer to models that are not an

**ARXML** An *ARXML* artifact is a XML document that conforms to the AUTOSAR XML

**Source Code** A *Source Code* artifact is text written using the syntax of a programming

**Bound Source Code** A *Bound Source Code* artifact contains source code without any

**Object Code** An *Object Code* is the output of a compiler. Object code is typically

**Executable** An *Executable* is an artifact that can run on an ECU. It is often similar to

**Configuration Data Set** A *Configuration Data Set* is a set of assignments to Post-

<span id="page-168-2"></span>Table [2.57](#page-168-2) presents an overview of the binding times in AUTOSAR Variant Handling.

**Binding Time AUTOSAR Metamodel AUTOSAR Methodology**

**Table 2.57: Binding Times in Meta Model and Methodology**

Variant handling in the AUTOSAR meta model supports the following binding times:

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

BlueprintDerivationTime partially yes

InitialBindingTime no yes SystemDesignTime yes yes CodeGenerationTime yes yes PreCompileTime yes yes CompileTime unused yes LinkTime yes yes PostBuild yes yes

FunctionDesignTime out of scope out of scope

Runtime out of scope out of scope

machine code, but may also include descriptive information in a format such as

*Object Code*; the difference between the two is that the former does not provide

*Source Code* may be generated by hand, or may be the output of a code gener-

*AUTOSAR Model*. For example, a *Model* may be a Matlab/Simulink model or

AUTOSAR CP Release 4.3.1

• SystemDesignTime

• PreCompileTime

• LinkTime

• PostBuild

c*[\(RS\\_METH\\_00074\)](#page-38-10)*

here for completeness.

**Output Artifacts:** ARXML

ated AUTOSAR artifacts.

*MD*.

170 of 520

• CodeGenerationTime

variation point in the meta model.

but mentioned here for completeness.

<span id="page-169-0"></span>**2.16.3.1 BlueprintDerivationTime**

**Input Artifacts:** Model, Requirements

<span id="page-169-1"></span>**2.16.3.2 FunctionDesignTime**

<span id="page-169-2"></span>**[TR\_METH\_02020] Definition of latest Binding Time for a variation point in the meta-model** d All these binding times may be used in the tag Vh.latestBindingTime, which is used to define the latest binding time for a

The actual binding time of a variation point is stored in the attribute bindingTime of the ConditionByFormula of a VariationPoint, and can only use the values SystemDesignTime, CodeGenerationTime, PreCompileTime, LinkTime.

The AUTOSAR methodology utilizes two more binding times, InitialBinding-Times to characterize artifacts where no variation points are bound, and Compile-Time to distinguish between preprocessing and compiling of code. Finally, FunctionDesignTime and Runtime are not in the scope of AUTOSAR variant handling

At BlueprintDerivationTime, a model is derived from Blueprints. For example, a function design tool provides the option to derive objects from a predefined set of blueprints. See [\[2\]](#page-15-1) for more details. This is different from the variant handling defined

BlueprintDerivationTime is out of the scope of this document, but mentioned

At FunctionDesignTime, a software architecture independent model for (control) systems is developed. Typical tools used at this stage are *Matlab/Simulink*, or *ASCET-*

If a function design tool supports variant handling according to AUTOSAR it has no other choice than using CodeGenerationTime or later as binding time in the gener-

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

in this chapter, but it uses the same meta model features (see [\[19\]](#page-16-1)).

AUTOSAR CP Release 4.3.1

FunctionDesignTime is out of the scope of this document (as long as it does not

At InitialBindingTime, no variation points are bound. This binding time is needed to

**Input Artifacts:** Model, Requirements, Function model, AUTOSAR models from

affect calibration measurements), but mentioned here for completeness.

express a state where no SystemDesignTime points are bound in artifact

• SWC Prototypes and the Connections between SWCprototypes

**Input Artifacts:** Function model, Requirements, AUTOSAR models from blueprints in

At this step, code is generated. This may be done either by hand, or using a tool, or a

Handwritten code is typically based on a requirements document, whereas generated code is usually created from a model that was designed at FunctionDesignTime or

Both the requirements and the model may contain variants, but code is only generated

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

for those variants that have been selected, or which need to be resolved later.

• Designing the Communication Matrix and Data Mapping

SystemDesignTime is characterized by the following tasks:

• Software Component types (Interfaces)

• ECUs and interconnecting Networks

**Input Artifacts:** Model, Requirements

**Output Artifacts:** Function model

<span id="page-170-0"></span>**2.16.3.3 InitialBindingTime**

blueprints in ARXML format.

**Output Artifacts:** ARXML.

<span id="page-170-1"></span>**2.16.3.4 SystemDesignTime**

• Designing the Topology

ARXML format.

**Output Artifacts:** ARXML.

mixture of both.

171 of 520

SystemDesignTime.

<span id="page-170-2"></span>**2.16.3.5 CodeGenerationTime**

• Designing the VFB

AUTOSAR CP Release 4.3.1

**Input Artifacts:** ARXML.

**Output Artifacts:** Source Code.

code will not be available at later stages.

**Output Artifacts:** Bound Source Code.

**Input Artifacts:** Bound Source Code.

**Output Artifacts:** Object code.

**Input Artifacts:** Object code.

**Output Artifacts:** Executable program.

**Input Artifacts:** Source Code.

<span id="page-171-1"></span>**2.16.3.7 CompileTime**

ing unused code paths.

<span id="page-171-2"></span>**2.16.3.8 LinkTime**

172 of 520

constant needs to be bound after code generation.

At PreCompileTime, a preprocessor (e.g., the C preprocessor) is used to further

There are several reasons for such an exclusion: code is not required for the selected variant(s), code is incompatible with the selected variant(s), or code requires resources that are not present in the selected variant(s). The code that is excluded at this stage

PreCompileTime is typically used for handwritten code (for which SystemDesign-Time and CodeGenerationTime obviously cannot not take effect) or when a system

At CompileTime, source code that has already been processed by a macro processor such as the C preprocessor and stripped of all PreCompileTime variation points is transformed into object code. The compiler might eliminate further variants by remov-

CompileTime is not used in the AUTOSAR meta model, but is used in the AUTOSAR

The configuration at this stage determines which modules are included in the resulting object code (executable), and which ones are omitted based on the selected variants.

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

methodology to discriminate between a preprocessor and a compiler.

customize the code and exclude parts of the code from the compilation process.

<span id="page-171-0"></span>**2.16.3.6 PreCompileTime**

AUTOSAR CP Release 4.3.1

PostBuild is the binding time which is bound latest at startup of the ECU. In other words this is everything between creation of the executable program and startup of the ECU.

The startup of the ECU is the PostBuild binding since and obviously cannot be resolved

Everything after startup and initialization is RunTime. Variant Handling at RunTime is

In the highly distributed development of an AUTOSAR system, there is a certain risk that symbolic names used in different development artifacts are not unique so that

<span id="page-172-4"></span>**[TR\_METH\_03000] Name spaces via ARPackages** d In the "upstream" specification of an AUTOSAR system, a software component, a basic software module or configuration parameters via [AUTOSAR XML](#page-183-3) artifacts, such a risk can be widely avoided through the proper usage of ARPackages because they set up name spaces and may be nested (see also [General Autosar Artifact](#page-203-2)). Here it is recommended to follow similar rules as AUTOSAR is using for its own published artifacts, see [\[19\]](#page-16-1): [TPS\_GST\_00081], [TPS\_GST\_00083], [TPS\_GST\_00086]. c*[\(RS\\_METH\\_00002,](#page-33-0)*

However, certain symbols specified in the [AUTOSAR XML](#page-183-3) artifacts need to be transferred to other development artifacts in later process steps ("downstream") and will appear e.g. as symbols in C-code, as file names, as names displayed by calibration tools or in textual documents. Here we have in general two reasons for naming conflicts

**[TR\_METH\_03001] Reasons for name conflicts in "downstream" artifacts** d

Due to the global name space of the C-language within one compilation unit, the risk of name conflicts is rather high if pieces of source code are integrated that were developed by different parties without coordinating the definition of symbols.

Document ID 068: AUTOSAR\_TR\_Methodology

— AUTOSAR CONFIDENTIAL —

out of the scope of this document, but mentioned here for completeness.

**Input Artifacts:** Executable program, Configuration data set.

<span id="page-172-2"></span>**2.17 How to resolve Name Conflicts**

name conflicts may occur when applying software tools.

*[RS\\_METH\\_00003,](#page-34-0) [RS\\_METH\\_00004,](#page-34-1) [RS\\_METH\\_00005\)](#page-35-0)*

<span id="page-172-3"></span>**2.17.1 Reasons for Name Conflicts**

<span id="page-172-5"></span>(which may also occur in combination):

173 of 520

• **Uncoordinated co-development**

<span id="page-172-0"></span>**2.16.3.9 PostBuild**

in the model.

**Output Artifacts:** –

<span id="page-172-1"></span>**2.16.3.10 Runtime**

AUTOSAR CP Release 4.3.1

The same can happen with names of header files or with symbols visible by the

In AUTOSAR, the programming language interfaces between software components and (to some extend) between basic software modules are restricted to certain patterns and are generated from ARXML, so the coordination effort is

In several cases the shortName of an ARElement corresponds to an identifier in the code (or to a part of such an identifier), sometimes also to a file name or a part of it. Since shortNames are also used in the links between ARXML elements, it is hard to change such a name without impact on the overall design. This is for example the case for the names of the AtomicSwComponentTypes.

The AUTOSAR Runtime Environment (RTE) supports multiple instantiation of software components. This means, in a system and even on one ECU there can be several instances of a given AtomicSwComponentType. Each instance possesses its own data (managed by the RTE), but there is only one artifact ([VFB](#page-271-1) [Atomic Software Component](#page-271-1)) describing the whole type. If one needs a symbol identifying a particular component instance or particular data belonging to that instance (for example for display in a calibration tool), a conflict arises.

A similar thing happens with data elements or operation arguments in a PortInterface or in a composite data type, if the enclosing element is reused in more

A different kind of "multiple instantiation" can occur in the basic software, if several driver modules implement the same interface (only distinguished by an instance identifier). In this case, we actually have different implementations of code, the modules only share the upper levels of description (artifacts [Basic Software](#page-421-1) [Module Description](#page-421-1) and [Basic Software Module Internal Behav-](#page-422-2)

<span id="page-173-0"></span>**2.17.2 Points in the Methodology where Name Conflicts are resolved**

<span id="page-173-1"></span>the same or an earlier phase than the phase in which it would occur.

• **[TR\_METH\_03002] Conflict solution at system design time** d

On the other hand we have multiple points in the methodology where to resolve those

In general we can distinguish between the development phase in which a name conflict is resolved and the phase in which it occurs (or would occur). Because a conflict usually prevents a certain task from being completed (e.g. compilation), it must be resolved in

This is mentioned mainly for completeness. Of course, a proper system design

Document ID 068: AUTOSAR\_TR\_Methodology

— AUTOSAR CONFIDENTIAL —

restricted to the proper definition of the relevant symbols in ARXML.

linker.

• **Multiple instantiation**

than one context.

[ior](#page-422-2)).

conflicts.

174 of 520

c*[\(RS\\_METH\\_00038\)](#page-37-13)*

AUTOSAR CP Release 4.3.1

can avoid conflicts in the first place and if a name conflict still arises in a later phase, it is in principle possible to iterate over the system design. But in this chapter we focus on solutions that allow to resolve name conflicts in later process

Conflicts occurring at compile time or link time must be resolved (latest) at the time a developer is producing the code and/or the ARXML descriptions leading to the generation of code. In other words, this has to happen within the activities [De](#page-62-0)[velop an Atomic Software Component](#page-62-0) or [Develop BSW Module](#page-100-3). Note that in the worst case, such a conflict is detected not before integration time (during activity [Build Executable](#page-117-1)) which means that some kind of iteration of the

During ECU integration time (latest) it is still possible to resolve name conflicts that would occur in tasks after the software build, e.g. during generation of A2L

This mechanism allows to redefine a name in cases where the shortName by default is used to generate RTE relevant code. This avoids to change the overall

This mechanism can be applied at coding time (activity [Develop an Atomic](#page-62-0) [Software Component](#page-62-0), task [Define SymbolProps for Types](#page-358-0)) and solves conflicts caused by uncoordinated development. Such changes - even if they do not influence the overall design of the software - should be agreed upon by the

Allows to redefine the software component type name that the RTE is using in its code. This resolves name clashes among different software component types

Allows to redefine the implementation data type name used in the code of the

<span id="page-174-4"></span><sup>7</sup>Note that this mechanism is not applicable for the prefixes used in the preprocessor code of memory sections and compiler memory classes. Conflicts among these preprocessor symbols due to duplicate component type names are not visible to the linker. However conflicts might occur when compiling the

— AUTOSAR CONFIDENTIAL —

[7](#page-174-4)

Document ID 068: AUTOSAR\_TR\_Methodology

This mechanism is provided for the following meta-model elements:

phases which usually causes less effort.c*[\(RS\\_METH\\_00006\)](#page-36-0)*

<span id="page-174-3"></span>• **[TR\_METH\_03004] Conflict solution at ECU integration time** d

• **[TR\_METH\_03005] Conflict solution via SymbolProps** d

<span id="page-174-2"></span>• **[TR\_METH\_03003] Conflict solution at coding time** d

activities is required.c*[\(RS\\_METH\\_00006\)](#page-36-0)*

<span id="page-174-0"></span>**2.17.3 Mechanisms for resolving Name Conflicts**

AtomicSwComponentType.symbolProps

designed accidentally with the same shortName.

ImplementationDataType.symbolProps

header file Compiler\_Cfg.h and must be resolved manually.

<span id="page-174-1"></span>The mechanisms to resolve the name conflicts are:

files.c*[\(RS\\_METH\\_00006\)](#page-36-0)*

design in the ARXML model.

involved parties.

AUTOSAR CP Release 4.3.1

RTE and/or the components. This resolves name clashes among different imple-

For more information on the meta-model refer to [TPS\_SWCT\_01194] and

This mechanisms is similar to the one described before. It allows to define a prefix for preprocessor literals (e.g. for enumeration types or upper/lower limits) created by the RTE generator contract phase. Also this mechanism solves conflicts caused by uncoordinated development and must be applied at coding time (part of task [Define Atomic Software Component Internal Behavior](#page-355-1)).

mentation data types designed accidentally with the same shortName.

SwcInternalBehavior.includedDataTypeSet.literalPrefix

<span id="page-175-1"></span>• **[TR\_METH\_03007] Conflict solution in names of runnable entities** d

dent from the shortName - it is always modeled via the attribute

For more information refer to [TPS\_SWCT\_01157] in [\[6\]](#page-15-5).c*[\(RS\\_METH\\_00002\)](#page-33-0)*

In case of a RunnableEntity the symbol used in the code is already indepen-

RunnableEntity.symbol. However, since these symbols need to be unique in the scope of one RTE instance (see [constr\_2025] in [\[6\]](#page-15-5)), also here a name conflict can occur at integration time if the definition of the symbols was not coor-

Similar to the cases discussed before, this conflict must be solved at coding time simply be changing the symbol. Note that such a change would not influence the overall design and can be done locally on one component (whose runnable shall be renamed) since the runnable symbol is hidden to other component by the RTE. Despite of that, the definition of unique runnable symbols still might need

This mechanism allows to assign identifiers to instances of model elements (e.g. software component instances or data element instances) so that they are unique in a certain scope, e.g. a system or an ECU. Thereby name conflicts are avoided, which would occur if simply the shortNames of the ARXML elements would be used. In other words, this mechanisms solves the name conflicts arising from

The identifiers defined in this way are typically not used within the code, since AUTOSAR components do not rely on global variables. The main purpose is the usage within other artifacts which need to handle symbols out of the package context of the ARXML model, for example citation in documents (e.g. in artifact [Software Component Documentation](#page-381-1)) or input for measurement and calibration tools (e.g. in artifact [RTE Measurement and Calibration Sup](#page-493-0)[port Data](#page-493-0)). A special use case of the [ECU Flat Map](#page-353-0) is the the model trans-

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

[TPS\_SWCT\_01110] in [\[6\]](#page-15-5).c*[\(RS\\_METH\\_00002\)](#page-33-0)*

The model element to be manipulated is:

some human coordination.c*[\(RS\\_METH\\_00002\)](#page-33-0)*

<span id="page-175-2"></span>• **[TR\_METH\_03008] Conflict solution via FlatMap** d

multiple instantiation of types in the ARXML model.

dinated before.

176 of 520

<span id="page-175-0"></span>• **[TR\_METH\_03006] Conflict solution via literal prefixes** d

AUTOSAR CP Release 4.3.1

formation from the System to ECU Extract, where it is used to define additional

The point in the methodology where this mechanisms is applied depends of course on the use case. The typical tasks in the methodology library for defining a Flat Map are normally performed before integration time: [Generate or Ad](#page-291-1)[just System Flat Map](#page-291-1), [Define Partial Flat Map](#page-356-1) and [Generate or](#page-339-0) [Adjust ECU Flat Map](#page-339-0). But since identifiers in a FlatMap are independent of the code, it can in principle be adjusted even at integration time in case a conflict

For more information see artifacts [System Flat Map](#page-319-1), [Partial Flat Map](#page-384-0) and [ECU Flat Map](#page-353-0), for the underlying meta-model parts refer to refer to [\[7\]](#page-15-6).c

This mechanism is similar to FlatMap. It allows to define additional names for model elements, either on top of an entry in a FlatMap or standalone. The usage is also similar, but there are no standardized use cases in connection with the AUTOSAR RTE. It can be used in cases where the format of the FlatMap is

For more information refer to the artifact [Alias Name Set](#page-201-3) and task [Define](#page-187-0) [Alias Names](#page-187-0). For the meta-model of AliasNameSet refer to [\[7\]](#page-15-6). The document [\[7\]](#page-15-6) also gives recommendations on how to transfer certain attributes below

If several "instances" of a basic software module (with different implementation but identical interface definition) are linked together, name conflicts have to be solved by defining "infixes". These are small pieces of strings denoting the module vendor and the instance role. They are used to extend globally visible C symbols and certain header file names. The mechanism is also relevant for the basic software scheduler APIs generated in task [Generate BSWM Contract](#page-398-1)

Though this mechanism solves a conflict of a certain kind of multiple instantiation, it is relevant to the code and thus must be applied at coding time. The description of the infixes has to be put into the artifact [Basic Software Module Imple-](#page-422-1)

For more information refer to [TPS\_BSWMDT\_04031] in [\[10\]](#page-15-9) and to

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-176-1"></span>• **[TR\_METH\_03009] Conflict solution via AliasNameSet** d

AliasNameSet into an ASAM ASAP2 ("A2L") specification.c*()*

<span id="page-176-0"></span>• **[TR\_METH\_03010] Conflict solution via API Infixes** d

names of component prototypes.

occurs.

*[\(RS\\_METH\\_00005\)](#page-35-0)*

too restrictive.

[Header Files](#page-398-1).

177 of 520

[mentation Description](#page-422-1).

[SWS\_BSW\_00102] in [\[8\]](#page-15-7).c*[\(RS\\_METH\\_00003\)](#page-34-0)*

AUTOSAR CP Release 4.3.1

<span id="page-177-0"></span>**2.18 Data Exchange Points**

as how they are used in the further development.

at what time in the overall methodology.

quire analysis and adaptations of tools in each individual project.

[Profile of Data Exchange Point](#page-238-0)s intend to improve the interoperability between tools by describing which data is expected for a given activity or task in the methodology. This use case describes the main steps to create these profiles as well

Complex supply chains with several different organizations, partners and tools are involved in the overall automotive system development. Real life projects have shown that the exchange of data between stakeholders and tools often doesn't work properly. Interoperability issues are often detected in late development phases and typically re-

The most severe issues are related to insufficient definition and harmonization of data exchange points: It is often unclear, which data is required and which constraints apply

To overcome this difficulty, AUTOSAR introduces the detailed description of data exchange points as one step of the development process. It is important to note that this step is not modeled explicitly in the overall view use case in chapter [2.1,](#page-41-1) but can rather be executed whenever an exchange of data may result in incompatibilities. Major ex-

See [\[20\]](#page-16-2) for more information on interoperability of AUTOSAR tools. The detailed approach of data exchange points with corresponsing meta classes is described in [\[2\]](#page-15-1). In [\[21\]](#page-16-3) an example for the [ECU System Description](#page-307-1) as data exchange point is given.

<span id="page-177-3"></span>**[TR\_METH\_01202] Create a [Profile of Data Exchange Point](#page-238-0)** d There are several approaches of creating [Profile of Data Exchange Point](#page-238-0)s, each of them is based on a [Baseline Profile of Data Exchange Point](#page-237-2)s, which de-

• Analyze [Autosar Specification](#page-203-3)s or [General Non Autosar Artifact](#page-205-2)s such as tool documentation, documentation of previously used exchange formats (e.g. FIBEX, DBC, LDF) or company-specific documents describing contents for exchange artifacts in order to identify which parts of the Autosar standard and the Autosar data exchange format are relevant at the specific Data Exchange Point. This step may be started "from scratch" or may be based on an existing [Profile of Data Exchange Point](#page-238-0). Autosar could provide predefined [Profile of Data Exchange Point](#page-238-0)s for typical Data Exchange Points

• Analyze existing [General Autosar Artifact](#page-203-2)s (Autosar models) that are typically exchanged at a specific Data Exchange Point. This can help to figure out, which parts of the meta model are currently used. E.g. if the [General](#page-203-2)

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

change points are e.g. given by the domain boundaries as seen in Figure [2.9.](#page-48-0)

which may be refined if necessary in individual projects.

<span id="page-177-1"></span>**2.18.1 Purpose**

<span id="page-177-2"></span>**2.18.2 Description**

fines default values, e.g.:

AUTOSAR CP Release 4.3.1

[Autosar Artifact](#page-203-2) contains FlexrayClusters the derived [Profile of Data](#page-238-0) [Exchange Point](#page-238-0) might consider FlexrayClusters as relevant information. Note that this analysis can only deal as a first hint. Engineering know-how is required in order to identify if information is missing or if information was in the model that

<span id="page-178-1"></span>**[TR\_METH\_01204] Agreement on a profile for data exchange points** d An important step in the development process is to agree on a specific profile. Several [Profile](#page-238-0) [of Data Exchange Point](#page-238-0)s might serve as an input. For example, profiles of different tools need to be agreed on in order to reduce the risk of tool interoperability issues. Therefore, common parts of the [Profile of Data Exchange Point](#page-238-0)s as well as potential interoperability issues need to be identified and a compromise need to be found. If an agreement on a profile exists, this profile can be used for validation

<span id="page-178-2"></span>**[TR\_METH\_01205] Validation based on an [Agreed Profile of Data Ex](#page-238-1)[change Point](#page-238-1)** d Once there is an agreement on a profile, this can be used to continuously validate if the [General Autosar Artifact](#page-203-2)s (Autosar models)s still conform with the [Agreed Profile of Data Exchange Point](#page-238-1). This can e.g. help to unveil unintended modifications of the Autosar models because of changed tool con-

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

is not relevant for the specific Data Exchange Point.

figurations or tool updates. c*[\(RS\\_METH\\_00083,](#page-39-8) [RS\\_METH\\_00084\)](#page-39-9)*

c*[\(RS\\_METH\\_00083,](#page-39-8) [RS\\_METH\\_00084\)](#page-39-9)*

<span id="page-178-0"></span>**2.18.3 Workflow**

179 of 520

purposes. c*[\(RS\\_METH\\_00083,](#page-39-8) [RS\\_METH\\_00084\)](#page-39-9)*

Figure [2.71](#page-179-0) shows the work sequence for this use case.

AUTOSAR CP Release 4.3.1

General Autosar Artifact

0..\*

Create Agreed Profile for Data Exchange Point

Agreed Profile of Data Exchange Point

«input»

Document ID 068: AUTOSAR\_TR\_Methodology

Profile of Data Exchange Point

Create Profile of Data Exchange Point

«input»

Autosar Specification 0..\*

«output»

«input»

1 0..\* «input»

> 1..\* «input»

<span id="page-179-0"></span>Validate Compliance of Autosar Model against Profile for Data

**Figure 2.71: Data Exchange Point Workflow**

— AUTOSAR CONFIDENTIAL —

1

1 «input»

Baseline Profile of Data Exchange

1

+baseline

«input»

«input»

0..\*

«input» «output»

General Non Autosar Artifact

Point

<span id="page-180-0"></span>AUTOSAR CP Release 4.3.1

*Activity* **Create Profile of Data Exchange Point**

*Brief Description* Create a Profile of Data Exchange Point

*Relation Type Related Element Mul. Note*

[tion](#page-203-3)

[Point](#page-237-2)

[Artifact](#page-203-2)

[of Data Exchange](#page-237-2)

[Autosar Artifact](#page-205-2)

[change Point](#page-238-0)

Consumes [Autosar Specifica-](#page-203-3)

Consumes [Baseline Profile](#page-237-2)

Consumes [General Autosar](#page-203-2)

Consumes [General Non](#page-205-2)

Consumes [Profile of Data Ex-](#page-238-0)

181 of 520

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Data Exchange Point Overview

*Description* There are several approaches of creating Profiles of Data Exchange

if necessary in individual projects.

Points, which defines default values, e.g.:

Points, each of them is based on a Baseline Profile of Data Exchange

(1) Analyze Autosar specifications or General Non-Autosar Artifacts such as tool documentation, documentation of previously used exchange formats (e.g. FIBEX, DBC, LDF) or company-specific documents describing contents for exchange artifacts in order to identify which parts of the Autosar specifications and Autosar

templates are relevant at the specific Data Exchange Point. This step could be started "from Scratch" or based on an existing Profile of Data Exchange Point. Autosar could provide predefined Profiles of Data Exchange Point for typical exchange scenarios which could be refined

(2) Analyze existing General Autosar Artifacts (Autosar models) that are typically exchanged at a specific Data Exchange Point. This can help to figure out, which parts of the meta model are currently used. E.g. if the General Autosar Artifact contains FlexrayClusters the

FlexrayClusters as relevant information. Note, that this analysis can only deal as a first hint. Engineer Know How is required in order to identify if information is missing or of information was in the model that

In order to reduce the size of a Profile of Data Exchange Point it should only describe information that is not already provided by referenced Autosar standardized Baseline Profile of Data Exchange Point.

point.

Profile.

covered.

— AUTOSAR CONFIDENTIAL —

Exchange Point.

0..\* The Autosar specifications that are

1 The Baseline Profile of Data Exchange Point defines the default values of the

0..\* The analysis of existing Autosar models

development of a Profile of Data

0..\* Custom specification for data exchange (textual or non-AUTOSAR exchange format (e.g. FIBEX, DBC, LDF))

0..\* An existing Profile of Data Exchange

analyzed in order to figure out which data is required for the given data exchange

that are typically exchanged at a specific Data Exchange Point can help during the

Point that is used as a starting point for a new Profile of Data Exchange Point. E.g. start with a profile of an old tool version and tailor it so that new features are

Document ID 068: AUTOSAR\_TR\_Methodology

derived Profile of Data Exchange Point should consider

is not relevant for the specific Data Exchange Point.

AUTOSAR CP Release 4.3.1

<span id="page-181-1"></span>1 The new Profile of Data Exchange Point

1..\* The Profiles of Data Exchange Point that are analyzed with respect to interoperability issues.

1 The Agreed Profile of Data Exchange

1 The DataFormatTailoring and Baseline sections of the Agreed Profile of Data Exchange Point can be used to configure

> the validation engine of Autosar Validation Tools (e.g. provide rules for existence of elements or switch on/off individual semantic constraints)

Document ID 068: AUTOSAR\_TR\_Methodology

*Relation Type Related Element Mul. Note*

*Relation Type Related Element Mul. Note*

[Point](#page-238-1)

[change Point](#page-238-0)

[Data Exchange](#page-238-1)

<span id="page-181-0"></span>**Exchange Point**

Exchange Point.

[Data Exchange](#page-238-1)

updates. *Relation Type Related Element Mul. Note*

[Point](#page-238-1)

Consumes [Agreed Profile of](#page-238-1)

182 of 520

Consumes [Profile of Data Ex-](#page-238-0)

Produces [Agreed Profile of](#page-238-1)

[change Point](#page-238-0)

*Activity* **Create Agreed Profile for Data Exchange Point**

**Table 2.58: Create Profile of Data Exchange Point**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Data Exchange Point Overview *Brief Description* Analysis of input Profiles of Data Exchange Point with respect to tool

Profile of Data Exchange Point. *Description* In early phases of a project the Profiles of Data Exchange Point

interoperability issues and documentation of the results as an Agreed

describe the requirements and assertions of the involved tools. These Profiles are then analyzed. Aspects that are common on all Profiles have low risk of interoperability issues and can directly be copied into the Agreed Profile of Data Exchange Point. If the Profiles are different,

potential interoperability issues need to be investigated and an agreement needs to be developed. This is a highly manual step that

Point

continuously validate if the exchanged General Autosar Artifgacts (Autosar models) still conform with the Agreed Profile of Data

Exchange Point. This can e.g. help to unveil unintended modifications of the Autosar models because of changed tool configurations or tool

requires negotiation between the stakeholders.

**Table 2.59: Create Agreed Profile for Data Exchange Point**

*Activity* **Validate Compliance of Autosar Model against Profile for Data**

*Package* AUTOSAR Root::M2::Methodology::Methodology Use Cases::High Level::Data Exchange Point Overview *Brief Description* Validate the compliance of AUTOSAR models against a Profile for Data

— AUTOSAR CONFIDENTIAL —

*Description* Once there is an agreement on a profile, this can be used to

Produces [Profile of Data Ex-](#page-238-0)

AUTOSAR CP Release 4.3.1

1 The Baseline Profile of Data Exchange Point provides default values foe parameters that are not specified in the Agreed Profile of Data Exchange Point.

1 An Autosar model can be validated against the Agreed Profile for Data Exchange Point. Default values of attributes that are not defined in the Agreed Profile of Data Exchange Point are retrieved from the Baseline Profile of

Data Exchange Point.

*Relation Type Related Element Mul. Note*

[Point](#page-237-2)

[Artifact](#page-203-2)

[of Data Exchange](#page-237-2)

**Table 2.60: Validate Compliance of Autosar Model against Profile for Data Exchange**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Consumes [Baseline Profile](#page-237-2)

Consumes [General Autosar](#page-203-2)

**Point**

AUTOSAR CP Release 4.3.1

<span id="page-183-0"></span>**3 Methodology Library**

This chapter contains the definition of work products and tasks used in several areas of AUTOSAR development. For the definition of the relevant meta-model elements refer

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

<span id="page-183-4"></span>**Table 3.1: AUTOSAR XML**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* A human readable artifact that conforms to a defined programming language syntax, such as C or Java.

**Table 3.2: Source Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* A Bound Source Code artifact contains source code without any unbound precompile variation points.

<span id="page-183-5"></span>**Table 3.3: Bound Source Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Elements::Work Product Kinds

Elements::Work Product Kinds

Elements::Work Product Kinds

**Bound Source Code**

**Object Code**

Elements::Work Product Kinds

*Description* An artifact that conforms to the AUTOSAR XML schema.

<span id="page-183-3"></span>**AUTOSAR XML**

**Source Code**

<span id="page-183-1"></span>**3.1 Common Elements**

<span id="page-183-2"></span>**3.1.1 Work Product Kinds**

to [\[19\]](#page-16-1).

*Category*

*Category*

*Category*

*Category*

184 of 520

*(Work Product Kind)*

*Brief Description*

*(Work Product Kind)*

*Brief Description*

*(Work Product Kind)*

*Brief Description*

*(Work Product Kind)*

*Brief Description*

AUTOSAR CP Release 4.3.1

*Description* An Object Code is the output of a compiler. Object code is typically

**Table 3.4: Object Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* This is a special kind of binary code containing configuration that can be loaded separately from the main ECU code.

**Table 3.5: Configuration Data Set**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* An Executable is an artifact that can run on an ECU. It is often similar

not provide means for execution on an ECU.

**Table 3.6: Executable**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* A human readable artifact that is stored as plain text, rich text, PDF, etc.

**Table 3.7: Text**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* A custom artifact format which is not further specified in the AUTOSAR

**Table 3.8: Custom**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Elements::Work Product Kinds

Elements::Work Product Kinds

Elements::Work Product Kinds

Elements::Work Product Kinds

such as XML.

<span id="page-184-0"></span>**Executable**

<span id="page-184-1"></span>**Text**

**Custom**

Methodology.

**Configuration Data Set**

*Category*

*Category*

*Category*

*Category*

185 of 520

*(Work Product Kind)*

*Brief Description*

*(Work Product Kind)*

*Brief Description*

*(Work Product Kind)*

*Brief Description*

*(Work Product Kind)*

*Brief Description*

machine code, but may also include descriptive information in a format

to Object Code; the difference between the two is that the former does

AUTOSAR CP Release 4.3.1

*Category*

*(Work Product Kind)*

*Brief Description*

<span id="page-185-0"></span>**3.1.2 Tasks**

*Brief Description*

186 of 520

<span id="page-185-1"></span>**3.1.2.1 Add General Documentation**

**Delivered**

Add General Documentation

Elements::Tasks

*Task Definition* **Add General Documentation**

*Relation Type Related Element Mul. Note*

[tation](#page-201-2)

Define Admin Data

Produces [General Documen-](#page-201-2)

<span id="page-185-2"></span>**3.1.2.2 Define Admin Data**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* These are collections of delivered work products. They form the basis of exchange between organizations.

**Table 3.9: Delivered**

«output» 1

**Figure 3.1: Add General Documentation**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* Add General Documentation to work products (AR\_MET\_REQ069)

**Table 3.10: Add General Documentation**

1

«output» 1

**Figure 3.2: Define Admin Data**

— AUTOSAR CONFIDENTIAL —

<span id="page-185-3"></span>General Documentation

General Autosar Artifact

Document ID 068: AUTOSAR\_TR\_Methodology

Elements::Work Product Kinds

<span id="page-186-1"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Define Admin Data**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Brief Description* Generic task to define admin data of an Identifiable within an

*Description* Generic task to define administration data (metamodel element

AdminData) of an Identifiable within an AUTOSAR artifact. Note that administration data can be defined on several levels, namely for the

sub-packages and for other Identifiables within the XML description.

Alias Name Set

Document ID 068: AUTOSAR\_TR\_Methodology

«output» 1

Admininistration data include versioning information of the model element via the meta-class DocRevision, and the aggretation of user specific data via so-called special data groups, meta-class Sdg.

top-level package of a General Autosar Artifact, but also for

For more details on the administration data content see AUTOSAR\_TPS\_GenericStructureTemplate.pdf.

1

**Table 3.11: Define Admin Data**

Define Alias Names

**Figure 3.3: Define Alias Names**

— AUTOSAR CONFIDENTIAL —

Elements::Tasks

*Relation Type Related Element Mul. Note*

[Artifact](#page-203-2)

Delivered Atomic Software Components

0..1

0..1

«input»

«input»

Produces [General Autosar](#page-203-2)

System Description

<span id="page-186-0"></span>**3.1.2.3 Define Alias Names**

187 of 520

AUTOSAR artifact.

<span id="page-187-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Define Alias Names**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* The usual mechanism for defining global names for nested elements

displayed by A2L tools).

**Table 3.12: Define Alias Names**

— AUTOSAR CONFIDENTIAL —

within an AUTOSAR XML model is the Flat Map. However in the cooperation with non-AUTOSAR tools, there are uses cases which require additional alias names which can be defined by this task.

It can be applied on System and on ECU level as well. Possible use

tool (e.g. in order to use a more general string format).

• The names defined by an ECU Flat Map, System Flat Map or Partial Flat Map shall be superseded when used by an external

• Resolve name conflicts for elements which cannot be referred in the context of a Flat Map (e.g. for elements directly defined in the scope of ARPackages, like System Constants to be

components.

Description.

0..1 Needed for definition of alias names in the scope of delivered software

0..1 Needed for definition of alias names with system, system extract or ECU scope, depending of the role of the System

Document ID 068: AUTOSAR\_TR\_Methodology

*Brief Description* Define a set of alias names for AUTOSAR model elements.

cases are for example:

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

[tion](#page-304-0)

[Software Compo-](#page-376-0)

Consumes [Delivered Atomic](#page-376-0)

Consumes [System Descrip-](#page-304-0)

188 of 520

Produces [Alias Name Set](#page-201-3) 1

Elements::Tasks

AUTOSAR CP Release 4.3.1

Evaluate Variant Evaluated Variant Set

outcome of an evaluation of particular variants. This namely means

This is a general task which can be applied on different levels, therefore the input is modeled as General Autosar Artifact.

setting the "approval status" in relation to a given set of PredefinedVariants and a given set of model elements (e.g. a particular Software Component) which were evaluated.

1..\*

0..1

0..\*

0..\*

1

Document ID 068: AUTOSAR\_TR\_Methodology

**Table 3.13: Evaluate Variant**

— AUTOSAR CONFIDENTIAL —

«input» 0..1

«output» 1

<span id="page-188-0"></span>**3.1.2.4 Evaluate Variant**

Postbuild Variant Set

*Task Definition* **Evaluate Variant**

Consumes [General Autosar](#page-203-2)

Consumes [Evaluated Variant](#page-202-0)

Consumes [Postbuild Variant](#page-206-1)

Consumes [System Constant](#page-210-1)

Produces [Evaluated Variant](#page-202-0)

189 of 520

General Autosar Artifact

1..\*

Predefined Variant

0..\*

0..\*

«input»

«input»

Elements::Tasks

*Relation Type Related Element Mul. Note*

[Artifact](#page-203-2)

[Set](#page-202-0)

[Set](#page-206-1)

[Set](#page-202-0)

[Value Set](#page-210-1)

Consumes [Predefined Variant](#page-207-0) 0..\*

<span id="page-188-1"></span>**Figure 3.4: Evaluate Variant**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Brief Description* Document the evaluation of variants in the software description. *Description* Create or modify an Evaluated Variant Set in order to document the

«input»

0..\* «input»

System Constant Value Set

AUTOSAR CP Release 4.3.1

<span id="page-189-1"></span>BSW Module Preconfigured Configuration

Software Component Developer

1..\*

«output»

**Figure 3.5: Define Memory Addressing Modes**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

Meth.bindingTime = SystemDesignTime

**Table 3.14: Define Memory Addressing Modes**

— AUTOSAR CONFIDENTIAL —

1

0..1

*Description* Define the compiler specific configuration used in a later task to

specific integration project.

[Module Developer](#page-211-1)

[configured Config-](#page-417-1)

[nent Developer](#page-216-0)

0..1

«performs»

+MemMapAddressingModeSet

generate the "pragmas" in memory mapping header files.

The output (container MemMapAddressingModeSet) is treated as pre-configured configuration values for the "module" MemMap, because it can be prepared independently from the configuration for a

1..\* MemMapAddressingModeSet:

Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-189-0"></span>**3.1.2.5 Define Memory Addressing Modes**

Define Memory Addressing Modes

*Task Definition* **Define Memory Addressing Modes**

*Relation Type Related Element Mul. Note*

[uration](#page-417-1)

Performed by [Basic Software](#page-211-1)

Performed by [Software Compo-](#page-216-0)

Produces [BSW Module Pre-](#page-417-1)

*Brief Description*

190 of 520

Elements::Tasks

Basic Software Module Developer

1

«performs»

AUTOSAR CP Release 4.3.1

ECU Configuration Values

Document ID 068: AUTOSAR\_TR\_Methodology

ECU Integrator

Software Component Developer

0..1

«performs»

+MemMapAllocation

1

0..1

Configure Memmap Allocation

«output»

**Figure 3.6: Configure Memmap Allocation**

— AUTOSAR CONFIDENTIAL —

0..1

«performs»

Basic Software Module Developer

«performs»

BSW Module Preconfigured Configuration

+MemMapAddressingModeSet 1..\*

«input»

«input»

«input»

<span id="page-190-0"></span>**3.1.2.6 Configure Memmap Allocation**

VFB Types

Basic Software Module Implementation Description

+MemorySections 0..\* «input»

+MemorySections

0..\*

+SwAddrMethods

0..\*

Atomic Software Component Implementation

<span id="page-191-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Configure Memmap Allocation**

*Brief Description*

Elements::Tasks

in local environments.

MemMapAddressingModeSet.

SWS\_MemoryMapping.

[Module Developer](#page-211-1)

[nent Developer](#page-216-0)

[configured Config-](#page-417-1)

[Component Imple-](#page-380-0)

[Module Implemen](#page-422-1)[tation Description](#page-422-1)

*Relation Type Related Element Mul. Note*

[uration](#page-417-1)

[mentation](#page-380-0)

[Values](#page-486-0)

Performed by [Basic Software](#page-211-1)

Performed by [Software Compo-](#page-216-0)

Consumes [BSW Module Pre-](#page-417-1)

Consumes [Atomic Software](#page-380-0)

Consumes [Basic Software](#page-422-1)

Produces [ECU Configuration](#page-486-0)

192 of 520

Performed by [ECU Integrator](#page-213-0) 0..1

"MemMap".

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* Configure the ECU Configuration part MemMapAllocation for module

The output is to be used for generating memory mapping headers during ECU integration as well as for BSW and SWC compiling/linking

MemMapAllocation defines a mapping between abstract memory sections used in BSW or SWC code and compiler specific

input files. The compiler specific configuration is given as a

For more information refer to document ID 128:

0..1

0..1

Meth.bindingTime = SystemDesignTime

Consumes [VFB Types](#page-279-1) 0..\* SwAddrMethods: SwAddrMethods used

**Table 3.15: Configure Memmap Allocation**

— AUTOSAR CONFIDENTIAL —

configuration elements. The abstract sections are identified via links to SwAddrmethods (generic mapping) resp. MemorySections of the XML

pre-configured configuration for module "MemMap" via the container

1..\* MemMapAddressingModeSet: Collection of compiler specific configuration elements for memory allocation and

> for the generic mapping. Note that one SwAddrmethod can represent several

Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

addressing modes.

memory sections.

1 MemMapAllocation:

0..\* MemorySections:

0..\* MemorySections:

AUTOSAR CP Release 4.3.1

Standard Header Files

Document ID 068: AUTOSAR\_TR\_Methodology

1

ECU Integrator

1

Basic Software Module Developer

0..1

«performs»

+BSW\_MemMap

«output»

«performs»

<span id="page-192-0"></span>**3.1.2.7 Generate BSW Memory Mapping Header**

+SwAddrMethod 1..\*

+DependencyOnArtifact

+MemMapAddressingModeSet

+MemorySections

+infixes 1

1

1..\*

1

BSW Module Preconfigured Configuration

VFB Types

Basic Software Module Implementation Description

ECU Configuration Values

193 of 520

+moduleDescription

+MemMapAllocation

0..1

1

Generate BSW Memory Mapping Header

«input»

«input»

+shortName 0..1

«input»

«input»

«input»

«input»

«input»

«input»

**Figure 3.7: Generate BSW Memory Mapping Header**

— AUTOSAR CONFIDENTIAL —

Basic Software Module Description

<span id="page-193-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Generate BSW Memory Mapping Header**

Elements::Tasks

Inputs are:

name.

environment.

*Relation Type Related Element Mul. Note*

[Module Developer](#page-211-1)

[Module Implemen](#page-422-1)[tation Description](#page-422-1)

[Module Implemen](#page-422-1)[tation Description](#page-422-1)

Performed by [ECU Integrator](#page-213-0) 1 Performed by [Basic Software](#page-211-1)

Consumes [Basic Software](#page-422-1)

Consumes [Basic Software](#page-422-1)

194 of 520

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* Generate a memory mapping header to be used for one BSW module

specific (#pragma statements).

build environment is possible, but deprecated.

as well as by MemMapAllocation.

(the default case) or a group of BSW modules (e.g. an ICC2 cluster). Note that the usage of one MemMap.h for the complete BSW of one

This task can be used in ECU scope or with preliminary scope to test BSW modules. Note that the content of the generated file is compiler

• From Basic Software Module Description: The shortName is used (in the default case) as the first part of the generated file

• From VFB Types: Properties of abstract sections given by

• From Basic Software Module Implementation Description:

• From Preconfigured Configuration for module "MemMap": Collection of compiler specific configuration elements.

MemMapAllocation - this is the concrete mapping for this

(EcucValueCollection.ecucValue.moduleDescription).

• From ECU Configuration: Find the list of used BSW modules in

1 DependencyOnArtifact: Can be used to override the default name of the memory

1 MemorySections: MemorySections

Meth.bindingTime = SystemDesignTime

defined for a BSW module. This input includes optional prefixes for memory sections overriding the default rule. Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

mapping header file.

is used); optional declaration of file name (element DependencyOnArtifact) overriding the default rule.

• From ECU Configuration for module "MemMap" :

case the task is done for the whole BSW

Meth.bindingTime = CodeGenerationTime

— AUTOSAR CONFIDENTIAL —

0..1

SwAddrmethods, which in turn are referred by MemorySection

Names of the individual abstract sections (preprocessor macros) used in the code (including optional prefixes overriding the default rule); optional infixes for the file name (if the default rule

AUTOSAR CP Release 4.3.1

1 infixes: Optional infixes (denoting

1 MemMapAllocation: Mapping of the

for generic mapping resp.

SwAddrMethods

rule applies.

environment.

optional infixes.

Implementation.

0..1 shortName: The BSW module's

instance and vendor ID) to be used within the created header file name. Meth.bindingTime = SystemDesignTime

abstract sections (SwAddressMethods

MemorySection Elements for specific mapping) to the compiler specific MemMapAddressingModes.

Meth.bindingTime = SystemDesignTime

Meth.bindingTime = SystemDesignTime

Meth.bindingTime = SystemDesignTime

shortName is used as the first part of the generated file name, in case the default

Meth.bindingTime = SystemDesignTime

0..1 moduleDescription: List of used BSW modules (EcucValueCollection.ecucValue.moduleDescription) Meth.bindingTime = SystemDesignTime

1 BSW\_MemMap: The memory mapping header file to be used for one or more

> The file name has in the standardized case a form like {Mip}\_MemMap.h in which the prefixes {Mip} are determined by the module (or cluster) name and

> However, it is also possible to create a completely different filename via explicit

For more detailed rules on the name of

AUTOSAR\_SWS\_MemoryMapping.

Document ID 068: AUTOSAR\_TR\_Methodology

declaration in the BSW Module

the generated file refer to

Meth.bindingTime = CodeGenerationTime

**Table 3.16: Generate BSW Memory Mapping Header**

— AUTOSAR CONFIDENTIAL —

BSW modules in a given build

1..\* MemMapAddressingModeSet: Collection of compiler specific configuration elements for memory allocation.

*Relation Type Related Element Mul. Note*

[Values](#page-486-0)

[uration](#page-417-1)

[tion](#page-421-1)

[Values](#page-486-0)

[Files](#page-208-1)

[Module Implemen](#page-422-1)[tation Description](#page-422-1)

[configured Config-](#page-417-1)

[Module Descrip-](#page-421-1)

Consumes [VFB Types](#page-279-1) 1..\* SwAddrMethod: Referred

Consumes [Basic Software](#page-422-1)

Consumes [ECU Configuration](#page-486-0)

Consumes [BSW Module Pre-](#page-417-1)

Consumes [Basic Software](#page-421-1)

Consumes [ECU Configuration](#page-486-0)

Produces [Standard Header](#page-208-1)

AUTOSAR CP Release 4.3.1

Standard Header Files

Document ID 068: AUTOSAR\_TR\_Methodology

1

ECU Integrator

Software Component Developer

1

«performs»

Generate SWC Memory Mapping Header

0..1

+SWC\_MemMap

«output»

«performs»

<span id="page-195-0"></span>**3.1.2.8 Generate SWC Memory Mapping Header**

+SwAddrMethod 1..\*

+MemorySections

BSW Module Preconfigured Configuration

Atomic Software Component Implementation

1

VFB Types

ECU Configuration Values

196 of 520

1

0..1

+MemMapAllocation

+RteImplementationRef

+MemMapAddressingModeSet 1..\* «input»

«input»

«input»

«input»

«input»

**Figure 3.8: Generate SWC Memory Mapping Header**

— AUTOSAR CONFIDENTIAL —

<span id="page-196-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Generate SWC Memory Mapping Header**

Elements::Tasks

Inputs are:

*Relation Type Related Element Mul. Note*

[nent Developer](#page-216-0)

[mentation](#page-380-0)

[Values](#page-486-0)

[uration](#page-417-1)

[Component Imple-](#page-380-0)

[configured Config-](#page-417-1)

Consumes [VFB Types](#page-279-1) 1..\* SwAddrMethod: Referred

— AUTOSAR CONFIDENTIAL —

Performed by [ECU Integrator](#page-213-0) 1 Performed by [Software Compo-](#page-216-0)

Consumes [Atomic Software](#page-380-0)

Consumes [ECU Configuration](#page-486-0)

Consumes [BSW Module Pre-](#page-417-1)

197 of 520

environment.

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* Generate the memory mapping header file for one build environment

as well as by MemMapAllocation

Meth.bindingTime = CodeGenerationTime

0..1

and one Atomic Software Component. This task can be used in ECU scope or with preliminary scope to test software component. Note that the generated header file is compiler specific (#pragma statements).

• From VFB Types: Properties of abstract sections given by

• From Software Component Implementation, element

• From ECU Configuration for module "MemMap" :

(preprocessor macros) used in the code.

SwAddrmethods, which in turn are referred by MemorySection

MemorySection: Names of the individual abstract sections

• From Preconfigured Configuration for module "MemMap": Collection of compiler specific configuration elements.

MemMapAllocation - This is the concrete mapping for this

• From ECU Configuration: Find (optionally) the list of used

Component.

SwAddrMethods

software component implementations by usage of the RTE ECU Configuration "RteSwComponentType.RteImplementationRef"

> 1 MemorySections: MemorySections defined for an Atomic Software

> 1 MemMapAllocation: Mapipng of the

for generic mapping resp.

Meth.bindingTime = SystemDesignTime

abstract sections (SwAddressMethods

MemorySection Elements for specific mapping) to the compiler specific MemMapAddressingModes.

Meth.bindingTime = SystemDesignTime

Meth.bindingTime = SystemDesignTime

Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

1..\* MemMapAddressingModeSet: Collection of compiler specific configuration elements for memory allocation.

AUTOSAR CP Release 4.3.1

0..1 RteImplementationRef: Existence of

1 SWC\_MemMap: One header per

the generated file refer to

Meth.bindingTime = CodeGenerationTime

> BSW Module Preconfigured Configuration

Document ID 068: AUTOSAR\_TR\_Methodology

1..\*

build environment.

type name.

Software Component Developer

**Table 3.17: Generate SWC Memory Mapping Header**

0..1

«performs»

«output»

**Figure 3.9: Define Compiler Memory Classes**

— AUTOSAR CONFIDENTIAL —

+MemMap config for compiler memclasses

software component type for a given

For more detailed rules on the name of

AUTOSAR\_SWS\_MemoryMapping.

The file name follows the pattern {componentTypeName}\_MemMap.h in which the prefix componentTypeName is determined by the software component

SWCs could be identified by usage of the RTE ECU Configuration "RteSwComponentType.RteImplementationRef" Meth.bindingTime = SystemDesignTime

*Relation Type Related Element Mul. Note*

[Values](#page-486-0)

[Files](#page-208-1)

<span id="page-197-0"></span>**3.1.2.9 Configure Compiler Memory Classes**

Basic Software Module Developer

«performs»

1

Configure Compiler Memory Classes

198 of 520

Consumes [ECU Configuration](#page-486-0)

Produces [Standard Header](#page-208-1)

<span id="page-198-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Configure Compiler Memory Classes**

*Relation Type Related Element Mul. Note*

[uration](#page-417-1)

[Module Developer](#page-211-1)

[configured Config-](#page-417-1)

[nent Developer](#page-216-0)

Performed by [Basic Software](#page-211-1)

Performed by [Software Compo-](#page-216-0)

Produces [BSW Module Pre-](#page-417-1)

*Brief Description*

199 of 520

Elements::Tasks

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* Define the compiler specific configuration for "memory classes" used in

configuration header file (Compiler\_Cfg.h).

Meth.bindingTime = SystemDesignTime

**Table 3.18: Configure Compiler Memory Classes**

— AUTOSAR CONFIDENTIAL —

the configuration for a specific integration project.

1

0..1

a later task to generate the preprocessor code of the compiler

The output is treated as pre-configured configuration values for the "module" MemMap, because it can be prepared independently from

SWCs.).

ones).

1..\* MemMap config for compiler

memclasses: Set the parameter values that define generic MemClassSymbols (i.e. those not defined by modules or

Set the parameter values that define the implementation behind all kind of MemClassSymbols (generic and local

Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR CP Release 4.3.1

Software Component Developer

ECU Integrator

1

<span id="page-199-1"></span>Standard Header Files

Document ID 068: AUTOSAR\_TR\_Methodology

Generate Compiler Configuration

0..1 «performs»

0..1

«performs»

«performs»

«output»

+Compiler\_Cfg

for one build environment to be used for all BSW modules and software

Basic Software Module Developer

«input»

<span id="page-199-0"></span>**3.1.2.10 Generate Compiler Configuration**

+CompilerMemClassConfiguration

+ModuleDescription

+RteImplementationRef

*Task Definition* **Generate Compiler Configuration**

Elements::Tasks

components.

[Module Developer](#page-211-1)

[nent Developer](#page-216-0)

*Relation Type Related Element Mul. Note*

Performed by [ECU Integrator](#page-213-0) 1 Performed by [Basic Software](#page-211-1)

Performed by [Software Compo-](#page-216-0)

1..\* «input»

+MemorySections

+SwAddrMethod

+MemorySections

0..\*

1..\*

«input»

«input»

«input»

«input»

**Figure 3.10: Generate Compiler Configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* This task generates a compiler configuration header (Compiler\_cfg.h)

Meth.bindingTime = CodeGenerationTime

— AUTOSAR CONFIDENTIAL —

0..1

0..1

ECU Configuration Values

*Brief Description*

200 of 520

BSW Module Preconfigured Configuration

Basic Software Module Implementation Description

1..\*

0..1

0..1

VFB Types

Atomic Software Component Implementation

AUTOSAR CP Release 4.3.1

1..\* CompilerMemClassConfiguration: The parameters "MemMapCompilerMem-

> "MemMapGenericCompilerMem-ClassSymbolImpl" define the implementation behind a MemClassSymbol.

MemorySections defined for BSW

SwAddrMethods. They provide the default names for the compiler memory

0..1 ModuleDescription: List of used BSW modules (EcucValueCollection.ecucValue.moduleDescription) Meth.bindingTime = SystemDesignTime

0..1 RteImplementationRef: Existence of

0..\* MemorySections: Find referred SwAddrMethods or specific memClassSymbols in the

Software Components.

1 Compiler\_Cfg: The output file

Meth.bindingTime = CodeGenerationTime

Meth.bindingTime = SystemDesignTime

Meth.bindingTime = SystemDesignTime

Meth.bindingTime = SystemDesignTime

SWCs could be identified by usage of the RTE ECU Configuration "RteSwComponentType.RteImplementationRef" Meth.bindingTime = SystemDesignTime

MemorySections defined for Atomic

"Compiler\_Cfg.h" configures the abstraction of compiler specifics.

Document ID 068: AUTOSAR\_TR\_Methodology

Meth.bindingTime = SystemDesignTime

ClassSymbolImpl" and

1..\* MemorySections: Find referred SwAddrMethods or specific memClassSymbols in the

modules.

classes.

*Relation Type Related Element Mul. Note*

[uration](#page-417-1)

[configured Config-](#page-417-1)

[Module Implemen](#page-422-1)[tation Description](#page-422-1)

Consumes [VFB Types](#page-279-1) 1..\* SwAddrMethod: Referred

Consumes [BSW Module Pre-](#page-417-1)

Consumes [Basic Software](#page-422-1)

Consumes [ECU Configuration](#page-486-0)

Consumes [ECU Configuration](#page-486-0)

Consumes [Atomic Software](#page-380-0)

Produces [Standard Header](#page-208-1)

<span id="page-200-0"></span>**3.1.3 Work Products**

201 of 520

<span id="page-200-1"></span>**3.1.3.1 General Documentation**

[Values](#page-486-0)

[Values](#page-486-0)

[mentation](#page-380-0)

[Files](#page-208-1)

[Component Imple-](#page-380-0)

**Table 3.19: Generate Compiler Configuration**

— AUTOSAR CONFIDENTIAL —

<span id="page-201-2"></span>AUTOSAR CP Release 4.3.1

*Artifact* **General Documentation**

*Relation Type Related Element Mul. Note*

[able](#page-205-3)

[mentation](#page-185-3)

AUTOSAR.

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

[tion](#page-304-0)

[Names](#page-187-0)

[Component](#page-359-1)

[Software Compo-](#page-376-0)

[tion to the Software](#page-359-1)

*Brief Description*

*Kind* Custom

<span id="page-201-0"></span>**3.1.3.2 Alias Name Set**

Aggregated by [General Deliver-](#page-205-3)

Produced by [Add General Docu-](#page-185-3)

*Artifact* **Alias Name Set**

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic](#page-376-0)

Aggregated by [System Descrip-](#page-304-0)

Produced by [Define Alias](#page-187-0)

Consumed by [Add Documenta-](#page-359-1)

<span id="page-201-1"></span>**3.1.3.3 Evaluated Variant Set**

202 of 520

Consumed by [Generate A2L](#page-477-0) 0..\* Use meta model element AliasNameSet 1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

0..\*

1

**Table 3.20: General Documentation**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Brief Description* Set of alias names for AUTOSAR model elements for usage outside of

*Description* Set of alias names, each consisting of the name (string) itself and the reference to the model element it renames.

> Each reference to a model element is either a reference to an Identifiable or to an entry in an ECU Flat Map or System Flat Map.

For an explanation of uses cases see task Define Alias Names.

0..\*

1

**Table 3.21: Alias Name Set**

— AUTOSAR CONFIDENTIAL —

0..1 Alias names valid in the context of the

0..\* Optional input in order to refer to unique names defined in an Alias Name Set

Document ID 068: AUTOSAR\_TR\_Methodology

(e.g. System Constants).

delivered components.

<span id="page-201-3"></span>Elements::Work Products

Elements::Work Products

*Description* General documentation link to a given work product

<span id="page-202-0"></span>AUTOSAR CP Release 4.3.1

*Artifact* **Evaluated Variant Set**

*Brief Description* A set of evaluated variants

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

ArPackages (referrred as "evaluatedElements") are able to support one or more particular variant. It can thus be used to document which variants are support by a certain delivery, e.g. of a software component

In other words, for a given set of evaluatedElements this element represents a table of evaluated variants, where each PredefinedVariant

swSystemConstantValue (part of System Constant Value Set) resp. postbuildVariantCriterionValue (part of Postbuid Variant Set) represents

In a graphical representation each swSystemConstantValueSet / postBuildVariantCriterionValueSet could be used as an intermediate

The Evaluated Variant Set comes with an attribute "approvalStatus". If this is set to "APPROVED" it expresses that the evaluatedElements are

Note that an evaluatedElement could be another Evaluated Variant Set. This allows to establish a hierarchy of EvaluatedVariantSets.

0..1 Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

represents one column. In this column each descendant

known be valid for the given evaluated variants.

0..1

0..\*

0..\*

1

0..\*

0..\*

1

**Table 3.22: Evaluated Variant Set**

— AUTOSAR CONFIDENTIAL —

Elements::Work Products

or of a system.

one entry.

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

[Model](#page-352-0)

[Variants](#page-294-1)

[Variant](#page-432-1)

[tem Variant Model](#page-344-0)

[ants](#page-257-1)

Set

[tion](#page-304-0)

Aggregated by [VFB System](#page-262-0) 0..\*

Produced by [Evaluate Variant](#page-188-1) 1 Produced by [Define Integration](#page-432-1)

Consumed by [Evaluate Variant](#page-188-1) 0..1

[Software Compo-](#page-376-0)

[System Variant](#page-352-0)

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic](#page-376-0)

Aggregated by [ECU Extract of](#page-352-0)

Aggregated by [System Descrip-](#page-304-0)

Produced by [Define System](#page-294-1)

Produced by [Define VFB Vari-](#page-257-1)

Consumed by [Extract ECU Sys-](#page-344-0)

Use meta model element EvaluatedVariant

203 of 520

*Description* This artifact represents a table defining which ArElements or

headline in the table column.

<span id="page-203-3"></span>AUTOSAR CP Release 4.3.1

<span id="page-203-0"></span>**3.1.3.4 Autosar Specification**

*Brief Description*

*Kind*

*Deliverable* **Autosar Specification**

Consumed by [Create Profile of](#page-180-0)

<span id="page-203-1"></span>**3.1.3.5 General Autosar Artifact**

*Kind* AUTOSAR XML

Aggregated by [General Deliver-](#page-205-3)

Produced by [Define ASIL For A](#page-226-0)

204 of 520

*Relation Type Related Element Mul. Note*

[able](#page-205-3)

[UTOSAR Element](#page-226-0)

*Relation Type Related Element Mul. Note*

[Point](#page-180-0)

*Artifact* **General Autosar Artifact**

[Data Exchange](#page-180-0)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* An Autosar specification that is part of the Autosar standard. E.g.

**Table 3.23: Autosar Specification**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* This artifact represents the data which are common to all AUTOSAR

Each file starts with the root element AUTOSAR.

Elements::Work Products *Brief Description* Describes the meta data for an AUTOSAR artifact.

XML artifacts.

the same package.

Constraints, Specification of Communication, etc.

Software Component Template, Main Requirements, Autosar Model

<span id="page-203-2"></span>point.

The content of such an artifact below this root element is organized by packages using the element ARPackage. Packages can be nested. It is important to understand, that the hierarchy defined via packages and other aggregated elements can (in general) span over several XML files, i.e. over several artifacts. That means, if an aggregation is "split" between several files, each file is considered as a separate artifact by the methodology, even if the elements are formally aggregated within

All elements derived from meta-class Identifiable can carry

0..\*

1

— AUTOSAR CONFIDENTIAL —

documentation and administrative description based on the element AdminData. Note that ARPackage is itself derived from Identifiable, so there can be AdminData for the top-level package, for sub-packages and for more specific elements (derived from Identifiable) as well. The AdminData among other things contain revision information (including the artifact version) based on the metamodel element DocRevision .

Document ID 068: AUTOSAR\_TR\_Methodology

0..\* The Autosar specifications that are

analyzed in order to figure out which data is required for the given data exchange

Elements::Work Products

AUTOSAR CP Release 4.3.1

0..\* Allocated Elements:

0..\* Allocated Elements:

1 An Autosar model can be validated against the Agreed Profile for Data Exchange Point. Default values of attributes that are not defined in the Agreed Profile of Data Exchange Point are retrieved from the Baseline Profile of

0..\* The analysis of existing Autosar models

development of a Profile of Data

Exchange Point.

General Deliverable

0..\*

Document ID 068: AUTOSAR\_TR\_Methodology

«SPEM\_Aggregation»

that are typically exchanged at a specific Data Exchange Point can help during the

Data Exchange Point.

1

1..\*

1..\*

0..\*

0..\*

**Table 3.24: General Autosar Artifact**

General Autosar Artifact General Non Autosar Artifact General Documentation

**Figure 3.11: General Deliverable**

— AUTOSAR CONFIDENTIAL —

0..\*

«SPEM\_Aggregation»

*Relation Type Related Element Mul. Note*

[Measure](#page-229-0)

[Measure](#page-229-0)

[Point](#page-180-0)

[Measure](#page-225-1)

[quirement](#page-225-0)

«SPEM\_Aggregation»

0..\*

[Requirement](#page-230-0)

[Data Exchange](#page-180-0)

[Requirement](#page-230-0)

[UTOSAR Element](#page-226-0)

[ance of Autosar](#page-181-0) [Model against](#page-181-0) [Profile for Data](#page-181-0) [Exchange Point](#page-181-0)

Produced by [Define Admin Data](#page-186-1) 1 Produced by [Allocate Safety](#page-229-0)

Produced by [Allocate Safety](#page-230-0)

Consumed by [Define ASIL For A](#page-226-0)

Consumed by [Validate Compli-](#page-181-0)

Consumed by [Allocate Safety](#page-229-0)

Consumed by [Allocate Safety](#page-230-0)

Consumed by [Create Profile of](#page-180-0)

Consumed by [Define Safety](#page-225-1)

Consumed by [Define Safety Re-](#page-225-0)

<span id="page-204-0"></span>**3.1.3.6 General Deliverable**

205 of 520

Use meta model element ARPackage 1 Use meta model element AUTOSAR 1

Consumed by [Evaluate Variant](#page-188-1) 1..\*

<span id="page-205-3"></span>AUTOSAR CP Release 4.3.1

*Deliverable* **General Deliverable**

*Kind* Delivered

Aggregates [General Autosar](#page-203-2)

Aggregates [General Documen-](#page-201-2)

Aggregates [General Non](#page-205-2)

<span id="page-205-0"></span>**3.1.3.7 General Non-Autosar Artifact**

*Kind* Custom

<span id="page-205-1"></span>**3.1.3.8 Postbuild Variant Set**

206 of 520

Aggregated by [General Deliver-](#page-205-3)

Consumed by [Provide RTE Cali-](#page-431-2)

Consumed by [Create Profile of](#page-180-0)

*Relation Type Related Element Mul. Note*

[Artifact](#page-203-2)

[tation](#page-201-2)

*Artifact* **General Non Autosar Artifact**

*Relation Type Related Element Mul. Note*

[able](#page-205-3)

[Point](#page-180-0)

[Autosar Artifact](#page-205-2)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

artifacts (see General Non AUTOSAR Artifact).

0..\*

0..\*

0..\*

**Table 3.25: General Deliverable**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

<span id="page-205-2"></span>0..\*

**Table 3.26: General Non Autosar Artifact**

— AUTOSAR CONFIDENTIAL —

1..\* input from calibration process

0..\* Custom specification for data exchange (textual or non-AUTOSAR exchange format (e.g. FIBEX, DBC, LDF))

Document ID 068: AUTOSAR\_TR\_Methodology

Elements::Work Products

*Brief Description* Describes the data for a non AUTOSAR artifact. *Description* Describes the data for a non AUTOSAR artifact.

[bration Dataset](#page-431-2)

[Data Exchange](#page-180-0)

element AutosarEngineeringObject (see

Especially it contains a catalog of all included artifacts. These can be AUTOSAR artifacts (see General Autosar Artifact) or non-AUTOSAR

An AUTOSAR XML artifact which is contained in the catalog may refer to an non AUTOSAR Artifact whithin the catalog via the metamodel

AUTOSAR\_TPS\_GenericStructureTemplate.pdf for further description).

Elements::Work Products

*Brief Description* General data for an XML based deliverable within AUTOSAR. *Description* General data for an XML based deliverable within AUTOSAR :

<span id="page-206-1"></span>AUTOSAR CP Release 4.3.1

*Artifact* **Postbuild Variant Set**

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic](#page-376-0)

Aggregated by [ECU Extract of](#page-352-0)

Aggregated by [System Descrip-](#page-304-0)

In/out [Define System](#page-294-1)

In/out [Define Integration](#page-432-1)

In/out [Define VFB Vari-](#page-257-1)

Consumed by [Generate RTE](#page-475-1)

Consumed by [Generate Atomic](#page-360-1)

Consumed by [Generate RTE](#page-470-1)

Consumed by [Extract ECU Sys-](#page-344-0)

Use meta model element PostBuildVariant

<span id="page-206-0"></span>**3.1.3.9 Predefined Variant**

207 of 520

Consumed by [Evaluate Variant](#page-188-1) 0..\*

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

[Model](#page-352-0)

[Variants](#page-294-1)

[Variant](#page-432-1)

[Postbuild Dataset](#page-475-1)

[Software Com](#page-360-1)[ponent Contract](#page-360-1) [Header Files](#page-360-1)

[Prebuild Dataset](#page-470-1)

[tem Variant Model](#page-344-0)

CriterionValueSet

[ants](#page-257-1)

[tion](#page-304-0)

Aggregated by [VFB System](#page-262-0) 0..\*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Brief Description* Set of Postbuild Variant Criterion Values used to define post-build

*Description* Set of Postbuild Variant Criterion Values used to define post-build

Such a set does not necessarily define a variant which is actually used. To define a meaningful variant in the production process, such a set is

to be used via reference by artifact PredefinedVariant.

0..1

0..\*

0..\*

1

0..\*

0..\*

1

0..1

0..1

0..\*

1

**Table 3.27: Postbuild Variant Set**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Elements::Work Products

variants of the software.

variants of the software.

[Software Compo-](#page-376-0)

[System Variant](#page-352-0)

<span id="page-207-0"></span>AUTOSAR CP Release 4.3.1

*Artifact* **Predefined Variant**

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic](#page-376-0)

Aggregated by [ECU Extract of](#page-352-0)

Aggregated by [System Descrip-](#page-304-0)

Produced by [Define Integration](#page-432-1)

Produced by [Define System](#page-294-1)

Produced by [Define VFB Vari-](#page-257-1)

Consumed by [Generate BSW](#page-406-1)

Consumed by [Generate RTE](#page-475-1)

Consumed by [Generate RTE](#page-470-1)

Consumed by [Generate Atomic](#page-360-1)

Consumed by [Extract ECU Sys-](#page-344-0)

Consumed by [Generate Compo-](#page-364-1)

208 of 520

Consumed by [Evaluate Variant](#page-188-1) 0..\*

Use meta model element PredefinedVariant 1

[Set](#page-364-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Brief Description* Defines a variant predefined for usage in subsequent process steps. *Description* Defines one variant of a software description for delivery and/or usage

0..\*

0..\*

0..\*

1

0..\*

1

1

1

0..1

0..\*

0..\*

**Table 3.28: Predefined Variant**

— AUTOSAR CONFIDENTIAL —

in subsequent process steps. The actual definition of all settings which make up this variant is given by attached System Constant Value Set (all settings which are resolved prior to post-build) and/or Postbuid Variant Set (all settings which are resolved after software build). These sets may be part of the same artifact or may be separated artifacts. Via these settings, the actual values which make up a particular variant,

1 Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

Elements::Work Products

are selected.

[Software Compo-](#page-376-0)

[System Variant](#page-352-0)

[Module Prebuild](#page-406-1)

[Postbuild Dataset](#page-475-1)

[Prebuild Dataset](#page-470-1)

[Software Com](#page-360-1)[ponent Contract](#page-360-1) [Header Files](#page-360-1)

[tem Variant Model](#page-344-0)

[nent Prebuild Data](#page-364-1)

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

[Model](#page-352-0)

[Variant](#page-432-1)

[Variants](#page-294-1)

[Data Set](#page-406-1)

[ants](#page-257-1)

[tion](#page-304-0)

Aggregated by [VFB System](#page-262-0) 0..\*

<span id="page-208-1"></span>AUTOSAR CP Release 4.3.1

<span id="page-208-0"></span>**3.1.3.10 Standard Header Files**

*Kind* Source Code

209 of 520

Produced by [Generate BSW](#page-193-0)

*Relation Type Related Element Mul. Note*

[Header](#page-193-0)

*Artifact* **Standard Header Files**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Brief Description* Overall header files to be included by each standardized BSW module, optionally also by Software Component code. *Description* Overall header files to be included by each standardized BSW module,

> optionally also by Software Component code. For simplicity of the methodology, these are modeled as one artifact though in practice

• (<prefixes>\_)MemMap.h - defines a common set of macros in order to define abstract memory sections for code and data in the source code . The prefixes indicates whether the scope is limited to a component, module or some other source code area (e.g. an ICC2 cluster). Note that the usage of one MemMap.h for the complete BSW is possible, but deprecated. It is also possible to use a completely different filename via explicit declaration in the BSW Module Implementation Description. • Std\_Types.h - defines a common set of C data types for usage within the basic software, this header includes the following two

• Compiler.h (in turn including Compiler\_Cfg.h) - for abstraction of compiler specifics, in which the second header is the part that is

> 1 BSW\_MemMap: The memory mapping header file to be used for one or more

> > The file name has in the standardized case a form like {Mip}\_MemMap.h in which the prefixes {Mip} are determined by the module (or cluster) name and

> > However, it is also possible to create a completely different filename via explicit

For more detailed rules on the name of

AUTOSAR\_SWS\_MemoryMapping.

Document ID 068: AUTOSAR\_TR\_Methodology

declaration in the BSW Module

the generated file refer to

Meth.bindingTime = CodeGenerationTime

BSW modules in a given build

• Platform\_Types.h - for abstraction of platform specific types

environment.

optional infixes.

Implementation.

Elements::Work Products

these are several different files:

headers:

[Memory Mapping](#page-193-0)

subject to configuration

— AUTOSAR CONFIDENTIAL —

AUTOSAR CP Release 4.3.1

1 Compiler\_Cfg: The output file

1 SWC\_MemMap: One header per

the generated file refer to

Meth.bindingTime = CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

Document ID 068: AUTOSAR\_TR\_Methodology

1 Meth.bindingTime =

1 Meth.bindingTime =

1 Meth.bindingTime =

1 Meth.bindingTime =

1 Meth.bindingTime =

0..1 Meth.bindingTime =

Meth.bindingTime = CodeGenerationTime

build environment.

type name.

"Compiler\_Cfg.h" configures the abstraction of compiler specifics.

software component type for a given

For more detailed rules on the name of

AUTOSAR\_SWS\_MemoryMapping.

The file name follows the pattern {componentTypeName}\_MemMap.h in which the prefix componentTypeName is determined by the software component

*Relation Type Related Element Mul. Note*

[Header](#page-196-0)

[Configuration](#page-199-1)

[Memory Mapping](#page-196-0)

[Software Compo-](#page-367-1)

[nent](#page-367-1)

[Core Code](#page-404-1)

[Source Code](#page-472-0)

[ponent in ECU](#page-371-1)

[Software Compo-](#page-366-0)

**Table 3.29: Standard Header Files**

— AUTOSAR CONFIDENTIAL —

[Module](#page-400-0)

[context](#page-371-1)

[nent](#page-366-0)

Produced by [Generate Compiler](#page-199-1)

Produced by [Generate SWC](#page-196-0)

Consumed by [Compile Atomic](#page-367-1)

Consumed by [Compile BSW](#page-404-1)

Consumed by [Compile ECU](#page-472-0)

Consumed by [Implement a BSW](#page-400-0)

Consumed by [Re-compile Com-](#page-371-1)

Consumed by [Implement Atomic](#page-366-0)

<span id="page-209-0"></span>**3.1.3.11 System Constant Value Set**

<span id="page-210-1"></span>AUTOSAR CP Release 4.3.1

*Artifact* **System Constant Value Set**

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic](#page-376-0)

Aggregated by [ECU Extract of](#page-352-0)

Aggregated by [System Descrip-](#page-304-0)

In/out [Define System](#page-294-1)

In/out [Define Integration](#page-432-1)

In/out [Define VFB Vari-](#page-257-1)

Consumed by [Generate BSW](#page-406-1)

Consumed by [Generate RTE](#page-470-1)

Consumed by [Generate Compo-](#page-364-1)

Consumed by [Generate Atomic](#page-360-1)

Consumed by [Extract ECU Sys-](#page-344-0)

Use meta model element SwSystemcon-

<span id="page-210-0"></span>**3.1.4 Roles**

211 of 520

Consumed by [Evaluate Variant](#page-188-1) 0..\*

software.

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

[Model](#page-352-0)

[Variants](#page-294-1)

[Variant](#page-432-1)

[Data Set](#page-406-1)

[ants](#page-257-1)

[Set](#page-364-1)

[tion](#page-304-0)

Aggregated by [VFB System](#page-262-0) 0..\*

[Software Compo-](#page-376-0)

[System Variant](#page-352-0)

[Module Prebuild](#page-406-1)

[Prebuild Dataset](#page-470-1)

[nent Prebuild Data](#page-364-1)

[Software Com](#page-360-1)[ponent Contract](#page-360-1) [Header Files](#page-360-1)

[tem Variant Model](#page-344-0)

stantValueSet

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* Set of System Constant Values used to define pre-build variants of the

to be used via reference by artifact PredefinedVariant.

0..\*

0..\*

0..\*

1

0..\*

0..\*

1

1

0..\*

1

**Table 3.30: System Constant Value Set**

— AUTOSAR CONFIDENTIAL —

1..\* Meth.bindingTime =

CodeGenerationTime

0..1 Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

Such a set does not necessarily define a variant which is actually used. To define a meaningful variant in the production process, such a set is

Elements::Work Products *Brief Description* Set of System Constant Values used to handle variants.

AUTOSAR CP Release 4.3.1

*Role* **AUTOSAR Partnership**

*Description*

*Description*

212 of 520

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Brief Description* The AUTOSAR Partnership development defines standard artifacts.

**Table 3.31: AUTOSAR Partnership**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

<span id="page-211-0"></span>1

1

1

0..1

0..1

<span id="page-211-1"></span>0..1

1

1

Document ID 068: AUTOSAR\_TR\_Methodology

— AUTOSAR CONFIDENTIAL —

**Table 3.32: Basic Software Designer**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Brief Description* Role responsible to develop and deliver a Basic Software Module.

contrast to the Basic Software Module Developer he is responsible for the consistency of interfaces and data types between modules.

*Brief Description* Role responsible for the overall design of the Basic Software. *Description* Role responsible for the overall design of the Basic Software. In

Elements::Roles

Elements::Roles

*Relation Type Related Element Mul. Note*

*Relation Type Related Element Mul. Note*

[havior](#page-396-1)

[tries](#page-393-1)

[faces](#page-394-1)

[tion](#page-301-1)

[former Specifica-](#page-301-1)

[Block Software](#page-250-1)

[Specific Module](#page-395-1)

[Component](#page-250-1)

[Definition](#page-395-1)

*Role* **Basic Software Module Developer**

*Relation Type Related Element Mul. Note*

[Core Code](#page-404-1)

[Classes](#page-198-0)

[piler Memory](#page-198-0)

Elements::Roles

Performs [Define BSW Be-](#page-396-1)

Performs [Define BSW En-](#page-393-1)

Performs [Define BSW Inter-](#page-394-1)

Performs [Define VFB Nv](#page-250-1)

Performs [Define Vendor](#page-395-1)

Performs [Compile BSW](#page-404-1)

Performs [Configure Com-](#page-198-0)

Performs [Create Library](#page-403-0) 1

Performs [Define BSW Types](#page-392-2) 1 Performs [Create Trans-](#page-301-1)

*Role* **Basic Software Designer**

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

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

<span id="page-212-0"></span>0..1

1

0..1

Document ID 068: AUTOSAR\_TR\_Methodology

— AUTOSAR CONFIDENTIAL —

**Table 3.33: Basic Software Module Developer**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Brief Description* The calibration engieer determines the calibration parameters of an

[tries](#page-393-1)

[faces](#page-394-1)

[ule Timing](#page-397-1)

[Data Set](#page-406-1)

[Files](#page-398-1)

[Module](#page-400-0)

[cation](#page-191-0)

[Definition](#page-395-1)

[Header](#page-193-0)

[Configuration](#page-199-1)

[nent Resources](#page-370-1)

Elements::Roles

[rameter Compo-](#page-247-1)

ECU.

*Relation Type Related Element Mul. Note*

[nent](#page-247-1)

[tion Model](#page-464-0)

[Addressing Modes](#page-189-1)

[Module Generator](#page-401-1)

[Module Prebuild](#page-406-1)

[Contract Header](#page-398-1)

[Memmap Allo-](#page-191-0)

[Specific Module](#page-395-1)

[Memory Mapping](#page-193-0)

Performs [Define BSW En-](#page-393-1)

Performs [Define BSW Inter-](#page-394-1)

Performs [Define BSW Mod-](#page-397-1)

Performs [Develop BSW](#page-401-1)

Performs [Generate BSW](#page-406-1)

Performs [Generate BSWM](#page-398-1)

Performs [Implement a BSW](#page-400-0)

Performs [Define Vendor](#page-395-1)

Performs [Generate BSW](#page-193-0)

Performs [Generate Compiler](#page-199-1)

Performs [Measure Compo-](#page-370-1)

*Role* **Calibration Engineer**

Performs [Define VFB Pa-](#page-247-1)

Performs [Generate A2L](#page-477-0) 1 Performs [Create MC Func-](#page-464-0)

*Description*

213 of 520

Performs [Configure](#page-191-0)

Performs [Define BSW Types](#page-392-2) 1 Performs [Define Memory](#page-189-1)

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[stants](#page-255-1)

[bration Dataset](#page-431-2)

Elements::Roles

Elements::Roles *Brief Description* Integrates the complete software on an ECU.

*Relation Type Related Element Mul. Note*

*Relation Type Related Element Mul. Note*

[nostics](#page-447-1)

[Source Code](#page-472-0)

[ware abstraction](#page-454-1)

[Management](#page-444-0)

[dog Manager](#page-442-1)

[Component](#page-451-1)

[former](#page-459-1)

0..1

0..1

respect to the standard artifacts defined by the autosar consortium.

generating necessary code and completing the configuration of all

software components and basic software modules.

1

1

1

1

1

1

1

Document ID 068: AUTOSAR\_TR\_Methodology

— AUTOSAR CONFIDENTIAL —

**Table 3.34: Calibration Engineer**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Brief Description* The certification agency verifies the conformance of artifacts with

<span id="page-213-0"></span>**Table 3.35: Certification Agency**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* Integrates the complete software on an ECU, which includes

Performs [Define VFB Con-](#page-255-1)

Performs [Provide RTE Cali-](#page-431-2)

*Role* **Certification Agency**

*Role* **ECU Integrator**

Performs [Compile ECU](#page-472-0)

Performs [Configure Com](#page-453-0) 1 Performs [Configure Debug](#page-457-0) 1 Performs [Configure Diag-](#page-447-1)

Performs [Configure ECUC](#page-437-0) 1 Performs [Configure IO Hard-](#page-454-1)

Performs [Configure MCAL](#page-455-1) 1 Performs [Configure Mode](#page-444-0)

Performs [Configure NvM](#page-445-1) 1 Performs [Configure OS](#page-439-0) 1 Performs [Configure RTE](#page-441-0) 1 Performs [Configure Trans-](#page-459-1)

Performs [Configure Watch-](#page-442-1)

Performs [Connect Service](#page-451-1)

214 of 520

*Description*

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[ing](#page-435-1)

[Variant](#page-432-1)

[Code](#page-461-0)

[Header](#page-193-0)

[Communication](#page-342-0)

[W Configuration](#page-461-0)

[Memory Mapping](#page-193-0)

[Ecu Configuration](#page-433-1)

[Configuration](#page-199-1)

[C Data Support](#page-462-1)

[Postbuild Dataset](#page-475-1)

[Prebuild Dataset](#page-470-1)

[Memory Mapping](#page-196-0)

[ECU Configuration](#page-434-1)

[bration Dataset](#page-431-2)

[Memmap Allo-](#page-191-0)

[Block Software](#page-250-1)

[Header](#page-196-0)

[sources](#page-478-1)

[cation](#page-191-0)

[tion Model](#page-464-0)

[Component](#page-250-1)

[uler](#page-468-1)

[ecutable](#page-474-0)

[Component](#page-449-0)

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

Document ID 068: AUTOSAR\_TR\_Methodology

— AUTOSAR CONFIDENTIAL —

Performs [Create Library](#page-403-0) 1 Performs [Create Service](#page-449-0)

Performs [Define ECU Tim-](#page-435-1)

Performs [Define Integration](#page-432-1)

Performs [Extract the ECU](#page-342-0)

Performs [Generate BS](#page-461-0)

Performs [Generate BSW](#page-193-0)

Performs [Generate Base](#page-433-1)

Performs [Generate Compiler](#page-199-1)

Performs [Generate ECU Ex-](#page-474-0)

Performs [Generate Local M](#page-462-1)

Performs [Generate RTE](#page-470-1)

Performs [Generate SWC](#page-196-0)

Performs [Generate Sched-](#page-468-1)

Performs [Generate Updated](#page-434-1)

Performs [Measure Re-](#page-478-1)

Performs [Provide RTE Cali-](#page-431-2)

Performs [Create MC Func-](#page-464-0)

Performs [Define VFB Nv](#page-250-1)

Performs [Extend Topology](#page-297-1) 0..1

Performs [Configure](#page-191-0)

215 of 520

Performs [Generate OS](#page-469-1) 1 Performs [Generate RTE](#page-466-0) 1 Performs [Generate RTE](#page-475-1)

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[nario](#page-345-0)

[ogy](#page-338-2)

[W](#page-369-0)

*Role* **Software Component Designer**

*Relation Type Related Element Mul. Note*

[tem Timing](#page-343-0)

[Composition](#page-341-0)

[ECU Flat Map](#page-339-0)

[Prototyping Sce-](#page-345-0)

[tem Variant Model](#page-344-0)

[nent Header File in](#page-362-1) [Vendor Mode](#page-362-1)

[Component to BS](#page-369-0)

[nent Resources](#page-370-1)

Elements::Roles

[tion to the Software](#page-359-1)

[Software Com](#page-355-1)[ponent Internal](#page-355-1)

[Driver Component](#page-249-1)

[Abstraction Com-](#page-248-1)

[plication Software](#page-245-1)

[position Compo-](#page-241-1)

[tency Needs](#page-372-1)

[Component](#page-245-1)

[ponent](#page-248-1)

[nent](#page-241-1)

[Component](#page-359-1)

[Behavior](#page-355-1)

*Brief Description* Designer of software components and VFB systems.

0..1

0..1

0..1

0..1

0..1

0..1

0..1

0..1

<span id="page-215-0"></span>0..1

1

1

1

1

1

1

1

Document ID 068: AUTOSAR\_TR\_Methodology

— AUTOSAR CONFIDENTIAL —

**Table 3.36: ECU Integrator**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

Performs [Extract ECU Rapid](#page-345-0)

Performs [Extract ECU Sys-](#page-343-0)

Performs [Extract ECU Sys-](#page-344-0)

Performs [Extract ECU Topol-](#page-338-2)

Performs [Flatten Software](#page-341-0)

Performs [Generate Compo-](#page-362-1)

Performs [Generate or Adjust](#page-339-0)

Performs [Map Software](#page-369-0)

Performs [Measure Compo-](#page-370-1)

Performs [Add Documenta-](#page-359-1)

Performs [Define Atomic](#page-355-1)

Performs [Define Complex](#page-249-1)

Performs [Define Consis-](#page-372-1)

Performs [Define ECU](#page-248-1)

Performs [Define VFB Ap-](#page-245-1)

Performs [Define VFB Com-](#page-241-1)

*Description*

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[stants](#page-255-1)

[faces](#page-252-1)

[ants](#page-257-1)

[W](#page-369-0)

[Map](#page-356-1)

[Software](#page-251-1)

[sor or Actuator](#page-246-1)

[Components to](#page-251-1) [Integrate Legacy](#page-251-1)

[Component to BS](#page-369-0)

[ponent Constraints](#page-244-1)

[Block Software](#page-250-1)

[Component](#page-250-1)

[Level](#page-240-0)

*Role* **Software Component Developer**

*Relation Type Related Element Mul. Note*

[tency Needs](#page-372-1)

[Component Timing](#page-357-1)

[Software Com](#page-360-1)[ponent Contract](#page-360-1) [Header Files](#page-360-1)

[Props for Types](#page-358-0)

Elements::Roles *Brief Description* Developer of the software component code.

[Component](#page-246-1)

1

1

1

1

1

1

0..1

0..1

0..1

<span id="page-216-0"></span>0..1

1

1

1

1

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

**Table 3.37: Software Component Designer**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

Performs [Define VFB Con-](#page-255-1)

Performs [Define VFB Inter-](#page-252-1)

Performs [Define VFB Modes](#page-254-1) 1 Performs [Define VFB Sen-](#page-246-1)

Performs [Define VFB Timing](#page-256-1) 1 Performs [Define VFB Types](#page-253-1) 1 Performs [Define VFB Vari-](#page-257-1)

Performs [Define Wrapper](#page-251-1)

Performs [Map Software](#page-369-0)

Performs [Define Partial Flat](#page-356-1)

Performs [Define VFB Com-](#page-244-1)

Performs [Define VFB Nv](#page-250-1)

Performs [Define VFB Top](#page-240-0)

Performs [Define Consis-](#page-372-1)

Performs [Define Software](#page-357-1)

Performs [Define Symbol](#page-358-0)

Performs [Generate Atomic](#page-360-1)

*Description*

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[Set](#page-364-1)

[nent](#page-366-0)

[context](#page-371-1)

[nent](#page-367-1)

[Classes](#page-198-0)

[cation](#page-191-0)

[Behavior](#page-355-1)

[Map](#page-356-1)

[Header](#page-196-0)

[Component](#page-359-1)

[nent Header File in](#page-362-1) [Vendor Mode](#page-362-1)

[nent Prebuild Data](#page-364-1)

[Software Compo-](#page-366-0)

[nent Resources](#page-370-1)

[ponent in ECU](#page-371-1)

[tion to the Software](#page-359-1)

[Software Compo-](#page-367-1)

[piler Memory](#page-198-0)

[Memmap Allo-](#page-191-0)

[Software Com](#page-355-1)[ponent Internal](#page-355-1)

[Addressing Modes](#page-189-1)

[Memory Mapping](#page-196-0)

Elements::Roles

within the vehicle

*Relation Type Related Element Mul. Note*

[Configuration](#page-199-1)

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

<span id="page-217-0"></span>0..1

**Table 3.38: Software Component Developer**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Brief Description* Creation, management, developement and integration of systems

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Performs [Generate Compo-](#page-362-1)

Performs [Generate Compo-](#page-364-1)

Performs [Implement Atomic](#page-366-0)

Performs [Measure Compo-](#page-370-1)

Performs [Re-compile Com-](#page-371-1)

Performs [Add Documenta-](#page-359-1)

Performs [Compile Atomic](#page-367-1)

Performs [Configure Com-](#page-198-0)

Performs [Define Atomic](#page-355-1)

Performs [Define Memory](#page-189-1)

Performs [Define Partial Flat](#page-356-1)

Performs [Generate Compiler](#page-199-1)

Performs [Generate SWC](#page-196-0)

*Role* **System Engineer**

*Description*

218 of 520

Performs [Configure](#page-191-0)

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[tion](#page-301-1)

[Composition](#page-288-2)

[cation Matrix](#page-323-1)

[scription](#page-289-1)

[way](#page-329-0)

[out](#page-330-0)

[DUs](#page-326-0)

[Us](#page-325-0)

[Gateway](#page-330-1)

[Constraints](#page-293-1)

[Timing](#page-296-1)

[Topology](#page-290-1)

[Variants](#page-294-1)

[View Mapping](#page-300-1)

[mation Chain](#page-332-1)

[Component](#page-290-2)

[cation Needs](#page-292-1)

[Communication](#page-342-0)

[Composition](#page-341-0)

[tion](#page-243-0)

[mation Technology](#page-331-0)

[Management](#page-328-0)

[former Specifica-](#page-301-1)

[former Technology](#page-332-0)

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

1

1

1

Document ID 068: AUTOSAR\_TR\_Methodology

— AUTOSAR CONFIDENTIAL —

Performs [Assign Top Level](#page-288-2)

Performs [Create Trans-](#page-301-1)

Performs [Define Communi-](#page-323-1)

Performs [Define E2E Trans-](#page-332-0)

Performs [Define ECU De-](#page-289-1)

Performs [Define PDU Gate-](#page-329-0)

Performs [Define RTE Fan-](#page-330-0)

Performs [Define Secured P](#page-326-0)

Performs [Define Signal](#page-330-1)

Performs [Define Signal PD](#page-325-0)

Performs [Define Signal Path](#page-293-1)

Performs [Define System](#page-296-1)

Performs [Define System](#page-290-1)

Performs [Define System](#page-294-1)

Performs [Define System](#page-300-1)

Performs [Define Transfor-](#page-331-0)

Performs [Deploy Software](#page-290-2)

Performs [Derive Communi-](#page-292-1)

Performs [Extend Composi-](#page-243-0)

Performs [Extract the ECU](#page-342-0)

Performs [Flatten Software](#page-341-0)

219 of 520

Performs [Define TP](#page-327-0) 1 Performs [Define Transfor-](#page-332-1)

Performs [Define Frames](#page-324-0) 1 Performs [Define Network](#page-328-0)

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[System Flat Map](#page-291-1)

[Component Imple-](#page-298-1)

[ponent Constraints](#page-244-1)

[position Compo-](#page-241-1)

[Prototyping Sce-](#page-345-0)

[tem Variant Model](#page-344-0)

[ECU Flat Map](#page-339-0)

Elements::Roles

[gration Connector](#page-259-0)

[Autosar Descrip](#page-260-1)[tion to Autosar](#page-260-1)

[Description](#page-260-1)

[Time Variant](#page-299-1)

[mentation](#page-298-1)

[nent](#page-241-1)

[stants](#page-255-1)

[Level](#page-240-0)

[nario](#page-345-0)

[ogy](#page-338-2)

*Role* **Non-AUTOSAR System Integrator**

*Relation Type Related Element Mul. Note*

Performs [Define VFB Inte-](#page-259-0)

Performs [Translate Non-](#page-260-1)

220 of 520

[tem Timing](#page-343-0)

Performs [Extend Topology](#page-297-1) 0..1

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

<span id="page-219-0"></span>0..1

**Table 3.39: System Engineer**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Brief Description* Responsibility for the quality of the description of the non-AUTOSAR

*Description* The non-AUTOSAR System Integrator is responsible for the quality of

of the non-AUTOSAR artifacts.

system and its integration into the AUTOSAR process.

the VFB Integration Connector, and the integration of the

1

1

— AUTOSAR CONFIDENTIAL —

the Description of the non-AUTOSAR System, the correct definition of

non-AUTOSAR system into the AUTOSAR process via the translation

Document ID 068: AUTOSAR\_TR\_Methodology

Performs [Generate or Adjust](#page-291-1)

Performs [Select Design](#page-299-1)

Performs [Select Software](#page-298-1)

Performs [Define VFB Com-](#page-241-1)

Performs [Define VFB Con-](#page-255-1)

Performs [Define VFB Top](#page-240-0)

Performs [Extract ECU Rapid](#page-345-0)

Performs [Extract ECU Sys-](#page-343-0)

Performs [Extract ECU Sys-](#page-344-0)

Performs [Extract ECU Topol-](#page-338-2)

Performs [Generate or Adjust](#page-339-0)

Performs [Set System Root](#page-287-2) 1 Performs [Define VFB Com-](#page-244-1)

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

*Role* **Rapid Prototyping Engineer**

*Relation Type Related Element Mul. Note*

[per](#page-374-0)

[nent](#page-367-1)

*Relation Type Related Element Mul. Note*

[Relation](#page-232-0)

[Measure](#page-229-0)

[Requirement](#page-230-0)

[Requirement](#page-228-0)

[Measure](#page-225-1)

[quirement](#page-225-0)

[quirement](#page-227-0)

[UTOSAR Element](#page-226-0)

[quirement to](#page-231-0) [Safety Measure](#page-231-0)

Performs [Define Rapid Pro-](#page-302-1)

Performs [Generate Rapid](#page-374-0)

Performs [Refine Rapid Pro-](#page-479-1)

Performs [Compile Atomic](#page-367-1)

*Role* **Safety Engineer**

Performs [Add Independence](#page-232-0)

Performs [Allocate Safety](#page-229-0)

Performs [Allocate Safety](#page-230-0)

Performs [Decompose Safety](#page-228-0)

Performs [Define ASIL For A](#page-226-0)

Performs [Define Safety](#page-225-1)

Performs [Define Safety Re-](#page-225-0)

Performs [Map Safety Re-](#page-231-0)

Performs [Refine Safety Re-](#page-227-0)

*Brief Description Description*

*Brief Description*

221 of 520

Elements::Roles

[totyping Scenario](#page-302-1)

[Prototyping Wrap-](#page-374-0)

[totyping Scenario](#page-479-1)

[Software Compo-](#page-367-1)

<span id="page-220-0"></span>Elements::Roles

development process

**Table 3.40: Non-AUTOSAR System Integrator**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

<span id="page-220-1"></span>1

1

1

0..1

1

1

1

1

1

1

1

1

1

Document ID 068: AUTOSAR\_TR\_Methodology

— AUTOSAR CONFIDENTIAL —

**Table 3.41: Rapid Prototyping Engineer**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* Responsibility for the safety relevant steps in the AUTOSAR

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

*Relation Type Related Element Mul. Note*

[nent](#page-367-1)

Used [Compile Atomic](#page-367-1)

Used [Compile BSW](#page-502-0)

Used [Compile BSW](#page-404-1)

Used [Compile Config-](#page-501-0)

Used [Compile ECU](#page-472-0)

Used [Compile Gener-](#page-503-0)

Used [Compile Unconfig-](#page-500-0)

Used [Re-compile Com-](#page-371-1)

<span id="page-221-0"></span>**3.1.5 Tools**

<span id="page-221-1"></span>**3.1.5.1 Compiler**

*Brief Description Description*

<span id="page-221-2"></span>**3.1.5.2 Linker**

*Brief Description Description*

*Kind*

222 of 520

*Tool* **Linker**

*Kind*

*Tool* **Compiler**

**Table 3.42: Safety Engineer**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

1

1

1

1

1

1

1

1

**Table 3.43: Compiler**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

1

Document ID 068: AUTOSAR\_TR\_Methodology

— AUTOSAR CONFIDENTIAL —

<span id="page-221-3"></span>Elements::Guidance

[Software Compo-](#page-367-1)

[Configuration Data](#page-502-0)

[Core Code](#page-404-1)

[ured BSW](#page-501-0)

[ated BSW](#page-503-0)

[ured BSW](#page-500-0)

[context](#page-371-1)

*Relation Type Related Element Mul. Note*

[ecutable](#page-474-0)

Used [Generate ECU Ex-](#page-474-0)

[ponent in ECU](#page-371-1)

<span id="page-221-4"></span>Elements::Guidance

[Source Code](#page-472-0)

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[Time](#page-509-1)

Diagnostic Abstract System

Description

*Deliverable* **Diagnostic Extract**

[after Precompile](#page-507-0) [Configuration](#page-507-0)

[during Link Time](#page-508-0) [Configuration](#page-508-0)

[during Post-Build](#page-509-1)

1

1

1

**Table 3.44: Linker**

Diagnostic Extract

<span id="page-222-2"></span>Diagnostic System Extract

**Figure 3.12: Diagnostic Extract Deliverables**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Diagnostics::Work Products

*Description* Generic deliverable for defining diagnostic information. It is used in

*Extended by* [Diagnostic Abstract System Description,](#page-223-1) [Diagnostic ECU Extract,](#page-224-2)

**Table 3.45: Diagnostic Extract**

— AUTOSAR CONFIDENTIAL —

an Evaluated Variant Set.

[Diagnostic System Extract](#page-223-0)

*Relation Type Related Element Mul. Note*

different roles (Diagnostic Extract categories).

Diagnostic ECU Extract

In each role, this deliverable may contain variation points in its ARXML artifacts which need to be bound in later steps. If such variation points

PredefinedVariants in order to predefine variants for later selection and

Document ID 068: AUTOSAR\_TR\_Methodology

are present, the Diagnostic Description may optionally include

Used [Link ECU Code](#page-507-0)

Used [Link ECU Code](#page-508-0)

Used [Link ECU Code](#page-509-1)

<span id="page-222-0"></span>**3.1.6 Diagnostics**

*Brief Description*

*Kind*

223 of 520

<span id="page-222-1"></span>**3.1.6.1 Work Products**

<span id="page-223-1"></span>AUTOSAR CP Release 4.3.1

*Deliverable* **Diagnostic Abstract System Description**

*Extends* [Diagnostic Extract](#page-222-2)

Produced by [Develop Diagnos-](#page-152-0)

*Relation Type Related Element Mul. Note*

*Deliverable* **Diagnostic System Extract**

*Extends* [Diagnostic Extract](#page-222-2)

Produced by [Develop Applica-](#page-67-3)

Produced by [Develop Basic](#page-94-4)

Produced by [Develop Diagnos-](#page-152-1)

Consumed by [Develop Applica-](#page-67-3)

Consumed by [Develop Basic](#page-94-4)

Consumed by [Develop Diagnos-](#page-152-1)

Consumed by [Integrate Diagnos-](#page-153-4)

*Relation Type Related Element Mul. Note*

[tion Software](#page-67-3)

[Software](#page-94-4)

[tic Requirements](#page-152-1)

[tic Requirements](#page-152-1)

[tic Information](#page-153-4)

[tion Software](#page-67-3)

[Software](#page-94-4)

[tic Abstract System](#page-152-0)

[Develop Diagnos](#page-152-1)[tic Requirements](#page-152-1)

[Description](#page-152-0)

*Brief Description*

*Brief Description*

*Kind*

224 of 520

*Kind*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Diagnostics::Work Products

*Description* This deliverable represents a more or less high-level definition of

diagnostic information that can be taken as a template for creating Diagnostic System Extract or Diagnostic ECU Extract. It corresponds to an Diagnostic Extract with DiagnosticContributionSet of category

DIAGNOSTICS\_ABSTRACT\_SYSTEM\_DESCRIPTION.

1

<span id="page-223-0"></span>0..\*

**Table 3.46: Diagnostic Abstract System Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Diagnostics::Work Products

*Description* This deliverable represents concrete diagnostic information for several

DiagnosticContributionSet of category DIAGNOSTICS\_SYSTEM\_EXTRACT.

ECUs. It corresponds to an Diagnostic Extract with

0..\*

0..\*

0..\*

0..\*

0..\*

**Table 3.47: Diagnostic System Extract**

— AUTOSAR CONFIDENTIAL —

0..\* Diagnostic information relevant to the SW-Cs is provided as a part of the Diagnostic System Extract and can contain relationships to the SW-C's

0..\* The Diagnostic System Extract contains diagnostic information that serves as a requirement for the software developer.

Document ID 068: AUTOSAR\_TR\_Methodology

service needs.

<span id="page-224-2"></span>AUTOSAR CP Release 4.3.1

*Deliverable* **Diagnostic ECU Extract**

*Extends* [Diagnostic Extract](#page-222-2)

Produced by [Integrate Diagnos-](#page-153-4)

Produced by [Develop Diagnos-](#page-152-1)

Consumed by [Generate Base](#page-433-1)

Consumed by [Generate Updated](#page-434-1)

Consumed by [Integrate Software](#page-105-3)

Consumed by [Prepare ECU Con-](#page-106-2)

Consumed by [Update ECU Con-](#page-110-1)

Consumed by [Integrate Diagnos-](#page-153-4)

**3.1.7.1.1 Define Safety Requirement**

General Autosar Artifact

*Relation Type Related Element Mul. Note*

[tic Information](#page-153-4)

[tic Requirements](#page-152-1)

[Ecu Configuration](#page-433-1)

[ECU Configuration](#page-434-1)

[for ECU](#page-105-3)

[figuration](#page-106-2)

[figuration](#page-110-1)

[tic Information](#page-153-4)

*Brief Description*

*Kind*

<span id="page-224-0"></span>**3.1.7 Safety**

<span id="page-224-1"></span>**3.1.7.1 Tasks**

225 of 520

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Diagnostics::Work Products

*Description* This deliverable represents concrete diagnostic information for a single

DiagnosticContributionSet of category DIAGNOSTICS\_ECU\_EXTRACT.

ECUs. It corresponds to an Diagnostic Extract with

0..\*

0..1

0..1

0..1

0..1

Safety Engineer

«performs»

«output»

Safety Requirement

Document ID 068: AUTOSAR\_TR\_Methodology

Define Safety Requirement

«input»

0..\* 1

**Figure 3.13: Define Safety Requirement**

— AUTOSAR CONFIDENTIAL —

**Table 3.48: Diagnostic ECU Extract**

1..\* complete DE:

0..1 complete DE:

0..\* partially filled DE:

<span id="page-225-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Define Safety Requirement**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* This task creates a safety requirement and sets the corresponding

attributes such as ASIL. The allocation to an AUTOSAR element and

the mapping to a safety measure are not part of this task.

Safety Engineer

«performs»

«output»

attributes such as ASIL. The allocation to an AUTOSAR element and

the mapping to a safety requirement are not part of this task.

0..\*

**Table 3.50: Define Safety Measure**

— AUTOSAR CONFIDENTIAL —

Safety Measure

Document ID 068: AUTOSAR\_TR\_Methodology

1

<span id="page-225-1"></span>Define Safety Measure

**Figure 3.14: Define Safety Measure**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* This task creates a safety measure and sets the corresponding

Elements::Safety::Tasks

0..\*

1

**Table 3.49: Define Safety Requirement**

Elements::Safety::Tasks

*Brief Description* Add Safety Requirements to work products.

*Relation Type Related Element Mul. Note*

[Artifact](#page-203-2)

[ment](#page-235-0)

Performed by [Safety Engineer](#page-220-0) 1 Consumes [General Autosar](#page-203-2)

Produces [Safety Require-](#page-235-0)

General Autosar Artifact

*Task Definition* **Define Safety Measure**

Performed by [Safety Engineer](#page-220-0) 1 Consumes [General Autosar](#page-203-2)

Produces [Safety Measure](#page-236-0) 1

226 of 520

0..\* «input»

*Brief Description* Add Safety Measures to work products.

*Relation Type Related Element Mul. Note*

[Artifact](#page-203-2)

**3.1.7.1.2 Define Safety Measure**

AUTOSAR CP Release 4.3.1

<span id="page-226-0"></span>General Autosar Artifact

1

ASIL attributes if they are safety relevant. This task assigns the ASIL

The assignment of the ASIL attribute can also be done for safety requirements and safety measures. This is covered by the tasks "Define Safety Requirement" and "Define Safety Measure".

1

1

**Table 3.51: Define ASIL For AUTOSAR Element**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

**3.1.7.1.3 Define ASIL For AUTOSAR Element**

Define ASIL For AUTOSAR Element

*Task Definition* **Define ASIL For AUTOSAR Element**

*Relation Type Related Element Mul. Note*

[Artifact](#page-203-2)

[Artifact](#page-203-2)

Performed by [Safety Engineer](#page-220-0) 1 Consumes [General Autosar](#page-203-2)

Produces [General Autosar](#page-203-2)

227 of 520

Safety Engineer

«performs»

«input»

«output» 1

**Figure 3.15: Define ASIL For AUTOSAR Element**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* According to the safety extensions, AUTOSAR elements can carry

attribute to an AUTOSAR element.

Elements::Safety::Tasks

*Brief Description* Provide ASIL attribute for AUTOSAR element.

AUTOSAR CP Release 4.3.1

<span id="page-227-0"></span>Safety Requirement

1..\*

requirements and organize them in an appropriate hierarchy.

original requirement and the newly created requirements.

to appropriate AUTOSAR elements, it is necessary to refine them first. The refinement will add new safety requirements which are in a

This task adds the corresponding "REFINEMENT" relation between the

1 Original Safety Requirement:

1..\* Refined Safety Requirement:

Document ID 068: AUTOSAR\_TR\_Methodology

This task can be done on different levels, depending on the level of

1

**3.1.7.1.4 Refine Safety Requirement**

Safety Engineer

«performs»

 «output» +Refined Safety Requirement

**Figure 3.16: Refine Safety Requirement**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Brief Description* Refine existing Safety Requirements by adding more detailed safety

details of the safety requirements.

**Table 3.52: Refine Safety Requirement**

— AUTOSAR CONFIDENTIAL —

*Description* If safety requirements are not detailed enough to allocate them directly

hierarchy relation to existing safety requirements.

Elements::Safety::Tasks

+Original Safety Requirement

«input»

Refine Safety Requirement

*Task Definition* **Refine Safety Requirement**

*Relation Type Related Element Mul. Note*

[ment](#page-235-0)

[ment](#page-235-0)

Performed by [Safety Engineer](#page-220-0) 1 Consumes [Safety Require-](#page-235-0)

Produces [Safety Require-](#page-235-0)

AUTOSAR CP Release 4.3.1

<span id="page-228-0"></span>Safety Requirement

2

requirement into two new safety requirements with potentially lower ASILs. This can be done, if the independence (freedom of interference) for the resulting requirements can be demonstrated. The modeling of the corresponding INDEPENDENCE relation is covered by task "Add

This task adds the corresponding "DECOMPOSITION" reference.

1 Initial Safety Requirement:

2 Decomposed Safety Requirements:

Document ID 068: AUTOSAR\_TR\_Methodology

**3.1.7.1.5 Decompose Safety Requirement**

Decompose Safety Requirement

*Task Definition* **Decompose Safety Requirement**

*Relation Type Related Element Mul. Note*

[ment](#page-235-0)

[ment](#page-235-0)

Performed by [Safety Engineer](#page-220-0) 1 Consumes [Safety Require-](#page-235-0)

Produces [Safety Require-](#page-235-0)

229 of 520

Safety Engineer

«performs»

«output»

+Decomposed Safety Requirements

**Figure 3.17: Decompose Safety Requirement**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Brief Description* Decompose existing Safety Requirements into independent Safety Requirements to tailor the ASIL. *Description* By ASIL decomposition it is possible to decompose a safety

**Table 3.53: Decompose Safety Requirement**

— AUTOSAR CONFIDENTIAL —

Elements::Safety::Tasks

Independence Relation".

+Initial Safety Requirement «input» 1

AUTOSAR CP Release 4.3.1

Safety Engineer

<span id="page-229-0"></span>«output»

are allocated to AUTOSAR elements in order to describe what elements are involved in the provision of a safety measure. This task adds the corresponding "ALLOCATION" reference. The reference can be contained by the AUTOSAR element or by the safety measure.

The allocation can be done on different levels, depending on the granularity of the safety measures and the availability of the

0..\* Allocated Elements:

Document ID 068: AUTOSAR\_TR\_Methodology

+Allocated Safety Measure

1

Allocate Safety

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* Safety measures which are safety mechanisms realized in AUTOSAR

appropriate elements in the model.

Produces [Safety Measure](#page-236-0) 0..1 Allocated Safety Measure:

1..\*

**Table 3.54: Allocate Safety Measure**

— AUTOSAR CONFIDENTIAL —

Elements::Safety::Tasks *Brief Description* Allocate Safety Measure to AUTOSAR elements.

1..\* «input» «input»

Autosar Artifact Safety Measure

**Figure 3.18: Allocate Safety Measure**

0..1 «output»

«performs»

Measure General

*Relation Type Related Element Mul. Note*

[Artifact](#page-203-2)

[Artifact](#page-203-2)

Performed by [Safety Engineer](#page-220-0) 1 Consumes [Safety Measure](#page-236-0) 1 Consumes [General Autosar](#page-203-2)

Produces [General Autosar](#page-203-2)

230 of 520

+Allocated Elements

*Task Definition* **Allocate Safety Measure**

0..\*

**3.1.7.1.6 Allocate Safety Measure**

AUTOSAR CP Release 4.3.1

Safety Requirement

**3.1.7.1.7 Allocate Safety Requirement**

General Autosar Artifact

+Allocated Elements

*Task Definition* **Allocate Safety Requirement**

*Relation Type Related Element Mul. Note*

[ment](#page-235-0)

[Artifact](#page-203-2)

[ment](#page-235-0)

[Artifact](#page-203-2)

Performed by [Safety Engineer](#page-220-0) 1 Consumes [Safety Require-](#page-235-0)

Consumes [General Autosar](#page-203-2)

Produces [Safety Require-](#page-235-0)

Produces [General Autosar](#page-203-2)

231 of 520

«input»

0..\*

1..\*

Allocate Safety Requirement

«output» 0..1

**Figure 3.19: Allocate Safety Requirement**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* Safety requirements are allocated to AUTOSAR elements in order to

element or by the safety requirement.

appropriate elements in the model.

1

1..\*

**Table 3.55: Allocate Safety Requirement**

— AUTOSAR CONFIDENTIAL —

Elements::Safety::Tasks *Brief Description* Allocate Safety Requirement to AUTOSAR elements.

development of the element).

«performs»

Safety Engineer

<span id="page-230-0"></span>«output»

fulfill the needs of ISO 26262. By this allocation, AUTOSAR elements

AUTOSAR element. The reference can be contained by the AUTOSAR

0..1 Allocated Requirement:

Document ID 068: AUTOSAR\_TR\_Methodology

0..\* Allocated Elements:

obtain their ASIL attribute (if not defined e.g. during previous

This task adds the corresponding allocation reference to the

The allocation can be done on different levels, depending on the granularity of the safety requirements and the availability of the

«input»

+Allocated Requirement

1

AUTOSAR CP Release 4.3.1

Safety Engineer

task creates the corresponding MAPS\_TO relation. The mapping relation can either be contained by the safety requirement or by the

The mapping can be done on different levels, depending on the granularity of the safety requirements and the safety measures.

1

0..1

**Table 3.56: Map Safety Requirement to Safety Measure**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-231-0"></span>«input» 1

«performs»

**3.1.7.1.8 Map Safety Requirement to Safety Measure**

1 «input»

Map Safety Requirement to

*Task Definition* **Map Safety Requirement to Safety Measure**

*Brief Description* Map Safety Requirements to Safety Measures

safety measure.

*Relation Type Related Element Mul. Note*

[ment](#page-235-0)

[ment](#page-235-0)

Performed by [Safety Engineer](#page-220-0) 1 Consumes [Safety Measure](#page-236-0) 1 Consumes [Safety Require-](#page-235-0)

Produces [Safety Measure](#page-236-0) 0..1

Produces [Safety Require-](#page-235-0)

232 of 520

Elements::Safety::Tasks

Safety Requirement Safety Measure Safety Measure «output» 0..1 «output» 0..1

**Figure 3.20: Map Safety Requirement to Safety Measure**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Description* The mapping relates safety requirements with safety measures. This

AUTOSAR CP Release 4.3.1

**3.1.7.1.9 Add Independence Relation**

Add Independence Relation

*Task Definition* **Add Independence Relation**

Safety Engineer

«performs»

Elements::Safety::Tasks *Brief Description* Add Independence relation to decomposed requirements. *Description* This task establishes the INDEPENDENCE relation between

Safety Requirement.

safety requirements.

*Relation Type Related Element Mul. Note*

[ment](#page-235-0)

[ment](#page-235-0)

Performed by [Safety Engineer](#page-220-0) 1 Consumes [Safety Require-](#page-235-0)

Produces [Safety Require-](#page-235-0)

233 of 520

«output»

**Figure 3.21: Add Independence Relation**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

+Linked Requirement

«input» 1..\*

1..\*

requirements. The relation is established between a decomposed requirement and a requirement which express a means to achieve freedom from interference for the two requirements into which the decomposed requirement is decomposed by the task Decompose

Obviously, this task is processed in the context of the decomposition of

1..\* Linked Requirement:

Document ID 068: AUTOSAR\_TR\_Methodology

1..\*

**Table 3.57: Add Independence Relation**

— AUTOSAR CONFIDENTIAL —

<span id="page-232-0"></span>Safety Requirement

AUTOSAR CP Release 4.3.1

Safety Requirement

0..\*

0..\*

Safety Measure

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-233-1"></span>System Safety Extensions

relevant artifacts. Several specializations of this deliverable are used to demonstrate the handling of safety extensions in specific development

The explicit separation of the safety information from the AUTOSAR models allows an independent exchange and processing of them.

**Figure 3.22: Safety Extensions**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Safety::Work Products

*Description* This element represents an abstract deliverable containing all safety

*Extended by* [Software Component Safety Extensions,](#page-234-1) [System Safety Extensions,](#page-234-2) [V](#page-234-0)

**Table 3.58: Safety Extensions**

— AUTOSAR CONFIDENTIAL —

0..\*

«SPEM\_Aggregation»

«SPEM\_Aggregation»

<span id="page-233-0"></span>**3.1.7.2 Work Products**

**3.1.7.2.1 Safety Extensions**

Safety Extensions

VFB Safety Extensions Software Component Safety Extensions

activities.

*Relation Type Related Element Mul. Note*

[ment](#page-235-0)

Aggregates [Safety Measure](#page-236-0) 0..\*

Aggregates [Safety Require-](#page-235-0)

[FB Safety Extensions](#page-234-0)

*Deliverable* **Safety Extensions**

*Brief Description* Safety Extensions

*Kind* Delivered

<span id="page-234-0"></span>AUTOSAR CP Release 4.3.1

*Deliverable* **VFB Safety Extensions**

*Brief Description* Vfb Safety Extensions

*Extends* [Safety Extensions](#page-233-1)

Produced by [Define VFB Safety](#page-59-4)

Consumed by [Define Software](#page-63-0)

Consumed by [Define System](#page-92-2)

*Kind* Delivered

*Extends* [Safety Extensions](#page-233-1)

Produced by [Define Software](#page-63-0)

Consumed by [Define System](#page-92-2)

*Deliverable* **System Safety Extensions**

*Brief Description* System Safety Extensions

*Relation Type Related Element Mul. Note*

[Safety Information](#page-92-2)

*Kind* Delivered

235 of 520

*Extends* [Safety Extensions](#page-233-1)

Produced by [Define System](#page-92-2)

*Kind* Delivered

elements.

[Information](#page-59-4)

[Information](#page-63-0)

[Component Safety](#page-63-0)

[Safety Information](#page-92-2)

*Deliverable* **Software Component Safety Extensions**

*Brief Description* Software Component Safety Extensions

components.

[Component Safety](#page-63-0)

[Safety Information](#page-92-2)

[Information](#page-63-0)

*Relation Type Related Element Mul. Note*

*Relation Type Related Element Mul. Note*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Safety::Work Products

1

1

<span id="page-234-1"></span>1

1

<span id="page-234-2"></span>1

1

**Table 3.61: System Safety Extensions**

— AUTOSAR CONFIDENTIAL —

elements (see Deliverable "System Description" for more details).

Document ID 068: AUTOSAR\_TR\_Methodology

**Table 3.60: Software Component Safety Extensions**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Safety::Work Products

*Description* This deliverable contains all safety information related to system

**Table 3.59: VFB Safety Extensions**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Safety::Work Products

*Description* This deliverable contains all safety information related to software

*Description* This deliverable contains all safety information related to VFB

<span id="page-235-0"></span>AUTOSAR CP Release 4.3.1

**3.1.7.2.2 Safety Requirement**

*Artifact* **Safety Requirement**

*Brief Description* Safety Requirement

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Safety::Work Products

*Description* This artifact represents a safety requirement and the corresponding

• SAFETY\_GOAL

document.

[Requirement](#page-228-0)

[quirement](#page-225-0)

[Relation](#page-232-0)

[quirement](#page-227-0)

[Requirement](#page-230-0)

[Requirement](#page-230-0)

[Requirement](#page-228-0)

[quirement](#page-227-0)

[quirement to](#page-231-0) [Safety Measure](#page-231-0)

[quirement to](#page-231-0) [Safety Measure](#page-231-0)

*Relation Type Related Element Mul. Note*

Aggregated by [Safety Extensions](#page-233-1) 0..\*

*Kind* AUTOSAR XML

Produced by [Decompose Safety](#page-228-0)

Produced by [Define Safety Re-](#page-225-0)

Produced by [Add Independence](#page-232-0)

Produced by [Refine Safety Re-](#page-227-0)

Produced by [Allocate Safety](#page-230-0)

Produced by [Map Safety Re-](#page-231-0)

Consumed by [Allocate Safety](#page-230-0)

Consumed by [Decompose Safety](#page-228-0)

Consumed by [Map Safety Re-](#page-231-0)

Consumed by [Refine Safety Re-](#page-227-0)

236 of 520

• SAFETY\_FUNCTIONAL • SAFETY\_TECHNICAL • SAFETY\_SOFTWARE • SAFETY\_HARDWARE • SAFETY\_EXTERNAL

ASIL attribute. ISO 26262 defines a hierarchy of safety requirements: safety goals, technical, hardware and software. Furthermore, it might be the case that safety requirements are specified outside the

AUTOSAR model (external) and are only referenced. Thus, the safety

For details refer to ISO 26262-3, 4, 9 and TPS\_SafetyExtensions

1..\* Linked Requirement:

0..1 Allocated Requirement:

1..\* Refined Safety Requirement:

1 Initial Safety Requirement:

1 Original Safety Requirement:

Document ID 068: AUTOSAR\_TR\_Methodology

1

0..1

1

1

— AUTOSAR CONFIDENTIAL —

2 Decomposed Safety Requirements:

requirement can have one of the following categories:

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[Relation](#page-232-0)

1..\*

<span id="page-236-0"></span>**Table 3.62: Safety Requirement**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common Elements::Safety::Work Products

*Description* This artifact represents a safety measure. A safety measure is an

• SAFETY\_MEASURE • SAFETY\_MECHANISM

activity or solution to avoid systematic failures and to detect random

The safety measure can have one of the following categories:

For further details refer to TPS\_SafetyExtensions document.

0..1 Allocated Safety Measure:

Document ID 068: AUTOSAR\_TR\_Methodology

1

0..1

1

1

**Table 3.63: Safety Measure**

— AUTOSAR CONFIDENTIAL —

hardware failures or control failures (see ISO 26262).

Consumed by [Add Independence](#page-232-0)

*Artifact* **Safety Measure**

*Brief Description* Safety Measure

*Kind* AUTOSAR XML

Produced by [Define Safety](#page-225-1)

Produced by [Allocate Safety](#page-229-0)

Produced by [Map Safety Re-](#page-231-0)

Consumed by [Allocate Safety](#page-229-0)

Consumed by [Map Safety Re-](#page-231-0)

237 of 520

Use meta model element TraceableText 1

*Relation Type Related Element Mul. Note*

[Measure](#page-225-1)

[Measure](#page-229-0)

[Measure](#page-229-0)

[quirement to](#page-231-0) [Safety Measure](#page-231-0)

[quirement to](#page-231-0) [Safety Measure](#page-231-0)

Aggregated by [Safety Extensions](#page-233-1) 0..\*

**3.1.7.2.3 Safety Measure**

Use meta model element StructuredReq 1

AUTOSAR CP Release 4.3.1

Profile of Data Exchange Point

Agreed Profile of Data Exchange

<span id="page-237-2"></span>Point

that are used when processing Profile of Data Exchange Points that do

that are used when processing Profile of Data Exchange Points that do

Actual Profiles of Data Exchange Point only have to specify information that deviates from the default values provided in the Baseline Profile of

> 1 The Baseline Profile of Data Exchange Point defines the default values of the

> 1 The Baseline Profile of Data Exchange Point provides default values foe parameters that are not specified in the Agreed Profile of Data Exchange Point.

Document ID 068: AUTOSAR\_TR\_Methodology

This Baseline Profile of Data Exchange Point is provided and standardized by AUTOSAR for each commonly used revision of the

Profile.

**Figure 3.23: Data Exchange Point Work Products**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Brief Description* The Baseline Profile of Data Exchange Point specifies default values

*Description* The Baseline Profile of Data Exchange Point specifies default values

**Table 3.64: Baseline Profile of Data Exchange Point**

— AUTOSAR CONFIDENTIAL —

Elements::Data Exchange Point::Work Products

<span id="page-237-0"></span>**3.1.8 Data Exchange Points**

Point

Baseline Profile of Data Exchange

+baseline

*Deliverable* **Baseline Profile of Data Exchange Point**

not specify all values.

not specify all values.

Data Exchange Point.

[Data Exchange](#page-180-0)

[ance of Autosar](#page-181-0) [Model against](#page-181-0) [Profile for Data](#page-181-0) [Exchange Point](#page-181-0)

standard.

*Relation Type Related Element Mul. Note*

[Point](#page-180-0)

*Kind* AUTOSAR XML

Consumed by [Create Profile of](#page-180-0)

Consumed by [Validate Compli-](#page-181-0)

238 of 520

<span id="page-237-1"></span>**3.1.8.1 Work Products**

<span id="page-238-0"></span>AUTOSAR CP Release 4.3.1

*Deliverable* **Profile of Data Exchange Point**

constraints.

*Extended by* [Agreed Profile of Data Exchange Point](#page-238-1) *Relation Type Related Element Mul. Note*

[Point](#page-180-0)

[Point](#page-180-0)

*Deliverable* **Agreed Profile of Data Exchange Point**

between partners

agreed contract.

*Kind* AUTOSAR XML

Produced by [Create Profile of](#page-180-0)

Consumed by [Create Agreed](#page-181-1)

Consumed by [Create Profile of](#page-180-0)

*Kind* AUTOSAR XML

239 of 520

*Extends* [Profile of Data Exchange Point](#page-238-0) *Relation Type Related Element Mul. Note*

Data Exchange Point.

[Data Exchange](#page-180-0)

[Profile for Data](#page-181-1) [Exchange Point](#page-181-1)

[Data Exchange](#page-180-0)

**Table 3.65: Profile of Data Exchange Point**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Brief Description* The Agreed Profile of Data Exchange Point is a Profile of Data

*Description* The Agreed Profile of Data Exchange Point is a Profile of Data

— AUTOSAR CONFIDENTIAL —

Elements::Data Exchange Point::Work Products

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Common

*Brief Description* A Profile of Data Exchange Point specifies which parts of the Autosar

*Description* A Profile of Data Exchange Point specifies which parts of the

Elements::Data Exchange Point::Work Products

standard are relevant for a specific data exchange scenario.

contain a high-level description of the data exchange point by specifying the deliverable and the intended use as well a detailed specification of the relevant part of the meta model and the applicable

A Profile of Data Exchange Point that describes an individual Data Exchange Point is based on a Baseline Profile of Data Exchange Point that is provided by AUTOSAR. The Profile of Data Exchange Point only needs to describe the parameters that differ from its Baseline Profile of

<span id="page-238-1"></span>covered.

Exchange Point that documents the agreed Data Exchange Point

Exchange Point that documents the agreed Data Exchange Point between partners. It can be used during the project to continuously evaluate if the exchanged AUTOSAR models still conform with the

1 The new Profile of Data Exchange Point

1..\* The Profiles of Data Exchange Point that are analyzed with respect to interoperability issues.

> Point that is used as a starting point for a new Profile of Data Exchange Point. E.g. start with a profile of an old tool version and tailor it so that new features are

Document ID 068: AUTOSAR\_TR\_Methodology

0..\* An existing Profile of Data Exchange

AUTOSAR standard are relevant for a specific data exchange scenario. Each Profile of Data Exchange Point shall specify the revision of the AUTOSAR standard that is used as the baseline. Additionally, it should

AUTOSAR CP Release 4.3.1

1 The Agreed Profile of Data Exchange

1 The DataFormatTailoring and Baseline sections of the Agreed Profile of Data Exchange Point can be used to configure

> the validation engine of Autosar Validation Tools (e.g. provide rules for existence of elements or switch on/off individual semantic constraints)

Point

*Relation Type Related Element Mul. Note*

[Profile for Data](#page-181-1) [Exchange Point](#page-181-1)

[ance of Autosar](#page-181-0) [Model against](#page-181-0) [Profile for Data](#page-181-0) [Exchange Point](#page-181-0)

**Table 3.66: Agreed Profile of Data Exchange Point**

This chapter contains the definition of work products and tasks used for the development of a VFB system. For the definition of the relevant meta-model elements refer

Define VFB Top Level

**Figure 3.24: Task [Define VFB Top Level](#page-240-0)**

— AUTOSAR CONFIDENTIAL —

«performs»

Software Component Designer

0..1

0..1

«performs»

System Engineer

«output» 1

VFB Top Level System Composition

Document ID 068: AUTOSAR\_TR\_Methodology

VFB Non AUTOSAR Component

0..\*

«input»

Produced by [Create Agreed](#page-181-1)

Consumed by [Validate Compli-](#page-181-0)

<span id="page-239-0"></span>**3.2 Virtual Functional Bus**

to [\[6\]](#page-15-5), for the VFB concepts refer to [\[5\]](#page-15-4).

<span id="page-239-2"></span>**3.2.1.1 Define VFB Top Level**

VFB Atomic Software Component

0..\*

0..\* «input»

VFB Parameter Component

0..\*

«input»

«input»

VFB Composition Component

<span id="page-239-1"></span>**3.2.1 Tasks**

<span id="page-240-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Define VFB Top Level**

Performed by [Software Compo-](#page-215-0)

Consumes [VFB Atomic Soft-](#page-271-1)

Consumes [VFB Composition](#page-267-0)

Consumes [VFB Non AUTOSA](#page-277-3)

Consumes [VFB Parameter](#page-275-1)

Produces [VFB Top Level](#page-266-2)

241 of 520

Performed by [System Engineer](#page-217-0) 0..1 Consumes [VFB Interfaces](#page-277-2) 1..\* Consumes [VFB Types](#page-279-1) 1..\*

Consumes [VFB Modes](#page-282-1) 0..\*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

0..1

0..\*

0..\*

0..\*

0..\*

1

**Table 3.67: Define VFB Top Level**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

*Brief Description* Define the top level VFB composition of a concrete system.

*Description* Define the top level composition of a VFB system.

[nent Designer](#page-215-0)

[ware Component](#page-271-1)

[Component](#page-267-0)

[R Component](#page-277-3)

[Component](#page-275-1)

[tion](#page-266-2)

[System Composi-](#page-266-2)

*Relation Type Related Element Mul. Note*

AUTOSAR CP Release 4.3.1

VFB Composition Component

<span id="page-241-0"></span>**3.2.1.2 Define VFB Composition Component**

VFB AUTOSAR Standard Package

«input»

0..1

VFB Interfaces

1..\*

VFB Types

VFB Modes

VFB Atomic Software Component

0..\*

0..\*

«input»

1..\* «input»

0..\*

*Task Definition* **Define VFB Composition Component**

*Relation Type Related Element Mul. Note*

[nent Designer](#page-215-0)

[Standard Package](#page-268-1)

[ware Component](#page-271-1)

[Component](#page-267-0)

Performed by [Software Compo-](#page-215-0)

Consumes [VFB AUTOSAR](#page-268-1)

Consumes [VFB Atomic Soft-](#page-271-1)

Consumes [VFB Composition](#page-267-0)

242 of 520

Performed by [System Engineer](#page-217-0) 0..1 Consumes [VFB Interfaces](#page-277-2) 1..\* Consumes [VFB Types](#page-279-1) 1..\*

«input»

«input»

«input»

Define VFB Composition Component

0..\*

**Figure 3.25: Task [Define VFB Composition Component](#page-241-1)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

ComponentTypes which contains other Component Types.

<span id="page-241-1"></span>1

0..\*

0..\*

— AUTOSAR CONFIDENTIAL —

ComponentType which contains other Component Types. Iteration of this task can create a complete VFB system without the Atomic

interfaces.

0..1 Use port blueprints in order to create ports with standardized application

Document ID 068: AUTOSAR\_TR\_Methodology

*Brief Description* Define a Composition of VFB Software Components, i.e. a

*Description* Define a Composition of VFB Software Components, i.e. a

Software Components itself.

«input»

0..1

«performs»

VFB Non AUTOSAR Component VFB Parameter Component

System Engineer Software Component Designer

«input»

«output» 1

0..\*

1

«performs»

AUTOSAR CP Release 4.3.1

VFB Composition Component

Document ID 068: AUTOSAR\_TR\_Methodology

0..\*

0..\*

VFB Software Component Mapping

0..\*

«output»

«output» 0..\*

Constraints

«output»

0..\*

VFB Atomic Software Component

VFB Parameter Component

VFB Non AUTOSAR Component

*Relation Type Related Element Mul. Note*

[R Component](#page-277-3)

[Component](#page-275-1)

[Component](#page-267-0)

Extend Composition

0..\*

0..\*

1

VFB Interfaces

0..\*

«output»

VFB Modes

0..\*

«output»

**Table 3.68: Define VFB Composition Component**

VFB Types

«output»

«output»

**Figure 3.26: Task [Extend Composition](#page-243-0)**

— AUTOSAR CONFIDENTIAL —

0..\*

«output»

Consumes [VFB Modes](#page-282-1) 0..\*

Consumes [VFB Non AUTOSA](#page-277-3)

Consumes [VFB Parameter](#page-275-1)

Produces [VFB Composition](#page-267-0)

System Engineer

+initial system 1

1

«input»

 «output» +extended system

1

«performs»

<span id="page-242-0"></span>**3.2.1.3 Extend Composition**

VFB System

<span id="page-243-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Extend Composition**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks *Brief Description* Extend a software composistion with further compositions and atomic

*Description* This tasks describes the refinement of a delivered VFB System by

interfaces, data types and modes.

extending an existing composition with further sub-elements, which could be software components (Atomic Software Components as well

as Compositions), connectors or port groups, plus the related

The main use case is the refinement of the VFB description of a sub-system: New elements are added but the original delivery is not

0..\*

0..\*

0..\*

0..\*

0..\*

**Table 3.69: Extend Composition**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

software components.

changed. *Relation Type Related Element Mul. Note*

Consumes [VFB System](#page-262-0) 1 initial system: Produces [VFB System](#page-262-0) 1 extended system:

[ware Component](#page-271-1)

[Component](#page-267-0)

[R Component](#page-277-3)

[Component](#page-275-1)

[Component Map](#page-284-1)[ping Constraints](#page-284-1)

Performed by [System Engineer](#page-217-0) 1

Produces [VFB Atomic Soft-](#page-271-1)

Produces [VFB Composition](#page-267-0)

Produces [VFB Non AUTOSA](#page-277-3)

Produces [VFB Parameter](#page-275-1)

Produces [VFB Software](#page-284-1)

244 of 520

Produces [VFB Types](#page-279-1) 0..\*

Produces [VFB Interfaces](#page-277-2) 0..\* Produces [VFB Modes](#page-282-1) 0..\*

AUTOSAR CP Release 4.3.1

<span id="page-244-1"></span>VFB Software Component Mapping Constraints

System Engineer

0..1

«performs»

«output» 1..\*

constraints can on the one hand describe which SW-Cs should be mapped together to a single ECU, and which must be mapped to separate ECUs, without regard to any particular ECU or topology. This can be done by using the meta-model ComponentClustering and

In fact, before the mapping process begins, it can be useful to impose the allocation of a predefined set of SW components onto the same ECU, especially if such a set is tightly linked from a functional point of view. In the same way, two critical SW components, performing some kind of redundancy, may be not suitable to run both on the same ECU. Thus, we call these two kinds of mapping constraints, respectively,

ComponentClustering constraint (also, clustering) is to be used for expressing that a certain set of SW components (atomic or not) shall be mapped (allocated) onto the same ECU. This is some kind of

ComponentSeparation constraint (also, separation) is to be used for expressing that two SW components (atomic or not) shall not be mapped (allocated) onto the same ECU. This is some kind of "do not

Document ID 068: AUTOSAR\_TR\_Methodology

ComponentClustering and ComponentSeparation. The

"execute together on same ECU" constraint. The

0..1

execute together on same ECU" constraint.

— AUTOSAR CONFIDENTIAL —

<span id="page-244-0"></span>**3.2.1.4 Define VFB Component Constraints**

VFB Atomic Software Component

«input»

VFB Composition Component

1..\*

VFB Top Level System Composition

«input»

«input»

*Task Definition* **Define VFB Component Constraints**

*Relation Type Related Element Mul. Note*

[nent Designer](#page-215-0)

Performed by [Software Compo-](#page-215-0)

245 of 520

Performed by [System Engineer](#page-217-0) 0..1

1

2..\*

Define VFB Component Constraints

**Figure 3.27: Task [Define VFB Component Constraints](#page-244-1)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks *Brief Description* Define which components need to be deployed together, and which need to be deployed separately.

*Description* In this task constraints for software components are defined. These

ComponentSeparation constraint.

«performs»

Software Component Designer

0..1

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[tion](#page-266-2)

[Component](#page-267-0)

<span id="page-245-0"></span>**3.2.1.5 Define VFB Application Software Component**

VFB AUTOSAR Standard Package

«input»

«input»

0..\*

«input»

*Task Definition* **Define VFB Application Software Component**

*Relation Type Related Element Mul. Note*

[nent Designer](#page-215-0)

Performed by [Software Compo-](#page-215-0)

246 of 520

Consumes [VFB Interfaces](#page-277-2) 1..\* Consumes [VFB Types](#page-279-1) 1..\*

0..1

VFB Modes

1..\* «input»

1..\*

[ware Component](#page-271-1)

[System Composi-](#page-266-2)

[Component Map](#page-284-1)[ping Constraints](#page-284-1)

2..\*

1

1..\*

1..\*

Define VFB Application Software

«performs»

Software Component Designer

«output» 1

VFB Atomic Application Software

Document ID 068: AUTOSAR\_TR\_Methodology

Component

Component

**Figure 3.28: Task [Define VFB Application Software Component](#page-245-1)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

*Description* Define an ApplicationSwComponentType on VFB level. (i.e. without Internal Behavior and Implementation).

<span id="page-245-1"></span>1

— AUTOSAR CONFIDENTIAL —

*Brief Description* Define an ApplicationSoftwareComponentType on VFB level

**Table 3.70: Define VFB Component Constraints**

Consumes [VFB Atomic Soft-](#page-271-1)

Consumes [VFB Top Level](#page-266-2)

Consumes [VFB Composition](#page-267-0)

Produces [VFB Software](#page-284-1)

VFB Interfaces

VFB Types

AUTOSAR CP Release 4.3.1

0..1 Use port blueprints in order to create ports with standardized application

<span id="page-246-1"></span>VFB Sensor Actuator Component

Document ID 068: AUTOSAR\_TR\_Methodology

interfaces.

Software Component Designer

«output» 1

Internal Behavior and Implementation). In addition to defining the ports, references to the required sensor/actuator hardrware shall be

1

Define VFB Sensor or Actuator

«performs»

Component

**Figure 3.29: Task [Define VFB Sensor or Actuator Component](#page-246-1)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

*Description* Define a SensorActuatorSwComponentType on VFB level. (i.e. without

— AUTOSAR CONFIDENTIAL —

1

**Table 3.71: Define VFB Application Software Component**

*Relation Type Related Element Mul. Note*

[Standard Package](#page-268-1)

[plication Software](#page-273-2)

VFB AUTOSAR Standard Package

«input»

ECU Resources Description

*Task Definition* **Define VFB Sensor or Actuator Component**

*Brief Description* Define a VFB Sensor or Actuator Comnponent.

specified. *Relation Type Related Element Mul. Note*

[nent Designer](#page-215-0)

Performed by [Software Compo-](#page-215-0)

247 of 520

Consumes [VFB Interfaces](#page-277-2) 1..\* Consumes [VFB Types](#page-279-1) 1..\*

0..\* «input»

[Component](#page-273-2)

<span id="page-246-0"></span>**3.2.1.6 Define VFB Sensor or Actuator Component**

0..1

«input»

«input»

Consumes [VFB AUTOSAR](#page-268-1)

Produces [VFB Atomic Ap-](#page-273-2)

VFB Types

1..\*

1..\*

VFB Interfaces

Consumes [VFB Modes](#page-282-1) 0..\*

AUTOSAR CP Release 4.3.1

0..1 Use port blueprints in order to create ports with standardized application

<span id="page-247-1"></span>VFB Parameter Component

0..1 Use port blueprints in order to create ports with standardized application

Document ID 068: AUTOSAR\_TR\_Methodology

interfaces.

interfaces.

0..\*

1

Calibration Engineer

«output» 1

**Table 3.72: Define VFB Sensor or Actuator Component**

Define VFB Parameter Component

**Figure 3.30: Task [Define VFB Parameter Component](#page-247-1)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

1

1

**Table 3.73: Define VFB Parameter Component**

— AUTOSAR CONFIDENTIAL —

«performs»

*Relation Type Related Element Mul. Note*

[Standard Package](#page-268-1)

[Description](#page-316-1)

[ator Component](#page-276-1)

VFB AUTOSAR Standard Package

«input»

0..1

Consumes [VFB AUTOSAR](#page-268-1)

Consumes [ECU Resources](#page-316-1)

Produces [VFB Sensor Actu-](#page-276-1)

<span id="page-247-0"></span>**3.2.1.7 Define VFB Parameter Component**

VFB Interfaces

1..\*

«input»

1..\* «input»

*Task Definition* **Define VFB Parameter Component**

*Brief Description* Define a VFB Parameter Component. *Description* Define a VFB Parameter Component. *Relation Type Related Element Mul. Note*

[neer](#page-212-0)

[Standard Package](#page-268-1)

[Component](#page-275-1)

Consumes [VFB Interfaces](#page-277-2) 1..\* Consumes [VFB Types](#page-279-1) 1..\*

VFB Types

Performed by [Calibration Engi-](#page-212-0)

Consumes [VFB AUTOSAR](#page-268-1)

Produces [VFB Parameter](#page-275-1)

AUTOSAR CP Release 4.3.1

<span id="page-248-0"></span>**3.2.1.8 Define ECU Abstraction Component**

VFB Interfaces

VFB Types

VFB AUTOSAR Standard Package

«input»

*Task Definition* **Define ECU Abstraction Component**

*Relation Type Related Element Mul. Note*

Performed by [Software Compo-](#page-215-0)

Consumes [VFB AUTOSAR](#page-268-1)

Consumes [VFB Interfaces](#page-277-2) 1 Consumes [VFB Types](#page-279-1) 1 Consumes [ECU Resources](#page-316-1)

Consumes [VFB Modes](#page-282-1) 0..\*

[nent](#page-274-2)

Produces [ECU Abstraction](#page-274-2)

249 of 520

shall be specified.

[Standard Package](#page-268-1)

[Software Compo-](#page-274-2)

[nent Designer](#page-215-0)

[Description](#page-316-1)

«input»

«input»

0..\*

«input»

Define ECU Abstraction Component

«performs»

VFB Modes ECU Resources Description

0..1 «input»

**Figure 3.31: Task [Define ECU Abstraction Component](#page-248-1)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks *Brief Description* Define an EcuAbstractionSoftwareComponentType on VFB level. *Description* Define a EcuAbstractionSwComponentType on VFB level. (i.e. without

<span id="page-248-1"></span>1

0..1

1

**Table 3.74: Define ECU Abstraction Component**

— AUTOSAR CONFIDENTIAL —

Software Component Designer

«output» 1

Internal Behavior and Implementation). In addition to the defining the ports, references to required ECU or processor hardware elements

interfaces.

1 Use port blueprints in order to create ports with standardized application

Document ID 068: AUTOSAR\_TR\_Methodology

ECU Abstraction Software Component

AUTOSAR CP Release 4.3.1

Complex Driver Component

Define Complex Driver Component

without Internal Behavior and Implementation). In addition to the defining the ports, references to the required ECU or processor

interfaces.

0..1 Use port blueprints in order to create ports with standardized application

Document ID 068: AUTOSAR\_TR\_Methodology

«performs»

VFB Modes ECU Resources Description

0..\* «input»

**Figure 3.32: Task [Define Complex Driver Component](#page-249-1)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks *Brief Description* Define a ComplexDeviceDriverSwComponentType on VFB level. *Description* Define a ComplexDeviceDriverSwComponentType on VFB level. (i.e.

hardware elements shall be specified.

<span id="page-249-1"></span>1

0..\*

1

**Table 3.75: Define Complex Driver Component**

— AUTOSAR CONFIDENTIAL —

Software Component Designer

«output» 1

<span id="page-249-0"></span>**3.2.1.9 Define Complex Driver Component**

0..1

VFB Interfaces

1..\*

1..\*

VFB Types

VFB AUTOSAR Standard Package

«input»

*Task Definition* **Define Complex Driver Component**

*Relation Type Related Element Mul. Note*

[nent Designer](#page-215-0)

[Standard Package](#page-268-1)

[Description](#page-316-1)

[Component](#page-273-3)

Performed by [Software Compo-](#page-215-0)

Consumes [VFB AUTOSAR](#page-268-1)

Consumes [ECU Resources](#page-316-1)

Produces [Complex Driver](#page-273-3)

250 of 520

Consumes [VFB Interfaces](#page-277-2) 1..\* Consumes [VFB Types](#page-279-1) 1..\*

Consumes [VFB Modes](#page-282-1) 0..\*

«input»

0..\* «input»

AUTOSAR CP Release 4.3.1

ECU Integrator

1

0..1

<span id="page-250-1"></span>VFB NvBlock Software Component

Define VFB NvBlock Software

NvBlockSwComponentType defines non volatile data which can be shared between SwComponentPrototypes. The non volatile data of the NvBlockSwComponentType are accessible via provided and required

0..\* This input is required to collect the

the using application software.

requirements for the NvBlockNeeds from

Document ID 068: AUTOSAR\_TR\_Methodology

Basic Software Designer

«performs»

«output»

Component

**Figure 3.33: Task [Define VFB NvBlock Software Component](#page-250-1)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

0..1

0..1

0..1

— AUTOSAR CONFIDENTIAL —

*Description* Define an NvBlockSwComponentType on VFB level. The

0..1

«performs»

<span id="page-250-0"></span>**3.2.1.10 Define VFB NvBlock Software Component**

VFB Modes Software Component Internal Behavior

ports. *Relation Type Related Element Mul. Note*

[signer](#page-211-0)

[havior](#page-378-1)

[nent Designer](#page-215-0)

[Standard Package](#page-268-1)

[nent Internal Be-](#page-378-1)

Performed by [Basic Software De-](#page-211-0)

Performed by [Software Compo-](#page-215-0)

Consumes [VFB AUTOSAR](#page-268-1)

Consumes [Software Compo-](#page-378-1)

Performed by [ECU Integrator](#page-213-0) 0..1

Consumes [VFB Interfaces](#page-277-2) 1..\* Consumes [VFB Types](#page-279-1) 1..\*

Consumes [VFB Modes](#page-282-1) 0..\*

«input»

VFB AUTOSAR Standard Package

0..1

VFB Interfaces

1..\*

0..\*

1..\*

VFB Types

*Brief Description*

251 of 520

Software Component Designer

«input»

«input»

0..\*

*Task Definition* **Define VFB NvBlock Software Component**

«input»

0..1

«performs»

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[ware Component](#page-276-2)

<span id="page-251-0"></span>**3.2.1.11 Define Wrapper Components to Integrate Legacy Software**

VFB AUTOSAR Standard Package

0..1

«input»

«input»

«input»

«input»

1

Define Wrapper Components to Integrate Legacy Software

«performs»

integrated into an AUTOSAR system. For the VFB system, this mainly means to define the corresponding port interfaces and data elements.

interfaces.

0..1 Use port blueprints in order to create ports with standardized application

Document ID 068: AUTOSAR\_TR\_Methodology

0..\* «output» 1

**Figure 3.34: Task [Define Wrapper Components to Integrate Legacy Software](#page-251-1)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks *Brief Description* Define a wrapper component used to represent legacy software that is integrated into an AUTOSAR system. *Description* Define a wrapper component used to represent legacy software that is

1

1

**Table 3.77: Define Wrapper Components to Integrate Legacy Software**

— AUTOSAR CONFIDENTIAL —

*Task Definition* **Define Wrapper Components to Integrate Legacy Software**

Software Component Designer

<span id="page-251-1"></span>VFB Non AUTOSAR Component

**Table 3.76: Define VFB NvBlock Software Component**

Produces [VFB NvBlock Soft-](#page-276-2)

VFB Modes

0..\*

*Relation Type Related Element Mul. Note*

[nent Designer](#page-215-0)

[R Component](#page-277-3)

[Standard Package](#page-268-1)

Performed by [Software Compo-](#page-215-0)

Consumes [VFB AUTOSAR](#page-268-1)

Produces [VFB Non AUTOSA](#page-277-3)

252 of 520

Consumes [VFB Interfaces](#page-277-2) 0..\* Consumes [VFB Modes](#page-282-1) 0..\* Consumes [VFB Types](#page-279-1) 0..\*

0..\*

VFB Interfaces

VFB Types

AUTOSAR CP Release 4.3.1

Software Component Designer

0..1 Use standardized Port Interfaces as

project.

blueprints (as far as applicable) to create the corresponding elements of the actual

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-252-0"></span>**3.2.1.12 Define VFB Interfaces**

<span id="page-252-1"></span>Define VFB Interfaces

1..\* «input» «output» 1..\*

«input» «performs»

VFB Types VFB Interfaces

**Figure 3.35: Task [Define VFB Interfaces](#page-252-1)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

*Description* Define a set of Port Interfaces required by a VFB system, to describe the communication of data via SWC ports.

**Table 3.78: Define VFB Interfaces**

— AUTOSAR CONFIDENTIAL —

1

VFB AUTOSAR Standard Package

*Brief Description* Define a set of Port Interface required by a system.

0..1

*Task Definition* **Define VFB Interfaces**

Performed by [Software Compo-](#page-215-0)

Consumes [VFB AUTOSAR](#page-268-1)

253 of 520

Consumes [VFB Types](#page-279-1) 1..\*

Produces [VFB Interfaces](#page-277-2) 1..\*

*Relation Type Related Element Mul. Note*

[nent Designer](#page-215-0)

[Standard Package](#page-268-1)

AUTOSAR CP Release 4.3.1

Software Component Designer

«output»

visible on the VFB. Standardized types can be used as input in order to

The VFB Types will be used for specifying types of DataElements in Sender-Receiver PortInterfaces and argument/return values of

This task inludes (optionally) also the creation of a VFB Data Type mapping Set between application and implementation data types.

project.

1

0..\*

**Table 3.79: Define VFB Types**

— AUTOSAR CONFIDENTIAL —

«output»

VFB Types

0..\*

1..\*

VFB Data Type Mapping Set

0..1 Use standardized elements (e.g. Data Types, Compu Methods) as blueprints (as far as applicable) to create the corresponding elements of the actual

Document ID 068: AUTOSAR\_TR\_Methodology

Define VFB Types

«performs»

**Figure 3.36: Task [Define VFB Types](#page-253-1)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks *Brief Description* Define a set of data types required by a system, but not already

*Description* Define a set of Autosar Data Types and related elements as far as

<span id="page-253-1"></span>defined by AUTOSAR.

copy and refine them.

*Relation Type Related Element Mul. Note*

[nent Designer](#page-215-0)

[Mapping Set](#page-281-1)

[Standard Package](#page-268-1)

Performed by [Software Compo-](#page-215-0)

Consumes [VFB AUTOSAR](#page-268-1)

Produces [VFB Data Type](#page-281-1)

254 of 520

Produces [VFB Types](#page-279-1) 1..\*

Client-Server PortInterfaces.

<span id="page-253-0"></span>**3.2.1.13 Define VFB Types**

VFB AUTOSAR Standard Package

0..1

*Task Definition* **Define VFB Types**

AUTOSAR CP Release 4.3.1

<span id="page-254-0"></span>**3.2.1.14 Define VFB Modes**

*Task Definition* **Define VFB Modes**

Performed by [Software Compo-](#page-215-0)

255 of 520

Produces [VFB Modes](#page-282-1) 1..\*

*Relation Type Related Element Mul. Note*

[nent Designer](#page-215-0)

Define VFB Modes

*Brief Description* Define modes that are used by the VFB components.

«performs»

VFB Modes

Software Component Designer

<span id="page-254-1"></span>«output» 1..\*

1

**Figure 3.37: Task [Define VFB Modes](#page-254-1)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

**Table 3.80: Define VFB Modes**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

*Description* Define modes (mode groups and the modes they contain) that are used by the VFB components.

AUTOSAR CP Release 4.3.1

Define VFB Constants

1

«performs»

«output»

1..\*

0..1

constants can be referred in the specification of inital values at several places in the VFB descrption, such as port interfaces or declaration of

«performs»

<span id="page-255-1"></span>Calibration Engineer

0..1

«performs»

**Figure 3.38: Task [Define VFB Constants](#page-255-1)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

1

0..1

0..\*

**Table 3.81: Define VFB Constants**

— AUTOSAR CONFIDENTIAL —

*Description* Define one or more VFB Constants as standalone artifact. Such

local parameters or variables.

Software Component Designer

VFB Constants

System Engineer

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-255-0"></span>**3.2.1.15 Define VFB Constants**

VFB Data Type Mapping Set

0..\*

0..\*

«input»

«input»

VFB Types

*Task Definition* **Define VFB Constants**

Performed by [Software Compo-](#page-215-0)

Performed by [Calibration Engi-](#page-212-0)

Consumes [VFB Data Type](#page-281-1)

256 of 520

*Brief Description* Define one or more VFB Constants.

*Relation Type Related Element Mul. Note*

[neer](#page-212-0)

Performed by [System Engineer](#page-217-0) 0..1

Consumes [VFB Types](#page-279-1) 0..\* Produces [VFB Constants](#page-283-2) 1..\*

[nent Designer](#page-215-0)

[Mapping Set](#page-281-1)

AUTOSAR CP Release 4.3.1

Define VFB Timing

«performs»

0..\*

Atomic Software Component or a Composition Component

Atomic Software Component or a Composition Component

1

1..\*

0..1

0..\*

0..\*

0..\*

Document ID 068: AUTOSAR\_TR\_Methodology

**Table 3.82: Define VFB Timing**

— AUTOSAR CONFIDENTIAL —

«input»

<span id="page-256-1"></span>VFB Parameter Component

VFB Composition Component VFB Timing

**Figure 3.39: Task [Define VFB Timing](#page-256-1)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks *Brief Description* Define VFB Timing (TimingDescription and TimingConstraints) for an

*Description* Define VFB Timing (TimingDescription and TimingConstraints) for an

Software Component Designer

«output» 1

<span id="page-256-0"></span>**3.2.1.16 Define VFB Timing**

VFB Interfaces

VFB Atomic Software Component

*Task Definition* **Define VFB Timing**

Performed by [Software Compo-](#page-215-0)

Consumes [VFB Composition](#page-267-0)

Consumes [VFB AUTOSAR](#page-268-1)

Consumes [VFB Atomic Soft-](#page-271-1)

Consumes [VFB Non AUTOSA](#page-277-3)

Consumes [VFB Parameter](#page-275-1)

257 of 520

Produces [VFB Timing](#page-285-2) 1

Consumes [VFB Interfaces](#page-277-2) 1..\*

*Relation Type Related Element Mul. Note*

[nent Designer](#page-215-0)

[Component](#page-267-0)

[Standard Package](#page-268-1)

[ware Component](#page-271-1)

[R Component](#page-277-3)

[Component](#page-275-1)

0..\*

1..\* «input»

«input»

VFB AUTOSAR Standard Package

0..1

«input»

1..\* «input»

VFB Non AUTOSAR Component

0..\*

AUTOSAR CP Release 4.3.1

System Constant Value Set

Predefined Variant

0..\*

0..\*

Postbuild Variant Set

Evaluated Variant Set

Document ID 068: AUTOSAR\_TR\_Methodology

Define VFB Variants

Software Component Designer

«performs»

«inoutput»

«inoutput»

0..\*

0..\*

«output»

one variant means creating a Predefined Variant related to the settings used by the VFB elements in scope. To do so, this task can make use of existing System Constant Value Sets and/or Postbuid Variant Sets or

Several Predefined Variants can be combined to one Evaluated Variant

«output»

<span id="page-257-0"></span>**3.2.1.17 Define VFB Variants**

VFB Top Level System Composition VFB

1

VFB Atomic Software Component

0..\*

VFB Non AUTOSAR Component

0..\*

VFB Parameter Component

Composition Component

1..\*

«input»

«input»

«input»

«input»

VFB Interfaces

*Task Definition* **Define VFB Variants**

Performed by [Software Compo-](#page-215-0)

Consumes [VFB Top Level](#page-266-2)

Consumes [VFB Composition](#page-267-0)

Consumes [VFB Atomic Soft-](#page-271-1)

258 of 520

Consumes [VFB Timing](#page-285-2) 0..1

0..\*

«input» 0..\*

«input»

<span id="page-257-1"></span>VFB Timing

*Brief Description* Define variants for the artifacts of a VFB system.

define new ones.

[nent Designer](#page-215-0)

[Component](#page-267-0)

[System Composi-](#page-266-2)

[ware Component](#page-271-1)

Set. *Relation Type Related Element Mul. Note*

[tion](#page-266-2)

«input»

0..1

**Figure 3.40: Task [Define VFB Variants](#page-257-1)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

*Description* Define one or more variants for the artifacts of a VFB system. Defining

1

1

1..\*

0..\*

— AUTOSAR CONFIDENTIAL —

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[R Component](#page-277-3)

[Component](#page-275-1)

[Value Set](#page-210-1)

[Set](#page-206-1)

[Set](#page-202-0)

Produces [Predefined Variant](#page-207-0) 0..\*

<span id="page-258-0"></span>**3.2.1.18 Define VFB Integration Connector**

VFB System

1 «input»

«input»

Description of a Non-AUTOSAR System

259 of 520

1

0..\*

0..\*

0..\*

0..\*

0..\*

Non-AUTOSAR System Integrator

> Integration Connector

Document ID 068: AUTOSAR\_TR\_Methodology

«output» 1

**Table 3.83: Define VFB Variants**

Define VFB Integration Connector

**Figure 3.41: Task [Define VFB Integration Connector](#page-259-0)**

— AUTOSAR CONFIDENTIAL —

1

«performs»

Consumes [VFB Interfaces](#page-277-2) 0..\*

Consumes [VFB Non AUTOSA](#page-277-3)

Consumes [VFB Parameter](#page-275-1)

In/out [Postbuild Variant](#page-206-1)

In/out [System Constant](#page-210-1)

Produces [Evaluated Variant](#page-202-0)

<span id="page-259-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Define VFB Integration Connector**

defined.

*Relation Type Related Element Mul. Note*

[System](#page-285-1)

[nector](#page-286-2)

[Description](#page-260-1)

Performed by [Non-AUTOSAR](#page-219-0)

Consumes [Description of a](#page-285-1)

Predecessor [Translate Non-](#page-260-1)

260 of 520

Consumes [VFB System](#page-262-0) 1 Produces [Integration Con-](#page-286-2)

AUTOSAR system.

connection requirements.

[System Integrator](#page-219-0)

[Non-AUTOSAR](#page-285-1)

[Autosar Descrip](#page-260-1)[tion to Autosar](#page-260-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks *Brief Description* Define how the non-AUTOSAR system shall be connected to the

*Description* The VFB Integration Connector is used to represent the connection of

1

1

1

1

**Table 3.84: Define VFB Integration Connector**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

the non-AUTOSAR system and the AUTOSAR system. Its contents and format depend on the way in which the non-AUTOSAR system is

To define the VFB Integration Connector the requirements on the connection are brought into the format of the Integration Connector. When the requirements are defined in a proprietary format the have to be translated to the format of the Integration Connector. When they are only informally defined or are even more tangible the format of the Integration Connector can be used to elicit, formalize, and analyze the

AUTOSAR CP Release 4.3.1

<span id="page-260-1"></span>VFB System

1

1

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-260-0"></span>**3.2.1.19 Translate Non-AUTOSAR Description to AUTOSAR Description**

1

**Figure 3.42: Task Translate Non-AUTOSAR Description to AUTOSAR Descrip-**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Tasks

*Description* In order to incorporate the development of the non-AUTOSAR system

1

1

1

**Table 3.85: Translate Non-Autosar Description to Autosar Description**

— AUTOSAR CONFIDENTIAL —

*Task Definition* **Translate Non-Autosar Description to Autosar Description**

*Brief Description* Translate the description of the non-AUTOSAR system into a

done manually.

[System Integrator](#page-219-0)

[Non-AUTOSAR](#page-285-1)

Consumes [VFB System](#page-262-0) 1 Initial VFB System: Produces [VFB System](#page-262-0) 1 Integrated VFB System:

*Relation Type Related Element Mul. Note*

[System](#page-285-1)

[nector](#page-286-2)

Performed by [Non-AUTOSAR](#page-219-0)

Consumes [Description of a](#page-285-1)

Consumes [Integration Con-](#page-286-2)

Non-AUTOSAR System Integrator

«input»

semantically equivalent AUTOSAR description (template).

into the AUTOSAR process the Description of the non-AUTOSAR system must be translated into an AUTOSAR format. Typically this will be achieved by a translation tool, although in principle it might also be

«output» +Integrated VFB System

+Initial VFB System

Translate Non-Autosar Description to Autosar Description

«performs» 1

«input»

«input»

Integration Connector

Description of a Non-AUTOSAR System

**tion**

261 of 520

1

AUTOSAR CP Release 4.3.1

VFB Top Level System Composition

Document ID 068: AUTOSAR\_TR\_Methodology

1

<span id="page-261-0"></span>**3.2.2 Work Products**

<span id="page-261-1"></span>**3.2.2.1 VFB System**

262 of 520

Overall VFB System

VFB System

«extends» «extends» «extends»

ECU Extract of VFB System

«SPEM\_Aggregation»

**Figure 3.43: Overview on the different roles of Deliverables based on [VFB System](#page-262-0)**

— AUTOSAR CONFIDENTIAL —

«SPEM\_Aggregation»

VFB System Extract

0..1

«SPEM\_Aggregation»

«SPEM\_Aggregation»

«SPEM\_Aggregation» 0..1

System View Mapping

See separate diagram for further aggregations.

VFB Composition Component

0..\*

0..\*

AUTOSAR CP Release 4.3.1

1

VFB Top Level System Composition

Consistency Needs

VFB Non AUTOSAR Component

VFB Software Component Mapping Constraints

VFB System

<span id="page-262-0"></span>ECU Abstraction Software Component

**Figure 3.44: Structure of Deliverable [VFB System](#page-262-0)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

*Description* Delivery of a VFB view of a concrete system. i.e. the top level

an Evaluated Variant Set.

*Extended by* [ECU Extract of VFB System,](#page-349-0) [Overall VFB System,](#page-264-1) [VFB System Extract](#page-265-1)

— AUTOSAR CONFIDENTIAL —

0..\* «SPEM\_Aggregation»

> Complex Driver Component

composition and all nested compositions and components. This element is the basis for several extensions according to the scope of the VFB which can be an Overall System, a System Extract or an ECU

This deliverable may contain variation points in its XML artifacts which need to be bound in later steps of the methodology. If such variation points are present, the delivered VFB system may optionally include PredefinedVariants in order to predefine variants for later selection and

0..\*

«SPEM\_Aggregation»

«SPEM\_Aggregation»

VFB Parameter Component

0..\*

«SPEM\_Aggregation»

«SPEM\_Aggregation»

«SPEM\_Aggregation»

«SPEM\_Aggregation»

0..\*

«SPEM\_Aggregation»

«SPEM\_Aggregation»

VFB NvBlock Software Component

Document ID 068: AUTOSAR\_TR\_Methodology

0..\*

0..\*

0..\*

VFB Interfaces VFB Modes VFB Types VFB Data Type Mapping Set

«SPEM\_Aggregation»

0..\*

0..\* «SPEM\_Aggregation»

0..\*

«SPEM\_Aggregation»

System Constant Value Set

0..\*

Predefined Variant

Evaluated Variant Set

0..\*

0..\*

0..\*

«SPEM\_Aggregation»

«SPEM\_Aggregation»

«SPEM\_Aggregation»

«SPEM\_Aggregation»

0..\* «SPEM\_Aggregation»

Postbuild Variant Set

VFB Atomic Application Software Component

*Deliverable* **VFB System**

*Kind* Delivered

263 of 520

VFB Sensor Actuator Component

Products *Brief Description* Complete VFB view of a concrete system.

Extract.

*Relation Type Related Element Mul. Note*

0..\*

«SPEM\_Aggregation»

AUTOSAR CP Release 4.3.1

1 Correlation between a group of RunnableEntitys and a group of

DataPrototypes.

1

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

0..\*

— AUTOSAR CONFIDENTIAL —

1 extended system:

1 Integrated VFB System:

Document ID 068: AUTOSAR\_TR\_Methodology

*Relation Type Related Element Mul. Note*

[Needs](#page-389-1)

[tion](#page-266-2)

[nent](#page-274-2)

[Set](#page-202-0)

[Set](#page-206-1)

[Value Set](#page-210-1)

[Component](#page-273-2)

[Mapping Set](#page-281-1)

[R Component](#page-277-3)

[Component](#page-275-1)

[ware Component](#page-276-2)

[ator Component](#page-276-1)

[Component Map](#page-284-1)[ping Constraints](#page-284-1)

[Autosar Descrip](#page-260-1)[tion to Autosar](#page-260-1)

[Description](#page-260-1)

[plication Software](#page-273-2)

Aggregates [Predefined Variant](#page-207-0) 0..\*

[Component](#page-273-3)

[System Composi-](#page-266-2)

[Software Compo-](#page-274-2)

Aggregates [Consistency](#page-389-1)

Aggregates [VFB Top Level](#page-266-2)

Aggregates [Complex Driver](#page-273-3)

Aggregates [ECU Abstraction](#page-274-2)

Aggregates [Evaluated Variant](#page-202-0)

Aggregates [Postbuild Variant](#page-206-1)

Aggregates [System Constant](#page-210-1)

Aggregates [VFB Atomic Ap-](#page-273-2)

Aggregates [VFB Data Type](#page-281-1)

Aggregates [VFB Non AUTOSA](#page-277-3)

Aggregates [VFB NvBlock Soft-](#page-276-2)

Aggregates [VFB Parameter](#page-275-1)

Aggregates [VFB Sensor Actu-](#page-276-1)

Aggregates [VFB Software](#page-284-1)

Produced by [Extend Composi-](#page-243-0)

Produced by [Translate Non-](#page-260-1)

264 of 520

Aggregates [VFB Types](#page-279-1) 0..\*

[tion](#page-243-0)

Aggregates [VFB Interfaces](#page-277-2) 0..\* Aggregates [VFB Modes](#page-282-1) 0..\*

AUTOSAR CP Release 4.3.1

• Refer to parameters and variables in port interfaces and their data

• In order to define unique names, also other the component

definitions not in the scope of the partial flat map might be checked. • Set a link to the context of the Flat Map, e.g. a VFB Composition.

1 Various parts of a given VFB system will

1 Need as input in order to set up the Data

Document ID 068: AUTOSAR\_TR\_Methodology

be used as input:

types.

*Relation Type Related Element Mul. Note*

[Map](#page-356-1)

[gration Connector](#page-259-0)

[Information](#page-59-4)

[Communication](#page-342-0)

[System Flat Map](#page-291-1)

[Autosar Descrip](#page-260-1)[tion to Autosar](#page-260-1)

[Description](#page-260-1)

Products

*Relation Type Related Element Mul. Note*

[Description](#page-308-0)

[Description](#page-305-0)

[tion Description](#page-306-1)

[tion](#page-243-0)

1

1

1

<span id="page-264-1"></span>**Table 3.86: VFB System**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

*Description* Deliverable containing an overall VFB description. It must contain the

1

1

0..1

— AUTOSAR CONFIDENTIAL —

VFB Top Level System Composition of the complete system.

1 initial system:

Mapping.

1 Initial VFB System:

Consumed by [Define Partial Flat](#page-356-1)

Consumed by [Define VFB Inte-](#page-259-0)

Consumed by [Define VFB Safety](#page-59-4)

Consumed by [Extend Composi-](#page-243-0)

Consumed by [Extract the ECU](#page-342-0)

Consumed by [Generate or Adjust](#page-291-1)

Consumed by [Translate Non-](#page-260-1)

*Deliverable* **Overall VFB System**

<span id="page-264-0"></span>**3.2.2.2 Overall VFB System**

*Kind* Delivered *Extends* [VFB System](#page-262-0)

Aggregated by [Abstract System](#page-308-0)

Aggregated by [System Configura-](#page-306-1)

Aggregated by [System Constraint](#page-305-0)

*Brief Description*

AUTOSAR CP Release 4.3.1

0..1 The Overall VFB System aggregates a potential mapping to the abstract or functional view of the system.

0..\* Further compositions below the top level

1 The application software needs to refer to the relevant elements of the overall

Component Types, Port Interfaces and

an overall VFB descriptions. But for the description of a legacy system, this input

VFB Top Level System Composition in case transformation starts with the full

<span id="page-265-1"></span>case one starts from a complete system.

VFB system such as Software

0..1 Read relevant elements starting from

0..1 Used to set the upstream references in

0..1 The VFB System Extract aggregates a potential mapping to the abstract or functional view of the system.

0..\* Further compositions below the top level

Document ID 068: AUTOSAR\_TR\_Methodology

composition.

Data Types.

might be empty.

system.

components which belong to this sub-system. It should contain a VFB Top Level System Composition which has unconnected ports reflecting

composition.

1

1

Consumed by [Develop System](#page-75-0) 0..1 Usually the System refers to elements of

**Table 3.87: Overall VFB System**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

*Description* The VFB description for a sub-system. It contains only those software

the connection points to the outer system.

— AUTOSAR CONFIDENTIAL —

*Relation Type Related Element Mul. Note*

[ping](#page-320-1)

[tion](#page-56-0)

[Component](#page-267-0)

[Information](#page-63-0)

[tion Software](#page-67-3)

[Composition](#page-341-0)

[ECU Flat Map](#page-339-0)

Products *Brief Description* The VFB description for the partial system.

*Relation Type Related Element Mul. Note*

[ping](#page-320-1)

[Component](#page-267-0)

Aggregated by [System Extract](#page-306-0) 1 Aggregates [System View Map-](#page-320-1)

Aggregates [VFB Composition](#page-267-0)

[System Descrip-](#page-56-0)

[Component Safety](#page-63-0)

Aggregates [System View Map-](#page-320-1)

Aggregates [VFB Composition](#page-267-0)

Produced by [Develop a VFB](#page-56-0)

Consumed by [Define Software](#page-63-0)

Consumed by [Develop Applica-](#page-67-3)

Consumed by [Flatten Software](#page-341-0)

Consumed by [Generate or Adjust](#page-339-0)

*Deliverable* **VFB System Extract**

<span id="page-265-0"></span>**3.2.2.3 VFB System Extract**

*Kind* Delivered *Extends* [VFB System](#page-262-0)

AUTOSAR CP Release 4.3.1

0..1 Read relevant elements starting from

0..1 Used to set the upstream references in case one starts from a system extract.

<span id="page-266-2"></span>system extract.

VFB Top Level System Composition in case transformation starts from the

*Relation Type Related Element Mul. Note*

[Composition](#page-341-0)

[ECU Flat Map](#page-339-0)

*Artifact* **VFB Top Level System Composition**

Products

*Relation Type Related Element Mul. Note*

[Level](#page-240-0)

[ants](#page-257-1)

[Composition](#page-288-2)

[Component](#page-290-2)

ComponentType

[ponent Constraints](#page-244-1)

Aggregated by [VFB System](#page-262-0) 1 Produced by [Define VFB Top](#page-240-0)

**Table 3.88: VFB System Extract**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

*Brief Description* Highest Level Composition consisting of all components that make up

connectors that make up the VFB System Deliverable.

1

1

1

1

1

1

**Table 3.89: VFB Top Level System Composition**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

This composition is not allowed to have ports if it represents the top level composition of an Overall VFB System, but it may have unconnected ports (and port groups) if it is at the top of a System

*Description* Highest Level Composition consisting of all components and their

the Virtual Functional Bus.

Extract or ECU Extract.

Consumed by [Flatten Software](#page-341-0)

Consumed by [Generate or Adjust](#page-339-0)

<span id="page-266-0"></span>**3.2.2.4 VFB Top Level System Composition**

*Kind* AUTOSAR XML

Consumed by [Assign Top Level](#page-288-2)

Consumed by [Define VFB Com-](#page-244-1)

Consumed by [Define VFB Vari-](#page-257-1)

Consumed by [Deploy Software](#page-290-2)

Use meta model element CompositionSw

<span id="page-266-1"></span>**3.2.2.5 VFB Composition Component**

<span id="page-267-0"></span>AUTOSAR CP Release 4.3.1

0..\* In case the delivered atomic components make up one or more VFB Compositions, the composition description(s) shall be

0..\* Further compositions below the top level

0..\* Further compositions below the top level

Document ID 068: AUTOSAR\_TR\_Methodology

included in the delivery.

composition.

composition.

needed

*Artifact* **VFB Composition Component**

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic](#page-376-0)

Aggregated by [Overall VFB Sys-](#page-264-1)

Aggregated by [VFB System Ex-](#page-265-1)

Produced by [Define VFB Com-](#page-241-1)

Produced by [Extend Composi-](#page-243-0)

Consumed by [Define VFB Com-](#page-244-1)

Consumed by [Define VFB Vari-](#page-257-1)

Consumed by [Define VFB Com-](#page-241-1)

Consumed by [Define VFB Top](#page-240-0)

Use meta model element CompositionSw

Use meta model element SwComponent

268 of 520

Consumed by [Define VFB Timing](#page-256-1) 1..\*

Products *Brief Description* Describes a set of VFB CompositionTypes.

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

[tem](#page-264-1)

[tract](#page-265-1)

[nent](#page-241-1)

[tion](#page-243-0)

[ants](#page-257-1)

[nent](#page-241-1)

[Level](#page-240-0)

Type

[Software Compo-](#page-376-0)

[position Compo-](#page-241-1)

[ponent Constraints](#page-244-1)

[position Compo-](#page-241-1)

ComponentType

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

nested. A VFB composition aggregates component types to encapsulate and abstract subsystem functionality. Compositions contain instances of components (other compositions and atomic

components), as well as the connectors between them.

1

0..\*

1..\*

1..\*

0..\*

0..\*

1

1

**Table 3.90: VFB Composition Component**

— AUTOSAR CONFIDENTIAL —

Consumed by [Set System Root](#page-287-2) 1 Only the reference to the artifact is

*Description* Describes a set of CompositionComponentTypes, which may be

AUTOSAR CP Release 4.3.1

<span id="page-268-0"></span>**3.2.2.6 VFB AUTOSAR Standard Package**

VFB AUTOSAR Standard Package

AUTOSAR Standard Types

**Figure 3.45: Structure of Deliverable [VFB AUTOSAR Standard Package](#page-268-1)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

*Description* Package with standardized AUTOSAR elements needed on VFB level.

1

1

1

1..\*

1..\*

— AUTOSAR CONFIDENTIAL —

*Brief Description* Package with standardized AUTOSAR DataTypes, PortInterfaces,

1

«SPEM\_Aggregation»

<span id="page-268-1"></span>AUTOSAR Platform Types

ComponentTypes (may include compositions), etc. on VFB level.

This deliverable is released by AUTOSAR and is readonly within the

interfaces.

1 Use port blueprints in order to create ports with standardized application

0..1 Use standardized elements (e.g. Data Types) as blueprints (as far as

elements of the actual project.

applicable) to create the corresponding

Document ID 068: AUTOSAR\_TR\_Methodology

1

«SPEM\_Aggregation»

AUTOSAR Specification of Application Interfaces

1

*Deliverable* **VFB AUTOSAR Standard Package**

Products

methodology.

[form Types](#page-416-2)

[dard Types](#page-415-2)

[ponent](#page-248-1)

[tion](#page-56-0)

[cation of Applica](#page-270-1)[tion Interfaces](#page-270-1)

[Abstraction Com-](#page-248-1)

[System Descrip-](#page-56-0)

[stract System](#page-51-1)

[Software Com](#page-355-1)[ponent Internal](#page-355-1)

[Description](#page-51-1)

[Behavior](#page-355-1)

*Relation Type Related Element Mul. Note*

*Kind* Delivered

Aggregates [AUTOSAR Plat-](#page-416-2)

Aggregates [AUTOSAR Specifi-](#page-270-1)

Aggregates [AUTOSAR Stan-](#page-415-2)

Consumed by [Define ECU](#page-248-1)

Consumed by [Develop a VFB](#page-56-0)

Consumed by [Develop an Ab-](#page-51-1)

Consumed by [Define Atomic](#page-355-1)

269 of 520

«SPEM\_Aggregation»

AUTOSAR CP Release 4.3.1

0..1 Use port blueprints in order to create ports with standardized application

0..1 Use port blueprints in order to create ports with standardized application

0..1 Use port blueprints in order to create ports with standardized application

0..1 Use standardized Port Interfaces as

0..1 Use port blueprints in order to create ports with standardized application

0..1 Use port blueprints in order to create ports with standardized application

0..1 Use port blueprints in order to create ports with standardized application

Types, Compu Methods) as blueprints (as far as applicable) to create the corresponding elements of the actual

Document ID 068: AUTOSAR\_TR\_Methodology

blueprints (as far as applicable) to create the corresponding elements of the actual

interfaces.

interfaces.

interfaces.

project.

interfaces.

interfaces.

project.

interfaces.

0..1

Consumed by [Define VFB Types](#page-253-1) 0..1 Use standardized elements (e.g. Data

0..1

0..1

0..1

**Table 3.91: VFB AUTOSAR Standard Package**

— AUTOSAR CONFIDENTIAL —

*Relation Type Related Element Mul. Note*

[Driver Component](#page-249-1)

[plication Software](#page-245-1)

[position Compo-](#page-241-1)

[Block Software](#page-250-1)

[rameter Compo-](#page-247-1)

[sor or Actuator](#page-246-1)

[Components to](#page-251-1) [Integrate Legacy](#page-251-1)

[Software Com](#page-360-1)[ponent Contract](#page-360-1) [Header Files](#page-360-1)

[nent Header File in](#page-362-1) [Vendor Mode](#page-362-1)

[nent Prebuild Data](#page-364-1)

[Software](#page-251-1)

[Component](#page-250-1)

[Component](#page-246-1)

[Component](#page-245-1)

[nent](#page-241-1)

[faces](#page-252-1)

[nent](#page-247-1)

Consumed by [Define Complex](#page-249-1)

Consumed by [Define VFB Ap-](#page-245-1)

Consumed by [Define VFB Com-](#page-241-1)

Consumed by [Define VFB Inter-](#page-252-1)

Consumed by [Define VFB Nv](#page-250-1)

Consumed by [Define VFB Pa-](#page-247-1)

Consumed by [Define VFB Sen-](#page-246-1)

Consumed by [Define Wrapper](#page-251-1)

Consumed by [Generate Atomic](#page-360-1)

Consumed by [Generate Compo-](#page-362-1)

Consumed by [Generate Compo-](#page-364-1)

270 of 520

[Set](#page-364-1)

Consumed by [Define VFB Timing](#page-256-1) 0..1

AUTOSAR CP Release 4.3.1

ARElement AtpType

ARElement

ARElement AtpBlueprint AtpBlueprintable ComputationMethod:: CompuMethod

> ARElement AtpBlueprint AtpBlueprintable AtpType

ARElement AtpBlueprint AtpBlueprintable GlobalConstraints::DataConstr

ARElement AtpBlueprint AtpStructureElement PortProtoypeBlueprint:: PortPrototypeBlueprint

> <span id="page-270-1"></span>ARElement AtpBlueprint AtpBlueprintable AtpType

Document ID 068: AUTOSAR\_TR\_Methodology

PortInterface::PortInterface

Components::SwComponentType

blueprints and example component types (including compositions) for

Note that most of the content is not meant as direct input for defining a

Blueprints need to be completed with company or project specific elements (e.g. a component type defined as blueprint may need additional ports or a data type defined as blueprint may need additional

Datatypes::AutosarDataType

Units::Unit

<span id="page-270-0"></span>**3.2.2.7 AUTOSAR Specification of Application Interfaces**

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

**Figure 3.46: The [AUTOSAR Specification of Application Interfaces](#page-270-1)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

VFB system but as so-called blueprints:

the design of Application Software Components.

1

— AUTOSAR CONFIDENTIAL —

*Artifact* **AUTOSAR Specification of Application Interfaces**

*Brief Description* Definitions of the AUTOSAR standard appliction interfaces. *Description* This includes standardized data types, port interfaces, units, port

Products

properties).

[Standard Package](#page-268-1)

*Relation Type Related Element Mul. Note*

*Kind* AUTOSAR XML

271 of 520

Aggregated by [VFB AUTOSAR](#page-268-1)

Use meta model element AutosarDataType 1 Use meta model element CompuMethod 1

AUTOSAR Specification of Application Interfaces

AUTOSAR CP Release 4.3.1

Components:: AtomicSwComponentType

Components::SwComponentType

ARElement AtpBlueprint AtpBlueprintable AtpType

*Relation Type Related Element Mul. Note*

Blueprint

Type

1

1

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

**Table 3.92: AUTOSAR Specification of Application Interfaces**

Complex Driver Component

**Figure 3.47: The Generic Work Product [VFB Atomic Software Component](#page-271-1)**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

valid for all kind of Atomic Software Components.

1..\*

*Extended by* [Complex Driver Component,](#page-273-3) [ECU Abstraction Software Component,](#page-274-2) [V](#page-273-2)

— AUTOSAR CONFIDENTIAL —

*Description* The description of an Atomic Software Component Type without

«extends»

«extends» «extends»

<span id="page-271-1"></span>ECU Abstraction Software Component

Internal Behavior. Note that there are more specific artifacts extending this one. This artifact is used to describe general use cases which are

[FB Atomic Application Software Component,](#page-273-2) [VFB Sensor Actuator](#page-276-1)

Document ID 068: AUTOSAR\_TR\_Methodology

Use meta model element DataConstr 1 Use meta model element PortInterface 1

Use meta model element Unit 1

<span id="page-271-0"></span>**3.2.2.8 VFB Atomic Software Component**

VFB Atomic Application Software Component

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic](#page-376-0)

272 of 520

VFB Atomic Software Component

«extends»

VFB Sensor Actuator Component

*Artifact* **VFB Atomic Software Component**

Products *Brief Description* Description of an Atomic VFB Component.

[Component](#page-276-1) *Relation Type Related Element Mul. Note*

[nents](#page-376-0)

[Software Compo-](#page-376-0)

Use meta model element PortPrototype

Use meta model element SwComponent

AUTOSAR CP Release 4.3.1

0..\* symbolProps: The symbolProps attribute redefines the software component type name used in the code of the RTE. This resolves name clashes among different software component types designed accidentally with the same shortName.

Note that this output is a splitable

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

AtomicSoftwareComponentType without

Document ID 068: AUTOSAR\_TR\_Methodology

1 Meth.bindingTime =

0..\* The description of an

InternalBehavior.

CodeGenerationTime

changing the VFB model.

0..\*

2..\*

1

1..\*

0..\*

0..\*

0..\*

1

1

**Table 3.93: VFB Atomic Software Component**

— AUTOSAR CONFIDENTIAL —

element, so it can be added later without

*Relation Type Related Element Mul. Note*

[Props for Types](#page-358-0)

[ponent Constraints](#page-244-1)

[Software Com](#page-355-1)[ponent Internal](#page-355-1)

[Software Com](#page-360-1)[ponent Contract](#page-360-1) [Header Files](#page-360-1)

[nent Header File in](#page-362-1) [Vendor Mode](#page-362-1)

[nent Prebuild Data](#page-364-1)

[Component Imple-](#page-298-1)

[position Compo-](#page-241-1)

Produced by [Define Symbol](#page-358-0)

Produced by [Extend Composi-](#page-243-0)

Consumed by [Define VFB Com-](#page-244-1)

Consumed by [Define Atomic](#page-355-1)

Consumed by [Generate Atomic](#page-360-1)

Consumed by [Generate Compo-](#page-362-1)

Consumed by [Generate Compo-](#page-364-1)

Consumed by [Select Software](#page-298-1)

Consumed by [Define Consis-](#page-372-1)

Consumed by [Define VFB Com-](#page-241-1)

Consumed by [Define VFB Top](#page-240-0)

Consumed by [Define VFB Vari-](#page-257-1)

Use meta model element AtomicSwCompo-

Use meta model element SwComponent

273 of 520

[Set](#page-364-1)

[nent](#page-241-1)

[Level](#page-240-0)

[ants](#page-257-1)

Type

nentType

Consumed by [Define VFB Timing](#page-256-1) 0..\*

[mentation](#page-298-1)

[tency Needs](#page-372-1)

[tion](#page-243-0)

[Behavior](#page-355-1)

<span id="page-273-2"></span>AUTOSAR CP Release 4.3.1

<span id="page-273-0"></span>**3.2.2.9 VFB Atomic Application Software Component**

Products *Brief Description* Description of an Atomic VFB Component.

*Extends* [VFB Atomic Software Component](#page-271-1) *Relation Type Related Element Mul. Note*

Aggregated by [VFB System](#page-262-0) 0..\*

*Kind* AUTOSAR XML

Produced by [Define VFB Ap-](#page-245-1)

Use meta model element ApplicationSw

<span id="page-273-1"></span>**3.2.2.10 Complex Driver Component**

*Artifact* **Complex Driver Component**

Products

level.

*Extends* [VFB Atomic Software Component](#page-271-1) *Relation Type Related Element Mul. Note*

[Driver Component](#page-249-1)

[Component to BS](#page-369-0)

Aggregated by [VFB System](#page-262-0) 0..\*

Consumed by [Configure Debug](#page-457-0) 0..1

[W](#page-369-0)

*Kind* AUTOSAR XML

Produced by [Define Complex](#page-249-1)

Consumed by [Map Software](#page-369-0)

274 of 520

*Brief Description* VFB Description of a Complex Driver Component.

*Artifact* **VFB Atomic Application Software Component**

[plication Software](#page-245-1)

ComponentType

[Component](#page-245-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

1

<span id="page-273-3"></span>1

**Table 3.94: VFB Atomic Application Software Component**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

*Description* The Complex Driver Component is a special VFB Atomic Software

It uses the meta-model element

It is used to represent the ECU-independent application software.

Component that has direct access to hardware on an ECU and which

It provides (non-standardized) AUTOSAR Interfaces via ports on VFB

Document ID 068: AUTOSAR\_TR\_Methodology

is therefore linked to a specific ECU or specific hardware.

description provided by the ECU Resource Template.

1

0..1

— AUTOSAR CONFIDENTIAL —

ComplexDeviceDriverSwComponentType which introduces the possibility to link from the software representation to its hardware

*Description* The description of an Application Software Component Type.

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

nentType

*Artifact* **ECU Abstraction Software Component**

Products

<span id="page-274-0"></span>**3.2.2.11 ECU Abstraction Software Component**

DriverSwCompo-

<span id="page-274-2"></span>1

**Table 3.95: Complex Driver Component**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

Software Component that sits between a component that wants to access ECU periphery (typically a Sensor Actuator Component) and

It provides (non-standardized) AUTOSAR Interfaces via ports which represent the ECU periphery. The EcuAbstractionSwComponentType introduces the possibility to link from the software representation to its hardware description provided by the ECU Resource Template.

During integration, an ECU Abstraction Software Component will be mapped to a BSW module which implements it and which will directly (without RTE) be connected to the Microcontroller Abstraction.

1

0..1

1

**Table 3.96: ECU Abstraction Software Component**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

*Brief Description* VFB Description of an ECU Abstraction Software Component. *Description* The ECU Abstraction Software Component is a special Atomic

the Microcontroller Abstraction.

Use meta model element ComplexDevice

*Kind* AUTOSAR XML

Produced by [Define ECU](#page-248-1)

Consumed by [Map Software](#page-369-0)

Use meta model element EcuAbstractionSw

<span id="page-274-1"></span>**3.2.2.12 VFB Parameter Component**

275 of 520

*Extends* [VFB Atomic Software Component](#page-271-1) *Relation Type Related Element Mul. Note*

[ponent](#page-248-1)

[W](#page-369-0)

[Abstraction Com-](#page-248-1)

[Component to BS](#page-369-0)

ComponentType

Aggregated by [VFB System](#page-262-0) 0..\*

<span id="page-275-1"></span>AUTOSAR CP Release 4.3.1

*Artifact* **VFB Parameter Component**

*Kind* AUTOSAR XML

Produced by [Define VFB Pa-](#page-247-1)

Produced by [Extend Composi-](#page-243-0)

Consumed by [Define VFB Com-](#page-241-1)

Consumed by [Define VFB Top](#page-240-0)

Consumed by [Define VFB Vari-](#page-257-1)

<span id="page-275-0"></span>**3.2.2.13 VFB Sensor Actuator Component**

Use meta model element ParameterSw

276 of 520

Products

*Relation Type Related Element Mul. Note*

[nent](#page-247-1)

[tion](#page-243-0)

[nent](#page-241-1)

[Level](#page-240-0)

[ants](#page-257-1)

Consumed by [Define VFB Timing](#page-256-1) 0..\*

Aggregated by [VFB System](#page-262-0) 0..\*

Software Component

[rameter Compo-](#page-247-1)

[position Compo-](#page-241-1)

ComponentType

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

*Brief Description* A ParameterComponentType defines parameters and characteristic values accessible via provided Ports. *Description* A ParameterSwComponentType defines parameters and characteristic

1

0..\*

0..\*

0..\*

0..\*

1

**Table 3.97: VFB Parameter Component**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

values accessible via Provide Ports. The provided values are the same for all connected Component Prototypes. This is as opposed to private parameters which are only available within the scope of an Atomic

<span id="page-276-1"></span>AUTOSAR CP Release 4.3.1

*Artifact* **VFB Sensor Actuator Component**

Products

interface.

*Extends* [VFB Atomic Software Component](#page-271-1) *Relation Type Related Element Mul. Note*

[Description](#page-309-2)

[Component](#page-246-1)

*Artifact* **VFB NvBlock Software Component**

Products

*Relation Type Related Element Mul. Note*

Aggregated by [VFB System](#page-262-0) 0..\*

Produced by [Define VFB Nv](#page-250-1)

Use meta model element NvBlockSwCom-

[sor or Actuator](#page-246-1)

ComponentType

*Kind* AUTOSAR XML

Aggregated by [Complete ECU](#page-309-2)

Produced by [Define VFB Sen-](#page-246-1)

Use meta model element SensorActuatorSw

*Brief Description*

*Kind*

277 of 520

Aggregated by [VFB System](#page-262-0) 0..\*

<span id="page-276-0"></span>**3.2.2.14 VFB NvBlock Software Component**

hardware element.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

*Brief Description* Describes a sensor or actuator component that exist at the VFB Level

*Description* A Sensor Actuator Software Component is an Atomic Software

and represents the physical interface of an actual sensor or actuator

Component that makes the functionality of a sensor or actuator usable for other software components. That means that the Sensor Actuator Software Component provides to the application software components an interface for the physical values of the sensors and actuators. It is written for a concrete sensor or actuator and uses the ECU Abstraction

It references the description of the associated hardware elements.

0..\*

1

<span id="page-276-2"></span>1

**Table 3.98: VFB Sensor Actuator Component**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

*Description* The VFB NvBlock Software Component defines non volatile data which

1

1

**Table 3.99: VFB NvBlock Software Component**

— AUTOSAR CONFIDENTIAL —

provided and required ports.

[Block Software](#page-250-1)

[Component](#page-250-1)

ponentType

can be shared between SwComponentPrototypes. The non volatile data of the VFB NvBlock Software Component are accessible via

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-277-3"></span>AUTOSAR CP Release 4.3.1

<span id="page-277-0"></span>**3.2.2.15 VFB Non AUTOSAR Component**

*Kind* AUTOSAR XML

Produced by [Define Wrapper](#page-251-1)

Produced by [Extend Composi-](#page-243-0)

Consumed by [Define VFB Com-](#page-241-1)

Consumed by [Define VFB Top](#page-240-0)

Consumed by [Define VFB Vari-](#page-257-1)

Use meta model element SwComponent

*Artifact* **VFB Interfaces**

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic](#page-376-0)

Produced by [Define VFB Inter-](#page-252-1)

<span id="page-277-1"></span>**3.2.2.16 VFB Interfaces**

278 of 520

*Artifact* **VFB Non AUTOSAR Component**

Products

VFB level.

*Relation Type Related Element Mul. Note*

[Software](#page-251-1)

[tion](#page-243-0)

[nent](#page-241-1)

[Level](#page-240-0)

[ants](#page-257-1)

Type

<span id="page-277-2"></span>Products

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

[faces](#page-252-1)

Aggregated by [VFB System](#page-262-0) 0..\*

Consumed by [Define VFB Timing](#page-256-1) 0..\*

Aggregated by [VFB System](#page-262-0) 0..\*

the VFB level.

[Components to](#page-251-1) [Integrate Legacy](#page-251-1)

[position Compo-](#page-241-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

*Brief Description* A Component used to describe the non-autosar entities that exist at the

*Description* A Component used to describe the non-AUTOSAR entities that exist at

1

0..\*

0..\*

0..\*

0..\*

1

**Table 3.100: VFB Non AUTOSAR Component**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

*Brief Description* Interfaces and related elements that form part of the VFB, but are not

*Description* Interfaces and related elements that form part of the VFB, but are not

0..\*

1..\*

Document ID 068: AUTOSAR\_TR\_Methodology

— AUTOSAR CONFIDENTIAL —

standardized by AUTOSAR.

standardized by AUTOSAR.

[Software Compo-](#page-376-0)

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

0..\*

1

1..\*

1..\*

1..\*

1..\*

1..\*

1..\*

1..\*

0..\*

0..\*

1

**Table 3.101: VFB Interfaces**

— AUTOSAR CONFIDENTIAL —

0..\* Interfaces which are relevant for the consistency definition.

0..\* Meth.bindingTime = SystemDesignTime

0..\* Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

0..\* Meth.bindingTime =

CodeGenerationTime

[tion](#page-243-0)

[ponent](#page-248-1)

[Abstraction Com-](#page-248-1)

[Driver Component](#page-249-1)

[plication Software](#page-245-1)

[position Compo-](#page-241-1)

[Block Software](#page-250-1)

[rameter Compo-](#page-247-1)

[sor or Actuator](#page-246-1)

[Component](#page-245-1)

[Component](#page-250-1)

[Component](#page-246-1)

[tency Needs](#page-372-1)

[Components to](#page-251-1) [Integrate Legacy](#page-251-1)

[Software Com](#page-360-1)[ponent Contract](#page-360-1) [Header Files](#page-360-1)

[nent Header File in](#page-362-1) [Vendor Mode](#page-362-1)

[nent Prebuild Data](#page-364-1)

[nent](#page-241-1)

[nent](#page-247-1)

[Level](#page-240-0)

[ants](#page-257-1)

[Software](#page-251-1)

Produced by [Extend Composi-](#page-243-0)

Consumed by [Define ECU](#page-248-1)

Consumed by [Define Complex](#page-249-1)

Consumed by [Define VFB Ap-](#page-245-1)

Consumed by [Define VFB Com-](#page-241-1)

Consumed by [Define VFB Nv](#page-250-1)

Consumed by [Define VFB Pa-](#page-247-1)

Consumed by [Define VFB Sen-](#page-246-1)

Consumed by [Define VFB Top](#page-240-0)

Consumed by [Define Consis-](#page-372-1)

Consumed by [Define VFB Vari-](#page-257-1)

Consumed by [Define Wrapper](#page-251-1)

Consumed by [Generate Atomic](#page-360-1)

Consumed by [Generate Compo-](#page-362-1)

Consumed by [Generate Compo-](#page-364-1)

Use meta model element ModeDeclaration

279 of 520

[Set](#page-364-1)

Group

Use meta model element AutosarDataType 1

Use meta model element PortInterface 1

Consumed by [Define VFB Timing](#page-256-1) 1..\*

AUTOSAR CP Release 4.3.1

<span id="page-279-0"></span>**3.2.2.17 VFB Types**

*Artifact* **VFB Types**

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic](#page-376-0)

Produced by [Define Symbol](#page-358-0)

Produced by [Extend Composi-](#page-243-0)

280 of 520

[tion](#page-243-0)

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

Aggregated by [VFB System](#page-262-0) 0..\* Produced by [Define VFB Types](#page-253-1) 1..\*

[Software Compo-](#page-376-0)

[Props for Types](#page-358-0)

<span id="page-279-1"></span>Products

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

*Brief Description* Data types and related elements that form part of the VFB, but are not

computation methods, etc.) that form part of the VFB, but are not standardized by AUTOSAR. This may also include copies of standardized elements which have been completed with project specific information (e.g. with calibration access information or computation methods). A VFB system can contain several different

AutosarDataTypes can come as so-called ApplicationDatatypes or ImplementationDataTypes. This package can contain both kinds but they can also be split into separate artifacts. However, since it is also

ApplicationDataTypes, a VFB system can be completely defined with

Note that this work product is meant for use cases, in which a set of data types is maintained as a separate artifact. It is also possible to define particular AutosarDataTypes as part of another artifact, e.g. of VFB Interfaces if the types are closely related to certain port interfaces.

> 0..\* symbolProps: The symbolProps attribute redefines the implementation data type name used in the code of the RTE and/or the component. This resolves name clashes among different implementation data types designed accidentally with the

> > Note that this output is a splitable

changing the VFB model.

element, so it can be added later without

Document ID 068: AUTOSAR\_TR\_Methodology

same shortName.

In the methodology this artifact stands not only for data type definitions, but also for related elements like addressing methods, units, computation methods, constraints. etc. This is done for simplicity, because these elements are often consumed by the same tasks. Of course these can be treated as separate artifacts in real projects.

0..\*

0..\*

— AUTOSAR CONFIDENTIAL —

instances of this artifact, which may fulfill different roles.

possible to generate ImplementationDataTypes from

*Description* Description of AutosarDataTypes and related elements (e.g. units,

standardized by AUTOSAR.

ApplicationDatatypes only.

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[ponent](#page-248-1)

[Abstraction Com-](#page-248-1)

[Driver Component](#page-249-1)

[plication Software](#page-245-1)

[position Compo-](#page-241-1)

[Block Software](#page-250-1)

[rameter Compo-](#page-247-1)

[sor or Actuator](#page-246-1)

[Memory Mapping](#page-193-0)

[Memory Mapping](#page-196-0)

[Memmap Allo-](#page-191-0)

[Components to](#page-251-1) [Integrate Legacy](#page-251-1)

[Software Com](#page-360-1)[ponent Contract](#page-360-1) [Header Files](#page-360-1)

[Component](#page-250-1)

[Component](#page-246-1)

[Component](#page-245-1)

[nent](#page-241-1)

[faces](#page-252-1)

[nent](#page-247-1)

[Level](#page-240-0)

[Header](#page-193-0)

[Header](#page-196-0)

[cation](#page-191-0)

[stants](#page-255-1)

[Software](#page-251-1)

[tency Needs](#page-372-1)

[Configuration](#page-199-1)

1

1..\*

1..\*

1..\*

1..\*

1..\*

1..\*

1..\*

1..\*

0..\*

0..\*

— AUTOSAR CONFIDENTIAL —

1..\* SwAddrMethod: Referred SwAddrMethods

1..\* SwAddrMethod: Referred

1..\* SwAddrMethod: Referred SwAddrMethods

memory sections.

consistency definition.

classes.

Meth.bindingTime = SystemDesignTime

Meth.bindingTime = SystemDesignTime

Meth.bindingTime = SystemDesignTime

0..\* SwAddrMethods: SwAddrMethods used for the generic mapping. Note that one SwAddrmethod can represent several

0..\* Data types which are relevant for the

0..\* Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

SwAddrMethods. They provide the default names for the compiler memory

Consumed by [Define ECU](#page-248-1)

Consumed by [Define Complex](#page-249-1)

Consumed by [Define VFB Ap-](#page-245-1)

Consumed by [Define VFB Com-](#page-241-1)

Consumed by [Define VFB Inter-](#page-252-1)

Consumed by [Define VFB Nv](#page-250-1)

Consumed by [Define VFB Pa-](#page-247-1)

Consumed by [Define VFB Sen-](#page-246-1)

Consumed by [Define VFB Top](#page-240-0)

Consumed by [Generate BSW](#page-193-0)

Consumed by [Generate Compiler](#page-199-1)

Consumed by [Generate SWC](#page-196-0)

Consumed by [Define Consis-](#page-372-1)

Consumed by [Define VFB Con-](#page-255-1)

Consumed by [Define Wrapper](#page-251-1)

Consumed by [Generate Atomic](#page-360-1)

281 of 520

Consumed by [Configure](#page-191-0)

AUTOSAR CP Release 4.3.1

0..\* Meth.bindingTime = SystemDesignTime

0..1 Meth.bindingTime = SystemDesignTime

0..1 Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

0..1 Meth.bindingTime =

CodeGenerationTime

0..\* Meth.bindingTime =

1

1

**Table 3.102: VFB Types**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

*Brief Description* Mapping Set between Application and Implementation Data Types. *Description* Mapping Set between Application and Implementation Data Types.

<span id="page-281-1"></span>0..\*

0..\*

1

**Table 3.103: VFB Data Type Mapping Set**

— AUTOSAR CONFIDENTIAL —

CodeGenerationTime

*Relation Type Related Element Mul. Note*

[Set](#page-364-1)

Type

DataType

Use meta model element AutosarDataType 1 Use meta model element CompuMethod 1 Use meta model element DataConstr 1

Use meta model element SwAddrMethod 1 Use meta model element Unit 1

*Artifact* **VFB Data Type Mapping Set**

Products

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

Aggregated by [VFB System](#page-262-0) 0..\* Produced by [Define VFB Types](#page-253-1) 0..\*

[Software Compo-](#page-376-0)

[Software Com](#page-360-1)[ponent Contract](#page-360-1) [Header Files](#page-360-1)

[nent Header File in](#page-362-1) [Vendor Mode](#page-362-1)

[nent Prebuild Data](#page-364-1)

[nent Header File in](#page-362-1) [Vendor Mode](#page-362-1)

[nent Prebuild Data](#page-364-1)

Consumed by [Generate Compo-](#page-362-1)

Consumed by [Generate Compo-](#page-364-1)

Use meta model element ApplicationData

Use meta model element Implementation

<span id="page-281-0"></span>**3.2.2.18 VFB Data Type Mapping Set**

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic](#page-376-0)

Consumed by [Generate Atomic](#page-360-1)

Consumed by [Generate Compo-](#page-362-1)

Consumed by [Generate Compo-](#page-364-1)

Consumed by [Define VFB Con-](#page-255-1)

Use meta model element DataTypeMapping

282 of 520

[Set](#page-364-1)

Set

[stants](#page-255-1)

AUTOSAR CP Release 4.3.1

<span id="page-282-0"></span>**3.2.2.19 VFB Modes**

*Artifact* **VFB Modes**

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic](#page-376-0)

Produced by [Extend Composi-](#page-243-0)

Consumed by [Define Complex](#page-249-1)

Consumed by [Define ECU](#page-248-1)

Consumed by [Define VFB Ap-](#page-245-1)

Consumed by [Define VFB Com-](#page-241-1)

Consumed by [Define VFB Nv](#page-250-1)

Consumed by [Define VFB Top](#page-240-0)

Consumed by [Define Wrapper](#page-251-1)

Consumed by [Generate Atomic](#page-360-1)

Consumed by [Generate Compo-](#page-362-1)

Consumed by [Generate Compo-](#page-364-1)

283 of 520

[Set](#page-364-1)

<span id="page-282-1"></span>Products

manager.

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

[tion](#page-243-0)

[ponent](#page-248-1)

[nent](#page-241-1)

[Level](#page-240-0)

[Software](#page-251-1)

[Component](#page-245-1)

[Component](#page-250-1)

Aggregated by [VFB System](#page-262-0) 0..\* Produced by [Define VFB Modes](#page-254-1) 1..\*

mode manager.

[Software Compo-](#page-376-0)

[Driver Component](#page-249-1)

[Abstraction Com-](#page-248-1)

[plication Software](#page-245-1)

[position Compo-](#page-241-1)

[Block Software](#page-250-1)

[Components to](#page-251-1) [Integrate Legacy](#page-251-1)

[Software Com](#page-360-1)[ponent Contract](#page-360-1) [Header Files](#page-360-1)

[nent Header File in](#page-362-1) [Vendor Mode](#page-362-1)

[nent Prebuild Data](#page-364-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

*Brief Description* Modes declared here are non-AUTOSAR standard. They are modes

*Description* Desclaration of mode groups and of the modes they contain. Modes

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

— AUTOSAR CONFIDENTIAL —

0..\* Meth.bindingTime = SystemDesignTime

0..\* Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

0..\* Meth.bindingTime =

CodeGenerationTime

that are managed by a software component acting as a application

declared here are non-AUTOSAR standard. They are modes that are managed by an application software component acting as a mode

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

Group

Products

artifacts.

*Relation Type Related Element Mul. Note*

[stants](#page-255-1)

<span id="page-283-1"></span>**3.2.2.21 VFB Software Component Mapping Constraints**

tion

1

<span id="page-283-2"></span>**Table 3.104: VFB Modes**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

*Brief Description* Specification of constant data for usage as initial values by other

*Description* Specification of constant data for usage as initial values by other

components or interfaces to which they apply.

1..\*

1

**Table 3.105: VFB Constants**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

elements provided in ports.

artifacts, e.g. initial values for calibration parameters or variable data

By using the ConstantSpecification meta-class, such data can be standalone artifacts and thus be maintained independently of the

Use meta model element ModeDeclaration

*Artifact* **VFB Constants**

*Kind* AUTOSAR XML

Produced by [Define VFB Con-](#page-255-1)

Use meta model element ConstantSpecifica-

284 of 520

<span id="page-283-0"></span>**3.2.2.20 VFB Constants**

<span id="page-284-1"></span>AUTOSAR CP Release 4.3.1

*Artifact* **VFB Software Component Mapping Constraints**

Products

topology.

*Kind* AUTOSAR XML

Produced by [Define VFB Com-](#page-244-1)

Produced by [Extend Composi-](#page-243-0)

Consumed by [Deploy Software](#page-290-2)

<span id="page-284-0"></span>**3.2.2.22 VFB Timing**

285 of 520

Use meta model element MappingConstraint 1

*Relation Type Related Element Mul. Note*

[tion](#page-243-0)

[Component](#page-290-2)

[ponent Constraints](#page-244-1)

Aggregated by [VFB System](#page-262-0) 0..\*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

components need to be mapped to a single ECU, and which must be mapped to separate ECUs, without regard to any particular ECU or

The ComponentClustering constraint (also, clustering) is to be used for expressing that a certain set of SW components (atomic or not) shall be mapped (allocated) onto the same ECU. This is some kind of "execute together on same ECU" constraint. The semantic of the clustering constraint is straightforward if all concerned SW components are atomic. Otherwise, it shall be interpreted as follows: all of the atomic SW components making up the composition shall be mapped together onto the same ECU together with all other SW components (atomic or not) affected by the constraint. This also means that a clustering constraint can also refer to only a single composition. The ComponentSeparation constraint (also, separation) is to be used for expressing that two SW components (atomic or not) shall not be mapped (allocated) onto the same ECU. This is some kind of "do not execute together on same ECU" constraint. The semantic of the separation constraint is straightforward if one or both SW components are atomic. Otherwise, it shall be interpreted as follows: any of the atomic SW components making up the first composition, shall not be mapped onto the same ECU with any atomic SW component from the second composition. As a consequence, and to preserve consistency, an atomic SW component instance cannot be part of two compositions concerned by the same separation constraint, i.e. the two compositions

have to be disjoint with regards to component instances.

1..\*

0..\*

0..1

the root for this artifact.

Document ID 068: AUTOSAR\_TR\_Methodology

Use meta model element SystemMapping 1 The splitable element SystemMapping is

**Table 3.106: VFB Software Component Mapping Constraints**

— AUTOSAR CONFIDENTIAL —

*Brief Description* A defined constraint on how certain components must be mapped (clustered or separated) to ECUs. *Description* These MappingConstraints define constraints describing which

AUTOSAR CP Release 4.3.1

*Artifact* **VFB Timing**

*Kind* AUTOSAR XML

Consumed by [Define System](#page-296-1)

Consumed by [Define VFB Vari-](#page-257-1)

Use meta model element VfbTiming 1

<span id="page-285-2"></span>Products

*Relation Type Related Element Mul. Note*

[Timing](#page-296-1)

[ants](#page-257-1)

<span id="page-285-0"></span>**3.2.2.23 Description of a Non-AUTOSAR System**

*Artifact* **Description of a Non-AUTOSAR System**

Products

[Component Timing](#page-357-1)

Produced by [Define VFB Timing](#page-256-1) 1 Consumed by [Define Software](#page-357-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

TimingDescription and TimingConstraints

Software Component or a Composition Component

0..1

0..1

<span id="page-285-1"></span>0..1

**Table 3.107: VFB Timing**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

*Description* This artifact describes the elements of the non-AUTOSAR system that

information for its integration with the AUTOSAR system at VFB level

are relevant for its integration with an AUTOSAR system at the VFB level. The format of the description depends on the methodology or platform that is employed for the development of the non-AUTOSAR

The interfaces of infotainment system components developed on the basis of the GENIVI platform for instance are specified with the Franca Interface Definition Language. A Franca IDL description contains interfaces that define data types, methods, attributes, and broadcasts. It does neither define the components that implement these interfaces nor their connections. In addition, the granularity of the data type description is much coarser than a data type description with the

Document ID 068: AUTOSAR\_TR\_Methodology

system. It may not be assumed that the description of the non-AUTOSAR system comes in an AUTOSAR format. Also the contents of the description may differ both in its scope and in its details from an AUTOSAR description that also addresses the VFB level, i.e. a

1

— AUTOSAR CONFIDENTIAL —

*Brief Description* View of the non-AUTOSAR system that contains the relevant

SwComponent Description.

SwComponent Template.

[gration Connector](#page-259-0)

*Relation Type Related Element Mul. Note*

*Kind* Custom

286 of 520

Consumed by [Define VFB Inte-](#page-259-0)

*Description* TimingDescription and TimingConstraints defined for an Atomic

*Brief Description* Atomic Software Component or Composition Component

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[Autosar Descrip](#page-260-1)[tion to Autosar](#page-260-1) 1

**Table 3.108: Description of a Non-AUTOSAR System**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::VFB::Work

*Brief Description* Specification of the connections of the elements of the non-AUTOSAR

*Description* This artifact specifies which elements of the non-AUTOSAR system

non-AUTOSAR system.

system with the elements of the AUTOSAR system

integration but not yet contained in the Description of the

SwComponent Description can be checked.

1

1

**Table 3.109: Integration Connector**

This chapter contains the definition of work products and tasks used for the development of systems and sub-systems. For the definition of the relevant meta-model

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

are to be connected with which elements of the AUTOSAR system. If for instance the Description of the non-AUTOSAR system contains elements corresponding to port instances, the integration connector would define how these ports are connected with the port instances contained in the AUTOSAR SwComponent Description. In addition, the Integration Connector may specify information that is necessary for the

If for instance the Description of the non-AUTOSAR system contains only very coarse grained data type descriptions the Integration Connector will be used to add sufficient information such that the compatibility of the data types with the ones defined in the AUTOSAR

[Description](#page-260-1)

<span id="page-286-2"></span>Products

*Relation Type Related Element Mul. Note*

[gration Connector](#page-259-0)

[Autosar Descrip](#page-260-1)[tion to Autosar](#page-260-1)

[Description](#page-260-1)

Consumed by [Translate Non-](#page-260-1)

*Artifact* **Integration Connector**

<span id="page-286-0"></span>**3.2.2.24 Integration Connector**

*Kind* Custom

<span id="page-286-1"></span>**3.3 System**

287 of 520

elements refer to [\[7\]](#page-15-6) and [\[22\]](#page-16-4).

Produced by [Define VFB Inte-](#page-259-0)

Consumed by [Translate Non-](#page-260-1)

AUTOSAR CP Release 4.3.1

System Description Root Element

System Engineer

1

«performs»

«output» 1

1 Only the reference to the artifact is

1 Only the reference to the artifact is

1 Only the reference to the artifact is

1 Only the reference to the artifact is

1 Set up the root element, and the links to

Document ID 068: AUTOSAR\_TR\_Methodology

needed

needed

needed

needed

needed

needed

other artifacts

Set System Root

<span id="page-287-2"></span>Data Mapping

**Figure 3.48: Set System Root**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

Consumes [Topology](#page-315-2) 1 Only the reference to the artifact is

Consumes [Data Mapping](#page-312-2) 1..\* Only the reference to the artifact is

— AUTOSAR CONFIDENTIAL —

1..\*

«input»

<span id="page-287-0"></span>**3.3.1 Tasks**

<span id="page-287-1"></span>**3.3.1.1 Set System Root**

Topology

Mapping of Software Components to ECUs

Signal Path Constraints

1

Communication Layers

*Task Definition* **Set System Root**

*Brief Description*

288 of 520

Tasks

*Relation Type Related Element Mul. Note*

[Layers](#page-333-1)

[to ECUs](#page-312-1)

[straints](#page-314-1)

[Component](#page-267-0)

[tion Root Element](#page-310-1)

Performed by [System Engineer](#page-217-0) 1

Consumes [Communication](#page-333-1)

Consumes [Mapping of Soft-](#page-312-1)

Consumes [Signal Path Con-](#page-314-1)

Consumes [VFB Composition](#page-267-0)

Produces [System Descrip-](#page-310-1)

1

VFB Composition Component

*Description* Set up the root element of a system description.

[ware Components](#page-312-1)

1

«input»

«input»

«input»

1 «input»

1

AUTOSAR CP Release 4.3.1

System Description Root Element

*Relation Type Related Element Mul. Note*

«input»

*Task Definition* **Assign Top Level Composition**

Tasks

*Relation Type Related Element Mul. Note*

[tion](#page-266-2)

Performed by [System Engineer](#page-217-0) 1 Consumes [VFB Top Level](#page-266-2)

Produces [System Descrip-](#page-310-1)

<span id="page-288-1"></span>**3.3.1.3 Define ECU Description**

<span id="page-288-0"></span>**3.3.1.2 Assign Top Level Composition**

VFB Top Level System Composition

*Brief Description*

289 of 520

**Table 3.110: Set System Root**

System Engineer

«performs»

<span id="page-288-2"></span>«output»

Assign Top Level Composition

1 1

**Figure 3.49: Assign Top Level Composition**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

1

1

ECU Resources Description

Document ID 068: AUTOSAR\_TR\_Methodology

**Table 3.111: Assign Top Level Composition**

System Engineer

«output» 1..\*

**Figure 3.50: Define ECU description**

— AUTOSAR CONFIDENTIAL —

*Description* Assign a VFB Top Level Composition to the System Root

[System Composi-](#page-266-2)

[tion Root Element](#page-310-1)

Define ECU Description

«performs»

<span id="page-289-1"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Define ECU Description**

Tasks *Brief Description* Define a particular ECU's resources.

*Relation Type Related Element Mul. Note*

[Description](#page-316-1)

Performed by [System Engineer](#page-217-0) 1 Produces [ECU Resources](#page-316-1)

<span id="page-289-0"></span>**3.3.1.4 Define System Topology**

ECU Resources Description

290 of 520

1..\* «input»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Define a particular ECU's resources by describing Hardware Elements,

PinGroups, connections between HW Pins.

**Table 3.112: Define ECU Description**

System Engineer

1

Define System Topology

**Figure 3.51: Define System Topology**

— AUTOSAR CONFIDENTIAL —

«output»

«performs»

Topology

Document ID 068: AUTOSAR\_TR\_Methodology

1

1..\*

pins, connections.The HW Elements are the main describing elements of an ECU,e.g processing units, memory, peripherals, sensors and actuators. HW Elements have a unique name and can be identified within the ECU description. HW Elements do not necessarily have to be described on the level of an ECU. It is possible to describe HW Elements as parts of other HW Elements. By this means, a hierarchical description of HW Elements can be created. HW Elements provide HW PinGroups and HW Pins for being interconnected among each others. HW PinGroups allow a rough description of how certain groups of HWPins are arranged. The detailed description can be done using the HW Pins.HW Connections are used to describe connection on several levels:connections between HW Elements, connections between HW

<span id="page-290-1"></span>AUTOSAR CP Release 4.3.1

Mapping of Software Components to ECUs

Document ID 068: AUTOSAR\_TR\_Methodology

*Task Definition* **Define System Topology**

Performed by [System Engineer](#page-217-0) 1 Consumes [ECU Resources](#page-316-1)

Produces [Topology](#page-315-2) 1

<span id="page-290-0"></span>**3.3.1.5 Deploy Software Component**

Topology

1

«input»

«input»

«input»

«input»

**Figure 3.52: Deploy Software Component**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Deploy each VFB Software Component to an ECU that will execute the

— AUTOSAR CONFIDENTIAL —

VFB Top Level System Composition

1

0..1

VFB Software Component Mapping Constraints

System Timing

*Task Definition* **Deploy Software Component**

Performed by [System Engineer](#page-217-0) 1 Consumes [Topology](#page-315-2) 1

291 of 520

Tasks

*Brief Description* Deploy VFB Software Components to an ECU

component. *Relation Type Related Element Mul. Note*

<span id="page-290-2"></span>0..1

Tasks

*Relation Type Related Element Mul. Note*

[Description](#page-316-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Brief Description* Select the ECUs and how the they are interconnected by networks. *Description* Define how the ECUs of a system are interconnected by networks.

1..\*

System Engineer

1

«performs»

Deploy Software Component

«output»

1

**Table 3.113: Define System Topology**

AUTOSAR CP Release 4.3.1

<span id="page-291-1"></span>System Flat Map

Document ID 068: AUTOSAR\_TR\_Methodology

System Engineer

«performs»

«inoutput»

and MCD display data in the scope of a System or System Extract.

1

*Relation Type Related Element Mul. Note*

[tion](#page-266-2)

Consumes [System Timing](#page-320-2) 0..1

<span id="page-291-0"></span>**3.3.1.6 Generate or Adjust System Flat Map**

VFB System

Partial Flat Map

1

[System Composi-](#page-266-2)

[Component Map](#page-284-1)[ping Constraints](#page-284-1)

[ware Components](#page-312-1)

System Description Root

0..\* «input»

«input»

*Task Definition* **Generate or Adjust System Flat Map**

Tasks

*Relation Type Related Element Mul. Note*

[tion Root Element](#page-310-1)

Performed by [System Engineer](#page-217-0) 1 Consumes [System Descrip-](#page-310-1)

Consumes [VFB System](#page-262-0) 1

292 of 520

Element

[to ECUs](#page-312-1)

1

0..1

1

**Table 3.114: Deploy Software Component**

Generate or Adjust System Flat Map

**Figure 3.53: Generate or Adjust System Flat Map**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Brief Description* Generates and/or adjust the unique names of component prototypes and MCD display data in the scope of system.

*Description* Generates and/or adjust the unique names of component prototypes

1

— AUTOSAR CONFIDENTIAL —

1

«input»

Consumes [VFB Top Level](#page-266-2)

Consumes [VFB Software](#page-284-1)

Produces [Mapping of Soft-](#page-312-1)

AUTOSAR CP Release 4.3.1

with software components, they must be integrated into the System Flat Map:

maps are merged.

System Signal

«output» 0..\*

1..\*

1..\*

«output»

«output»

System Signal Group

<span id="page-292-1"></span>Data Mapping

Document ID 068: AUTOSAR\_TR\_Methodology

• The instance refs used in a partial flat map must be taken over and adjusted to the context of the System or System Extract. • Name conflicts have to be resolved if several partial flat

*Relation Type Related Element Mul. Note*

In/out [System Flat Map](#page-319-1) 1

<span id="page-292-0"></span>**3.3.1.7 Derive Communication Needs**

Mapping of Software Components to ECUs 1

*Task Definition* **Derive Communication Needs**

Tasks

*Relation Type Related Element Mul. Note*

[to ECUs](#page-312-1)

[ware Components](#page-312-1)

Performed by [System Engineer](#page-217-0) 1 Consumes [Mapping of Soft-](#page-312-1)

293 of 520

«input»

Consumes [Partial Flat Map](#page-384-0) 0..\* If Partial Flat Maps were delivered along

**Table 3.115: Generate or Adjust System Flat Map**

System Engineer

1

«performs»

Derive Communication Needs

**Figure 3.54: Derive Communication Needs**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Brief Description* Define the signals used to exchange data & operations needed by software components over a network. *Description* Define the signals used to exchange data & operations needed by software components over a network.

1

— AUTOSAR CONFIDENTIAL —

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[Group](#page-318-1)

0..\*

System Engineer

«performs»

«output»

signal between two Software Components should take in the network without defining in which frame and with which timing it is transmitted.

way a signal between two Software Components should take in the network without defining in which frame and with which timing it is

1

Define Signal Path Constraints

«input»

**Figure 3.55: Define Signal Path Constraints**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Brief Description* Additional guidelines for the System Generator, which specific way a

*Description* Define additional guidelines for the System Generator, which specific

1

1

**Table 3.117: Define Signal Path Constraints**

— AUTOSAR CONFIDENTIAL —

1 «input»

1

<span id="page-293-1"></span>Signal Path Constraints

Document ID 068: AUTOSAR\_TR\_Methodology

**Table 3.116: Derive Communication Needs**

Produces [Data Mapping](#page-312-2) 1..\* Produces [System Signal](#page-317-1) 1..\*

Produces [System Signal](#page-318-1)

<span id="page-293-0"></span>**3.3.1.8 Define Signal Path Constraints**

Mapping of Software Components to ECUs

1

*Task Definition* **Define Signal Path Constraints**

Tasks

transmitted. *Relation Type Related Element Mul. Note*

[to ECUs](#page-312-1)

[straints](#page-314-1)

[ware Components](#page-312-1)

Performed by [System Engineer](#page-217-0) 1 Consumes [Mapping of Soft-](#page-312-1)

Consumes [Topology](#page-315-2) 1 Produces [Signal Path Con-](#page-314-1)

294 of 520

Topology

AUTOSAR CP Release 4.3.1

Postbuild Variant Set

Evaluated Variant Set

System Constant Value

Predefined Variant

Set

Document ID 068: AUTOSAR\_TR\_Methodology

System Engineer

1

«performs»

Define System Variants

Topology

1

«inoutput»

«input»

«output»

«inoutput»

«output»

<span id="page-294-1"></span>System Description

variant means in general to define its conditions and its latest binding time. Therefore one has to create a PredefinedVariant referring to the settings which are used by the system elements in scope. To do so, this task can make use of existing System Constant Value Set s and/or Postbuid Variant Set s or define new ones. Several PredefinedVariant s can be combined to one Evaluated Variant Set . This task can also be applied when designing a subsystem, therefore the System Extract is

0..\*

«input»

«input»

**Figure 3.56: Define System Variants**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Define variants for the artifacts of a System Description. Definition of a

— AUTOSAR CONFIDENTIAL —

*Brief Description* Define variants for the artifacts of a System Description.

an optional input.

<span id="page-294-0"></span>**3.3.1.9 Define System Variants**

Complete ECU Description

1..\*

Mapping of Software Components to ECUs

*Task Definition* **Define System Variants**

Tasks

*Relation Type Related Element Mul. Note*

Performed by [System Engineer](#page-217-0) 1

«input»

«input»

«input»

«input»

«input»

«input»

System Description Root

System Signal Group

System Signal

System Timing

295 of 520

Mapping of Software Components to Implementations

Element

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[to ECUs](#page-312-1)

[Group](#page-318-1)

[tion](#page-304-0)

[Set](#page-206-1)

[Set](#page-202-0)

[Value Set](#page-210-1)

[Description](#page-309-2)

[ware Components](#page-312-1)

[ware Components](#page-313-1) [to Implementations](#page-313-1)

[tion Root Element](#page-310-1)

1

1

1

1

1..\*

0..\*

1

1

1

**Table 3.118: Define System Variants**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Consumes [Mapping of Soft-](#page-312-1)

Consumes [Mapping of Soft-](#page-313-1)

Consumes [System Descrip-](#page-310-1)

Consumes [System Signal](#page-317-1) 1 Consumes [System Signal](#page-318-1)

Consumes [System Timing](#page-320-2) 1 Consumes [Topology](#page-315-2) 1 Consumes [Complete ECU](#page-309-2)

Consumes [System Descrip-](#page-304-0)

In/out [Postbuild Variant](#page-206-1)

In/out [System Constant](#page-210-1)

Produces [Evaluated Variant](#page-202-0)

296 of 520

Produces [Predefined Variant](#page-207-0) 1

AUTOSAR CP Release 4.3.1

System Timing

1

Document ID 068: AUTOSAR\_TR\_Methodology

System Engineer

Define System Timing

0..1

software components to ECUs and their implementation into account

concrete system taking the mapping of software components to ECUs and their implementation into account. This means that the resulting Communication Matrix (and its implication to the communication stack) can also be referenced by the timing specification to refine remote

«input»

1

«performs»

«output»

<span id="page-296-0"></span>**3.3.1.10 Define System Timing**

Mapping of Software Components to Implementations

Communication Layers

Software Component

0..1

«input»

«input»

«input»

«input»

1

<span id="page-296-1"></span>Timing VFB Timing

**Figure 3.57: Define System Timing**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Brief Description* Define SystemTiming for a concrete system taking the mapping of

communication timing behavior.

*Description* Define SystemTiming (TimingDescription and TimingConstraints) for a

1

1

0..1

0..1

— AUTOSAR CONFIDENTIAL —

«input»

Mapping of Software Components to ECUs 1

1

*Task Definition* **Define System Timing**

Tasks

*Relation Type Related Element Mul. Note*

[Layers](#page-333-1)

[to ECUs](#page-312-1)

[nent Timing](#page-382-2)

[ware Components](#page-312-1)

[ware Components](#page-313-1) [to Implementations](#page-313-1)

Performed by [System Engineer](#page-217-0) 1

Consumes [Topology](#page-315-2) 1 Consumes [Mapping of Soft-](#page-313-1)

Consumes [VFB Timing](#page-285-2) 0..1 Produces [System Timing](#page-320-2) 1

Consumes [Communication](#page-333-1)

Consumes [Mapping of Soft-](#page-312-1)

Consumes [Software Compo-](#page-382-2)

297 of 520

0..1

Topology

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

ECU Integrator

0..1

«performs»

ECU Resources Description

*Task Definition* **Extend Topology**

0..1

Tasks *Brief Description* Extend the existing System Topology

*Relation Type Related Element Mul. Note*

[Description](#page-316-1)

Performed by [ECU Integrator](#page-213-0) 0..1 Performed by [System Engineer](#page-217-0) 0..1

In/out [Topology](#page-315-2) 1

Consumes [ECU Resources](#page-316-1)

298 of 520

«input»

<span id="page-297-0"></span>**3.3.1.11 Extend Topology**

**Table 3.119: Define System Timing**

<span id="page-297-1"></span>Extend Topology

**Figure 3.58: Extend Topology**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Extend the existing System Topology by describing how new ECUs will

**Table 3.120: Extend Topology**

— AUTOSAR CONFIDENTIAL —

0..1

1

be connected to the existing one through the current network

0..1

«performs»

System Engineer

«inoutput»

Topology

Document ID 068: AUTOSAR\_TR\_Methodology

1

AUTOSAR CP Release 4.3.1

<span id="page-298-1"></span>Mapping of Software Components to Implementations

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-298-0"></span>**3.3.1.12 Select Software Component Implementation**

«input»

«input»

*Task Definition* **Select Software Component Implementation**

[Component Imple-](#page-380-0)

[nent Internal Be-](#page-378-1)

[ware Component](#page-271-1)

[ware Components](#page-313-1) [to Implementations](#page-313-1)

«input»

Atomic Software Component Implementation

1..\*

Software Component Internal

1..\*

VFB Atomic Software Component

1..\*

Tasks

*Relation Type Related Element Mul. Note*

[mentation](#page-380-0)

[havior](#page-378-1)

Performed by [System Engineer](#page-217-0) 1 Consumes [Atomic Software](#page-380-0)

Consumes [Software Compo-](#page-378-1)

Consumes [VFB Atomic Soft-](#page-271-1)

Produces [Mapping of Soft-](#page-313-1)

299 of 520

Behavior

Select Software Component Implementation

**Figure 3.59: Select Software Component Implementation**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

1..\*

1..\*

1..\*

1

**Table 3.121: Select Software Component Implementation**

— AUTOSAR CONFIDENTIAL —

*Brief Description* Select implementation for an Atomic Software Component. *Description* The system engineer selects an Atomic Software Component

1 «performs»

System Engineer

«output»

Implementation for each defined VFB Atomic Software Component

1

AUTOSAR CP Release 4.3.1

<span id="page-299-0"></span>**3.3.1.13 Select Design Time Variant**

Complete ECU Description

*Task Definition* **Select Design Time Variant**

Tasks

*Relation Type Related Element Mul. Note*

[tion](#page-304-0)

[Description](#page-309-2)

Performed by [System Engineer](#page-217-0) 1 Consumes [Complete ECU](#page-309-2)

In/out [System Descrip-](#page-304-0)

300 of 520

*Brief Description* Select a system variant at system design time.

1

«input»

<span id="page-299-1"></span>System Description

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Select a system variant at system design time. This could be done in

**Figure 3.60: Select Design Time Variant**

1

«inoutput»

1

Select Design Time Variant

System Engineer

«performs»

different ways: Replace a model, which contains the variation points

settings/elements, by a model, which does no more contain these

settings/elements selected for this variant. In order to document the selection for further process steps, it is also possible to keep the information about the selected variant and the variation points in the model by introducing a PredefinedVariant along with appropriate fixed settings of system constant values. In constrast to variant selection in later process steps, no code generation or compilation is involved at system design time, thus this task is just a transformation of one XML model into another one. This task can be applied to a complete system

contributing to this particular variant and all the possible

variation points and which contains only the particular

description, represented by a System Extract

1

1

Meth.bindingTime = SystemDesignTime

**Table 3.122: Select Design Time Variant**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR CP Release 4.3.1

<span id="page-300-1"></span>Mapping

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-300-0"></span>**3.3.1.14 Define System View Mapping**

System

2

*Task Definition* **Define System View Mapping**

Tasks

*Relation Type Related Element Mul. Note*

[tion](#page-304-0)

[ping](#page-320-1)

Performed by [System Engineer](#page-217-0) 1 Consumes [System Descrip-](#page-304-0)

Produces [System View Map-](#page-320-1)

301 of 520

«input»

*Brief Description* Map elements from different views on the system.

rated:

The task [Define System View Mapping](#page-300-1) (see Figure [3.61\)](#page-300-2) creates the [System](#page-320-1) [View Mapping](#page-320-1) between two [System Description](#page-304-0)s. Different cases can be sepa-

• Mapping of different overall VFB systems - the [Abstract System Descrip-](#page-308-0)

• Mapping of different structured [System Extract](#page-306-0)s, e.g. [System Extract](#page-306-0) delivered by a primary organization and the different structure ([ECU System De-](#page-307-1)

System Engineer

«performs»

«output»

Descriptions (Mapping of different structured system descriptions, e.g. system extract delivered by a primary organization and the different

Description System View

<span id="page-300-2"></span>Define System View Mapping

**Figure 3.61: Define System View Mapping**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* This task creates the System View Mapping between two System

structure of the secondary organisation).

**Table 3.123: Define System View Mapping**

— AUTOSAR CONFIDENTIAL —

2

1

[tion](#page-308-0) and the [System Configuration Description](#page-306-1).

[scription](#page-307-1)) of the secondary organization (see [2.5.4,](#page-83-2) [2.5.5\)](#page-85-0).

AUTOSAR CP Release 4.3.1

<span id="page-301-1"></span>Custom Transformer Specification

Document ID 068: AUTOSAR\_TR\_Methodology

Basic Software Designer 0..1

1

the specification is created as a part of the communication design, the System Engineer has to perform this task. Optionally a Basic Software

«performs»

«output»

<span id="page-301-0"></span>**3.3.1.15 Create Transformer Specification**

1

*Task Definition* **Create Transformer Specification**

Tasks

*Relation Type Related Element Mul. Note*

[signer](#page-211-0)

[tion](#page-322-2)

[former Specifica-](#page-322-2)

Performed by [System Engineer](#page-217-0) 1 Performed by [Basic Software De-](#page-211-0)

Produces [Custom Trans-](#page-322-2)

«performs»

System Engineer

*Brief Description*

302 of 520

Create Transformer Specification

**Figure 3.62: Create Transformer Specification**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* In this task the specification of a transformer module is created. Since

Designer can support the creation of the specification.

0..1

1

**Table 3.124: Create Transformer Specification**

— AUTOSAR CONFIDENTIAL —

AUTOSAR CP Release 4.3.1

Rapid Prototyping Scenario

Document ID 068: AUTOSAR\_TR\_Methodology

1

Rapid Prototyping Engineer

Define Rapid Prototyping

«output»

<span id="page-302-1"></span>System Description Root Element

1

1

1..\*

1

**Table 3.125: Define Rapid Prototyping Scenario**

— AUTOSAR CONFIDENTIAL —

1

**Figure 3.63: Define Rapid Prototyping Scenario**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

1

«performs»

«input»

<span id="page-302-0"></span>**3.3.1.16 Define Rapid Prototyping Scenario**

Behavior

*Brief Description*

303 of 520

1..\*

Scenario Software Component Internal

«input»

*Task Definition* **Define Rapid Prototyping Scenario**

*Description* Defines the rapid prototyping scenario. *Relation Type Related Element Mul. Note*

[Engineer](#page-220-1)

[havior](#page-378-1)

[Scenario](#page-322-3)

[tion Root Element](#page-310-1)

[nent Internal Be-](#page-378-1)

Tasks

Performed by [Rapid Prototyping](#page-220-1)

Consumes [System Descrip-](#page-310-1)

Consumes [Software Compo-](#page-378-1)

Produces [Rapid Prototyping](#page-322-3)

AUTOSAR CP Release 4.3.1

Evaluated Variant Set

Postbuild Variant Set

0..\*

System Constant Value

Set

0..\*

0..\*

«SPEM\_Aggregation»

«SPEM\_Aggregation»

«SPEM\_Aggregation»

0..\*

Predefined Variant

0..1

Rapid Prototyping Scenario

Document ID 068: AUTOSAR\_TR\_Methodology

0..1

Communication Layers

System Description

System Signal Group System Signal

0..\*

**Figure 3.64: Structure of generic deliverable System Description**

— AUTOSAR CONFIDENTIAL —

«SPEM\_Aggregation»

0..\*

«SPEM\_Aggregation»

«SPEM\_Aggregation»

«SPEM\_Aggregation»

«SPEM\_Aggregation»

System Description Root

«SPEM\_Aggregation»

1

Element

<span id="page-303-0"></span>**3.3.2 Work Products**

<span id="page-303-1"></span>**3.3.2.1 System Description**

Mapping of Software Components to Implementations

Mapping of Software Components to ECUs

Alias Name Set

304 of 520

Communication Matrix Data Mapping

0..\*

0..\*

System Timing

0..\*

0..1 «SPEM\_Aggregation»

0..1

0..1

«SPEM\_Aggregation»

«SPEM\_Aggregation»

«SPEM\_Aggregation»

«SPEM\_Aggregation»

«SPEM\_Aggregation»

0..\*

«SPEM\_Aggregation»

Topology

<span id="page-304-0"></span>AUTOSAR CP Release 4.3.1

*Deliverable* **System Description**

*Kind* Delivered

Aggregates [System Descrip-](#page-310-1)

Aggregates [Mapping of Soft-](#page-312-1)

Aggregates [Mapping of Soft-](#page-313-1)

Aggregates [Rapid Prototyping](#page-322-3)

Aggregates [Communication](#page-334-0)

Aggregates [Evaluated Variant](#page-202-0)

Aggregates [Postbuild Variant](#page-206-1)

Aggregates [System Constant](#page-210-1)

305 of 520

Aggregates [Topology](#page-315-2) 0..1 Aggregates [Alias Name Set](#page-201-3) 0..\*

Aggregates [Data Mapping](#page-312-2) 0..\*

Aggregates [Predefined Variant](#page-207-0) 0..\*

Aggregates [Communication](#page-333-1)

*Relation Type Related Element Mul. Note*

[Layers](#page-333-1)

[to ECUs](#page-312-1)

[Scenario](#page-322-3)

[Matrix](#page-334-0)

[Set](#page-202-0)

[Set](#page-206-1)

[Value Set](#page-210-1)

[tion Root Element](#page-310-1)

[ware Components](#page-312-1)

[ware Components](#page-313-1) [to Implementations](#page-313-1)

*Brief Description* Partial Extract of a System

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Generic deliverable for defining a System. It is used in different roles

selection and an Evaluated Variant Set.

*Extended by* [Abstract System Description,](#page-308-0) [System Configuration Description,](#page-306-1)

system description with the system category

In each role, this deliverable may contain variation points in its ARXML artifacts which need to be bound in later steps, e.g. when defining a subsystem from a complete system or later for the single ECUs. If such variation points are present, the System Description may optionally include PredefinedVariants in order to predefine variants for later

Please note that this generic deliverable does not correspond to the

"SYSTEM\_DESCRIPTION" (see [TPS\_SYST\_01003]). The system

represented by the deliverable "System Configuration Description".

This deliverable is equivalent to a description of a system with any category. In the System Template Specification "system description" is

description with the category "SYSTEM\_DESCRIPTION" is

the most frequently used term for this kind of artifact.

[System Constraint Description,](#page-305-0) [System Extract](#page-306-0)

1

0..1

0..1

0..1

0..1

0..\*

0..\*

0..\*

0..\*

Document ID 068: AUTOSAR\_TR\_Methodology

— AUTOSAR CONFIDENTIAL —

Work products

within the methodology.

AUTOSAR CP Release 4.3.1

1 The System Description based on the System Template on the AUTOSAR classic platform is used; it contains a communication matrix description with

0..1 Needed for definition of alias names with system, system extract or ECU scope, depending of the role of the System

Pdus and ISignals

Description.

input for setting up the complete Abstract System Description and/or

This deliverable corresponds to the system description with the system category "SYSTEM\_CONSTRAINTS" (see [TPS\_SYST\_01003]).

0..1 In the context of the "Develop an

Abstract System Description" activity, the constraints for the abstract or functional view on the system can be provided by the "System Constraint Description".

Document ID 068: AUTOSAR\_TR\_Methodology

*Relation Type Related Element Mul. Note*

[Group](#page-318-1)

[Time Variant](#page-299-1)

[View Mapping](#page-300-1)

Platform

[Names](#page-187-0)

[Variants](#page-294-1)

*Deliverable* **System Constraint Description**

*Relation Type Related Element Mul. Note*

[tem](#page-264-1)

[stract System](#page-51-1)

[Description](#page-51-1)

Aggregates [System Flat Map](#page-319-1) 0..1 Consumed by [Develop System](#page-75-0) 0..1

Work products

[Safety Information](#page-92-2)

ented communication between Classic and Adaptive 0..\*

1

2

1

<span id="page-305-0"></span>0..\*

**Table 3.126: System Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

System Configuration Description.

*Description* Contains the artifacts that describe System Constraints. It serves as an

0..1

**Table 3.127: System Constraint Description**

— AUTOSAR CONFIDENTIAL —

Aggregates [System Signal](#page-317-1) 0..\*

Aggregates [System Timing](#page-320-2) 0..\*

Aggregates [System Signal](#page-318-1)

In/out [Select Design](#page-299-1)

Consumed by [Define System](#page-300-1)

Consumed by [Define System](#page-92-2)

Consumed by Design signal ori-

Consumed by [Define Alias](#page-187-0)

Consumed by [Define System](#page-294-1)

*Kind* Delivered

*Extends* [System Description](#page-304-0)

Aggregates [Overall VFB Sys-](#page-264-1)

Consumed by [Develop an Ab-](#page-51-1)

*Brief Description*

<span id="page-306-1"></span>AUTOSAR CP Release 4.3.1

*Deliverable* **System Configuration Description**

*Brief Description*

*Kind* Delivered

*Extends* [System Description](#page-304-0)

Aggregates [Overall VFB Sys-](#page-264-1)

Consumed by [Generate System](#page-83-6)

Consumed by [Generate ECU Ex-](#page-88-2)

*Deliverable* **System Extract**

*Kind* Delivered

*Extended by* [ECU System Description](#page-307-1) *Extends* [System Description](#page-304-0)

Aggregates [System Flat Map](#page-319-1) 0..1 Produced by [Develop System](#page-75-0) 0..\*

Aggregates [VFB System Ex-](#page-265-1)

Produced by [Generate System](#page-83-6)

Consumed by [Create ECU Sys-](#page-85-5)

*Relation Type Related Element Mul. Note*

[tract](#page-265-1)

[Extract](#page-83-6)

[tem Description](#page-85-5)

*Brief Description*

307 of 520

*Relation Type Related Element Mul. Note*

[tem](#page-264-1)

[Extract](#page-83-6)

Work products

constraints.

[tract](#page-88-2)

Aggregates [System Flat Map](#page-319-1) 0..1 Produced by [Develop System](#page-75-0) 1..\*

Work products

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

present in the System Configuration.

*Description* Contains the artifacts that describe a complete AUTOSAR System. It is

1

1

<span id="page-306-0"></span>0..1

**Table 3.128: System Configuration Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Contains the artifacts that describe a subsystem specific view on the

the basis for extracting descriptions for sub-systems or ECUs.

Note that System Extracts may be refined by details which are not

This deliverable corresponds to the system description with the system category "SYSTEM\_DESCRIPTION" (see [TPS\_SYST\_01003]).

complete System Description. Initially, the System Extract is not fully decomposed and still contains compositions. It is the basis for designing subsystems, e.g. by adding further ECUs within the given

This deliverable corresponds to the system description with the system

Document ID 068: AUTOSAR\_TR\_Methodology

category "SYSTEM\_EXTRACT" (see [TPS\_SYST\_01003]).

1

0..\*

1

— AUTOSAR CONFIDENTIAL —

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

1

<span id="page-307-1"></span>0..1

**Table 3.129: System Extract**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* This System Description is used to describe the closed view on one

and still may contain compositions.

ECU (note that an AUTOSAR ECU is defined being one

It is refined during the activity Design Sub-System.

1..\*

0..1

**Table 3.130: ECU System Description**

— AUTOSAR CONFIDENTIAL —

microprocessor running one AUTOSAR Stack). It can be derived from a System Extract or it can be designed independently and mapped to a System Extract. The ECU System Description is not fully decomposed

This deliverable corresponds to the system description with the system category "ECU\_SYSTEM\_DESCRIPTION" (see [TPS\_SYST\_01003]).

Extract(s).

outer system.

available)

1 System Extract refined during design of the corresponding sub-system with elements needed to generate ECU

1 System Extract as generated from the

0..1 Input in case ECU Extract is not available (atomic software components not

Document ID 068: AUTOSAR\_TR\_Methodology

[tem](#page-76-0)

[tract](#page-88-2)

Work products

*Deliverable* **ECU System Description**

Consumed by [Develop Sub-Sys-](#page-76-0)

Consumed by [Generate ECU Ex-](#page-88-2)

*Extends* [System Extract](#page-306-0)

Produced by [Design Sub-Sys-](#page-87-3)

Produced by [Create ECU Sys-](#page-85-5)

Consumed by [Design Sub-Sys-](#page-87-3)

Consumed by [Configure Mode](#page-444-0)

Consumed by [Generate ECU Ex-](#page-88-2)

<span id="page-307-0"></span>**3.3.2.2 Abstract System Description**

*Relation Type Related Element Mul. Note*

[tem](#page-87-3)

[tem](#page-87-3)

[tract](#page-88-2)

[tem Description](#page-85-5)

[Management](#page-444-0)

*Brief Description*

*Kind*

<span id="page-308-0"></span>AUTOSAR CP Release 4.3.1

optional input for the activity "Develop System". Please note, that in this step the Abstract System Description is refined to a System Description.

optional input for the activity "Develop a

VFB-related part of the Abstract System Description can be than refined to the concrete "Overall VFB System". Additionally, a mapping between those

0..\* The abstract System Description is an

VFB System Description". The

two views can be established.

Document ID 068: AUTOSAR\_TR\_Methodology

*Deliverable* **Abstract System Description**

*Kind* Delivered

*Extends* [System Description](#page-304-0)

Aggregates [Overall VFB Sys-](#page-264-1)

Produced by [Develop an Ab-](#page-51-1)

Consumed by [Develop a VFB](#page-56-0)

309 of 520

*Relation Type Related Element Mul. Note*

[tem](#page-264-1)

[tion](#page-56-0)

Work products

to be developed.

[TPS\_SYST\_01003]).

[stract System](#page-51-1)

[System Descrip-](#page-56-0)

[Description](#page-51-1)

*Brief Description* Provides an abstract or functional view on the system

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

Description and provides an abstract or functional view on the system

This deliverable corresponds to the system description with the system

category "ABSTRACT\_SYSTEM\_DESCRIPTION" (see

1

1..\*

Consumed by [Develop System](#page-75-0) 0..\* The abstract System Description is an

**Table 3.131: Abstract System Description**

— AUTOSAR CONFIDENTIAL —

*Description* The Abstract System Description extends the general System

AUTOSAR CP Release 4.3.1

<span id="page-309-0"></span>**3.3.2.3 Complete ECU Description**

Complete ECU Description

*Deliverable* **Complete ECU Description**

*Relation Type Related Element Mul. Note*

[Description](#page-316-1)

[ator Component](#page-276-1)

[Time Variant](#page-299-1)

[Variants](#page-294-1)

*Kind* Delivered

Aggregates [ECU Resources](#page-316-1)

Aggregates [VFB Sensor Actu-](#page-276-1)

Consumed by [Select Design](#page-299-1)

Consumed by [Define System](#page-294-1)

<span id="page-309-1"></span>**3.3.2.4 System Description Root Element**

310 of 520

Work products

<span id="page-309-2"></span>VFB Sensor Actuator Component

its corresponding ECU-specific software components.

its corresponding ECU-specific software components.

1

0..\*

1

1..\*

**Table 3.132: Complete ECU Description**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

**Figure 3.65: Complete ECU Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Brief Description* An ECU Description includes the resources it has available along with

*Description* An ECU Description includes the resources it has available along with

0..\* «SPEM\_Aggregation»

1 «SPEM\_Aggregation»

ECU Resources Description

<span id="page-310-1"></span>AUTOSAR CP Release 4.3.1

*Artifact* **System Description Root Element**

*Brief Description* A System Description root element.

*Kind* AUTOSAR XML

Aggregated by [System Descrip-](#page-304-0)

Produced by [Assign Top Level](#page-288-2)

Consumed by [Define Rapid Pro-](#page-302-1)

Consumed by [Define System](#page-294-1)

Consumed by [Flatten Software](#page-341-0)

Consumed by [Generate or Adjust](#page-291-1)

<span id="page-310-0"></span>**3.3.2.5 System Mapping Overview**

explained in the following sub-chapters.

311 of 520

Use meta model element System 1

*Relation Type Related Element Mul. Note*

[tion](#page-304-0)

[Composition](#page-288-2)

[Variants](#page-294-1)

[Composition](#page-341-0)

[System Flat Map](#page-291-1)

[totyping Scenario](#page-302-1)

Work products

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

• Topology : description of the Topology of the System. • Software : description of the root software composition containing all software components in the System in a

elements to signals, and mapping constraints).

1

1

1

1

1

**Table 3.133: System Description Root Element**

There are various artifacts which correspond to the mappings collected under the metamodel element SystemMapping. Figure [3.66](#page-311-1) shows an overview. The details will be

— AUTOSAR CONFIDENTIAL —

Produced by [Set System Root](#page-287-2) 1 Set up the root element, and the links to

• Communication : description of all Communication elements

• Mapping and Mapping Constraints : description of all mapping aspects (mapping of SW components to ECUs, mapping of data

The root element can be the basis for a System extract as well as for the whole System depending on which elements are aggregated.

other artifacts

1 find the top level composition

Document ID 068: AUTOSAR\_TR\_Methodology

*Description* The System description defines the following major elements:

hierarchical structure.

used in the System.

Identifiable

SignalPaths:: SignalPathConstraint

+signalPathConstraint \*

Identifiable

«atpVariation»

«atpVariation,atpSplitable»

«atpVariation,atpSplitable»

Identifiable

AUTOSAR CP Release 4.3.1

Data Mapping

System View Mapping

<span id="page-311-0"></span>**3.3.2.6 Data Mapping**

312 of 520

VFB Software Component Mapping Constraints

> Mapping of Software Components to Implementations

> > Mapping of Software Components to ECUs

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

«AtpUseMetaModelElement» «AtpUseMetaModelElement»

SystemTemplate::SystemMapping

+mapping 0..\* «atpVariation,atpSplitable»

ARElement AtpStructureElement SystemTemplate::System

DataMapping::DataMapping

+dataMapping \*

«atpVariation»

SWmapping:: MappingConstraint

+mappingConstraint \*

«atpVariation»

Signal Path Constraints

«AtpUseMetaModelElement»

**Figure 3.66: Overview on the various artifacts for System Mapping**

— AUTOSAR CONFIDENTIAL —

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

«AtpUseMetaModelElement»

+viewMap

«AtpUseMetaModelElement»

ARElement ViewMapSet:: ViewMapSet

<span id="page-311-1"></span>«AtpUseMetaModelElement» 0..\*

«AtpUseMetaModelElement»

Identifiable

«atpVariation»

SWmapping:: SwcToEcuMapping

+swMapping \*

+swcToApplicationPartitionMapping 0..\*

Identifiable

«atpVariation»

SWmapping:: SwcToApplicationPartitionMapping

+applicationPartitionToEcuPartitionMapping 0..\*

SWmapping:: ApplicationPartitionToEcuPartitionMapping

Identifiable ViewMapSet::ViewMap

Document ID 068: AUTOSAR\_TR\_Methodology

SWmapping:: SwcToImplMapping

+swImplMapping \*

AUTOSAR CP Release 4.3.1

*Artifact* **Data Mapping**

*Kind* AUTOSAR XML

Aggregated by [System Descrip-](#page-304-0)

Produced by [Derive Communi-](#page-292-1)

Consumed by [Define Signal PD](#page-325-0)

Consumed by [Flatten Software](#page-341-0)

*Kind* AUTOSAR XML

Aggregated by [System Descrip-](#page-304-0)

Produced by [Deploy Software](#page-290-2)

Consumed by [Define Signal PD](#page-325-0)

313 of 520

*Relation Type Related Element Mul. Note*

[tion](#page-304-0)

[Us](#page-325-0)

[Component](#page-290-2)

Use meta model element DataMapping 1

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Mapping of data prototypes from the VFB description to System

Consumed by [Set System Root](#page-287-2) 1..\* Only the reference to the artifact is

Use meta model element SystemMapping 1 The splitable element SystemMapping is

**Table 3.134: Data Mapping**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

defined in the VFB context.

*Description* The VFB shows all software components independently of their

*Brief Description* Describes the mapping of Software Components to the ECUs that are

component will be deployed and executed.

0..1

1

1

— AUTOSAR CONFIDENTIAL —

0..\*

1..\*

1

1..\*

needed

deployment on individual ECUs. This work product defines for each software component the corresponding ECU on which the software

This artifact may contain a mapping of software components to application partitions by a SwcToApplicationPartitionMapping. With an ApplicationPartitionToEcuPartitionMapping the application partitions are assigned to ECU partitions. This can substitute the direct mapping of software components to ECUs via SwcToEcuMapping.ecuInstance.

<span id="page-312-1"></span>the root for this artifact.

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-312-2"></span>Work products

signals.

*Relation Type Related Element Mul. Note*

[tion](#page-304-0)

[Us](#page-325-0)

<span id="page-312-0"></span>**3.3.2.7 Mapping of Software Components to ECUs**

*Artifact* **Mapping of Software Components to ECUs**

Work products

[cation Needs](#page-292-1)

[Composition](#page-341-0)

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[Timing](#page-296-1)

[Variants](#page-294-1)

[cation Needs](#page-292-1)

[Composition](#page-341-0)

Mapping

ping

[Communication](#page-342-0)

tionToEcuPartition

PartitionMapping

<span id="page-313-0"></span>**3.3.2.8 Mapping of Software Components to Implementations**

Work products

[Component Imple-](#page-298-1)

*Relation Type Related Element Mul. Note*

[tion](#page-304-0)

[mentation](#page-298-1)

[Variants](#page-294-1)

[Timing](#page-296-1)

ping

*Artifact* **Mapping of Software Components to Implementations**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Specifies the selection of software implementations for the atomic

0..1

1

1

0..1

1

— AUTOSAR CONFIDENTIAL —

[Constraints](#page-293-1)

1

1

1

1

1

1

1

1

1

Use meta model element SystemMapping 1 The splitable element SystemMapping is

**Table 3.135: Mapping of Software Components to ECUs**

needed

<span id="page-313-1"></span>the root for this artifact.

component prototypes. Because component prototypes can be located on different ECUs, it is possible to have different Implementations of two prototypes of the same AtomicComponentType in the system.

Document ID 068: AUTOSAR\_TR\_Methodology

Consumed by [Set System Root](#page-287-2) 1 Only the reference to the artifact is

Consumed by [Define Signal Path](#page-293-1)

Consumed by [Define System](#page-296-1)

Consumed by [Define System](#page-294-1)

Consumed by [Derive Communi-](#page-292-1)

Consumed by [Extract the ECU](#page-342-0)

Consumed by [Flatten Software](#page-341-0)

Use meta model element ApplicationParti-

Use meta model element SwcToApplication

Use meta model element SwcToEcuMap-

*Kind* AUTOSAR XML

Aggregated by [System Descrip-](#page-304-0)

Produced by [Select Software](#page-298-1)

Consumed by [Define System](#page-294-1)

Consumed by [Define System](#page-296-1)

Use meta model element SwcToImplMap-

*Brief Description*

AUTOSAR CP Release 4.3.1

<span id="page-314-1"></span>the root for this artifact..

automatically the communication (signals) between the RTEs and define the needed frames for that communication. These definitions of

AUTOSAR-Signals are transmitted through the system. Thereby the System Generator often has the choice between alternative ways through the system. There exist four different constraints for signals

• The CommonSignalPath describes that two signals must take

• The PermissibleSignalPath describes the way (Signal Path) a

• The SeparateSignalPath describes that two or more signals must not take the same way (Signal Path) in the topology e.g. in case of redundant transmission. It is also possible that the same signal is aggregated two times by the SeparateSignalPath element to indicate that this signal should be transmitted

needed

the root for this artifact.

Document ID 068: AUTOSAR\_TR\_Methodology

PermissibleSignalPath is defined for the same signal/operation

• 'The ForbiddenSignalPath describes the way (Signal Path) that a signal must not take in the topology, e.g. in case of safety critical

the frames include implicitly the definition of the paths the

the same way (Signal Path) in the topology.

signal can take in the topology. If more than one

attributes, any of them can be chosen.

redundantly over two different paths.

1

1

Use meta model element SystemMapping 1 The splitable element SystemMapping is

**Table 3.137: Signal Path Constraints**

— AUTOSAR CONFIDENTIAL —

Consumed by [Set System Root](#page-287-2) 1 Only the reference to the artifact is

*Relation Type Related Element Mul. Note*

<span id="page-314-0"></span>**3.3.2.9 Signal Path Constraints**

*Artifact* **Signal Path Constraints**

*Kind* AUTOSAR XML

Use meta model element SignalPathCon-

315 of 520

Produced by [Define Signal Path](#page-293-1)

*Relation Type Related Element Mul. Note*

straint

[Constraints](#page-293-1)

Work products

Use meta model element SystemMapping 1 The splitable element SystemMapping is

**Table 3.136: Mapping of Software Components to Implementations**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Brief Description* Constraints on the Path that should be used or not by Signals *Description* One of the tasks of the System Generator is actually to calculate

regarding the signal path:

transmission.

AUTOSAR CP Release 4.3.1

<span id="page-315-0"></span>**3.3.2.10 Topology**

*Artifact* **Topology**

*Kind* AUTOSAR XML

Aggregated by [System Descrip-](#page-304-0)

Produced by [Define System](#page-290-1)

Consumed by [Define Network](#page-328-0)

Consumed by [Define Signal PD](#page-325-0)

Consumed by [Define Signal Path](#page-293-1)

Consumed by [Define System](#page-296-1)

Consumed by [Define System](#page-294-1)

Consumed by [Extract ECU Topol-](#page-338-2)

Consumed by [Define Secured P](#page-326-0)

Use meta model element EcuInstance 1

Use meta model element Communication

<span id="page-315-1"></span>**3.3.2.11 Ecu Resources Description**

316 of 520

Consumed by [Define TP](#page-327-0) 1 Consumed by [Deploy Software](#page-290-2)

In/out [Extend Topology](#page-297-1) 1 Consumed by [Define Communi-](#page-323-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

number of EcuInstances that are interconnected to each other in order

to form ensembles of ECUs and CommunicationClusters.

0..1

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

1

**Table 3.138: Topology**

— AUTOSAR CONFIDENTIAL —

needed

Document ID 068: AUTOSAR\_TR\_Methodology

Consumed by [Set System Root](#page-287-2) 1 Only the reference to the artifact is

*Brief Description* The system topology, which may be reused in different systems. *Description* Describes the topology of the system : A topology is formed by a

<span id="page-315-2"></span>Work products

*Relation Type Related Element Mul. Note*

[tion](#page-304-0)

[Us](#page-325-0)

[Topology](#page-290-1)

[cation Matrix](#page-323-1)

[Management](#page-328-0)

[Constraints](#page-293-1)

[Timing](#page-296-1)

[Variants](#page-294-1)

[Component](#page-290-2)

[ogy](#page-338-2)

[DUs](#page-326-0)

Cluster

<span id="page-316-1"></span>AUTOSAR CP Release 4.3.1

*Artifact* **ECU Resources Description**

*Relation Type Related Element Mul. Note*

[Description](#page-309-2)

ure machine

HW Resources

[Abstraction Com-](#page-248-1)

[scription](#page-289-1)

[Topology](#page-290-1)

[faces](#page-394-1)

[ponent](#page-248-1)

[ecutable](#page-474-0)

[Module](#page-400-0)

[sources](#page-478-1)

[nent Resources](#page-370-1)

[Driver Component](#page-249-1)

[sor or Actuator](#page-246-1)

[Component](#page-246-1)

*Kind* AUTOSAR XML

Aggregated by [Complete ECU](#page-309-2)

Produced by [Define ECU De-](#page-289-1)

Consumed by Define and config-

Consumed by Describe Available

Consumed by [Define System](#page-290-1)

Consumed by [Define BSW Inter-](#page-394-1)

Consumed by [Define ECU](#page-248-1)

Consumed by [Generate ECU Ex-](#page-474-0)

Consumed by [Implement a BSW](#page-400-0)

Consumed by [Measure Compo-](#page-370-1)

Consumed by [Measure Re-](#page-478-1)

Consumed by [Define Complex](#page-249-1)

Consumed by [Define VFB Sen-](#page-246-1)

<span id="page-316-0"></span>**3.3.2.12 System Signal**

317 of 520

Use meta model element HwElement 1

Consumed by [Extend Topology](#page-297-1) 0..1

Work products *Brief Description* Definition of the resources available on an ECU.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Definition of the resources available on an ECU. It mainly contains a

represented as a set of HwDescriptionEntity -s

1

1..\*

1..\*

0..1

0..1

0..1

0..1

0..\*

0..\*

**Table 3.139: ECU Resources Description**

— AUTOSAR CONFIDENTIAL —

ECU

the ECU

description of hardware elements (like physical memory sections or peripherals, pins, hardware connections) which need to be referred by a software component or a basic software description. The focus is to describe an already engineered piece of hardware, its content and structure. It is not in the focus of the ECU Resource Description to support the design of electronics hardware itself. In the XML it is

1 All resources which are available for the

1 Definition of available HW resources for the machine based on the description of

0..1 may be used to set up build environment Meth.bindingTime = CompileTime

0..1 Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR CP Release 4.3.1

*Artifact* **System Signal**

*Kind* AUTOSAR XML

Aggregated by [System Descrip-](#page-304-0)

Produced by [Derive Communi-](#page-292-1)

Consumed by [Define Signal PD](#page-325-0)

Consumed by [Define System](#page-294-1)

Consumed by [Define RTE Fan-](#page-330-0)

Consumed by [Extract the ECU](#page-342-0)

<span id="page-317-0"></span>**3.3.2.13 System Signal Group**

318 of 520

Use meta model element SystemSignal 1

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* The system signals allow to represent this communication view in a

flattened structure, with (at least) one system signal defined for each data element sent or received by a SW component instance. If data has to be sent over gateways, there is still only one system signal representing this data. The representation of the data on the individual

communication systems is done by the cluster signals.

0..\*

1..\*

1

1

1..\*

0..\*

**Table 3.140: System Signal**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-317-1"></span>Work products

*Relation Type Related Element Mul. Note*

[tion](#page-304-0)

[Us](#page-325-0)

[out](#page-330-0)

[Variants](#page-294-1)

[cation Needs](#page-292-1)

[Communication](#page-342-0)

<span id="page-318-1"></span>AUTOSAR CP Release 4.3.1

*Artifact* **System Signal Group**

*Kind* AUTOSAR XML

Aggregated by [System Descrip-](#page-304-0)

Produced by [Derive Communi-](#page-292-1)

Consumed by [Define System](#page-294-1)

Consumed by [Extract the ECU](#page-342-0)

Use meta model element SystemSignal

<span id="page-318-0"></span>**3.3.2.14 System Flat Map**

319 of 520

*Relation Type Related Element Mul. Note*

[tion](#page-304-0)

[cation Needs](#page-292-1)

[Communication](#page-342-0)

[Variants](#page-294-1)

Group

Work products

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Brief Description* A signal group refers to a set of signals that must always be kept

AUTOSAR composite data types.

*Description* The System Signal Group is representing a set of Signals that must be

together. A signal group is used to guarantee the atomic transfer of

kept together. A signal group is to guarantee the transfer of AUTOSAR composite data types for sender receiver communication.The RTE is required to treat AUTOSAR signals transmitted using sender-receiver

mechanisms shall be utilized.It is not possible to map a Variable Data Prototype with a composite datatype directly to a System Signal . The complex data type must be decomposed into single signals. As this set of single signals has to be treated as atomic, it is placed in a "signal group". It is also used in client server communication when the RTE

arguments, application errors, client identifier and sequence counter of

communication atomically. To achieve this, the "signal group"

maps a response to a corresponding operation request. The

an operation are mapped to System Signal of two dedicated SystemSignalGroup elements;one for the request and one for the response. The RTE Client Server Protocol is used to provide a specific semantics to each of these SystemSignalGroups and System Signal ,

also those which are introduced only to support the protocol.

0..\*

0..\*

1

0..\*

1

**Table 3.141: System Signal Group**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR CP Release 4.3.1

*Artifact* **System Flat Map**

*Kind* AUTOSAR XML

Aggregated by [System Configura-](#page-306-1)

Aggregated by [System Constraint](#page-305-0)

In/out [Generate or Adjust](#page-291-1)

Consumed by [Add Documenta-](#page-359-1)

Consumed by [Generate or Adjust](#page-339-0)

<span id="page-319-0"></span>**3.3.2.15 System Timing**

320 of 520

Use meta model element FlatMap 1

Aggregated by [System Extract](#page-306-0) 0..1

*Relation Type Related Element Mul. Note*

[tion Description](#page-306-1)

[System Flat Map](#page-291-1)

[tion to the Software](#page-359-1)

[Description](#page-305-0)

[Component](#page-359-1)

[ECU Flat Map](#page-339-0)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Brief Description* Mapping of instance names to nested model elements. Use cases:

*Description* The flat map is a list of elements, each element represents exactly one

Resolve name conflicts when flattening VFB software compositions; provide unique names and unique model references for measurement

node (e.g. a component instance or data element) of the instance tree of a software system. The purpose of this element is to map the various nested representations of this instance to a flat representation and assign a unique name to it. The name will be unique in the scope to which this Flat Map belongs (which could be a whole System or a

Use case: The System Flat Map is defined in the context of a System or System Extract. It serves as a basis for generating an ECU Flat Map (or a Flat Map of a "child" System Extract). In the ECU Flat Map, the names will be used as display names for MCD tools or as names for component prototypes in a flattened software composition. For further

> 0..1 Optional input in order to refer to unique names defined in system context.

0..1 Take over definitions of unique names from system level to ECU level.

Document ID 068: AUTOSAR\_TR\_Methodology

information refer to the description of artifact ECU Flat Map.

0..1

0..1

1

**Table 3.142: System Flat Map**

— AUTOSAR CONFIDENTIAL —

<span id="page-319-1"></span>Work products

and calibration data.

System Extract).

AUTOSAR CP Release 4.3.1

*Artifact* **System Timing**

*Kind* AUTOSAR XML

Aggregated by [System Descrip-](#page-304-0)

Produced by [Define System](#page-296-1)

Consumed by [Define System](#page-294-1)

Consumed by [Extract ECU Sys-](#page-343-0)

Consumed by [Deploy Software](#page-290-2)

<span id="page-320-0"></span>**3.3.2.16 System View Mapping**

Use meta model element SystemTiming 1

*Artifact* **System View Mapping**

*Kind* AUTOSAR XML

Aggregated by [Overall VFB Sys-](#page-264-1)

Aggregated by [VFB System Ex-](#page-265-1)

Produced by [Define System](#page-300-1)

321 of 520

Use meta model element ViewMapSet 1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

system taking the mapping of software components to ECUs and their

Communication Matrix (and its implication to the communication stack) can also be referenced by the timing specification to refine remote

implementation into account. This means that the resulting

0..\*

1

1

1

0..1

<span id="page-320-1"></span>**Table 3.143: System Timing**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Brief Description* The System View Mapping provide an mapping between different

*Description* This artifact contains a set of system view mappings and provides an

mapping between different views on the system, e.g. different overall

0..1 The Overall VFB System aggregates a potential mapping to the abstract or functional view of the system.

0..1 The VFB System Extract aggregates a potential mapping to the abstract or functional view of the system.

Document ID 068: AUTOSAR\_TR\_Methodology

VFB systems (e.g. abstract system description with system configuration description), or the overall VFB system with the VFB

1

**Table 3.144: System View Mapping**

— AUTOSAR CONFIDENTIAL —

*Brief Description* Concrete system's TimingDescription and TimingConstraints *Description* TimingDescription and TimingConstraints defined for a concrete

communication timing behavior.

<span id="page-320-2"></span>Work products

*Relation Type Related Element Mul. Note*

[tion](#page-304-0)

[Timing](#page-296-1)

[Variants](#page-294-1)

[tem Timing](#page-343-0)

[Component](#page-290-2)

Work products

*Relation Type Related Element Mul. Note*

[tem](#page-264-1)

[tract](#page-265-1)

[View Mapping](#page-300-1)

views on the system.

System Extract description.

AUTOSAR CP Release 4.3.1

<span id="page-321-0"></span>**3.3.2.17 Transformer Design Bundle**

Transformer Design Bundle

«SPEM\_Aggregation» «SPEM\_Aggregation»

**Figure 3.67: Structure of deliverable Transformer Design Bundle**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* This deliverable contains a specification of the transformer technology

1

0..1

1

0..\*

**Table 3.145: Transformer Design Bundle**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

BSW Module Vendor-Specific Configuration Parameter Definition

Work products

transformer.

[former Specifica-](#page-322-2)

[Vendor- Specific](#page-419-1) [Configuration Pa](#page-419-1)[rameter Definition](#page-419-1)

[Transformer](#page-91-3)

[Software](#page-94-4)

*Relation Type Related Element Mul. Note*

[tion](#page-322-2)

*Deliverable* **Transformer Design Bundle**

*Brief Description*

322 of 520

*Kind* Delivered

Aggregates [Custom Trans-](#page-322-2)

Aggregates [BSW Module](#page-419-1)

Produced by [Design Custom](#page-91-3)

Consumed by [Develop Basic](#page-94-4)

Produced by [Develop System](#page-75-0) 0..\*

<span id="page-321-1"></span>**3.3.2.18 Custom Transformer Specification**

0..1

<span id="page-321-2"></span>Custom Transformer Specification

to be implemented by the BSWM developer. Furthermore it contains the Vendor specific parameter definition for the corresponding

<span id="page-322-2"></span>AUTOSAR CP Release 4.3.1

*Artifact* **Custom Transformer Specification**

*Relation Type Related Element Mul. Note*

[tion](#page-301-1)

*Artifact* **Rapid Prototyping Scenario**

Work products

system.

*Relation Type Related Element Mul. Note*

[tion](#page-304-0)

[nario](#page-345-0)

Scenario

<span id="page-322-1"></span>**3.3.3 Communication Matrix and Communication Layers**

and the communication layers as part of a system description.

[totyping Scenario](#page-302-1)

[Prototyping Sce-](#page-345-0)

[sign Bundle](#page-321-2)

[former Specifica-](#page-301-1)

*Brief Description*

*Kind* Custom

Aggregated by [Transformer De-](#page-321-2)

Produced by [Create Trans-](#page-301-1)

<span id="page-322-0"></span>**3.3.2.19 Rapid Prototyping Scenario**

*Kind* AUTOSAR XML

Aggregated by [System Descrip-](#page-304-0)

Produced by [Define Rapid Pro-](#page-302-1)

Consumed by [Extract ECU Rapid](#page-345-0)

Use meta model element RapidPrototyping

323 of 520

Work products

the format of this artifact.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* This artifact represents the functional specification of the Transformer

1

<span id="page-322-3"></span>1

**Table 3.146: Custom Transformer Specification**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Description of the (required) bypass points and the in the system and

bypass points referencing things like parameterAccess (dataWriteAccess, dataReadAccess, dataSendPoint, dataReceivePointByValue, dataReceivePointByArgument,

0..1

1

1

1

**Table 3.147: Rapid Prototyping Scenario**

This section contains the tasks and work products to set up the communication matrix

— AUTOSAR CONFIDENTIAL —

*Brief Description* Description of the (required) bypass points and the hooks in the

to be implemented. The AUTOSAR methodology does not prescribe

the corresponding hooks. This artifact contains the RptContainers with

writtenLocalVariable, readLocalVariable, etc.) The hooks describe the link between the bypass points and the rapid prototyping algorithm.

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR CP Release 4.3.1

<span id="page-323-0"></span>**3.3.3.1 Tasks**

**3.3.3.1.1 Define Communication Matrix**

1 «input»

*Task Definition* **Define Communication Matrix**

*Description* Define or extend Communication Matrix.

*Relation Type Related Element Mul. Note*

[Matrix](#page-334-0)

Performed by [System Engineer](#page-217-0) 1 Consumes [Topology](#page-315-2) 1

Produces [Communication](#page-334-0)

324 of 520

System Engineer

1

«performs»

<span id="page-323-1"></span>«output» 1

Define the triggering of the Physical Channels and the mapping to the

In case of extension the original communication matrix contents (which were delivered as part of a system extract) are extended by adding communication definitions. The main use case is the extension of the

Document ID 068: AUTOSAR\_TR\_Methodology

Topology Communication Matrix

**Figure 3.68: Define Communication Matrix**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Brief Description* The communication matrix contents are created or extended by adding

communication matrix when refining a sub-system.

1

**Table 3.148: Define Communication Matrix**

— AUTOSAR CONFIDENTIAL —

Communication Matrix::Tasks

communication connector ports.

communication definitions.

Define Communication Matrix

AUTOSAR CP Release 4.3.1

**3.3.3.1.2 Define Frames**

Network Layer

0..1

0..1

«input»

«input»

Interaction Layer

*Task Definition* **Define Frames**

*Brief Description* Define Data Link Layer

*Relation Type Related Element Mul. Note*

Performed by [System Engineer](#page-217-0) 1 Consumes [Interaction Layer](#page-335-0) 0..1 Consumes [Network Layer](#page-337-1) 0..1 Produces [Data Link Layer](#page-335-1) 1

325 of 520

System Engineer

1

«performs»

<span id="page-324-0"></span>**Figure 3.69: Define Frames**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

**Table 3.149: Define Frames**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Communication Matrix::Tasks

*Description* Define the Frame and assign it to a physical channel of a

channel, on which it is sent.

Data Link Layer Define Frames

communication cluster. Determine the number, the type, the length and the timing of Frames that are sent or received by the ECUs. Describe the mapping of Pdus (I-Pdus, N-Pdus or NmPdus) into the frame. Define the triggering and the identification of a frame on the physical

«output» 1

AUTOSAR CP Release 4.3.1

**3.3.3.1.3 Define Signal PDUs**

Mapping of Software Components to ECUs

1

1

*Task Definition* **Define Signal PDUs**

*Brief Description* Define the I-PDU and their ISignals

Pdu.. *Relation Type Related Element Mul. Note*

[to ECUs](#page-312-1)

Produces [Interaction Layer](#page-335-0) 1 ISignals

[ware Components](#page-312-1)

Performed by [System Engineer](#page-217-0) 1 Consumes [Data Mapping](#page-312-2) 1 Consumes [Mapping of Soft-](#page-312-1)

Consumes [System Signal](#page-317-1) 1 Consumes [Topology](#page-315-2) 1

326 of 520

1

Data Mapping

1

System Signal

Topology

System Engineer

«input»

«input»

<span id="page-325-0"></span>**Figure 3.70: Define Signal PDUs**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Define the Signal Pdu that is handled by AUTOSAR COM and assign it

1

**Table 3.150: Define Signal PDUs**

— AUTOSAR CONFIDENTIAL —

Communication Matrix::Tasks

«input»

«input»

1

«performs»

Define Signal PDUs Interaction Layer

to a physical channel of a communication cluster. Determine the length and the timing and describe the mapping of Signals into the Signal

Document ID 068: AUTOSAR\_TR\_Methodology

«output»

AUTOSAR CP Release 4.3.1

System Engineer

«performs»

+I-PDUs

1

secured against manipulation and replay

contains payload of an Authentic IPdu

Document ID 068: AUTOSAR\_TR\_Methodology

supplemented by additional Authentication Information.

+Secured PDUs

<span id="page-326-0"></span>«input» 1

«output»

SecuredIPDUs are defined. A secured communication can be established for IPDUs from the Interaction Layer. In addition to the SecuredPDUs corresponding SecureCommunicationProperties are specified that describe how the PDU is secured (e.g. authentication

attacks.

Topology Interaction Layer Define Secured PDUs

**Figure 3.71: Define Secured PDUs**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

Communication Matrix::Tasks

*Description* If a secured communication of a PDU over network is required,

Consumes [Interaction Layer](#page-335-0) 1 I-PDUs: Authentic IPdu that will be

Produces [Interaction Layer](#page-335-0) 1 Secured PDUs: Secured IPdu that

**Table 3.151: Define Secured PDUs**

— AUTOSAR CONFIDENTIAL —

0..1 «input»

algorithm). *Relation Type Related Element Mul. Note*

*Task Definition* **Define Secured PDUs**

*Brief Description* Define Secured PDUs

Performed by [System Engineer](#page-217-0) 1

Consumes [Topology](#page-315-2) 0..1

327 of 520

1

**3.3.3.1.4 Define Secured PDUs**

AUTOSAR CP Release 4.3.1

Network Layer

1

Diagnostics Interaction

Document ID 068: AUTOSAR\_TR\_Methodology

Layer

«output»

«output»

disassembled in a Transport Protocol module). If an I-PDU does not fit into one frame, a segmentation is needed and will be done through

If large COM PDUs are transported by TP, the Interaction Layer should be the Input to the Define TP task. If Diagnostic is used then the Diagnostics Interaction Layer should be an output of Task Define TP.

0..1

System Engineer

«input»

1 «input»

1

«performs»

Define TP

<span id="page-327-0"></span>**Figure 3.72: Define TP**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Define the N-PDU - Network Layer Protocol Data Unit (assembled and

several N-PDUs by the Transport Protocol module.

0..1

**Table 3.152: Define TP**

— AUTOSAR CONFIDENTIAL —

Communication Matrix::Tasks

*Brief Description* Define the Network management and the N-PDUs

*Relation Type Related Element Mul. Note*

[action Layer](#page-336-0)

Performed by [System Engineer](#page-217-0) 1 Consumes [Topology](#page-315-2) 1 Consumes [Interaction Layer](#page-335-0) 0..1 Produces [Network Layer](#page-337-1) 1 Produces [Diagnostics Inter-](#page-336-0)

328 of 520

**3.3.3.1.5 Define TP**

Topology

*Task Definition* **Define TP**

Interaction Layer

0..1

AUTOSAR CP Release 4.3.1

Network Layer

Document ID 068: AUTOSAR\_TR\_Methodology

**3.3.3.1.6 Define Network Management**

Interaction Layer

0..1

1

*Task Definition* **Define Network Management**

*Relation Type Related Element Mul. Note*

Performed by [System Engineer](#page-217-0) 1 Consumes [Topology](#page-315-2) 1 Consumes [Interaction Layer](#page-335-0) 0..1 Produces [Network Layer](#page-337-1) 1

«input»

Topology

*Brief Description*

329 of 520

System Engineer

«input»

Define Network Management

**Figure 3.73: Define Network Management**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Define the Network Management that is responsible for the cluster

**Table 3.153: Define Network Management**

— AUTOSAR CONFIDENTIAL —

Communication Matrix::Tasks

«performs»

wide coordinated switching of ECUs between operational modes (Network Mode, Bus-sleep Mode). Describe the Nm Pdus and configure the Nm Coordinator, the Nm Clusters and Nm Nodes.

<span id="page-328-0"></span>«output»

AUTOSAR CP Release 4.3.1

**3.3.3.1.7 Define PDU Gateway**

System Engineer

<span id="page-329-0"></span>Interaction Layer

to the other in pairs. Each pair consist of a source and a target referencing to a IPduTriggering. In the case that a Pdu is being gatewayed to more than one channel of the same cluster, all of this gateway relationships shall be specified. Therefore, all affected IpduTriggerings must be described as gateway mappings.

Interaction Layer

Document ID 068: AUTOSAR\_TR\_Methodology

«inoutput» 1

**Figure 3.74: Define PDU Gateway**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Define the gateways that are transferring the I-Pdus from one channel

**Table 3.154: Define PDU Gateway**

System Engineer

1 «inoutput» 1

**Figure 3.75: Define Signal Gateway**

— AUTOSAR CONFIDENTIAL —

«performs»

Define Signal Gateway

Communication Matrix::Tasks

Define PDU Gateway

*Task Definition* **Define PDU Gateway**

*Brief Description* Define the gateway for IPDUs

*Relation Type Related Element Mul. Note*

Performed by [System Engineer](#page-217-0) 1 In/out [Interaction Layer](#page-335-0) 1

**3.3.3.1.8 Define Signal Gateway**

330 of 520

1

«performs»

1

<span id="page-330-1"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Define Signal Gateway**

Performed by [System Engineer](#page-217-0) 1 In/out [Interaction Layer](#page-335-0) 1

**3.3.3.1.9 Define RTE Fan-out**

System Signal

*Task Definition* **Define RTE Fan-out**

1..\*

*Relation Type Related Element Mul. Note*

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* Define the Signal Gateway to describe the routing of signals and signal

**Table 3.155: Define Signal Gateway**

<span id="page-330-0"></span>Define RTE Fan-out

**Figure 3.76: Define RTE Fan-out**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* The RTE supports a "signal fan-out" where the same signal (System

Produces [Interaction Layer](#page-335-0) 1 Link of ISignals to System Signals

**Table 3.156: Define RTE Fan-out**

— AUTOSAR CONFIDENTIAL —

Communication Matrix::Tasks *Brief Description* Define RTE fan-out which are the relation between ISignals and

System Signal

destinations.

*Relation Type Related Element Mul. Note*

Performed by [System Engineer](#page-217-0) 1 Consumes [System Signal](#page-317-1) 1..\*

331 of 520

«input» «output»

1 «performs»

groups from one Physical Channel to another Physical Channel.

System Engineer

Interaction Layer

Document ID 068: AUTOSAR\_TR\_Methodology

1

Signal) is sent in different IPdus to multiple receivers. The Pdu Router supports the "PDU fan-out" where the same IPdu is sent to multiple

Communication Matrix::Tasks

AUTOSAR CP Release 4.3.1

**3.3.3.1.10 Define Transformation Technology**

+ISignals 1

> Define Transformation Technology

1

«performs»

Interaction Layer Serializer Transformer

**Figure 3.77: Define Transformation Technology**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

*Description* This task defines the transformer for serialization. In general, there are

**Table 3.157: Define Transformation Technology**

Define E2E Transformer Technology

«input»

Interaction Layer E2E Transformer

**Figure 3.78: Define E2E Transformer Technology**

— AUTOSAR CONFIDENTIAL —

System Engineer

 «output» +E2ETransformerTechnology

1

Document ID 068: AUTOSAR\_TR\_Methodology

1

«performs»

serialization based on Implementation data types.

Communication Matrix::Tasks

<span id="page-331-0"></span>«output»

two possibilities: serialization based on network representation and

+SerializerTransformerTechnology

1

1 SerializerTransformerTechnology:

System Engineer

«input»

*Task Definition* **Define Transformation Technology**

*Brief Description* Define the transformer for serialization.

*Relation Type Related Element Mul. Note*

Consumes [Interaction Layer](#page-335-0) 1 ISignals:

[former](#page-337-0)

**3.3.3.1.11 Define E2E Transformer Technology**

+ISignals 1

332 of 520

Performed by [System Engineer](#page-217-0) 1

Produces [Serializer Trans-](#page-337-0)

<span id="page-332-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Define E2E Transformer Technology**

*Brief Description* Define the E2E transformer technology.

Consumes [Interaction Layer](#page-335-0) 1 ISignals:

*Relation Type Related Element Mul. Note*

Performed by [System Engineer](#page-217-0) 1

**3.3.3.1.12 Define Transformation Chain**

Serializer Transformer

1

Custom Transformer

0..1

*Task Definition* **Define Transformation Chain**

*Relation Type Related Element Mul. Note*

[former](#page-337-0)

[former](#page-430-3)

Produces [Interaction Layer](#page-335-0) 1 TransformationChain:

Performed by [System Engineer](#page-217-0) 1 Consumes [Serializer Trans-](#page-337-0)

Consumes [E2E Transformer](#page-338-3) 0..1

Consumes [Custom Trans-](#page-430-3)

333 of 520

«input»

«input»

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

Communication Matrix::Tasks

Produces [E2E Transformer](#page-338-3) 1 E2ETransformerTechnology:

**Table 3.158: Define E2E Transformer Technology**

Define Transformation Chain

1 «performs» System Engineer

+TransformationChain

E2E Transformer Interaction Layer

**Figure 3.79: Define Transformation Chain**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

Transformer chain producing a set of DataTransformationSets.

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-332-1"></span>1

0..1

— AUTOSAR CONFIDENTIAL —

Communication Matrix::Tasks *Brief Description* Concatenate several transformers to a transformer chain. *Description* In this task the several Transformers are concatenated to a

0..1 «input» «output»

*Description* This task defines the E2E transformer technology.

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

Data Link Layer Interaction Layer Network Layer

+ length :Integer

<span id="page-333-0"></span>**3.3.3.2 Work Products**

**3.3.3.2.1 Communication Layers**

FibexElement

1

ARElement

*Deliverable* **Communication Layers**

*Brief Description* Communication Matrix

Aggregated by [System Descrip-](#page-304-0)

Aggregates [Data Link Layer](#page-335-1) 1 Aggregates [Interaction Layer](#page-335-0) 1

layers

*Relation Type Related Element Mul. Note*

[tion](#page-304-0)

«AtpUseMetaModelElement»

«SPEM\_Aggregation»

CoreCommunication::Frame

«AtpUseMetaModelElement»

Transformer::DataTransformationSet

*Kind* Delivered

334 of 520

+ frameLength :Integer

**Table 3.159: Define Transformation Chain**

Communication Layers

1

«SPEM\_Aggregation»

Pdu

0..1

«SPEM\_Aggregation»

CoreCommunication::NPdu

Document ID 068: AUTOSAR\_TR\_Methodology

Diagnostics Interaction Layer

0..1

«SPEM\_Aggregation»

«AtpUseMetaModelElement» «AtpUseMetaModelElement» «AtpUseMetaModelElement»

> CoreCommunication::DcmIPdu + diagPduType :DiagPduType

CoreCommunication:: IPdu

FibexElement

<span id="page-333-1"></span>ARElement

CoreCommunication::ISignal + dataTypePolicy :DataTypePolicyEnum + iSignalType :ISignalTypeEnum [0..1]

«AtpUseMetaModelElement»

CoreCommunication:: SystemSignal + dynamicLength :Boolean

**Figure 3.80: Communication Layers**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System:: Communication Matrix::Work products

*Description* It's a container for the description elements of the communication

0..1

— AUTOSAR CONFIDENTIAL —

+systemSignal 1

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[Timing](#page-296-1)

Identifiable

«AtpUseMetaModelElement»

[action Layer](#page-336-0)

[Communication](#page-342-0)

0..1

1

1

needed

CoreCommunication::PduTriggering

+pduTriggering 0..\*

«AtpUseMetaModelElement»

Channels to the communication connector ports for the individual

Because the triggering elements are aggregated as splitable elements within the Physical Channels it is possible to define them in an artifact

Document ID 068: AUTOSAR\_TR\_Methodology

«AtpUseMetaModelElement»

**Figure 3.81: Communication Matrix**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System:: Communication Matrix::Work products

*Description* Define the mapping of the triggering elements within the Physical

0..\*

1

— AUTOSAR CONFIDENTIAL —

separated from the Topology.

Identifiable

«atpVariation»

Identifiable CoreCommunication:: FrameTriggering

Consumed by [Set System Root](#page-287-2) 1 Only the reference to the artifact is

<span id="page-334-0"></span>Communication Matrix

«atpVariation» +iSignalTriggering

0..\*

**Table 3.160: Communication Layers**

Aggregates [Diagnostics Inter-](#page-336-0)

Consumed by [Define System](#page-296-1)

Consumed by [Extract the ECU](#page-342-0)

**3.3.3.2.2 Communication Matrix**

CoreCommunication::ISignalTriggering

*Artifact* **Communication Matrix**

*Kind* AUTOSAR XML

Aggregated by [System Descrip-](#page-304-0)

Produced by [Define Communi-](#page-323-1)

Use meta model element FrameTriggering 1

ECUs.

*Relation Type Related Element Mul. Note*

[tion](#page-304-0)

[cation Matrix](#page-323-1)

*Brief Description*

335 of 520

Aggregates [Network Layer](#page-337-1) 0..1

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

**Table 3.161: Communication Matrix**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System:: Communication Matrix::Work products

CanIf, LinIf) belong to the Data Link Layer.

<span id="page-335-0"></span>**Table 3.162: Data Link Layer**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System:: Communication Matrix::Work products

*Description* Describes the Signals of the Interaction Layer covering the COM

1

— AUTOSAR CONFIDENTIAL —

between nodes in a network.

*Brief Description* Describes the Signals of the Interaction Layer.

*Relation Type Related Element Mul. Note*

[Layers](#page-333-1)

[out](#page-330-0)

[DUs](#page-326-0)

1

<span id="page-335-1"></span>channels. This definition belongs to the Data Link Layer. The Data Link Layer provides the functional and procedural means to transfer data between network entities. This layer is used to transmit data passed by

Signals. The Interaction Layer packs one or more signals into assigned COM I-Pdus and passes them to the underlying layer for transfer

1 Link of ISignals to System Signals

1 Secured PDUs: Secured IPdu that

supplemented by additional Authentication Information.

contains payload of an Authentic IPdu

Document ID 068: AUTOSAR\_TR\_Methodology

an upper layer (PduR, Tp) between adjacent network nodes. In AUTOSAR the Drivers (FrDrv, CanDrv, LinDrv) and Interfaces (FrIf,

*Brief Description* Describes the frames that are used in the Data Link Layer *Description* Describes the layout of frames to be sent over communication

Use meta model element ISignalTriggering 1 Use meta model element PduTriggering 1

**3.3.3.2.3 Data Link Layer**

*Artifact* **Data Link Layer**

*Kind* AUTOSAR XML

Aggregated by [Communication](#page-333-1)

*Artifact* **Interaction Layer**

*Kind* AUTOSAR XML

Aggregated by [Communication](#page-333-1)

Produced by [Define RTE Fan-](#page-330-0)

Produced by [Define Secured P](#page-326-0)

336 of 520

**3.3.3.2.4 Interaction Layer**

Produced by [Define Frames](#page-324-0) 1 Use meta model element Frame 1

*Relation Type Related Element Mul. Note*

[Layers](#page-333-1)

AUTOSAR CP Release 4.3.1

1 ISignals

1 ISignals:

1 ISignals:

attacks.

1

1

0..1

1

**Table 3.163: Interaction Layer**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System:: Communication Matrix::Work products

<span id="page-336-0"></span>0..1

**Table 3.164: Diagnostics Interaction Layer**

— AUTOSAR CONFIDENTIAL —

1 TransformationChain:

1 I-PDUs: Authentic IPdu that will be

secured against manipulation and replay

Document ID 068: AUTOSAR\_TR\_Methodology

*Relation Type Related Element Mul. Note*

[mation Chain](#page-332-1)

[Us](#page-325-0)

[way](#page-329-0)

[DUs](#page-326-0)

[Gateway](#page-330-1)

[former Technology](#page-332-0)

[mation Technology](#page-331-0)

[Management](#page-328-0)

tionSet

Produced by [Define Signal PD](#page-325-0)

Produced by [Define Transfor-](#page-332-1)

In/out [Define PDU Gate-](#page-329-0)

In/out [Define Signal](#page-330-1)

Consumed by [Define E2E Trans-](#page-332-0)

Consumed by [Define Secured P](#page-326-0)

Consumed by [Define Transfor-](#page-331-0)

Consumed by [Define Network](#page-328-0)

Use meta model element DataTransforma-

**3.3.3.2.5 Diagnostics Interaction Layer**

*Brief Description*

*Artifact* **Diagnostics Interaction Layer**

*Relation Type Related Element Mul. Note*

[Layers](#page-333-1)

*Description* Collection of DCM IPDUs.

Produced by [Define TP](#page-327-0) 0..1 Use meta model element DcmIPdu 1

*Kind* AUTOSAR XML

Aggregated by [Communication](#page-333-1)

**3.3.3.2.6 Network Layer**

337 of 520

Consumed by [Define Frames](#page-324-0) 0..1

Consumed by [Define TP](#page-327-0) 0..1

Use meta model element IPdu 1 Use meta model element ISignal 1

<span id="page-337-1"></span>AUTOSAR CP Release 4.3.1

*Artifact* **Network Layer**

*Kind* AUTOSAR XML

Aggregated by [Communication](#page-333-1)

**3.3.3.2.7 Serializer Transformer**

*Kind*

338 of 520

Produced by [Define Network](#page-328-0)

Produced by [Define TP](#page-327-0) 1 Consumed by [Define Frames](#page-324-0) 0..1 Use meta model element NPdu 1

*Artifact* **Serializer Transformer**

Produced by [Define Transfor-](#page-331-0)

Consumed by [Define Transfor-](#page-332-1)

**3.3.3.2.8 E2E Transformer**

*Brief Description* Serialization of the input data

*Relation Type Related Element Mul. Note*

[mation Technology](#page-331-0)

[mation Chain](#page-332-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System:: Communication Matrix::Work products

*Description* Describes the PDUs of the Network Layer (N-PDUs and NM-PDUs). The Network Layer's main purposes are :

• the definition of NM-PDUs

• the segmentation and reassembly of I-PDUs and DCM I-PDUs

1 SerializerTransformerTechnology:

Document ID 068: AUTOSAR\_TR\_Methodology

that do not fit in one of the assigned N-PDUs

0..1

1

<span id="page-337-0"></span>**Table 3.165: Network Layer**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System:: Communication Matrix::Work products

*Description* This transformer performs the serialization of the input data. It is the first transformer in the transformer chain.

1

**Table 3.166: Serializer Transformer**

— AUTOSAR CONFIDENTIAL —

*Brief Description* Describes the PDUs of the Network Layer.

*Relation Type Related Element Mul. Note*

[Layers](#page-333-1)

[Management](#page-328-0)

<span id="page-338-3"></span>AUTOSAR CP Release 4.3.1

1 E2ETransformerTechnology:

ECU Extract

1 «SPEM\_Aggregation»

<span id="page-338-2"></span>ECU Extract of Topology

Document ID 068: AUTOSAR\_TR\_Methodology

«output»

*Artifact* **E2E Transformer**

Produced by [Define E2E Trans-](#page-332-0)

Consumed by [Define Transfor-](#page-332-1)

**3.3.4.1.1 Extract ECU Topology**

*Kind*

<span id="page-338-0"></span>**3.3.4 ECU Extract**

<span id="page-338-1"></span>**3.3.4.1 Tasks**

339 of 520

*Brief Description* E2E protection transformation

stream.

*Relation Type Related Element Mul. Note*

[former Technology](#page-332-0)

[mation Chain](#page-332-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System:: Communication Matrix::Work products

*Description* This transformer adds E2E protection related information to the data

0..1

**Table 3.167: E2E Transformer**

System Engineer ECU Integrator

0..1

«performs»

1..\* <sup>1</sup>

**Figure 3.82: Extract ECU Topology**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::EC

*Description* From the System or System Extract Topology, extract the topology for a

1..\*

— AUTOSAR CONFIDENTIAL —

*Brief Description* Extract the topology for a single ECU from the System Topology

Topology Extract ECU Topology

U Extract::Tasks

single ECU. *Relation Type Related Element Mul. Note*

[Topology](#page-350-0)

«input»

0..1

«performs»

System Description

0..1 «SPEM\_Aggregation»

*Task Definition* **Extract ECU Topology**

Performed by [ECU Integrator](#page-213-0) 0..1 Performed by [System Engineer](#page-217-0) 0..1 Consumes [Topology](#page-315-2) 1 Produces [ECU Extract of](#page-350-0)

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

System Engineer

0..1 «input»

«input»

**3.3.4.1.2 Generate or Adjust ECU Flat Map**

System Flat Map

Overall VFB System

VFB System

Partial Flat Map

U Extract::Tasks

*Task Definition* **Generate or Adjust ECU Flat Map**

*Relation Type Related Element Mul. Note*

[tem](#page-264-1)

Performed by [ECU Integrator](#page-213-0) 0..1 Performed by [System Engineer](#page-217-0) 0..1

Consumes [Overall VFB Sys-](#page-264-1)

340 of 520

«input» 0..1

«input»

<span id="page-339-0"></span>0..\*

**Table 3.168: Extract ECU Topology**

ECU Integrator

1 «inoutput» 1

Generate or Adjust ECU Flat Map

0..1

Extract ECU Extract

**Figure 3.83: Generate or Adjust ECU Flat Map**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::EC

*Brief Description* Generates and/or adjust the unique names of component prototypes

*Description* Generates and/or adjust the unique names of component prototypes

— AUTOSAR CONFIDENTIAL —

kept in the so-called ECU Flat Map.

and MCD display data in the scope of a single ECU.

always result in an ECU Flat Map with unique names.

and MCD display data in the scope of a single ECU. This information is

0..1 Used to set the upstream references in

case one starts from a complete system.

Document ID 068: AUTOSAR\_TR\_Methodology

The names can be generated according to some rules (e.g. from model elements of the VFB system), taken over from the System Flat Map, from partial Flat Maps, or be manually defined. The task shall

«performs» 0..1

«performs»

0..1

ECU Flat Map

1 «SPEM\_Aggregation»

AUTOSAR CP Release 4.3.1

from system level to ECU level.

0..1 Used to set the upstream references in case one starts from a system extract.

> with software components referring only to ECU internal information, they may be integrated into the ECU Flat Map directly, i.e. without needing the System Flat

> > • The instance refs used in a partial flat map must be taken over and adjusted to the context ECU

• Name conflicts have to be resolved if several partial flat

maps are merged.

*Relation Type Related Element Mul. Note*

[tract](#page-265-1)

Consumes [VFB System Ex-](#page-265-1)

In/out [ECU Flat Map](#page-353-0) 1

**3.3.4.1.3 Flatten Software Composition**

ECU Flat Map

Mapping of Software Components to ECUs 1

1

1

1..\*

System Description Root

Element

Data Mapping

341 of 520

Consumes [System Flat Map](#page-319-1) 0..1 Take over definitions of unique names

Consumes [Partial Flat Map](#page-384-0) 0..\* If Partial Flat Maps were delivered along

**Table 3.169: Generate or Adjust ECU Flat Map**

1

«performs»

System Engineer

«input»

«input»

«input»

«input»

0..1

Overall VFB System VFB System Extract

«input» 0..1

**Figure 3.84: Flatten Software Composition**

— AUTOSAR CONFIDENTIAL —

«input»

Map.

Extract.

ECU Integrator

1

Flatten Software Composition

«output»

«output»

0..1

«performs»

ECU Extract of VFB System

> ECU Extract of Data Mapping

Document ID 068: AUTOSAR\_TR\_Methodology

1

<span id="page-341-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Flatten Software Composition**

*Relation Type Related Element Mul. Note*

[to ECUs](#page-312-1)

Performed by [System Engineer](#page-217-0) 1 Performed by [ECU Integrator](#page-213-0) 0..1 Consumes [ECU Flat Map](#page-353-0) 1 Consumes [Mapping of Soft-](#page-312-1)

Consumes [System Descrip-](#page-310-1)

Consumes [Overall VFB Sys-](#page-264-1)

Consumes [VFB System Ex-](#page-265-1)

Produces [ECU Extract of](#page-350-1)

Produces [ECU Extract of VF](#page-349-0)

342 of 520

Consumes [Data Mapping](#page-312-2) 1..\*

[tem](#page-264-1)

[tract](#page-265-1)

[Data Mapping](#page-350-1)

[B System](#page-349-0)

U Extract::Tasks *Brief Description* Extract and flatten the ECU Software Composition.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::EC

*Description* Generate the complete software composition in an ECU by copying

the new component structure.

[ware Components](#page-312-1)

[tion Root Element](#page-310-1)

ComponentPrototypes from the VFB description into a flat

Flat representation means, that all compositions are removed and a "flat" set of ComponetPrototypes is generated. Due to the replication of ComponentPrototypes new names have to be generated for those. These can be predefined in the FlatMap which is an input to this task.

The ECU Extract of Data Mapping is also created by this task, as the references to the Data Prototypes need to be created with respect to

system.

system extract.

1 find the top level composition

0..1 Read relevant elements starting from

0..1 Read relevant elements starting from

VFB Top Level System Composition in case transformation starts with the full

VFB Top Level System Composition in case transformation starts from the

Document ID 068: AUTOSAR\_TR\_Methodology

representation (still without service components).

1

1

1

**Table 3.170: Flatten Software Composition**

— AUTOSAR CONFIDENTIAL —

AUTOSAR CP Release 4.3.1

ECU Integrator

«output»

1..\*

ECU Extract for Communication

ECU Extract

1 «SPEM\_Aggregation»

**3.3.4.1.4 Extract the ECU Communication**

VFB System

1

Mapping of Software Components to ECUs

System Signal Group

0..\*

0..\*

*Task Definition* **Extract the ECU Communication**

*Relation Type Related Element Mul. Note*

[Layers](#page-333-1)

[to ECUs](#page-312-1)

[Group](#page-318-1)

[Communication](#page-351-0)

[ware Components](#page-312-1)

Performed by [ECU Integrator](#page-213-0) 1 Performed by [System Engineer](#page-217-0) 1

Consumes [System Signal](#page-317-1) 0..\*

Consumes [Communication](#page-333-1)

Consumes [Mapping of Soft-](#page-312-1)

Consumes [System Signal](#page-318-1)

Produces [ECU Extract for](#page-351-0)

343 of 520

U Extract::Tasks

*Brief Description* The limited-scope communication matrices for an ECU to

*Description* The limited-scope communication matrices for an ECU to

«input»

«input»

1 «input»

«input»

System Signal

System Engineer

<span id="page-342-0"></span>Communication Layers

**Figure 3.85: Extract the ECU Communication**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::EC

communicate on all networks on which it is directly connected.

communicate on all networks on which it is directly connected.

Mapping.

Document ID 068: AUTOSAR\_TR\_Methodology

1

1

0..\*

1..\*

Consumes [VFB System](#page-262-0) 1 Need as input in order to set up the Data

**Table 3.171: Extract the ECU Communication**

— AUTOSAR CONFIDENTIAL —

1

Extract the ECU Communication

«input»

1

«performs»

1

«performs»

AUTOSAR CP Release 4.3.1

ECU Extract

ECU Extract of System Timing

Document ID 068: AUTOSAR\_TR\_Methodology

0..1

«SPEM\_Aggregation»

**3.3.4.1.5 Extract the ECU Timing Model**

System Description

System Timing

*Brief Description*

344 of 520

*Task Definition* **Extract ECU System Timing**

*Relation Type Related Element Mul. Note*

Performed by [ECU Integrator](#page-213-0) 0..1 Performed by [System Engineer](#page-217-0) 0..1 Consumes [System Timing](#page-320-2) 1 Produces [ECU Extract of](#page-351-1)

0..\*

«SPEM\_Aggregation»

System Engineer ECU Integrator

0..1

«performs»

1 «input»

U Extract::Tasks

[System Timing](#page-351-1)

Extract ECU System Timing

**Figure 3.86: Extract the ECU System Timing Model**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::EC

*Description* Extract the System Timing Model for a particular ECU from the model for a complete system or system extract.

1

**Table 3.172: Extract ECU System Timing**

— AUTOSAR CONFIDENTIAL —

0..1

<span id="page-343-0"></span>«output» <sup>1</sup>

«performs»

AUTOSAR CP Release 4.3.1

ECU Extract

**3.3.4.1.6 Extract the ECU System Variant Model**

0..\*

0..\*

«SPEM\_Aggregation»

Predefined Variant

0..\* «SPEM\_Aggregation»

*Task Definition* **Extract ECU System Variant Model**

*Relation Type Related Element Mul. Note*

[Set](#page-202-0)

[Set](#page-206-1)

Performed by [ECU Integrator](#page-213-0) 0..1 Performed by [System Engineer](#page-217-0) 0..1

Consumes [Predefined Variant](#page-207-0) 0..\*

Consumes [Evaluated Variant](#page-202-0)

Consumes [Postbuild Variant](#page-206-1)

U Extract::Tasks

0..\*

«SPEM\_Aggregation» 0..\*

«input»

System Constant Value Set

0..\*

«SPEM\_Aggregation»

System Description

*Brief Description*

345 of 520

System Engineer ECU Integrator

0..1

«performs»

Postbuild Variant Set

**Figure 3.87: Extract the ECU System Variant Model**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::EC

*Description* Extract the global model elements (ARElements) that are used to

• System Constant Value Set

0..\*

0..\*

— AUTOSAR CONFIDENTIAL —

ECU scope. This applies to:

• Postbuild Variant Set • Predefined Variant • Evaluated Variant Set

0..\* «input»

«input»

<span id="page-344-0"></span>Evaluated Variant Set

0..\*

«input»

Extract ECU System

describe variants from system or system extract scope to a particular

They are transformed as far as they are needed into the ECU Extract.

Document ID 068: AUTOSAR\_TR\_Methodology

«output»

0..1

«performs»

Variant Model ECU Extract of System

1

Variant Model

0..1

«SPEM\_Aggregation»

AUTOSAR CP Release 4.3.1

<span id="page-345-0"></span>ECU Extract of Rapid Prototyping Scenario

Document ID 068: AUTOSAR\_TR\_Methodology

0..1

«SPEM\_Aggregation»

ECU Extract

«output» 1

*Relation Type Related Element Mul. Note*

[Model](#page-352-0)

**3.3.4.1.7 Extract ECU Rapid Prototyping Scenario**

[Value Set](#page-210-1)

[System Variant](#page-352-0)

0..\*

1

Extract ECU Rapid Prototyping

0..1

«performs»

Scenario

**Figure 3.88: Extract ECU Rapid Prototyping Scenario**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::EC

1

1

**Table 3.174: Extract ECU Rapid Prototyping Scenario**

— AUTOSAR CONFIDENTIAL —

*Description* From the System Rapid Prototyping Scenario extract the entities

relevant for the single ECU.

ECU Integrator System System Engineer

0..1

«performs»

«input»

*Task Definition* **Extract ECU Rapid Prototyping Scenario**

U Extract::Tasks *Brief Description* Extracts the ECU Rapid Prototyping Scenario

*Relation Type Related Element Mul. Note*

[Scenario](#page-322-3)

[Scenario](#page-354-3)

[Rapid Prototyping](#page-354-3)

Performed by [ECU Integrator](#page-213-0) 0..1 Performed by [System Engineer](#page-217-0) 0..1

Consumes [Rapid Prototyping](#page-322-3)

Produces [ECU Extract of](#page-354-3)

346 of 520

**Table 3.173: Extract ECU System Variant Model**

Consumes [System Constant](#page-210-1)

Produces [ECU Extract of](#page-352-0)

Description

1

Rapid Prototyping Scenario

0..1

«SPEM\_Aggregation»

AUTOSAR CP Release 4.3.1

ECU Extract

<span id="page-346-1"></span>**Figure 3.89: ECU Extract**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::EC

*Brief Description* A version of the System Description, with information pertaining to a

*Description* A deliverable used to describe the ECU specific view on the System

A timing model is optionally included.

1 «SPEM\_Aggregation»

ECU Extract of System Timing

U Extract::Work products

single ECU.

Configuration.

*Relation Type Related Element Mul. Note*

[Element](#page-349-1)

0..1

«SPEM\_Aggregation»

ECU Extract Root Element

ECU Extract of Rapid Prototyping Scenario

Description. The ECU Extract is fully decomposed and contains only Atomic Software Components.It is the basis for setting up the ECU

This deliverable may contain variation points in its XML artifacts which need to be bound for the ECU. If such variation points are present, the ECU extract may optionally include Predefined Variants in order to predefine variants for later selection and an Evaluated Variant Set (this

This deliverable corresponds to the system description with the system

Document ID 068: AUTOSAR\_TR\_Methodology

is expressed by artifact ECU Extract of System Variant Model).

category "ECU\_EXTRACT" (see [TPS\_SYST\_01003]).

1

— AUTOSAR CONFIDENTIAL —

0..1 «SPEM\_Aggregation»

> ECU Extract of VFB System

0..1

1

«SPEM\_Aggregation»

«SPEM\_Aggregation» 1

«SPEM\_Aggregation»

ECU Extract of Topology

ECU Extract of System Variant Model

<span id="page-346-0"></span>**3.3.4.2 Work Products**

**3.3.4.2.1 ECU Extract**

ECU Extract for Communication

1

1 «SPEM\_Aggregation»

«SPEM\_Aggregation» 1

«SPEM\_Aggregation»

ECU Flat Map

*Deliverable* **ECU Extract**

*Kind* Delivered

347 of 520

Aggregates [ECU Extract Root](#page-349-1)

ECU Extract of Data Mapping

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[Communication](#page-351-0)

[Data Mapping](#page-350-1)

[Topology](#page-350-0)

[B System](#page-349-0)

[Scenario](#page-354-3)

[Model](#page-352-0)

[tract](#page-88-2)

[tem](#page-76-0)

[nostics](#page-447-1)

[dog Manager](#page-442-1)

[Component](#page-451-1)

[Ecu Configuration](#page-433-1)

[Variant](#page-432-1)

Produced by [Develop System](#page-75-0) 1..\* Consumed by [Configure Com](#page-453-0) 1 Consumed by [Configure Debug](#page-457-0) 1 Consumed by [Configure Diag-](#page-447-1)

Consumed by [Configure ECUC](#page-437-0) 1

Consumed by [Configure Watch-](#page-442-1)

Consumed by [Connect Service](#page-451-1)

Consumed by [Define Integration](#page-432-1)

Consumed by [Generate Base](#page-433-1)

348 of 520

[Rapid Prototyping](#page-354-3)

[System Variant](#page-352-0)

[System Timing](#page-351-1)

1

1

1

1

0..1

0..1

0..1

1

1..\*

Consumed by [Configure NvM](#page-445-1) 1 Application software requirements for

Consumed by [Configure RTE](#page-441-0) 1 Elements of the System Description and

1

1

— AUTOSAR CONFIDENTIAL —

1 Application software requirements for

NvM, especially SwcServiceDependency

VFB Description are referred by the RTE

Optional Input: ECU Extract of System Timing, e.g. execution order constraints.

1 Application software requirements for

1 Find the ports on the application side to

be connected to the Service Component.

Document ID 068: AUTOSAR\_TR\_Methodology

SwcServiceDependency and

diagnostics, especially SwcServiceDependency and

ServiceNeeds.

and ServiceNeeds.

configuration.

WdgM, especially

ServiceNeeds.

Aggregates [ECU Extract for](#page-351-0)

Aggregates [ECU Extract of](#page-350-1)

Aggregates [ECU Extract of](#page-350-0)

Aggregates [ECU Extract of VF](#page-349-0)

Aggregates [ECU Extract of](#page-351-1)

Aggregates [ECU Extract of](#page-352-0)

Produced by [Generate ECU Ex-](#page-88-2)

Produced by [Develop Sub-Sys-](#page-76-0)

Aggregates [ECU Flat Map](#page-353-0) 1 Aggregates [ECU Extract of](#page-354-3)

AUTOSAR CP Release 4.3.1

Software Components on this ECU and

the relevant parts of the system

1 Meth.bindingTime = LinkTime

CodeGenerationTime

0..1 Application software requirements for

0..1 The ECU Flat Map can be used to define references to variables and parameters

> Furthermore, the ECU Extract can be used to find the relevant software

0..1 Input information about the Service Ports and Service Dependencies of the

0..1 Needed to set up links to the elements of

Document ID 068: AUTOSAR\_TR\_Methodology

which are later visible in A2L.

components.

software components.

the ECU extract.

NvM, especially SwcServiceDependency and ServiceNeeds. Input in case atomic software components are available.

The ECU Flat Map is also an input. Meth.bindingTime = SystemDesignTime

description.

1 Meth.bindingTime =

*Relation Type Related Element Mul. Note*

[Postbuild Dataset](#page-475-1)

[Prebuild Dataset](#page-470-1)

[ECU Configuration](#page-434-1)

[for ECU](#page-105-3)

[figuration](#page-106-2)

[figuration](#page-110-1)

[Management](#page-444-0)

[tion Model](#page-464-0)

[Component](#page-449-0)

[Configure Trans-](#page-459-1)

[ing](#page-435-1)

[former](#page-459-1)

Consumed by [Generate RTE](#page-475-1)

Consumed by [Generate RTE](#page-470-1)

Consumed by [Generate Updated](#page-434-1)

Consumed by [Integrate Software](#page-105-3)

Consumed by [Prepare ECU Con-](#page-106-2)

Consumed by [Update ECU Con-](#page-110-1)

Consumed by [Configure Mode](#page-444-0)

Consumed by [Create MC Func-](#page-464-0)

Consumed by [Create Service](#page-449-0)

Consumed by [Define ECU Tim-](#page-435-1)

**3.3.4.2.2 ECU Extract Root Element**

349 of 520

Consumed by [Generate RTE](#page-466-0) 1 Find the VFB description of all Atomic

1

1

1

1

1

**Table 3.175: ECU Extract**

— AUTOSAR CONFIDENTIAL —

<span id="page-349-1"></span>AUTOSAR CP Release 4.3.1

*Artifact* **ECU Extract Root Element**

*Relation Type Related Element Mul. Note*

[per](#page-374-0)

*Deliverable* **ECU Extract of VFB System**

Aggregated by [ECU Extract](#page-346-1) 1 Consumed by [Generate Rapid](#page-374-0)

Use meta model element System 1

**3.3.4.2.3 ECU Extract of VFB System**

*Kind* Delivered *Extends* [VFB System](#page-262-0)

*Kind* AUTOSAR XML

*Extends* System

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::EC

<span id="page-349-0"></span>1

**Table 3.176: ECU Extract Root Element**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::EC

*Brief Description* Contains the complete software composition in an ECU, copied from

*Description* Contains the complete software composition in an ECU, copied from

compositions have been removed and a "flat" set of

1

1

1

**Table 3.177: ECU Extract of VFB System**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

which are put into the top level composition of the ECU.

the VFB description into a flat representation, it is still without service

the VFB description into a flat representation, that means it is still without service components. Flat representation means, that all

ComponentPrototypes was generated (including their connectors)

U Extract::Work products

components.

*Relation Type Related Element Mul. Note*

[per](#page-374-0)

[Composition](#page-341-0)

tionPrototype

[Prototyping Wrap-](#page-374-0)

Aggregated by [ECU Extract](#page-346-1) 1 Produced by [Flatten Software](#page-341-0)

Consumed by [Generate Rapid](#page-374-0)

Use meta model element RootSwComposi-

**3.3.4.2.4 ECU Extract of Data Mapping**

350 of 520

U Extract::Work products

*Description* Extract of the System root element for a specific ECU.

[Prototyping Wrap-](#page-374-0)

<span id="page-350-1"></span>AUTOSAR CP Release 4.3.1

*Artifact* **ECU Extract of Data Mapping**

*Relation Type Related Element Mul. Note*

[Composition](#page-341-0)

Aggregated by [ECU Extract](#page-346-1) 1 Produced by [Flatten Software](#page-341-0)

Use meta model element DataMapping 1

*Artifact* **ECU Extract of Topology**

Aggregated by [ECU Extract](#page-346-1) 1 Produced by [Extract ECU Topol-](#page-338-2)

Use meta model element EcuInstance 1

**3.3.4.2.6 ECU Extract for Communication**

351 of 520

*Relation Type Related Element Mul. Note*

[ogy](#page-338-2)

Cluster

*Kind* AUTOSAR XML

**3.3.4.2.5 ECU Extract of Topology**

*Kind* AUTOSAR XML

Use meta model element Communication

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::EC

*Description* ECU extract of the mapping of data prototypes from the (flattened) VFB

**Table 3.178: ECU Extract of Data Mapping**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::EC

1..\*

1

**Table 3.179: ECU Extract of Topology**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

U Extract::Work products *Brief Description* A view of the topology centered around a single ECU. *Description* A view of the topology centered around a single ECU.

<span id="page-350-0"></span>1

U Extract::Work products

description to System Signals.

<span id="page-351-0"></span>AUTOSAR CP Release 4.3.1

*Artifact* **ECU Extract for Communication**

*Kind* AUTOSAR XML

*Relation Type Related Element Mul. Note*

[Communication](#page-342-0)

Aggregated by [ECU Extract](#page-346-1) 1 Produced by [Extract the ECU](#page-342-0)

Use meta model element FibexElement 1

**3.3.4.2.7 ECU Extract of System Timing**

*Kind* AUTOSAR XML

Produced by [Extract ECU Sys-](#page-343-0)

Consumed by [Define ECU Tim-](#page-435-1)

*Brief Description*

352 of 520

*Artifact* **ECU Extract of System Timing**

*Relation Type Related Element Mul. Note*

[ing](#page-435-1)

[tem Timing](#page-343-0)

Aggregated by [ECU Extract](#page-346-1) 0..1

Use meta model element SystemTiming 1

**3.3.4.2.8 ECU Extract of System Variant Model**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::EC

It is extracted from these system artifacts:

<span id="page-351-1"></span>1..\*

**Table 3.180: ECU Extract for Communication**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::EC

1

0..1

**Table 3.181: ECU Extract of System Timing**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

U Extract::Work products

*Description* The extract of the System Timing for a particular ECU.

for communication with respect to a single ECU. It provides all information needed to let the ECU communicate on all networks on

*Brief Description* A version of the System Communication Matrix work product, with information pertaining to a single ECU. *Description* This artifact represents an extract of the System Description elements

U Extract::Work products

which it is directly connected.

• System Signal(s)

• Communication Matrix • Communication Layers

• System Signal Group(s)

<span id="page-352-0"></span>AUTOSAR CP Release 4.3.1

*Deliverable* **ECU Extract of System Variant Model**

*Description* An extract of the System artifacts

*Relation Type Related Element Mul. Note*

[Set](#page-202-0)

[Set](#page-206-1)

[per](#page-374-0)

[Value Set](#page-210-1)

[tem Variant Model](#page-344-0)

[Prototyping Wrap-](#page-374-0)

Aggregated by [ECU Extract](#page-346-1) 0..1

Aggregates [Predefined Variant](#page-207-0) 0..\*

Aggregates [Evaluated Variant](#page-202-0)

Aggregates [Postbuild Variant](#page-206-1)

Aggregates [System Constant](#page-210-1)

Produced by [Extract ECU Sys-](#page-344-0)

Consumed by [Generate Rapid](#page-374-0)

**3.3.4.2.9 ECU Flat Map**

353 of 520

*Brief Description*

*Kind* Delivered

U Extract::Work products

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::EC

• System Constant Value Set

It contains only the elements relevant for a particular ECU.

0..\*

0..\*

0..\*

1

0..1

**Table 3.182: ECU Extract of System Variant Model**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

• Postbuld Variant Set • Predefined Variant • Evaluated Variant Set

AUTOSAR CP Release 4.3.1

*Artifact* **ECU Flat Map**

*Kind* AUTOSAR XML

Consumed by [Flatten Software](#page-341-0)

Consumed by [Generate Local M](#page-462-1)

Consumed by [Generate Rapid](#page-374-0)

Consumed by [Provide RTE Cali-](#page-431-2)

Use meta model element FlatInstanceDe-

354 of 520

*Relation Type Related Element Mul. Note*

[per](#page-374-0)

scriptor

**3.3.4.2.10 ECU Extract of Rapid Prototyping Scenario**

[ECU Flat Map](#page-339-0)

[Composition](#page-341-0)

[C Data Support](#page-462-1)

[bration Dataset](#page-431-2)

[Prototyping Wrap-](#page-374-0)

Aggregated by [ECU Extract](#page-346-1) 1 In/out [Generate or Adjust](#page-339-0)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::EC

*Description* The flat map is a list of elements, each element represents exactly one

Resolve name conflicts when flattening VFB software compositions; provide unique names for measurement and calibration data.

node (e.g. a component instance or data element) of the instance tree of a software system. The purpose of this element is to map the various nested representations of this instance to a flat representation and assign a unique name to it. The name will be unique in the scope of a single ECU. (Note that additional alias names can be defined via

• Specify the display name of a data object for measurement and calibration. This serves as an input for the calibration support which is produced by the RTE generator. The RTE generator needs to find the attributes assigned to these data via the

prototype in the ECU extract of the system description. This

• Assign initial values to calibration parameters as input for the

1 Meth.bindingTime = SystemDesignTime

A2L generator has to process an MC Function Model that relates to data in the

Document ID 068: AUTOSAR\_TR\_Methodology

ECU Flat Map.

• Specify a unique name for an instance of a component

information is needed to set up the ECU extract.

1

1

1

1

1

Consumed by [Generate A2L](#page-477-0) 0..1 The ECU Flat Map is needed in case the

**Table 3.183: ECU Flat Map**

— AUTOSAR CONFIDENTIAL —

*Brief Description* Mapping of instance names to nested model elements. Use cases:

<span id="page-353-0"></span>U Extract::Work products

artifact Alias Name Set.)

attached references.

RTE generator.

Use cases:

<span id="page-354-3"></span>AUTOSAR CP Release 4.3.1

*Artifact* **ECU Extract of Rapid Prototyping Scenario**

[Prototyping Sce-](#page-345-0)

[totyping Scenario](#page-479-1)

[Prototyping Wrap-](#page-374-0)

*Relation Type Related Element Mul. Note*

[nario](#page-345-0)

[per](#page-374-0)

of the relevant meta-model elements refer to [\[6\]](#page-15-5).

<span id="page-354-2"></span>**3.4.1.1 Define Software Component Internal Behavior**

Aggregated by [ECU Extract](#page-346-1) 0..1

*Kind* AUTOSAR XML

Produced by [Extract ECU Rapid](#page-345-0)

In/out [Refine Rapid Pro-](#page-479-1)

Consumed by [Generate Rapid](#page-374-0)

<span id="page-354-0"></span>**3.4 Software Component**

VFB Atomic Software Component

1

VFB AUTOSAR Standard Package

0..1

«input»

«input»

<span id="page-354-1"></span>**3.4.1 Tasks**

355 of 520

U Extract::Work products *Brief Description* Description of the (required) bypass points in the ECU. *Description* Description of the (required) bypass points in the ECU.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::EC

1

1

1

**Table 3.184: ECU Extract of Rapid Prototyping Scenario**

This chapter contains the definition of work products and tasks used for the development of a single software component against a given VFB description. For the definition

> Define Atomic Software Component Internal Behavior

**Figure 3.90: Define Software Component Internal Behavior**

— AUTOSAR CONFIDENTIAL —

Software Component Designer

«performs»

Software Component Developer

0..1

«performs»

«output» 1

Software Component Internal

Document ID 068: AUTOSAR\_TR\_Methodology

Behavior

<span id="page-355-1"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Define Atomic Software Component Internal Behavior**

AtomicSoftwareComponentType

*Brief Description* Define the InternalBehavior in relation to a given

*Description* Define the InternalBehavior in relation to a given

variables, etc.

[nent Designer](#page-215-0)

[nent Developer](#page-216-0)

[ware Component](#page-271-1)

[Standard Package](#page-268-1)

[nent Internal Be-](#page-378-1)

[havior](#page-378-1)

Software Component Internal

0..\*

1

«input»

«input»

Behavior

356 of 520

VFB System

Tasks

*Relation Type Related Element Mul. Note*

Performed by [Software Compo-](#page-215-0)

Performed by [Software Compo-](#page-216-0)

Consumes [VFB Atomic Soft-](#page-271-1)

Consumes [VFB AUTOSAR](#page-268-1)

Produces [Software Compo-](#page-378-1)

<span id="page-355-0"></span>**3.4.1.2 Define Partial Flat Map**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

1

0..1

1

1

**Table 3.185: Define Atomic Software Component Internal Behavior**

Software Component Designer

0..1

«performs»

0..1

«performs»

Define Partial Flat Map

**Figure 3.91: Define Partial Flat Map**

— AUTOSAR CONFIDENTIAL —

AtomicSoftwareComponentType so that an RTE API can be generated. This includes the definition of Runnables, RTE Events, Inter-Runnable

> 0..1 Use standardized elements (e.g. Data Types) as blueprints (as far as

> > elements of the actual project.

Software Component Developer

«output» 1

Partial Flat Map

Document ID 068: AUTOSAR\_TR\_Methodology

applicable) to create the corresponding

<span id="page-356-1"></span>AUTOSAR CP Release 4.3.1

• Refer to parameters and variables in port interfaces and their data

• In order to define unique names, also other the component

0..\* Refer to parameter and variables defined in the Internal Behavior of one or more

Atomic Software Components.

Software Component Timing

Document ID 068: AUTOSAR\_TR\_Methodology

definitions not in the scope of the partial flat map might be checked. • Set a link to the context of the Flat Map, e.g. a VFB Composition.

*Task Definition* **Define Partial Flat Map**

Performed by [Software Compo-](#page-215-0)

Performed by [Software Compo-](#page-216-0)

Consumes [Software Compo-](#page-378-1)

Produces [Partial Flat Map](#page-384-0) 1

<span id="page-356-0"></span>**3.4.1.3 Define Software Component Timing**

Software Component Internal Behavior

1

0..1

«input»

VFB Timing

357 of 520

*Brief Description*

Tasks

*Relation Type Related Element Mul. Note*

Components.

[nent Designer](#page-215-0)

[nent Developer](#page-216-0)

[nent Internal Be-](#page-378-1)

[havior](#page-378-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

*Description* Define a Partial Flat Map for an intended delivery of Atomic Software

Consumes [VFB System](#page-262-0) 1 Various parts of a given VFB system will

**Table 3.186: Define Partial Flat Map**

Software Component Developer

«output» 1

Define Software Component

**Figure 3.92: Define Software Component Timing**

— AUTOSAR CONFIDENTIAL —

Timing

«input» «performs»

0..1

0..1

be used as input:

types.

<span id="page-357-1"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Define Software Component Timing**

Tasks

*Relation Type Related Element Mul. Note*

[havior](#page-378-1)

[nent Timing](#page-382-2)

Define SymbolProps for Types

«performs»

Consumes [VFB Timing](#page-285-2) 0..1

[nent Developer](#page-216-0)

[nent Internal Be-](#page-378-1)

Performed by [Software Compo-](#page-216-0)

Consumes [Software Compo-](#page-378-1)

Produces [Software Compo-](#page-382-2)

<span id="page-357-0"></span>**3.4.1.4 Define SymbolProps for Types**

358 of 520

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

*Brief Description* Define SWCTiming (TimingDescription and TimingConstraints) for the

for all Atomic Software Components in the

1

1

1

**Table 3.187: Define Software Component Timing**

«output»

**Figure 3.93: Define SymbolProps for Types**

— AUTOSAR CONFIDENTIAL —

«output» +symbolProps

Software Component Developer

CompositionSWComponentType.

*Description* Define SWCTiming (TimingDescription and TimingConstraints) of a

Internal Behavior (RunnableEntities) of a Software Component

software component. A software component can either be of type AtomicSWComponentType or CompositionSWComponentType.

In the former case, the task allows to describe timing description and constraints for the InternalBehavior of the AtomicSWComponentType.

In the latter case, timing descriptions and constraints can be defined

VFB Atomic Software Component

+symbolProps 0..\*

VFB Types

Document ID 068: AUTOSAR\_TR\_Methodology

0..\*

<span id="page-358-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Define SymbolProps for Types**

Tasks

code.

*Relation Type Related Element Mul. Note*

[nent Developer](#page-216-0)

[ware Component](#page-271-1)

Performed by [Software Compo-](#page-216-0)

Produces [VFB Atomic Soft-](#page-271-1)

359 of 520

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

*Brief Description* Define SymbolProps for types in order to resolve name conflicts in the

code as well as in certain header file names).

components without changing the VFB model.

Produces [VFB Types](#page-279-1) 0..\* symbolProps: The symbolProps attribute

**Table 3.188: Define SymbolProps for Types**

— AUTOSAR CONFIDENTIAL —

1

software component types and/or implementation data types (in the

This task is used to resolve name conflicts between different software

0..\* symbolProps: The symbolProps attribute redefines the software component type name used in the code of the RTE. This resolves name clashes among different software component types designed accidentally with the same shortName.

Note that this output is a splitable

Note that this output is a splitable

changing the VFB model.

element, so it can be added later without

Document ID 068: AUTOSAR\_TR\_Methodology

changing the VFB model.

same shortName.

element, so it can be added later without

redefines the implementation data type name used in the code of the RTE and/or the component. This resolves name clashes among different implementation data types designed accidentally with the

*Description* Redefines the symbols used by the RTE contract for the names of

AUTOSAR CP Release 4.3.1

<span id="page-359-0"></span>**3.4.1.5 Add Documentation to the Software Component**

System Flat Map

Partial Flat Map

0..1

0..1

Tasks

*Relation Type Related Element Mul. Note*

Performed by [Software Compo-](#page-215-0)

Performed by [Software Compo-](#page-216-0)

In/out [Software Compo-](#page-381-1)

360 of 520

[tion](#page-381-1)

«input»

1

Software Component Designer

Alias Name Set

*Task Definition* **Add Documentation to the Software Component**

*Brief Description* Add documentation to the Software Component

diagnosis issues.

[nent Designer](#page-215-0)

[nent Developer](#page-216-0)

[nent Documenta-](#page-381-1)

0..\*

«input»

«performs»

«input»

**Figure 3.94: Add Documentation to the Software Component**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

1

0..1

Consumes [Partial Flat Map](#page-384-0) 0..1 Optional input in order to refer to unique

Consumes [System Flat Map](#page-319-1) 0..1 Optional input in order to refer to unique

Consumes [Alias Name Set](#page-201-3) 0..\* Optional input in order to refer to unique

**Table 3.189: Add Documentation to the Software Component**

— AUTOSAR CONFIDENTIAL —

1

*Description* Add documentation to the Software Component describing the

Add Documentation to the Software Component

0..1

«performs»

Software Component Developer

«inoutput»

functionality, how to test it, the calibration uses, the maintenance and

<span id="page-359-1"></span>Software Component Documentation

names defined in component or

names defined in system context.

names defined in an Alias Name Set

Document ID 068: AUTOSAR\_TR\_Methodology

composition context.

(e.g. System Constants).

1

AUTOSAR CP Release 4.3.1

Application Header File

Software Component Developer

«output»

«output» <sup>1</sup>

<span id="page-360-1"></span>Component API Generator Tool

Document ID 068: AUTOSAR\_TR\_Methodology

VFB AUTOSAR Standard Package

0..1

phase". These headers will allow to link the component lateron with the

The header can still contain variants with later binding time, therefore the information about these variants is contained in the input to this

«input»

«used tool»

Software Component Data Types Header

1

<span id="page-360-0"></span>**3.4.1.6 Generate Atomic Software Component Contract Header Files**

1

«input»

VFB Atomic Software Component

Postbuild Variant Set

0..1

0..1

Predefined Variant

System Constant Value Set

0..\*

VFB Types

VFB Data Type Mapping Set

0..1

0..1 «input»

VFB Interfaces

Tasks

RTE.

task.

*Relation Type Related Element Mul. Note*

[nent Developer](#page-216-0)

Performed by [Software Compo-](#page-216-0)

361 of 520

*Brief Description* Generate the component contract header files.

«input»

0..\*

«input»

«input»

«input»

1

VFB Modes

0..\*

«input»

«input»

Generate Atomic Software Component Contract Header Files

«input»

0..1

«input» «performs»

Software Component to BSW Mapping

**Figure 3.95: Generate Atomic Software Component Contract Header Files**

*Description* Generate the component header files as part of the so-called "contract

Meth.bindingTime = CodeGenerationTime

— AUTOSAR CONFIDENTIAL —

1

*Task Definition* **Generate Atomic Software Component Contract Header Files** *Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

Software Component Internal Behavior

AUTOSAR CP Release 4.3.1

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

0..1 If a Software Component is mapped to a BSW module description, this input is optionally needed already in the contract

> phase in order to ensure that the generated prototypes for runnables are consistent with the definitions in Software Component and BSW.

0..1 Meth.bindingTime = SystemDesignTime

0..1 Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

1 Meth.bindingTime =

1 Meth.bindingTime =

CodeGenerationTime

CodeGenerationTime

Meth.bindingTime = SystemDesignTime

*Relation Type Related Element Mul. Note*

[havior](#page-378-1)

[Set](#page-206-1)

[ping](#page-383-1)

[Value Set](#page-210-1)

[Mapping Set](#page-281-1)

[Standard Package](#page-268-1)

[nent Data Types](#page-385-3)

[Generator Tool](#page-391-1)

Consumes [Predefined Variant](#page-207-0) 0..1

[nent Internal Be-](#page-378-1)

[ware Component](#page-271-1)

[nent to BSW Map-](#page-383-1)

0..1

0..1

1

**Table 3.190: Generate Atomic Software Component Contract Header Files**

— AUTOSAR CONFIDENTIAL —

Consumes [VFB Interfaces](#page-277-2) 0..\* Meth.bindingTime = SystemDesignTime Consumes [VFB Modes](#page-282-1) 0..\* Meth.bindingTime = SystemDesignTime Consumes [VFB Types](#page-279-1) 0..\* Meth.bindingTime = SystemDesignTime

Consumes [Software Compo-](#page-378-1)

Consumes [VFB Atomic Soft-](#page-271-1)

Consumes [Postbuild Variant](#page-206-1)

Consumes [Software Compo-](#page-383-1)

Consumes [System Constant](#page-210-1)

Consumes [VFB AUTOSAR](#page-268-1)

Consumes [VFB Data Type](#page-281-1)

Produces [Application Header](#page-385-2)

Produces [Software Compo-](#page-385-3)

Used tool [Component API](#page-391-1)

362 of 520

[File](#page-385-2)

[Header](#page-385-3)

AUTOSAR CP Release 4.3.1

Optimized Application Header File

«output» <sup>1</sup>

0..1

«performs»

«output»

ECU Integrator

Software Component Data Types Header

1

<span id="page-362-0"></span>**3.4.1.7 Generate Component Header File in Vendor Mode**

«input»

Software Component Internal

1

«input»

«input»

Behavior

VFB Data Type Mapping Set

0..1

VFB Interfaces

Tasks

*Relation Type Related Element Mul. Note*

[nent Developer](#page-216-0)

[mentation](#page-380-0)

[havior](#page-378-1)

[Component Imple-](#page-380-0)

[nent Internal Be-](#page-378-1)

Performed by [Software Compo-](#page-216-0)

Consumes [Atomic Software](#page-380-0)

Consumes [Software Compo-](#page-378-1)

363 of 520

Performed by [ECU Integrator](#page-213-0) 0..1

0..\*

«input»

VFB Modes

*Task Definition* **Generate Component Header File in Vendor Mode**

0..\*

«input»

VFB Atomic Software Component

1

0..\*

VFB Types

Generate Component Header File

VFB AUTOSAR Standard Package

0..1

«input»

<span id="page-362-1"></span>Component API Generator Tool

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

«used tool»

Software Component Developer

1

«performs»

in Vendor Mode

«input»

**Figure 3.96: Generate Component Header File in Vendor Mode**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

*Brief Description* Generate an optimized component header file. This is achieved by using the RTE's vendor mode.

*Description* Generate an optimized component header file. This is achieved by using the RTE's vendor mode.

Meth.bindingTime = CodeGenerationTime

— AUTOSAR CONFIDENTIAL —

1

Atomic Software Component Implementation

«input»

1

AUTOSAR CP Release 4.3.1

1 Meth.bindingTime = SystemDesignTime

0..1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime =

1 Meth.bindingTime =

CodeGenerationTime

CodeGenerationTime

*Relation Type Related Element Mul. Note*

[ware Component](#page-271-1)

[Standard Package](#page-268-1)

[Mapping Set](#page-281-1)

[tion Header File](#page-388-2)

[Generator Tool](#page-391-1)

[Header](#page-385-3)

[nent Data Types](#page-385-3)

0..1

1

**Table 3.191: Generate Component Header File in Vendor Mode**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Consumes [VFB Interfaces](#page-277-2) 0..\* Meth.bindingTime = SystemDesignTime Consumes [VFB Modes](#page-282-1) 0..\* Meth.bindingTime = SystemDesignTime Consumes [VFB Types](#page-279-1) 0..\* Meth.bindingTime = SystemDesignTime

Consumes [VFB Atomic Soft-](#page-271-1)

Consumes [VFB AUTOSAR](#page-268-1)

Consumes [VFB Data Type](#page-281-1)

Produces [Optimized Applica-](#page-388-2)

Produces [Software Compo-](#page-385-3)

Used tool [Component API](#page-391-1)

AUTOSAR CP Release 4.3.1

Component RTE Prebuild Configuration Header

Software Component Developer

«output» 1

Component API Generator Tool

«used tool»

Generate Component Prebuild

«performs»

Data Set

VFB AUTOSAR Standard Package

binds all variations which need to be set after generation of the RTE

binds all variations which need to be set after generation of the RTE contract header but before compilation of the component. The output is a configuration header which is used when compiling the component

1 Meth.bindingTime =

CodeGenerationTime

Document ID 068: AUTOSAR\_TR\_Methodology

contract header but before compilation of the component.

«input»

<span id="page-364-1"></span>0..1

**Figure 3.97: Generate Component Prebuild Data Set**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

*Brief Description* Prebuild Data Set Generation Phase for a software component: It

*Description* Prebuild Data Set Generation Phase for a software component: It

Meth.bindingTime = PreCompileTime

1

— AUTOSAR CONFIDENTIAL —

Software Component Internal Behavior

1

«input»

<span id="page-364-0"></span>**3.4.1.8 Generate Component Prebuild Data Set**

VFB Interfaces

VFB Modes

*Task Definition* **Generate Component Prebuild Data Set**

and the RTE as well.

[nent Developer](#page-216-0)

[nent Internal Be-](#page-378-1)

Tasks

*Relation Type Related Element Mul. Note*

[havior](#page-378-1)

Performed by [Software Compo-](#page-216-0)

Consumes [Software Compo-](#page-378-1)

365 of 520

0..\*

0..\*

«input»

«input»

«input»

VFB Atomic Software Component

1

«input»

«input»

«input»

«input»

Predefined Variant

0..\*

System Constant Value Set

0..\*

1..\*

VFB Data Type Mapping Set

0..1

VFB Types

AUTOSAR CP Release 4.3.1

1 Meth.bindingTime =

1..\* Meth.bindingTime =

0..1 Meth.bindingTime =

0..1

1

**Table 3.192: Generate Component Prebuild Data Set**

Library Description

Implement Atomic Software

«input»

**Figure 3.98: Implement Atomic Software Component**

— AUTOSAR CONFIDENTIAL —

«performs»

Component

0..1

Standard Header Files Software Component Timing

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

Software Component Developer

«output»

«output»

Atomic Software Component

Atomic Software Component Implementation

Source Code

1

Document ID 068: AUTOSAR\_TR\_Methodology

1

1 Meth.bindingTime = PreCompileTime

*Relation Type Related Element Mul. Note*

[Value Set](#page-210-1)

[Mapping Set](#page-281-1)

[ware Component](#page-271-1)

[Standard Package](#page-268-1)

Consumes [VFB Interfaces](#page-277-2) 0..\* Meth.bindingTime =

Consumes [VFB Modes](#page-282-1) 0..\* Meth.bindingTime =

Consumes [VFB Types](#page-279-1) 0..\* Meth.bindingTime =

[Prebuild Configu](#page-386-2)[ration Header](#page-386-2)

[Generator Tool](#page-391-1)

Consumes [VFB Atomic Soft-](#page-271-1)

Consumes [System Constant](#page-210-1)

Consumes [VFB AUTOSAR](#page-268-1)

Consumes [VFB Data Type](#page-281-1)

Produces [Component RTE](#page-386-2)

Used tool [Component API](#page-391-1)

<span id="page-365-0"></span>**3.4.1.9 Implement Atomic Software Component**

Library Header Files

0..\*

«input»

«input»

«input»

0..1

«input»

«input»

0..\*

«input»

Software Component Internal

1

Behavior

Software Component Data Types

1

Application Header File

1

Header

366 of 520

Consumes [Predefined Variant](#page-207-0) 0..\*

<span id="page-366-0"></span>AUTOSAR CP Release 4.3.1

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

0..1 Meth.bindingTime = SystemDesignTime

0..1 Meth.bindingTime =

0..\* Meth.bindingTime =

1 Meth.bindingTime =

1 Meth.bindingTime =

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

Document ID 068: AUTOSAR\_TR\_Methodology

*Task Definition* **Implement Atomic Software Component**

Implementation.

[nent Developer](#page-216-0)

[nent Data Types](#page-385-3)

[nent Internal Be-](#page-378-1)

Consumes [Library Description](#page-429-1) 0..\* Meth.bindingTime =

[Component Imple-](#page-380-0)

[ware Component](#page-387-2) [Source Code](#page-387-2)

**Table 3.193: Implement Atomic Software Component**

— AUTOSAR CONFIDENTIAL —

Tasks

*Relation Type Related Element Mul. Note*

[File](#page-385-2)

[Header](#page-385-3)

[havior](#page-378-1)

[Files](#page-208-1)

[Files](#page-429-2)

[mentation](#page-380-0)

[nent Timing](#page-382-2)

Performed by [Software Compo-](#page-216-0)

Consumes [Application Header](#page-385-2)

Consumes [Software Compo-](#page-385-3)

Consumes [Software Compo-](#page-378-1)

Consumes [Software Compo-](#page-382-2)

Consumes [Standard Header](#page-208-1)

Consumes [Library Header](#page-429-2)

Produces [Atomic Software](#page-380-0)

Produces [Atomic Soft-](#page-387-2)

367 of 520

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

*Brief Description* Implement the code of the AtomicSoftwareComponent and decribe the

information in the Implementation Description.

1

Meth.bindingTime = CodeGenerationTime

generated component contract header. Document the basic

*Description* Implement the code of the AtomicSoftwareComponent against the

AUTOSAR CP Release 4.3.1

Compile Atomic Software Component

0..1

«performs»

«used tool»

the context of Rapid Prototyping Wrapper compilation the task is

1 Meth.bindingTime =

1 Meth.bindingTime =

CodeGenerationTime

CodeGenerationTime

Document ID 068: AUTOSAR\_TR\_Methodology

Rapid Prototyping Wrapper Source Code

0..1

«input»

Software Component Developer

«performs»

«output» 1

<span id="page-367-1"></span>Compiler

Atomic Software Component Object Code

Rapid Prototyping Engineer

0..1

<span id="page-367-0"></span>**3.4.1.10 Compile Atomic Software Component**

Atomic Software Component Source Code

Application Header File

1

Component RTE Prebuild Configuration Header

0..1

Software Component Data Types

1 «input»

Library Header Files Standard Header Files

«input»

«input»

1

«input»

1

*Task Definition* **Compile Atomic Software Component**

Tasks

*Relation Type Related Element Mul. Note*

[File](#page-385-2)

[Engineer](#page-220-1)

[nent Developer](#page-216-0)

[ware Component](#page-387-2) [Source Code](#page-387-2)

Performed by [Rapid Prototyping](#page-220-1)

Performed by [Software Compo-](#page-216-0)

Consumes [Application Header](#page-385-2)

Consumes [Atomic Soft-](#page-387-2)

368 of 520

«input»

Rapid Prototyping Wrapper Header File

0..1

«input»

0..\*

**Figure 3.99: Compile Atomic Software Component**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

performed by the Rapid Prototyping Engineer.

0..1

0..1

— AUTOSAR CONFIDENTIAL —

*Brief Description* Compile the AtomicSoftwareComponent independently of an ECU. *Description* Compile the Atomic Software Component independently of an ECU. In

Meth.bindingTime = CompileTime

«input»

Header

AUTOSAR CP Release 4.3.1

1 Meth.bindingTime =

1 Meth.bindingTime =

0..\* Meth.bindingTime =

Map Software Component to BSW Software

«performs»

1

«performs»

**Figure 3.100: Map Software Component to BSW**

— AUTOSAR CONFIDENTIAL —

«output» 1

0..1

CodeGenerationTime

1 The object file should include both code of the SWC and the E2E Protection Wrapper code (if present as an input). Meth.bindingTime = CompileTime

> Component to BSW Mapping

Document ID 068: AUTOSAR\_TR\_Methodology

ECU Integrator

0..1

0..1

**Table 3.194: Compile Atomic Software Component**

Software Component Designer

CodeGenerationTime

CodeGenerationTime

0..1 Meth.bindingTime = PreCompileTime

*Relation Type Related Element Mul. Note*

[Header](#page-385-3)

[Files](#page-208-1)

[File](#page-389-2)

[Code](#page-390-3)

[Files](#page-429-2)

[Code](#page-387-3)

[nent Data Types](#page-385-3)

[Prebuild Configu](#page-386-2)[ration Header](#page-386-2)

[Wrapper Header](#page-389-2)

[Wrapper Source](#page-390-3)

[Component Object](#page-387-3)

Consumes [Software Compo-](#page-385-3)

Consumes [Standard Header](#page-208-1)

Consumes [Component RTE](#page-386-2)

Consumes [Rapid Prototyping](#page-389-2)

Consumes [Rapid Prototyping](#page-390-3)

Consumes [Library Header](#page-429-2)

Produces [Atomic Software](#page-387-3)

Used tool [Compiler](#page-221-3) 1

<span id="page-368-0"></span>**3.4.1.11 Map Software Component to BSW**

Basic Software Module Internal

«input»

«input»

1

Complex Driver Component

0..1

0..1

«input»

«input»

ECU Abstraction Software Component

369 of 520

Software Component Internal

1

Behavior

Behavior

<span id="page-369-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Map Software Component to BSW**

Tasks

Module.

*Relation Type Related Element Mul. Note*

[nent Designer](#page-215-0)

[Behavior](#page-422-2)

[havior](#page-378-1)

[nent](#page-274-2)

[ping](#page-383-1)

[Component](#page-273-3)

[Module Internal](#page-422-2)

[nent Internal Be-](#page-378-1)

[Software Compo-](#page-274-2)

[nent to BSW Map-](#page-383-1)

Performed by [Software Compo-](#page-215-0)

Consumes [Basic Software](#page-422-2)

Consumes [Software Compo-](#page-378-1)

Consumes [Complex Driver](#page-273-3)

Consumes [ECU Abstraction](#page-274-2)

Produces [Software Compo-](#page-383-1)

370 of 520

Performed by [ECU Integrator](#page-213-0) 0..1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

Module. Required only for Complex Drivers and ECU Abstraction Components. Note that for Service Components, this mapping will be generated in the ECU integration phase, so the latter is not considered

as a task in the responsibility of the BSW developer.

1

1

1

0..1

0..1

1

**Table 3.195: Map Software Component to BSW**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

*Brief Description* Define the mapping between a Software Component and a BSW

*Description* Define the mapping between a Software Component and a BSW

AUTOSAR CP Release 4.3.1

Atomic Software Component Implementation

<span id="page-370-0"></span>**3.4.1.12 Measure Component Resources**

Atomic Software Component Object

1

0..1

Software Component Timing

*Task Definition* **Measure Component Resources**

Tasks

*Relation Type Related Element Mul. Note*

[Code](#page-387-3)

[Description](#page-316-1)

[nent Timing](#page-382-2)

[mentation](#page-380-0)

[nent Developer](#page-216-0)

[Module Developer](#page-211-1)

[Component Object](#page-387-3)

[Component Imple-](#page-380-0)

Performed by [Software Compo-](#page-216-0)

Performed by [Basic Software](#page-211-1)

Consumes [Atomic Software](#page-387-3)

Consumes [ECU Resources](#page-316-1)

Consumes [Software Compo-](#page-382-2)

In/out [Atomic Software](#page-380-0)

371 of 520

Performed by [ECU Integrator](#page-213-0) 0..1

0..1

«input»

«input»

«input»

Code

ECU Resources Description

Measure Component Resources

«performs»

0..1

«performs»

**Figure 3.101: Measure Component Resources**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

*Brief Description* Measure the resource consumption of an Atomic Software Component *Description* Determine the resource consumption (memory, execution time) for a

1

0..1

1

0..1

0..1

1

— AUTOSAR CONFIDENTIAL —

Software Component Developer

1

Basic Software Module Developer

<span id="page-370-1"></span>ECU Integrator

specific implementation of an Atomic Software Component in a certain context (ECU or test environment) and document the results in the Implementation description targeted at this specific platform.

The ECU Resources Description is an optional input, because some results should be documented in relation to the hardware elements.

Document ID 068: AUTOSAR\_TR\_Methodology

0..1

«performs»

«inoutput» 1

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

<span id="page-371-0"></span>**3.4.1.13 Recompile Component in ECU Context**

Atomic Software Component

«input»

Source Code

1 «input»

1

Library Header Files

Standard Header Files

Optimized Application Header File

0..\*

1

«input»

«input»

Re-compile Component in ECU context

*Task Definition* **Re-compile Component in ECU context**

Tasks

*Relation Type Related Element Mul. Note*

[Files](#page-208-1)

[Files](#page-429-2)

[nent Developer](#page-216-0)

[ware Component](#page-387-2) [Source Code](#page-387-2)

[tion Header File](#page-388-2)

Performed by [Software Compo-](#page-216-0)

Consumes [Atomic Soft-](#page-387-2)

Consumes [Optimized Applica-](#page-388-2)

Consumes [Standard Header](#page-208-1)

Consumes [Library Header](#page-429-2)

372 of 520

**Table 3.196: Measure Component Resources**

Software Component Developer

Optimized Software Component

Object Code

1

<span id="page-371-1"></span>Compiler

context of an ECU (so-called RTE implementation phase).

1 Meth.bindingTime =

1 Meth.bindingTime =

1 Meth.bindingTime =

0..\* Meth.bindingTime =

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

Document ID 068: AUTOSAR\_TR\_Methodology

1

— AUTOSAR CONFIDENTIAL —

«output»

«used tool»

**Figure 3.102: Recompile Component in ECU Context**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

*Brief Description* Re-compile Component with ECU-Configuration specific optimizations. *Description* Re-compile Component with optimizations made by the RTE in the

Meth.bindingTime = CompileTime

«performs»

AUTOSAR CP Release 4.3.1

1 Meth.bindingTime = CompileTime

Software Component Developer

1

«inoutput»

Consistency Needs

Document ID 068: AUTOSAR\_TR\_Methodology

*Relation Type Related Element Mul. Note*

[ware Component](#page-388-3) [Object Code](#page-388-3)

**Table 3.197: Re-compile Component in ECU context**

Software Component Designer

«performs»

**Figure 3.103: Define Consistency Needs**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

*Description* Defines the consistency relations between a group of RunnableEntitys

can be added as well if Compositions are created.

<span id="page-372-1"></span>1

1

— AUTOSAR CONFIDENTIAL —

and a group of DataPrototypes. The consistency relations can be defined first time at the design of an Atomic Software Component but

Define Consistency Needs

«performs»

Produces [Optimized Soft-](#page-388-3)

<span id="page-372-0"></span>**3.4.1.14 Define Consistency Needs**

Software Component Internal Behavior

VFB Types

0..\* «input»

«input»

«input»

«input»

VFB Interfaces

VFB Atomic Software Component

*Brief Description*

373 of 520

0..\*

*Task Definition* **Define Consistency Needs**

Tasks

*Relation Type Related Element Mul. Note*

[nent Designer](#page-215-0)

[nent Developer](#page-216-0)

Performed by [Software Compo-](#page-215-0)

Performed by [Software Compo-](#page-216-0)

0..\*

1..\*

Used tool [Compiler](#page-221-3) 1

AUTOSAR CP Release 4.3.1

1..\* Runnables the consistency is defined for.

AtomicSoftwareComponentType without

between a group of RunnableEntitys and a group of DataPrototypes. In order to allow incremental development and refinement the Consistency Needs artifact is also used as an input.

> Rapid Prototyping Wrapper Header File

Rapid Prototyping Wrapper Source Code

0..\* The description of an

InternalBehavior.

consistency definition.

consistency definition.

1 The description of the correlation

«output»

«output»

1

Document ID 068: AUTOSAR\_TR\_Methodology

1

*Relation Type Related Element Mul. Note*

[havior](#page-378-1)

[Needs](#page-389-1)

<span id="page-373-0"></span>**3.4.1.15 Generate Rapid Prototyping Wrapper**

ECU Extract Root Element

1

«input»

«input»

«input»

«input»

[nent Internal Be-](#page-378-1)

[ware Component](#page-271-1)

Consumes [VFB Interfaces](#page-277-2) 0..\* Interfaces which are relevant for the

Consumes [VFB Types](#page-279-1) 0..\* Data types which are relevant for the

**Table 3.198: Define Consistency Needs**

Generate Rapid Prototyping Wrapper

1

«performs»

Rapid Prototyping Engineer

Software Component Internal

**Figure 3.104: Generate Rapid Prototyping Wrapper**

— AUTOSAR CONFIDENTIAL —

1

«input»

Behavior

«input»

Consumes [Software Compo-](#page-378-1)

Consumes [VFB Atomic Soft-](#page-271-1)

In/out [Consistency](#page-389-1)

ECU Extract of System Variant Model

ECU Extract of VFB System

374 of 520

ECU Extract of Rapid Prototyping Scenario

1

1

0..1

ECU Flat Map

1

<span id="page-374-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Generate Rapid Prototyping Wrapper**

*Brief Description* Generate Rapid Prototyping Wrapper code.

Tasks

*Relation Type Related Element Mul. Note*

[Engineer](#page-220-1)

[Element](#page-349-1)

[Scenario](#page-354-3)

[B System](#page-349-0)

[havior](#page-378-1)

[Model](#page-352-0)

[File](#page-389-2)

[Code](#page-390-3)

[Rapid Prototyping](#page-354-3)

[nent Internal Be-](#page-378-1)

[System Variant](#page-352-0)

[Wrapper Header](#page-389-2)

[Wrapper Source](#page-390-3)

Performed by [Rapid Prototyping](#page-220-1)

Consumes [ECU Extract Root](#page-349-1)

Consumes [ECU Extract of](#page-354-3)

Consumes [ECU Extract of VF](#page-349-0)

Consumes [ECU Extract of](#page-352-0)

Produces [Rapid Prototyping](#page-389-2)

Produces [Rapid Prototyping](#page-390-3)

375 of 520

Consumes [ECU Flat Map](#page-353-0) 1 Consumes [Software Compo-](#page-378-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

*Description* Generate Rapid Prototyping Wrapper code. The header and source

describing the bypass points and the RPT hooks.

1

1

1

1

1

0..1

1

1

**Table 3.199: Generate Rapid Prototyping Wrapper**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

code are generated based on the Rapid Prototyping Scenario

Atomic Software Component Object Code

> Library Object Code

Software Component Timing

0..\*

0..\*

Software Component Data Types Header

1..\*

AUTOSAR CP Release 4.3.1

Application Header File

VFB Data Type

0..\*

«SPEM\_Aggregation»

VFB Modes VFB Types Mapping Set

0..\*

«SPEM\_Aggregation»

0..\*

«SPEM\_Aggregation»

Component RTE Prebuild Configuration Header

0..\*

0..\*

«SPEM\_Aggregation»

1..\*

«SPEM\_Aggregation»

«SPEM\_Aggregation»

«SPEM\_Aggregation»

«SPEM\_Aggregation»

«SPEM\_Aggregation»

<span id="page-375-0"></span>**3.4.2 Work Products**

0..\*

VFB Composition Component

System Constant Value Set

Predefined Variant

Evaluated Variant Set

Postbuild Variant Set

376 of 520

0..1

0..1

0..\*

«SPEM\_Aggregation»

«SPEM\_Aggregation»

«SPEM\_Aggregation»

<span id="page-375-1"></span>**3.4.2.1 Delivered Atomic Software Components**

VFB Atomic Software Component

0..\* «SPEM\_Aggregation»

«SPEM\_Aggregation»

VFB Interfaces

0..\*

«SPEM\_Aggregation»

1..\* «SPEM\_Aggregation»

Software Component Internal Behavior

«SPEM\_Aggregation»

0..\*

0..\*

«SPEM\_Aggregation»

Delivered Atomic Software Components

> Atomic Software Component Source Code

0..1 «SPEM\_Aggregation»

**Figure 3.105: Delivered Atomic Software Components**

— AUTOSAR CONFIDENTIAL —

0..\*

«SPEM\_Aggregation»

Software Component Documentation

0..\* «SPEM\_Aggregation»

Atomic Software Component Implementation

Document ID 068: AUTOSAR\_TR\_Methodology

0..\*

«SPEM\_Aggregation»

Software Component to BSW Mapping

0..\*

«SPEM\_Aggregation»

Consistency Needs Alias Name Set Partial Flat Map

0..1 «SPEM\_Aggregation»

<span id="page-376-0"></span>AUTOSAR CP Release 4.3.1

*Deliverable* **Delivered Atomic Software Components**

Work Products

Implementation.

Description.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

*Description* Complete description of a set of AtomicSoftwareComponents including

(optionally) for the Internal Behavior(s).

Set and the related artifacts).

[nent Data Types](#page-385-3)

[ware Component](#page-271-1)

[Component Imple-](#page-380-0)

[Component Object](#page-387-3)

[ware Component](#page-387-2) [Source Code](#page-387-2)

*Relation Type Related Element Mul. Note*

[File](#page-385-2)

[Set](#page-202-0)

[Set](#page-206-1)

[mentation](#page-380-0)

[Code](#page-387-3)

Aggregates [Partial Flat Map](#page-384-0) 0..1

[Header](#page-385-3)

*Kind* Delivered

Aggregates [Application Header](#page-385-2)

Aggregates [Software Compo-](#page-385-3)

Aggregates [VFB Atomic Soft-](#page-271-1)

Aggregates [Evaluated Variant](#page-202-0)

Aggregates [Postbuild Variant](#page-206-1)

Aggregates [Atomic Software](#page-380-0)

Aggregates [Atomic Software](#page-387-3)

Aggregates [Atomic Soft-](#page-387-2)

377 of 520

are used. A Timing Model is included optionally.

1..\*

1..\*

1..\*

0..1

0..1

0..\*

0..\*

— AUTOSAR CONFIDENTIAL —

Aggregates [Alias Name Set](#page-201-3) 0..1 Alias names valid in the context of the

Implementation (still standalone, not yet mapped to a specific ECU). The source or object code files are referred by the Implementation

The Atomic Software Components that make up the delivery may or

Note that the VFB descriptions of the components, compositions and the used interfaces are part of the deliverable too in order to describe the delivered components completely. However, depending on the use case, these parts could have been predefined and were treated as "readonly" during the component development. The same holds

In case of RTE generation a mapping set between Application and Implementation Data Types shall be included if Application Data Types

The delivery can optionally also contain variants (an Evaluated Variant

delivered components.

0..\* If the delivery contains only VFB NvBlock

is generated as part of the RTE.

implementation is contained as the code

Document ID 068: AUTOSAR\_TR\_Methodology

Software Components, no

may not form a composition (in the sense of the VFB).

*Brief Description* Delivery of a set of AtomicSoftwareComponents including their

AUTOSAR CP Release 4.3.1

0..\* Correlation between a group of

DataPrototypes.

RunnableEntitys and a group of

0..\* If the delivery contains only VFB NvBlock Software Components, the Internal Behavior is optional since it is needed

0..\* In case the delivered atomic components make up one or more VFB Compositions, the composition description(s) shall be

included in the delivery.

1..\* Complete description of a set of

this ECU

on this ECU

code files)

AtomicSoftwareComponents including implementation (incl. source or object

> • References to all component implementation descriptions on

Document ID 068: AUTOSAR\_TR\_Methodology

• SwcInternalBehavior (for example to map the runnables to tasks) which was used in the contract phase of the software components

only in special cases.

*Relation Type Related Element Mul. Note*

[Needs](#page-389-1)

[Code](#page-430-4)

[tion](#page-381-1)

[havior](#page-378-1)

[ping](#page-383-1)

[Value Set](#page-210-1)

[Component](#page-267-0)

[Mapping Set](#page-281-1)

[tion Software](#page-67-3)

Consumed by [Configure RTE](#page-441-0) 1..\* Required input:

[nent Timing](#page-382-2)

[Prebuild Configu](#page-386-2)[ration Header](#page-386-2)

[nent Documenta-](#page-381-1)

[nent Internal Be-](#page-378-1)

[nent to BSW Map-](#page-383-1)

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

— AUTOSAR CONFIDENTIAL —

Aggregates [Component RTE](#page-386-2)

Aggregates [Library Object](#page-430-4)

Aggregates [Software Compo-](#page-381-1)

Aggregates [Software Compo-](#page-378-1)

Aggregates [Software Compo-](#page-382-2)

Aggregates [Software Compo-](#page-383-1)

Aggregates [System Constant](#page-210-1)

Aggregates [VFB Composition](#page-267-0)

Aggregates [VFB Data Type](#page-281-1)

Produced by [Develop Applica-](#page-67-3)

378 of 520

Aggregates [VFB Interfaces](#page-277-2) 0..\* Aggregates [VFB Modes](#page-282-1) 0..\* Aggregates [VFB Types](#page-279-1) 0..\*

Aggregates [Predefined Variant](#page-207-0) 0..\*

Aggregates [Consistency](#page-389-1)

AUTOSAR CP Release 4.3.1

• References to all component implementation descriptions on

• SwcInternalBehavior which was used in the contract phase of the software components on this ECU • (optional) Software Component to

Meth.bindingTime = SystemDesignTime

this ECU

BSW Mapping

0..1 Needed for definition of alias names in the scope of delivered software

0..\* The component model may be used to derive an MC Function Model.

0..\* If the delivery contains only VFB NvBlock Software Components, the Internal Behavior is optional since it is needed

Document ID 068: AUTOSAR\_TR\_Methodology

only in special cases.

<span id="page-378-1"></span>components.

aspects of a component, for example the runnable entities and the

component, i.e. the runnable entities and the events they respond to. It is used to generate the RTE but also as input for parts of the basic software generation (AUTOSAR Services). The Internal Behavior (i.e. the XML description) can only be used together with an Atomic

Software Component describes the RTE relevant aspects of a

*Relation Type Related Element Mul. Note*

[for ECU](#page-105-3)

[Names](#page-187-0)

[tion Model](#page-464-0)

*Artifact* **Software Component Internal Behavior**

Work Products

events they respond to.

<span id="page-378-0"></span>**3.4.2.2 Software Component Internal Behavior**

1..\*

**Table 3.200: Delivered Atomic Software Components**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

*Description* Description of the Internal Behavor. The Internal Behavior of an Atomic

Software Component Type to which it is related.

1

— AUTOSAR CONFIDENTIAL —

*Brief Description* Description of the InternalBehavor: It describes the RTE relevant

Consumed by [Integrate Software](#page-105-3)

Consumed by [Define Alias](#page-187-0)

Consumed by [Create MC Func-](#page-464-0)

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic](#page-376-0)

Produced by [Define Atomic](#page-355-1)

379 of 520

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

[Behavior](#page-355-1)

[Software Compo-](#page-376-0)

[Software Com](#page-355-1)[ponent Internal](#page-355-1)

Consumed by [Generate RTE](#page-466-0) 1..\* Required input:

AUTOSAR CP Release 4.3.1

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

1..\* Runnables the consistency is defined for.

0..1 Meth.bindingTime = SystemDesignTime

0..\* Refer to parameter and variables defined in the Internal Behavior of one or more

requirements for the NvBlockNeeds from

Document ID 068: AUTOSAR\_TR\_Methodology

Atomic Software Components.

the using application software.

0..\* This input is required to collect the

1 Meth.bindingTime =

CodeGenerationTime

*Relation Type Related Element Mul. Note*

[Component Safety](#page-63-0)

[Component Timing](#page-357-1)

[Software Com](#page-360-1)[ponent Contract](#page-360-1) [Header Files](#page-360-1)

[nent Header File in](#page-362-1) [Vendor Mode](#page-362-1)

[nent Prebuild Data](#page-364-1)

[Prototyping Wrap-](#page-374-0)

[Software Compo-](#page-366-0)

[Component to BS](#page-369-0)

[totyping Scenario](#page-479-1)

[totyping Scenario](#page-302-1)

[Component Imple-](#page-298-1)

[C Data Support](#page-462-1)

[Block Software](#page-250-1)

[Component](#page-250-1)

[tency Needs](#page-372-1)

[mentation](#page-298-1)

[Map](#page-356-1)

ior

<span id="page-379-0"></span>**3.4.2.3 Atomic Software Component Implementation**

1

1

1

1

1

1..\*

1..\*

1

**Table 3.201: Software Component Internal Behavior**

— AUTOSAR CONFIDENTIAL —

[Information](#page-63-0)

Consumed by [Define Software](#page-63-0)

Consumed by [Define Software](#page-357-1)

Consumed by [Generate Atomic](#page-360-1)

Consumed by [Generate Compo-](#page-362-1)

Consumed by [Generate Compo-](#page-364-1)

Consumed by [Generate Rapid](#page-374-0)

Consumed by [Implement Atomic](#page-366-0)

Consumed by [Map Software](#page-369-0)

Consumed by [Refine Rapid Pro-](#page-479-1)

Consumed by [Define Consis-](#page-372-1)

Consumed by [Define Rapid Pro-](#page-302-1)

Consumed by [Select Software](#page-298-1)

Consumed by [Generate Local M](#page-462-1)

Consumed by [Define Partial Flat](#page-356-1)

Consumed by [Define VFB Nv](#page-250-1)

Use meta model element SwcInternalBehav-

380 of 520

[Set](#page-364-1)

[per](#page-374-0)

[nent](#page-366-0)

[W](#page-369-0)

<span id="page-380-0"></span>AUTOSAR CP Release 4.3.1

*Artifact* **Atomic Software Component Implementation**

Work Products

Component.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

Component. It is possible to have several different implementations for

An implementation description may depend on several non-AUTOSAR artifacts, especially its own code files (source or object) but also required libraries, generator tools etc. These dependencies are not described by direct references to files (because this might be ambiguous), but by referring entries in the container catalog of the General Deliverable which contains the implementation artifacts. Such

the same Software Component Internal Behavior, but only one implementation can be mapped to a particular ECU. In general, this XML artifact relates to one particular version of the code. It contains

the version information as defined by the vendor.

a reference is described via the metamodel element

AUTOSAR\_TPS\_GenericStructureTemplate.pdf for further

For more information on the content of the implmementation

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf.

description). This allows among other things to refer to a particular

0..\* If the delivery contains only VFB NvBlock

is generated as part of the RTE.

1 In order to generate the RTE, one needs

implementation is contained as the code

Implementation element for the Service Component, however this should not be filled with descriptive elements, e.g. resource consumption, as these are already defined by the Basic Software Module Implementation Description. Meth.bindingTime = SystemDesignTime

Software Components, no

to create a kind of dummy

1 Meth.bindingTime =

Description.

1

— AUTOSAR CONFIDENTIAL —

CodeGenerationTime

0..\* Add extensions to the Implementation

Meth.bindingTime = PostBuild

1 Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

*Brief Description* Description of an implementation for a single Atomic Software

*Description* Description of an implementation for a single Atomic Software

AutosarEngineeringObject (see

version of an artifact.

description refer to

[Software Compo-](#page-376-0)

[Software Compo-](#page-366-0)

[nent Resources](#page-370-1)

[nent Header File in](#page-362-1) [Vendor Mode](#page-362-1)

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

[nent](#page-366-0)

[sources](#page-478-1)

[Component](#page-449-0)

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic](#page-376-0)

Produced by [Create Service](#page-449-0)

Produced by [Implement Atomic](#page-366-0)

Produced by [Measure Re-](#page-478-1)

In/out [Measure Compo-](#page-370-1)

Consumed by [Generate Compo-](#page-362-1)

AUTOSAR CP Release 4.3.1

1 MemorySections: MemorySections defined for an Atomic Software

0..\* MemorySections: Find referred SwAddrMethods or specific memClassSymbols in the

Software Components.

MemorySections defined for Atomic

<span id="page-381-1"></span>Meth.bindingTime = SystemDesignTime

Meth.bindingTime = SystemDesignTime

Component.

0..\* MemorySections:

1..\*

**Table 3.202: Atomic Software Component Implementation**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

documentation is following the ASAM FSX standard. In this

which define the physical functionality of the Swc, the SW test

documentation, you will find the SW Feature definition and description

description which will contains suggestions and hints for the test of the software functionality of the Swc, the SW calibration notes which will give calibration instructions and hints for a calibration engineer, some maintenance, diagnosis and CARB notes which will bring general information, on the maintenance diagnosis and CARB issues on the Swc. For other description not listed previously, some notes (chapters)

This artifact may also contain standalone documentation (meta-class Documentation) not aggregeted by a specific software component.

Document ID 068: AUTOSAR\_TR\_Methodology

0..\*

1

1

— AUTOSAR CONFIDENTIAL —

*Relation Type Related Element Mul. Note*

[Header](#page-196-0)

[mentation](#page-298-1)

[cation](#page-191-0)

[Memory Mapping](#page-196-0)

[Component Imple-](#page-298-1)

[Memmap Allo-](#page-191-0)

[Configuration](#page-199-1)

Consumed by [Generate SWC](#page-196-0)

Consumed by [Select Software](#page-298-1)

Consumed by [Generate Compiler](#page-199-1)

Use meta model element Implementation 1

<span id="page-381-0"></span>**3.4.2.4 Software Component Documentation**

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic](#page-376-0)

In/out [Add Documenta-](#page-359-1)

Use meta model element SwComponent

382 of 520

Use meta model element Documentation 1

*Artifact* **Software Component Documentation**

Work Products

*Brief Description* Documentation dedicated to a Software Component. *Description* Documentation of a dedicated Software Component. This

are left free for that.

[Software Compo-](#page-376-0)

[tion to the Software](#page-359-1)

[Component](#page-359-1)

Documentation

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

Consumed by [Configure](#page-191-0)

<span id="page-382-2"></span>AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

*Artifact* **Software Component Timing**

Work Products

<span id="page-382-0"></span>**3.4.2.5 Software Component Timing**

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic](#page-376-0)

Produced by [Define Software](#page-357-1)

Consumed by [Define System](#page-296-1)

Consumed by [Implement Atomic](#page-366-0)

Consumed by [Measure Compo-](#page-370-1)

383 of 520

Use meta model element SwcTiming 1

<span id="page-382-1"></span>**3.4.2.6 Software Component to BSW Mapping**

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

[Timing](#page-296-1)

[nent](#page-366-0)

[Software Compo-](#page-376-0)

[Component Timing](#page-357-1)

[Software Compo-](#page-366-0)

[nent Resources](#page-370-1)

**Table 3.203: Software Component Documentation**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

and constraints for the InternalBehavior of the

for all Atomic Software Components in the

0..\*

1

0..1

0..1

**Table 3.204: Software Component Timing**

— AUTOSAR CONFIDENTIAL —

software component can either be of type AtomicSWComponentType

In the former case, the SwcTiming allows to describe timing description

In the latter case, timing descriptions and constraints can be defined

0..1 Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

*Brief Description* Software Component's TimingDescription and TimingConstraints *Description* TimingDescription and TimingConstraints of a software component. A

or CompositionSWComponentType.

AtomicSWComponentType.

CompositionSWComponentType.

<span id="page-383-1"></span>AUTOSAR CP Release 4.3.1

*Artifact* **Software Component to BSW Mapping**

Work Products

mechanisms.

[Software Compo-](#page-376-0)

[Component to BS](#page-369-0)

[Software Com](#page-360-1)[ponent Contract](#page-360-1) [Header Files](#page-360-1)

[Component](#page-449-0)

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

[W](#page-369-0)

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic](#page-376-0)

Produced by [Map Software](#page-369-0)

Produced by [Create Service](#page-449-0)

Consumed by [Generate Atomic](#page-360-1)

Use meta model element SwcBswMapping 1

<span id="page-383-0"></span>**3.4.2.7 Partial Flat Map**

384 of 520

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

elements (required in special cases only). *Description* Maps an SwcInternalBehavior to an BswInternalBehavior. This is

0..\*

1

Consumed by [Generate RTE](#page-466-0) 0..\* This input is explicitly stated because the

**Table 3.205: Software Component to BSW Mapping**

— AUTOSAR CONFIDENTIAL —

required to coordinate the API generation and the scheduling for AUTOSAR Service Components, ECU Abstraction Components and Complex Driver Components by the RTE and the BSW scheduling

0..1 Meth.bindingTime = SystemDesignTime

0..1 If a Software Component is mapped to a BSW module description, this input is optionally needed already in the contract

> phase in order to ensure that the generated prototypes for runnables are consistent with the definitions in Software Component and BSW.

Meth.bindingTime = SystemDesignTime

Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

mapping may be created during ECU integration and thus is not necessarily part of the Delivered Atomic Software

Components.

*Brief Description* Desribes how to map a software component to basic software

AUTOSAR CP Release 4.3.1

*Artifact* **Partial Flat Map**

*Kind* AUTOSAR XML

Aggregated by [Delivered Atomic](#page-376-0)

Produced by [Define Partial Flat](#page-356-1)

Consumed by [Add Documenta-](#page-359-1)

Consumed by [Generate or Adjust](#page-339-0)

Consumed by [Generate or Adjust](#page-291-1)

Use meta model element FlatMap 1

385 of 520

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

[Map](#page-356-1)

[Software Compo-](#page-376-0)

[tion to the Software](#page-359-1)

[Component](#page-359-1)

[ECU Flat Map](#page-339-0)

[System Flat Map](#page-291-1)

**Table 3.206: Partial Flat Map**

— AUTOSAR CONFIDENTIAL —

*Brief Description*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

has to be integrated into the System Flat Map.

0..1

1

delivered software components. This allows the component developer to specify names of data instances for measurement and calibration. It

For more information on the Flat Map concept refer to artifact System

0..1 Optional input in order to refer to unique names defined in component or

0..\* If Partial Flat Maps were delivered along with software components referring only to ECU internal information, they may be integrated into the ECU Flat Map directly, i.e. without needing the System Flat

> • The instance refs used in a partial flat map must be taken over and adjusted to the context ECU

> • The instance refs used in a partial flat map must be taken over and adjusted to the context of the System or System Extract. • Name conflicts have to be resolved if several partial flat

• Name conflicts have to be resolved if several partial flat

maps are merged.

0..\* If Partial Flat Maps were delivered along with software components, they must be integrated into the System Flat Map:

maps are merged.

Document ID 068: AUTOSAR\_TR\_Methodology

composition context.

Extract.

Map.

*Description* The Partial Flat Map pre-defines Flat Map entries in the context of

Flat Map in the system domain.

<span id="page-384-0"></span>Work Products

<span id="page-385-2"></span>AUTOSAR CP Release 4.3.1

<span id="page-385-0"></span>**3.4.2.8 Application Header File**

*Kind* Source Code

Aggregated by [Delivered Atomic](#page-376-0)

Produced by [Generate Atomic](#page-360-1)

Consumed by [Compile Atomic](#page-367-1)

Consumed by [Implement Atomic](#page-366-0)

Consumed by [Compile ECU](#page-472-0)

*Kind* Source Code

386 of 520

Aggregated by [Delivered Atomic](#page-376-0)

*Artifact* **Application Header File**

Work Products

contract phase.

[Software Compo-](#page-376-0)

[Software Com](#page-360-1)[ponent Contract](#page-360-1) [Header Files](#page-360-1)

[Software Compo-](#page-367-1)

[Software Compo-](#page-366-0)

[Source Code](#page-472-0)

*Artifact* **Software Component Data Types Header**

Work Products

contract phase.

[Software Compo-](#page-376-0)

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

[nent](#page-367-1)

[nent](#page-366-0)

<span id="page-385-1"></span>**3.4.2.9 Software Component Data Types Header**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

*Brief Description* Header generated for an AtomicSoftwareComponentType in the RTE

*Description* Header generated for an AtomicSoftwareComponentType in the RTE

contract phase. It represents the complete source-code interface between the component code and RTE (calls into the RTE as well as prototypes called by the RTE). All communication of the component

1 Meth.bindingTime =

1 Meth.bindingTime =

1..\* Meth.bindingTime =

contract phase. This includes data types, which were declared as part of the SWC description but not used in any ports or data elements.

CodeGenerationTime

CodeGenerationTime

<span id="page-385-3"></span>CodeGenerationTime

1 Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

code with other components is routed through this header.

1..\*

**Table 3.207: Application Header File**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

*Brief Description* Software Component Data Types Header provided by the RTE in the

*Description* Software Component Data Types Header provided by the RTE in the

1..\*

— AUTOSAR CONFIDENTIAL —

AUTOSAR CP Release 4.3.1

1 Meth.bindingTime =

1 Meth.bindingTime =

1 Meth.bindingTime =

0..\* Meth.bindingTime =

software component in the prebuild RTE contract phase. Contains macros which resolve the variants when compiled with the module and

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

<span id="page-386-2"></span>CodeGenerationTime

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = PreCompileTime

0..1 Meth.bindingTime = PreCompileTime

Document ID 068: AUTOSAR\_TR\_Methodology

0..\* Meth.bindingTime =

CodeGenerationTime

*Relation Type Related Element Mul. Note*

[nent](#page-367-1)

[nent](#page-366-0)

[Software Com](#page-360-1)[ponent Contract](#page-360-1) [Header Files](#page-360-1)

[nent Header File in](#page-362-1) [Vendor Mode](#page-362-1)

[Software Compo-](#page-367-1)

[Software Compo-](#page-366-0)

**Table 3.208: Software Component Data Types Header**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

0..\*

**Table 3.209: Component RTE Prebuild Configuration Header**

— AUTOSAR CONFIDENTIAL —

*Brief Description* Generated header file used to resolve the prebuild variants in the prebuild RTE contract phase for an SWC.

*Description* Generated header file used to resolve the prebuild variants of a

[Source Code](#page-472-0)

<span id="page-386-0"></span>**3.4.2.10 Component RTE Prebuild Configuration Header**

Work Products

*Artifact* **Component RTE Prebuild Configuration Header**

the generated RTE.

[Software Compo-](#page-376-0)

[nent Prebuild Data](#page-364-1)

[Software Compo-](#page-367-1)

[Source Code](#page-472-0)

Produced by [Generate Atomic](#page-360-1)

Produced by [Generate Compo-](#page-362-1)

Consumed by [Compile Atomic](#page-367-1)

Consumed by [Implement Atomic](#page-366-0)

Consumed by [Compile ECU](#page-472-0)

*Kind* Bound Source Code

Aggregated by [Delivered Atomic](#page-376-0)

Produced by [Generate Compo-](#page-364-1)

Consumed by [Compile Atomic](#page-367-1)

Consumed by [Compile ECU](#page-472-0)

387 of 520

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

[Set](#page-364-1)

[nent](#page-367-1)

<span id="page-386-1"></span>**3.4.2.11 Atomic Software Component Source Code**

<span id="page-387-2"></span>AUTOSAR CP Release 4.3.1

*Artifact* **Atomic Software Component Source Code**

Work Products

[Software Compo-](#page-376-0)

[Software Compo-](#page-366-0)

[Software Compo-](#page-367-1)

[ponent in ECU](#page-371-1)

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

[nent](#page-366-0)

[nent](#page-367-1)

[context](#page-371-1)

<span id="page-387-0"></span>**3.4.2.12 Atomic Software Component Object Code**

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

[nent](#page-367-1)

[Source Code](#page-472-0)

*Artifact* **Atomic Software Component Object Code**

Work Products

*Description* Object Code of an Atomic Software Component.

[Software Compo-](#page-376-0)

[Software Compo-](#page-367-1)

[nent Resources](#page-370-1)

[ecutable](#page-474-0)

*Kind* Source Code

Aggregated by [Delivered Atomic](#page-376-0)

Produced by [Implement Atomic](#page-366-0)

Consumed by [Compile Atomic](#page-367-1)

Consumed by [Re-compile Com-](#page-371-1)

Consumed by [Compile ECU](#page-472-0)

*Kind* Object Code

Aggregated by [Delivered Atomic](#page-376-0)

Produced by [Compile Atomic](#page-367-1)

Consumed by [Measure Compo-](#page-370-1)

Consumed by [Generate ECU Ex-](#page-474-0)

<span id="page-387-1"></span>**3.4.2.13 Optimized Application Header File**

*Brief Description*

388 of 520

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

0..\*

**Table 3.210: Atomic Software Component Source Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

0..\*

1

**Table 3.211: Atomic Software Component Object Code**

— AUTOSAR CONFIDENTIAL —

1 Meth.bindingTime =

1 Meth.bindingTime =

1 Meth.bindingTime =

0..\* Meth.bindingTime =

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

<span id="page-387-3"></span>CodeGenerationTime

1 The object file should include both code of the SWC and the E2E Protection Wrapper code (if present as an input). Meth.bindingTime = CompileTime

0..\* Meth.bindingTime = CompileTime

Document ID 068: AUTOSAR\_TR\_Methodology

*Brief Description* Source code implementing an Atomic Software Component Type *Description* Source code implementing an Atomic Software Component Type. In general it is independent from an ECU.

<span id="page-388-2"></span>AUTOSAR CP Release 4.3.1

*Artifact* **Optimized Application Header File**

*Relation Type Related Element Mul. Note*

[context](#page-371-1)

[Source Code](#page-472-0)

<span id="page-388-0"></span>**3.4.2.14 Optimized Software Component Object Code**

*Kind* Source Code

Produced by [Generate Compo-](#page-362-1)

Consumed by [Re-compile Com-](#page-371-1)

Consumed by [Compile ECU](#page-472-0)

*Kind* Object Code

<span id="page-388-1"></span>**3.4.2.15 Consistency Needs**

389 of 520

Produced by [Re-compile Com-](#page-371-1)

Work Products

in vendor mode.

[nent Header File in](#page-362-1) [Vendor Mode](#page-362-1)

[ponent in ECU](#page-371-1)

*Artifact* **Optimized Software Component Object Code**

Work Products

optimizations.

optimizations.

[ponent in ECU](#page-371-1)

*Relation Type Related Element Mul. Note*

[context](#page-371-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

*Description* Application header file for a software component optimized by the RTE

**Table 3.212: Optimized Application Header File**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

*Brief Description* The object code of a software component compiled with ECU specific

*Description* The object code of a software component compiled with ECU specific

**Table 3.213: Optimized Software Component Object Code**

— AUTOSAR CONFIDENTIAL —

1 Meth.bindingTime =

1 Meth.bindingTime =

0..\* Meth.bindingTime =

CodeGenerationTime

CodeGenerationTime

<span id="page-388-3"></span>CodeGenerationTime

1 Meth.bindingTime = CompileTime

Document ID 068: AUTOSAR\_TR\_Methodology

*Brief Description* Optimized application header file for a software component.

<span id="page-389-1"></span>AUTOSAR CP Release 4.3.1

*Artifact* **Consistency Needs**

*Brief Description*

*Kind*

*Brief Description*

390 of 520

Work Products

artifacts.

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

[tency Needs](#page-372-1)

Aggregated by [Delivered Atomic](#page-376-0)

In/out [Define Consis-](#page-372-1)

Use meta model element ConsistencyNeeds 1

*Kind* Source Code

Produced by [Generate Rapid](#page-374-0)

<span id="page-389-0"></span>**3.4.2.16 Rapid Prototyping Wrapper Header File**

*Artifact* **Rapid Prototyping Wrapper Header File**

Work Products

[Prototyping Wrap-](#page-374-0)

*Relation Type Related Element Mul. Note*

[per](#page-374-0)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

RunnableEntitys and a group of DataPrototypes with the intended

• Stable data during the execution of a group of RunnableEntitys.

RunnableEntitys and a group of

RunnableEntitys and a group of

between a group of RunnableEntitys and a group of DataPrototypes. In order to allow incremental development and refinement the Consistency Needs artifact is also used as an input.

Document ID 068: AUTOSAR\_TR\_Methodology

DataPrototypes.

DataPrototypes.

inputs and outputs of the original SWC as well as to control execution

0..\* Correlation between a group of

1 The description of the correlation

• Coherent data consumption and propagation for a group of

The information can be defined first time at the design of an Atomic Software Component but can be added as well if Compositions are created. In order to allow incremental development the groups of Runnables and DataPrototypes can be distributed over several

*Description* A ConsistencyNeed describes the correlation between a group of

purpose to describe the need for

DataPrototypes.

Aggregated by [VFB System](#page-262-0) 1 Correlation between a group of

**Table 3.214: Consistency Needs**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

*Description* This header replaces the RTE API in order to allow to read and modify

of the original (and prototype) runnable.

— AUTOSAR CONFIDENTIAL —

<span id="page-389-2"></span>1

[Software Compo-](#page-376-0)

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[nent](#page-367-1)

<span id="page-390-0"></span>**3.4.2.17 Rapid Prototyping Wrapper Source Code**

*Relation Type Related Element Mul. Note*

[per](#page-374-0)

[nent](#page-367-1)

[Software Compo-](#page-367-1)

*Artifact* **Rapid Prototyping Wrapper Source Code**

Work Products

and/or integration code.

[Prototyping Wrap-](#page-374-0)

[Software Compo-](#page-367-1)

<span id="page-390-3"></span>0..1

**Table 3.215: Rapid Prototyping Wrapper Header File**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

*Description* A piece of code that is placed between software components and the

1

0..1

**Table 3.216: Rapid Prototyping Wrapper Source Code**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

RTE in order to provide rapid prototyping functionality. This code allows

component and may be implemented ad as a complex device driver

to encapsulate the SWC to bypass into the rapid prototyping

Consumed by [Compile Atomic](#page-367-1)

*Kind* Source Code

Produced by [Generate Rapid](#page-374-0)

Consumed by [Compile Atomic](#page-367-1)

<span id="page-390-2"></span>**3.4.3.1 Component API Generator Tool**

*Brief Description*

<span id="page-390-1"></span>**3.4.3 Tools**

<span id="page-391-1"></span>AUTOSAR CP Release 4.3.1

*Tool* **Component API Generator Tool**

*Relation Type Related Element Mul. Note*

[Data Set](#page-406-1)

[Files](#page-398-1)

[Set](#page-364-1)

[Software Com](#page-360-1)[ponent Contract](#page-360-1) [Header Files](#page-360-1)

[Module Prebuild](#page-406-1)

[Contract Header](#page-398-1)

[nent Header File in](#page-362-1) [Vendor Mode](#page-362-1)

[nent Prebuild Data](#page-364-1)

Used [Generate Atomic](#page-360-1)

Used [Generate BSW](#page-406-1)

Used [Generate BSWM](#page-398-1)

Used [Generate Compo-](#page-362-1)

Used [Generate Compo-](#page-364-1)

<span id="page-391-0"></span>**3.5 Basic Software**

ments refer to [\[10\]](#page-15-9).

392 of 520

*Kind*

Guidance

generation process.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Component::

• SWC Contract phase - a limited set of information about a component, principally the AUTOSAR Interface definitions and the internal behavior, is used to create an application header file for a component type. The application header file defines the

• BSW Contract phase - a similar use case for a BSW module in order to generate the module interlink header files, which are used to interface between the module and the BSW Scheduler. • Additional phases - for SWS and BSW as well - are used to bind pre-build variants in the contract headers of a single Software

"contract" between component and RTE.

Component or BSW module.

1

1

1

1

1

**Table 3.217: Component API Generator Tool**

This chapter contains the definition of work products and tasks used for the development of Basic Software modules. For the definition of the relevant meta-model ele-

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

*Brief Description* Generates the software component contract header used to connect the software component to the RTE layer. *Description* This guidance represents the so-called contract phase of the RTE

AUTOSAR CP Release 4.3.1

BSW Types

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-392-0"></span>**3.5.1 Tasks**

<span id="page-392-1"></span>**3.5.1.1 Define BSW Types**

BSW Standard Package

*Task Definition* **Define BSW Types**

Performed by [Basic Software De-](#page-211-0)

Performed by [Basic Software](#page-211-1)

Consumes [BSW Standard](#page-408-0)

393 of 520

In/out [BSW Types](#page-420-3) 1

*Relation Type Related Element Mul. Note*

[signer](#page-211-0)

[Package](#page-408-0)

[Module Developer](#page-211-1)

<span id="page-392-2"></span>Define BSW Types

**Figure 3.106: Define BSW Types**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks

*Description* A data type is typically based on elements standardized by AUTOSAR,

1

1

0..1

**Table 3.218: Define BSW Types**

— AUTOSAR CONFIDENTIAL —

*Brief Description* Define data types for usage within the Basic Software.

«performs»

1

«inoutput» 0..1 «input»

0..1

therefore BSW Standard Package appears as a mandatory input.

Basic Software Designer Basic Software Module Developer

«performs»

AUTOSAR CP Release 4.3.1

Basic Software Entries

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-393-1"></span>Basic Software Module Developer

<span id="page-393-0"></span>**3.5.1.2 Define BSW Entries**

BSW Types

1

BSW Standard Package

*Description*

394 of 520

*Task Definition* **Define BSW Entries**

Performed by [Basic Software De-](#page-211-0)

Performed by [Basic Software](#page-211-1)

Produces [Basic Software En-](#page-420-4)

Consumes [BSW Types](#page-420-3) 1 Consumes [BSW Standard](#page-408-0)

0..1

Define BSW Entries

1

0..1

**Figure 3.107: Define BSW Entries**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks *Brief Description* Define BswEntries (= function signatures) for usage within the Basic

1

1

0..1

1

**Table 3.219: Define BSW Entries**

— AUTOSAR CONFIDENTIAL —

«input»

«input»

Software.

*Relation Type Related Element Mul. Note*

[signer](#page-211-0)

[Package](#page-408-0)

[tries](#page-420-4)

[Module Developer](#page-211-1)

Basic Software Designer

«performs»

«performs»

«output» 1

AUTOSAR CP Release 4.3.1

Basic Software Module Developer

«output» 1

«performs»

Basic Software Module Description

<span id="page-394-0"></span>**3.5.1.3 Define BSW Interfaces**

BSW Types

1

*Task Definition* **Define BSW Interfaces**

Performed by [Basic Software De-](#page-211-0)

Performed by [Basic Software](#page-211-1)

Consumes [BSW Standard](#page-408-0)

Consumes [ECU Resources](#page-316-1)

395 of 520

Consumes [BSW Types](#page-420-3) 1 Consumes [Basic Software En-](#page-420-4)

0..1 «input»

BSW Standard Package

Basic Software Entries

1

Define BSW Interfaces

«input»

«input»

1

0..1

Basic Software Designer

«performs»

<span id="page-394-1"></span>ECU Resources Description

the BSW Module Description. This includes an abstraction of the required and provided C-functions, as well as triggers and modes. Note that this task also exists for modules standardized by AUTOSAR, as it may be required to decide on optional or alternative elements and

«input»

0..1

**Figure 3.108: Define BSW Interfaces**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks

*Description* Define the interfaces for a particular BSW Module or cluster as part of

to add allowed project specific extensions.

1

1

1

0..1

0..1

Document ID 068: AUTOSAR\_TR\_Methodology

— AUTOSAR CONFIDENTIAL —

*Brief Description* Define the interfaces for a single BSW Module.

[Module Developer](#page-211-1)

*Relation Type Related Element Mul. Note*

[signer](#page-211-0)

[tries](#page-420-4)

[Package](#page-408-0)

[Description](#page-316-1)

AUTOSAR CP Release 4.3.1

<span id="page-395-1"></span>BSW Module Vendor-Specific Configuration Parameter Definition

Document ID 068: AUTOSAR\_TR\_Methodology

Basic Software Module Developer

«output» <sup>1</sup>

0..1

«performs»

*Relation Type Related Element Mul. Note*

[tion](#page-421-1)

<span id="page-395-0"></span>**3.5.1.4 Define Vendor Specific Module Definition**

Basic Software Designer

1 «input»

*Task Definition* **Define Vendor Specific Module Definition**

Parameters).

[Module Developer](#page-211-1)

[dardized ECU](#page-417-2) [Configuration Pa](#page-417-2)[rameter Definition](#page-417-2)

[Vendor- Specific](#page-419-1) [Configuration Pa](#page-419-1)[rameter Definition](#page-419-1)

*Relation Type Related Element Mul. Note*

[signer](#page-211-0)

Performed by [Basic Software De-](#page-211-0)

Performed by [Basic Software](#page-211-1)

Consumes [AUTOSAR Stan-](#page-417-2)

Produces [BSW Module](#page-419-1)

AUTOSAR Standardized ECU Configuration Parameter Definition

*Brief Description*

396 of 520

[Module Descrip-](#page-421-1)

1

**Table 3.220: Define BSW Interfaces**

Define Vendor Specific Module Definition

**Figure 3.109: Define Vendor Specific Module Definition**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks

0..1

0..1

1

1

**Table 3.221: Define Vendor Specific Module Definition**

— AUTOSAR CONFIDENTIAL —

*Description* Define the Vendor Specific Module Definition (=Configuration

0..1

«performs»

Produces [Basic Software](#page-421-1)

AUTOSAR CP Release 4.3.1

Basic Software Module Internal Behavior

Basic Software Designer

task is required during BSW module development in order to be able to

generate the API to the BSW Scheduler. In addition, local data (variables or parameters) may be defined during this task in order to use the AUTOSAR data type system for module local data and to

«output» 1

«performs»

<span id="page-396-0"></span>**3.5.1.5 Define BSW Behavior**

BSW Standard Package

0..1

Basic Software Module Description

1

*Task Definition* **Define BSW Behavior**

Performed by [Basic Software De-](#page-211-0)

Consumes [Basic Software](#page-421-1)

Consumes [BSW Standard](#page-408-0)

Produces [Basic Software](#page-422-2)

397 of 520

*Relation Type Related Element Mul. Note*

[signer](#page-211-0)

[tion](#page-421-1)

[Package](#page-408-0)

[Behavior](#page-422-2)

[Module Descrip-](#page-421-1)

[Module Internal](#page-422-2)

Define BSW Behavior

<span id="page-396-1"></span>**Figure 3.110: Define BSW Behavior**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks *Brief Description* Define the BSW Behavior related to a BSW Module Description. *Description* Define the BSW Behavior related to a BSW Module Description. This

generate measurement & calibration support.

1

1

0..1

1

**Table 3.222: Define BSW Behavior**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

«input»

«input»

1

AUTOSAR CP Release 4.3.1

<span id="page-397-1"></span>Basic Software Module Timing

Basic Software Module Developer

«performs»

for the Internal Behavior (BSWModuleEntities) of a BSW module

for the Internal Behavior (BSWModuleEntities) of a BSW module

Define BSW Module Timing

**Figure 3.111: Define BSW Module Timing**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks *Brief Description* Define BSWModuleTiming (TimingDescription and TimingConstraints)

*Description* Define BSWModuleTiming (TimingDescription and TimingConstraints)

1

1

1

**Table 3.223: Define BSW Module Timing**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

1 1 «input» «output» 1

<span id="page-397-0"></span>**3.5.1.6 Define BSW Module Timing**

Basic Software Module Internal

*Task Definition* **Define BSW Module Timing**

*Relation Type Related Element Mul. Note*

[Behavior](#page-422-2)

[Module Developer](#page-211-1)

[Module Internal](#page-422-2)

[Module Timing](#page-425-3)

Performed by [Basic Software](#page-211-1)

Consumes [Basic Software](#page-422-2)

Produces [Basic Software](#page-425-3)

398 of 520

Behavior

AUTOSAR CP Release 4.3.1

Basic Software Module Interlink Header

«output»

«output» <sup>1</sup>

«performs»

1

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

Basic Software Module Developer

<span id="page-398-1"></span>Basic Software Interlink Types Header

<span id="page-398-0"></span>**3.5.1.7 Generate BSW Contract Header Files**

Basic Software Module Internal Behavior

«input» 1

1

«input»

Basic Software Module Implementation Description

1

Basic Software Module Description

Generate BSWM Contract Header Files

«input»

*Task Definition* **Generate BSWM Contract Header Files**

*Relation Type Related Element Mul. Note*

[tion](#page-421-1)

[Module Developer](#page-211-1)

[Module Descrip-](#page-421-1)

[Module Implemen](#page-422-1)[tation Description](#page-422-1)

[Module Internal](#page-422-2)

[Behavior](#page-422-2)

[Package](#page-408-0)

Performed by [Basic Software](#page-211-1)

Consumes [Basic Software](#page-421-1)

Consumes [Basic Software](#page-422-1)

Consumes [Basic Software](#page-422-2)

Consumes [BSW Standard](#page-408-0)

399 of 520

BSW Standard Package

0..1

«input»

1

Component API Generator Tool

so-called "contract phase". These headers will allow to link the module

«used tool»

**Figure 3.112: Generate BSW Contract Header Files**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks

Meth.bindingTime = CodeGenerationTime

lateron with the RTE (namely the BSW Scheduler).

1

0..1

— AUTOSAR CONFIDENTIAL —

*Description* Generate the header files needed for a BSW module as part of the

*Brief Description* Generate Basic Softwaree Module Contract Header Files

AUTOSAR CP Release 4.3.1

Basic Software Module Core

Basic Software Module Core Source Code

Basic Software Module Implementation Description

Build Action Manifest

Document ID 068: AUTOSAR\_TR\_Methodology

Custom Transformer

0..1

Header

1

«output»

«output»

 «output» 0..1

1

0..1

Basic Software Module Developer

1 Meth.bindingTime =

1 Meth.bindingTime =

BSW Standard Package

«performs»

1

**Table 3.224: Generate BSWM Contract Header Files**

Implement a BSW Module

1

«input»

0..1

ECU Resources Description

0..1

«input»

Basic Software Module Timing

«input»

0..1

«input»

Standard Header Files

1

«input»

«input»

Library Header Files

**Figure 3.113: Implement a BSW Module**

— AUTOSAR CONFIDENTIAL —

«input»

0..1

«output»

«output»

CodeGenerationTime

CodeGenerationTime

*Relation Type Related Element Mul. Note*

[Header](#page-427-2)

[Header](#page-426-2)

[Interlink Types](#page-427-2)

[Module Interlink](#page-426-2)

[Generator Tool](#page-391-1)

Produces [Basic Software](#page-427-2)

Produces [Basic Software](#page-426-2)

Used tool [Component API](#page-391-1)

<span id="page-399-0"></span>**3.5.1.8 Implement a BSW Module**

Behavior

«input» 1

Basic Software Module Description

Basic Software Module Interlink

1

1

Basic Software Interlink Types Header

Header

400 of 520

Basic Software Module Internal

1

<span id="page-400-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Implement a BSW Module**

*Brief Description* Implement the source code of a BSW module.

descriptions.

[Module Developer](#page-211-1)

[Interlink Types](#page-427-2)

[Module Descrip-](#page-421-1)

[Module Interlink](#page-426-2)

[Module Internal](#page-422-2)

*Relation Type Related Element Mul. Note*

[Header](#page-427-2)

[Header](#page-426-2)

[Behavior](#page-422-2)

[Package](#page-408-0)

[Module Timing](#page-425-3)

[Module Core](#page-425-2)

[Module Implemen](#page-422-1)[tation Description](#page-422-1)

[Description](#page-316-1)

[Files](#page-429-2)

[Header](#page-425-2)

[Files](#page-208-1)

[tion](#page-421-1)

Performed by [Basic Software](#page-211-1)

Consumes [Basic Software](#page-427-2)

Consumes [Basic Software](#page-421-1)

Consumes [Basic Software](#page-426-2)

Consumes [Basic Software](#page-422-2)

Consumes [Standard Header](#page-208-1)

Consumes [BSW Standard](#page-408-0)

Consumes [Basic Software](#page-425-3)

Consumes [ECU Resources](#page-316-1)

Consumes [Library Header](#page-429-2)

Produces [Basic Software](#page-425-2)

Produces [Basic Software](#page-422-1)

401 of 520

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks

described by AUTOSAR completely, but included for completeness of the AUTOSAR use cases. Note that specification of an AUTOSAR standard module imposes several requirements, e.g. the inclusion of

In addition to the code, this task also produces the necessary XML

Optionally, a build action manifest may be created or modified in order to be used for code generation or further processing of the code.

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

0..1 Meth.bindingTime = SystemDesignTime

0..1 Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

1 Meth.bindingTime =

0..1 Meth.bindingTime =

1 Meth.bindingTime =

1 Meth.bindingTime =

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

*Description* Implement the source code of a BSW module. This task is not

certain header files, onto this task.

Meth.bindingTime = CodeGenerationTime

1

0..1

— AUTOSAR CONFIDENTIAL —

AUTOSAR CP Release 4.3.1

0..1 The creation of source code is optional,

Manifest.

0..1

0..1

**Table 3.225: Implement a BSW Module**

Develop BSW Module Generator

**Figure 3.114: Develop BSW Module Generator**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks

<span id="page-401-1"></span>1

1

0..\*

— AUTOSAR CONFIDENTIAL —

«performs»

Basic Software Module Developer

«output» 1

Meth.bindingTime = CodeGenerationTime

> BSW Module Generator

Document ID 068: AUTOSAR\_TR\_Methodology

since it might be generated completely in a later step based on the Build Action

*Relation Type Related Element Mul. Note*

[fest](#page-424-1)

[former](#page-430-3)

[Module Core](#page-426-1) [Source Code](#page-426-1)

Produces [Basic Software](#page-426-1)

Produces [Build Action Mani-](#page-424-1)

Produces [Custom Trans-](#page-430-3)

<span id="page-401-0"></span>**3.5.1.9 Develop BSW Module Generator**

BSW Standard Package

1

«input»

«input»

*Description* Develop a generator for one or more BSW modules.

[Module Developer](#page-211-1)

[Vendor- Specific](#page-419-1) [Configuration Pa](#page-419-1)[rameter Definition](#page-419-1)

BSW Module Vendor-Specific Configuration Parameter Definition

*Task Definition* **Develop BSW Module Generator**

*Relation Type Related Element Mul. Note*

[Package](#page-408-0)

Performed by [Basic Software](#page-211-1)

Consumes [BSW Standard](#page-408-0)

Consumes [BSW Module](#page-419-1)

*Brief Description*

402 of 520

0..\*

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[erator](#page-416-3)

1

Basic Software Module Internal

1

Library Description

Basic Software Module Implementation Description

Library Object Code

Library Header Files

Document ID 068: AUTOSAR\_TR\_Methodology

1

1

Behavior

«output» 1

1

«output»

«output»

**Figure 3.115: Create Library**

— AUTOSAR CONFIDENTIAL —

«output»

**Table 3.226: Develop BSW Module Generator**

Basic Software Module Developer

«output»

ECU Integrator

«performs»

Produces [BSW Module Gen-](#page-416-3)

BSW Standard Package 1

«performs»

Create Library

403 of 520

0..1

1

«input»

<span id="page-402-0"></span>**3.5.1.10 Create Library**

AUTOSAR CP Release 4.3.1

*Task Definition* **Create Library**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks

*Description* Create a non-standardized library to be used within an Autosar ECU.

Meth.bindingTime = CodeGenerationTime

**Table 3.227: Create Library**

— AUTOSAR CONFIDENTIAL —

1

<span id="page-403-0"></span>The task is the same for the basic software and application level, but it is considered as a basic software task because no VFB resp. RTE abstraction is used. The output includes source code, header file and XML descriptions of the interfaces and of the implementation. A "dummy" BSW Behavior must be created too in order to be able to link

1 Used for standard types and

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

Document ID 068: AUTOSAR\_TR\_Methodology

specifications.

1 Meth.bindingTime =

1 Meth.bindingTime =

1 Meth.bindingTime =

1 Meth.bindingTime =

*Brief Description* Create a library to be used within an Autosar ECU.

the other two XML artifacts.

*Relation Type Related Element Mul. Note*

[Package](#page-408-0)

[Behavior](#page-422-2)

[Files](#page-429-2)

[Code](#page-430-4)

[Module Developer](#page-211-1)

[Module Implemen](#page-422-1)[tation Description](#page-422-1)

[Module Internal](#page-422-2)

Produces [Library Description](#page-429-1) 1 Meth.bindingTime =

Performed by [Basic Software](#page-211-1)

Produces [Basic Software](#page-422-1)

Produces [Basic Software](#page-422-2)

Produces [Library Header](#page-429-2)

Produces [Library Object](#page-430-4)

404 of 520

Performed by [ECU Integrator](#page-213-0) 1 Consumes [BSW Standard](#page-408-0)

AUTOSAR CP Release 4.3.1

Module Developer

Basic Software Module Object Code

Compiler

1 Meth.bindingTime = PreCompileTime

Document ID 068: AUTOSAR\_TR\_Methodology

CodeGenerationTime

«output» <sup>1</sup>

«performs»

«used tool»

Compile BSW Core Code

«input»

0..1

<span id="page-404-1"></span>Build Action Manifest

configurations. This task is mainly used to describe the use cases of BSW development for object code delivery. The output will only represent the "core code". During ECU integration, additional generated code may be added per module in response to ECU

**Figure 3.116: Compile BSW Core Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks *Brief Description* Compile the source code of a BSW modue without ECU specific

*Description* Compile the source code of a BSW modue without ECU specific

Meth.bindingTime = CompileTime

1

— AUTOSAR CONFIDENTIAL —

0..1

«input»

Library

Header Files Basic Software

<span id="page-404-0"></span>**3.5.1.11 Compile BSW Core Code**

Basic Software Module Core Source Code

Basic Software Module Interlink Header

1

1

Standard Header Files

> Basic Software Interlink Types Header

*Task Definition* **Compile BSW Core Code**

1

BSW RTE Prebuild Configuration Header

configurations.

configuration.

[Module Developer](#page-211-1)

[build Configuration](#page-427-3)

Consumes [BSW Types](#page-420-3) 1 Meth.bindingTime =

*Relation Type Related Element Mul. Note*

[Header](#page-427-3)

Performed by [Basic Software](#page-211-1)

Consumes [BSW RTE Pre-](#page-427-3)

405 of 520

«input»

«input»

«input»

«input»

1

«input»

«input»

Basic Software Module Core Header

1

AUTOSAR CP Release 4.3.1

1 Meth.bindingTime =

1 Meth.bindingTime =

1 Meth.bindingTime =

1 Meth.bindingTime =

1 Meth.bindingTime =

0..1 Meth.bindingTime =

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

0..1 The compilation can optionally be

1 Meth.bindingTime = CompileTime

controlled by a Build Action Manifest.

Document ID 068: AUTOSAR\_TR\_Methodology

*Relation Type Related Element Mul. Note*

[Header](#page-427-2)

[Header](#page-425-2)

[Header](#page-426-2)

[Files](#page-208-1)

[fest](#page-424-1)

[Files](#page-429-2)

[Code](#page-428-2)

[Interlink Types](#page-427-2)

[Module Core](#page-425-2)

[Module Core](#page-426-1) [Source Code](#page-426-1)

[Module Interlink](#page-426-2)

[Module Object](#page-428-2)

**Table 3.228: Compile BSW Core Code**

— AUTOSAR CONFIDENTIAL —

Consumes [Basic Software](#page-427-2)

Consumes [Basic Software](#page-425-2)

Consumes [Basic Software](#page-426-1)

Consumes [Basic Software](#page-426-2)

Consumes [Standard Header](#page-208-1)

Consumes [Build Action Mani-](#page-424-1)

Consumes [Library Header](#page-429-2)

Produces [Basic Software](#page-428-2)

406 of 520

Used tool [Compiler](#page-221-3) 1

AUTOSAR CP Release 4.3.1

BSW Standard Package

«performs»

«used tool»

variations which need to be set after generation of the RTE contract

binds all variations which need to be set after generation of the RTE contract header but before compilation of the module. The variant settings must be defined by the PredefinedVariant given as input.

The output is a BSW Module RTE Prebuild Configuration Header which

1 Meth.bindingTime =

CodeGenerationTime

Document ID 068: AUTOSAR\_TR\_Methodology

is included by the corresponding BSW Module Interlink Header, thereby resolving the variation points when compiled. Note that link

«input»

0..1

<span id="page-406-1"></span>Component API Generator Tool

BSW RTE Prebuild Configuration Header

«output» 1

Basic Software Module Developer

<span id="page-406-0"></span>**3.5.1.12 Generate BSW Module Prebuild Dataset**

Basic Software Module Internal Behavior

> Basic Software Module Implementation Description

*Task Definition* **Generate BSW Module Prebuild Data Set**

*Relation Type Related Element Mul. Note*

[tion](#page-421-1)

[Module Developer](#page-211-1)

[Module Descrip-](#page-421-1)

Performed by [Basic Software](#page-211-1)

Consumes [Basic Software](#page-421-1)

407 of 520

«input»

1

«input»

«input»

Basic Software Module Description

1

1

Predefined Variant

System Constant Value Set

1

Generate BSW Module Prebuild Data Set

**Figure 3.117: Generate BSW Module Prebuild Dataset**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Tasks *Brief Description* Prebuild Data Set Generation Phase for a BSW module: It binds all

*Description* Prebuild Data Set Generation Phase for a basic software module: It

time variants are not allowed here.

Meth.bindingTime = PreCompileTime

1

— AUTOSAR CONFIDENTIAL —

header but before compilation of the module.

«input»

«input»

1

AUTOSAR CP Release 4.3.1

1 Meth.bindingTime =

1 Meth.bindingTime =

1

0..1

1

**Table 3.229: Generate BSW Module Prebuild Data Set**

BSW Standard Package

**Figure 3.118: BSW Standard Package**

— AUTOSAR CONFIDENTIAL —

AUTOSAR Standard Types

1

«SPEM\_Aggregation»

«SPEM\_Aggregation»

AUTOSAR Platform Types

Document ID 068: AUTOSAR\_TR\_Methodology

1

CodeGenerationTime

CodeGenerationTime

1 Meth.bindingTime = PreCompileTime

*Relation Type Related Element Mul. Note*

[Behavior](#page-422-2)

[Value Set](#page-210-1)

[Package](#page-408-0)

[Header](#page-427-3)

[Module Implemen](#page-422-1)[tation Description](#page-422-1)

[Module Internal](#page-422-2)

[build Configuration](#page-427-3)

AUTOSAR Standardized ECU Configuration Parameter Definition

1

«SPEM\_Aggregation»

[Generator Tool](#page-391-1)

Consumes [Basic Software](#page-422-1)

Consumes [Basic Software](#page-422-2)

Consumes [BSW Standard](#page-408-0)

Produces [BSW RTE Pre-](#page-427-3)

Used tool [Component API](#page-391-1)

<span id="page-407-0"></span>**3.5.2 Work Products**

408 of 520

<span id="page-407-1"></span>**3.5.2.1 BSW Standard Package**

AUTOSAR Software Module Specification

\*

«SPEM\_Aggregation»

Consumes [Predefined Variant](#page-207-0) 1 Consumes [System Constant](#page-210-1)

<span id="page-408-0"></span>AUTOSAR CP Release 4.3.1

*Deliverable* **BSW Standard Package**

*Kind* Delivered

Aggregates [AUTOSAR Plat-](#page-416-2)

Aggregates [AUTOSAR Stan-](#page-415-2)

Aggregates [AUTOSAR Stan-](#page-417-2)

Aggregates [AUTOSAR Soft-](#page-415-3)

Consumed by [Design Basic Soft-](#page-96-0)

Consumed by [Develop BSW](#page-100-3)

Consumed by [Develop BSW](#page-401-1)

Consumed by [Develop Basic](#page-94-4)

Consumed by [Define BSW Be-](#page-396-1)

Consumed by [Define BSW En-](#page-393-1)

Consumed by [Define BSW Inter-](#page-394-1)

Consumed by [Generate BSW](#page-406-1)

Consumed by [Generate BSWM](#page-398-1)

Consumed by [Implement a BSW](#page-400-0)

409 of 520

[ware](#page-96-0)

[Module](#page-100-3)

[Software](#page-94-4)

[havior](#page-396-1)

[tries](#page-393-1)

[faces](#page-394-1)

[Data Set](#page-406-1)

[Files](#page-398-1)

[Module](#page-400-0)

Consumed by [Define BSW Types](#page-392-2) 0..1

products

the RTE.

*Relation Type Related Element Mul. Note*

methodology.

[form Types](#page-416-2)

[dard Types](#page-415-2)

[dardized ECU](#page-417-2) [Configuration Pa](#page-417-2)[rameter Definition](#page-417-2)

[ware Module](#page-415-3) [Specification](#page-415-3)

[Module Generator](#page-401-1)

[Module Prebuild](#page-406-1)

[Contract Header](#page-398-1)

Consumed by [Create Library](#page-403-0) 1 Used for standard types and

*Brief Description* Package containing standard artifacts for BSW.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

*Description* Contains the standard specifications and standard ARXML artifacts to

1

1

1

0..\*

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

**Table 3.230: BSW Standard Package**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

be used within the AUTOSAR basic software and for the generation of

This deliverable is released by AUTOSAR and is readonly within the

specifications.

AUTOSAR CP Release 4.3.1

BSW Module Vendor-Specific Configuration Parameter Definition

<span id="page-409-0"></span>**3.5.2.2 BSW Module Bundle**

Basic Software Module Description

Basic Software Entries

«SPEM\_Aggregation»

0..1

1..\*

«SPEM\_Aggregation»

BSW Design Bundle

products

[S Bundle](#page-411-1) *Relation Type Related Element Mul. Note*

[tion](#page-421-1)

[tries](#page-420-4)

[Module Descrip-](#page-421-1)

[Module Timing](#page-425-3)

*Deliverable* **BSW Module Bundle**

*Kind* Delivered

Aggregates [Basic Software](#page-421-1)

Aggregates [Basic Software En-](#page-420-4)

Aggregates [Basic Software](#page-425-3)

*Brief Description*

410 of 520

«extends»

BSW Module Bundle

«SPEM\_Aggregation»

0..\*

BSW Types

Basic Software Module Timing

0..1

«SPEM\_Aggregation»

BSW Module Delivered Bundle

<span id="page-409-1"></span>BSW Module Integration Bundle

**Figure 3.119: BSW Module Bundle**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

maybe blueprints completely or partially. .

*Extended by* [BSW Design Bundle,](#page-410-1) [BSW Module Delivered Bundle,](#page-412-1) [BSW Module IC](#page-411-1)

1..\*

0..1

0..1

— AUTOSAR CONFIDENTIAL —

modules. It is used as a basis for extended deliverables.

The deliverable aggregates the ARXML definitions on the interface level including vendor specific configuration parameter definition.

According to the role of the extended deliverable, these elements

*Description* Generic deliverable representing a bundle of one or more BSW

«extends»

«extends»

BSW Module ICS Bundle

Document ID 068: AUTOSAR\_TR\_Methodology

«extends»

0..\*

«SPEM\_Aggregation»

AUTOSAR CP Release 4.3.1

0..\* The configuration parameter definitions of the modules under test - needed for static check against the standardized

configuration parameters.

*Relation Type Related Element Mul. Note*

[Vendor- Specific](#page-419-1) [Configuration Pa](#page-419-1)[rameter Definition](#page-419-1)

**Table 3.231: BSW Module Bundle**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

*Description* A bundle of one or more BSW modules used in the design phase.

maybe blueprints completely or partially.

1..\*

1..\*

**Table 3.232: BSW Design Bundle**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

It contains only definitions on the interface level. These elements

Aggregates [BSW Module](#page-419-1)

<span id="page-410-0"></span>**3.5.2.3 BSW Design Bundle**

*Kind* Delivered

*Brief Description*

411 of 520

Aggregates [BSW Types](#page-420-3) 0..\*

*Deliverable* **BSW Design Bundle**

*Extends* [BSW Module Bundle](#page-409-1)

Produced by [Design Basic Soft-](#page-96-0)

Consumed by [Develop BSW](#page-100-3)

<span id="page-410-1"></span>products

*Relation Type Related Element Mul. Note*

[ware](#page-96-0)

[Module](#page-100-3)

AUTOSAR CP Release 4.3.1

<span id="page-411-0"></span>**3.5.2.4 BSW Module ICS Bundle**

BSW Module Bundle

«extends»

BSW Module ICS Bundle

> Basic Software Module Implementation Description

**Figure 3.120: BSW Module ICS Bundle**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

*Description* Deliverable containing the Implementation Conformance Statement (ICS) for one or more BSW modules.

1..\*

**Table 3.233: BSW Module ICS Bundle**

— AUTOSAR CONFIDENTIAL —

1 «SPEM\_Aggregation»

> <span id="page-411-1"></span>Basic Software Module Object Code

1 The administrative elements (e.g.

0..\* The predefined configurations

configured.

version info) of the Implementation model needed for the conformance test.

implemented by the modules under test. The modules under test are completely

Document ID 068: AUTOSAR\_TR\_Methodology

1..\*

«SPEM\_Aggregation»

BSW Module Preconfigured Configuration

products

*Relation Type Related Element Mul. Note*

[Code](#page-428-2)

[uration](#page-417-1)

[Module Implemen](#page-422-1)[tation Description](#page-422-1)

[Module Object](#page-428-2)

[configured Config-](#page-417-1)

*Deliverable* **BSW Module ICS Bundle**

*Brief Description*

412 of 520

*Kind* Delivered

*Extends* [BSW Module Bundle](#page-409-1)

Aggregates [Basic Software](#page-422-1)

Aggregates [Basic Software](#page-428-2)

Aggregates [BSW Module Pre-](#page-417-1)

0..\*

«SPEM\_Aggregation»

AUTOSAR CP Release 4.3.1

Basic Software Module Internal Behavior

1..\*

BSW Module Generator

0..\*

Basic Software Module Implementation Description

Basic Software Interlink Types Header

BSW RTE Prebuild Configuration Header

Document ID 068: AUTOSAR\_TR\_Methodology

0..\*

<span id="page-412-0"></span>**3.5.2.5 BSW Module Delivered Bundle**

Build Action Manifest

0..\* «SPEM\_Aggregation»

«SPEM\_Aggregation»

BSW Module Delivered Bundle

«SPEM\_Aggregation»

0..1

BSW Module Integration Bundle

**Figure 3.121: BSW Module Delivered Bundle**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

integration (code and ARXML descriptions).

1..\*

— AUTOSAR CONFIDENTIAL —

*Description* Deliverable containing one or more BSW modules delivered for

extended during ECU integration.

«extends»

<span id="page-412-1"></span>Basic Software Module Interlink Header

It can still contain blueprints for some of the elements which need to be

«SPEM\_Aggregation»

«SPEM\_Aggregation»

«SPEM\_Aggregation»

«SPEM\_Aggregation»

«SPEM\_Aggregation»

1..\*

1..\* «SPEM\_Aggregation»

0..\*

Basic Software Module Core Header

«SPEM\_Aggregation»

1..\*

*Deliverable* **BSW Module Delivered Bundle**

*Extended by* [BSW Module Integration Bundle](#page-480-2)

*Relation Type Related Element Mul. Note*

[Header](#page-425-2)

[Module Core](#page-425-2)

*Extends* [BSW Module Bundle](#page-409-1)

Aggregates [Basic Software](#page-425-2)

products

«SPEM\_Aggregation»

«SPEM\_Aggregation»

Basic Software Module Core Source Code

*Kind* Delivered

0..\*

0..\*

Basic Software Module Object Code

*Brief Description*

413 of 520

BSW Module Preconfigured Configuration

BSW Module Recommended Configuration

0..\*

BSW Module Bundle

«extends»

AUTOSAR CP Release 4.3.1

0..1 The build action manifest to be used for the delivered basic software.

1..\* Need vendor specific configuration

pre-configured values.

parameters and their recommended or

Document ID 068: AUTOSAR\_TR\_Methodology

*Relation Type Related Element Mul. Note*

[Header](#page-426-2)

[Behavior](#page-422-2)

[fest](#page-424-1)

[erator](#page-416-3)

[uration](#page-417-1)

[Header](#page-427-3)

[Header](#page-427-2)

[Code](#page-428-2)

[Module](#page-100-3)

[Software](#page-94-4)

[Variant](#page-432-1)

[for ECU](#page-105-3)

[figuration](#page-106-2)

[Module Implemen](#page-422-1)[tation Description](#page-422-1)

[Module Interlink](#page-426-2)

[Module Internal](#page-422-2)

[configured Config-](#page-417-1)

[build Configuration](#page-427-3)

[Interlink Types](#page-427-2)

[Module Core](#page-426-1) [Source Code](#page-426-1)

[Module Object](#page-428-2)

[Ecu Configuration](#page-433-1)

[ECU Configuration](#page-434-1)

[Recommended](#page-419-2) [Configuration](#page-419-2)

1..\*

1..\*

1..\*

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

0..\*

1

1..\*

1..\*

1..\*

1..\*

1..\*

— AUTOSAR CONFIDENTIAL —

Aggregates [Basic Software](#page-422-1)

Aggregates [Basic Software](#page-426-2)

Aggregates [Basic Software](#page-422-2)

Aggregates [Build Action Mani-](#page-424-1)

Aggregates [BSW Module Gen-](#page-416-3)

Aggregates [BSW Module Pre-](#page-417-1)

Aggregates [BSW Module](#page-419-2)

Aggregates [BSW RTE Pre-](#page-427-3)

Aggregates [Basic Software](#page-427-2)

Aggregates [Basic Software](#page-426-1)

Aggregates [Basic Software](#page-428-2)

Produced by [Develop BSW](#page-100-3)

Produced by [Develop Basic](#page-94-4)

Consumed by [Define Integration](#page-432-1)

Consumed by [Generate Base](#page-433-1)

Consumed by [Generate Updated](#page-434-1)

Consumed by [Integrate Software](#page-105-3)

Consumed by [Prepare ECU Con-](#page-106-2)

414 of 520

Consumed by [Configure Com](#page-453-0) 0..1

AUTOSAR CP Release 4.3.1

0..1 Predefined or recommended

0..1 Predefined or recommended

0..1 Predefined or recommended

BSW.

BSW.

BSW.

BSW.

0..\*

0..1

Consumed by [Configure OS](#page-439-0) 0..\* OS Resources required by Basic

Consumed by [Configure RTE](#page-441-0) 0..\* Input from the BSW Module Description

**Table 3.234: BSW Module Delivered Bundle**

— AUTOSAR CONFIDENTIAL —

may be used.

Software.

configuration values, vendor specific parameters, ServiceNeeds defined by

configuration values, vendor specific parameters, ServiceNeeds defined by

configuration values, vendor specific parameters, ServiceNeeds defined by

configuration values, vendor specific parameters, ServiceNeeds defined by

In addition, the Build Action Manifest

Optional Input: Basic Software Module Timing, e.g. execution order constraints.

Optional Input: Basic Software Module Timing, e.g. execution order constraints.

Document ID 068: AUTOSAR\_TR\_Methodology

is needed related to Scheduling, Exclusive Areas, Triggers and Modes.

0..1 Required in order to define a mapping between SWC and BSW.

*Relation Type Related Element Mul. Note*

[nostics](#page-447-1)

[Management](#page-444-0)

[dog Manager](#page-442-1)

[Component](#page-449-0)

[ware abstraction](#page-454-1)

[Configure Trans-](#page-459-1)

[former](#page-459-1)

<span id="page-414-0"></span>**3.5.2.6 AUTOSAR Software Module Specification**

415 of 520

Consumed by [Configure NvM](#page-445-1) 0..1 Predefined or recommended

Consumed by [Configure Diag-](#page-447-1)

Consumed by [Configure Mode](#page-444-0)

Consumed by [Configure Watch-](#page-442-1)

Consumed by [Create Service](#page-449-0)

Consumed by [Configure IO Hard-](#page-454-1)

Consumed by [Configure Debug](#page-457-0) 0..\* Consumed by [Configure ECUC](#page-437-0) 0..\*

Consumed by [Configure MCAL](#page-455-1) 0..1

<span id="page-415-3"></span>AUTOSAR CP Release 4.3.1

*Artifact* **AUTOSAR Software Module Specification**

products *Brief Description* The standard sofware module specification.

AUTOSAR.

*Relation Type Related Element Mul. Note*

*Artifact* **AUTOSAR Standard Types**

[Package](#page-408-0)

products

*Relation Type Related Element Mul. Note*

[Package](#page-408-0)

DataType

Std\_ReturnType).

[Standard Package](#page-268-1)

Aggregated by [BSW Standard](#page-408-0)

<span id="page-415-0"></span>**3.5.2.7 AUTOSAR Standard Types**

*Kind* AUTOSAR XML

Aggregated by [BSW Standard](#page-408-0)

Aggregated by [VFB AUTOSAR](#page-268-1)

Use meta model element Implementation

<span id="page-415-1"></span>**3.5.2.8 AUTOSAR Platform Types**

416 of 520

*Kind* Text

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

<span id="page-415-2"></span>0..\*

**Table 3.235: AUTOSAR Software Module Specification**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

1

1

1

**Table 3.236: AUTOSAR Standard Types**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

*Brief Description* Contains all the standardized module definition parameters. *Description* ARXML description of the AUTOSAR standard types (e.g.

It is published as a textual specification, but can be seen as a Basic Software Design bundle in the methodology, consisting mainly of blueprints. It may be published as ARXML in future releases of

*Description* Specification of a standardized Basic Software Module (SWS).

<span id="page-416-2"></span>AUTOSAR CP Release 4.3.1

*Artifact* **AUTOSAR Platform Types**

*Kind* AUTOSAR XML

Aggregated by [BSW Standard](#page-408-0)

Aggregated by [VFB AUTOSAR](#page-268-1)

Use meta model element SwBaseType 1

*Artifact* **BSW Module Generator**

Use meta model element Implementation

<span id="page-416-0"></span>**3.5.2.9 BSW Module Generator**

*Kind* Custom

Aggregated by [BSW Module De-](#page-412-1)

Produced by [Develop BSW](#page-401-1)

Consumed by [Generate BS](#page-461-0)

*Brief Description*

417 of 520

products

*Relation Type Related Element Mul. Note*

[Package](#page-408-0)

DataType

products

*Relation Type Related Element Mul. Note*

[Code](#page-461-0)

configuration code.

[livered Bundle](#page-412-1)

[Module Generator](#page-401-1)

[W Configuration](#page-461-0)

[Standard Package](#page-268-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

*Description* ARXML description of the standardized part of the AUTOSAR platform

refined for each processor platform.

1

1

<span id="page-416-3"></span>1

**Table 3.237: AUTOSAR Platform Types**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

0..\*

1

**Table 3.238: BSW Module Generator**

— AUTOSAR CONFIDENTIAL —

<span id="page-416-1"></span>**3.5.2.10 AUTOSAR Standardized ECU Configuration Parameter Definition**

*Description* A generator that comes as part of one or more delivered BSW

platform independent.

• ImplementationDataTypes for the platform types - this part is still

• Blueprints of the underlying BaseTypes. These have to be

modules. It can be put into a framework to let it generate a module's

0..1 This is an input in case a generator

framework is used which has to run some module specific generator code.

Document ID 068: AUTOSAR\_TR\_Methodology

*Brief Description* Contains all the standardized module definition parameters.

types. It consists of

<span id="page-417-2"></span>AUTOSAR CP Release 4.3.1

*Artifact* **AUTOSAR Standardized ECU Configuration Parameter Definition** *Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

*Description* Contains all the standardized module definition parameters. These

1

1

0..1

0..1

0..1

<span id="page-417-1"></span>0..1

**Table 3.239: AUTOSAR Standardized ECU Configuration Parameter Definition**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

*Brief Description* Configuration parameter values that are fixed to the object code and cannot be changed without recompilation. *Description* Configuration parameter values that are pre-configured in the delivered

code. They cannot be changed during the ECU integration of the code.

Document ID 068: AUTOSAR\_TR\_Methodology

Pre-configuration is possible for object and source code as well.

0..\*

— AUTOSAR CONFIDENTIAL —

parameters must be referred by the vendor specific configuration of a

*Brief Description* Contains all the standardized module definition parameters.

products

*Relation Type Related Element Mul. Note*

[Package](#page-408-0)

[Definition](#page-395-1)

[nostics](#page-447-1)

*Kind* AUTOSAR XML

Aggregated by [BSW Standard](#page-408-0)

Consumed by [Configure Diag-](#page-447-1)

Consumed by [Configure IO Hard-](#page-454-1)

Consumed by [Configure Mode](#page-444-0)

*Kind* AUTOSAR XML

418 of 520

Aggregated by [BSW Module De-](#page-412-1)

Consumed by [Configure Debug](#page-457-0) 1 Consumed by [Define Vendor](#page-395-1)

Consumed by [Configure Com](#page-453-0) 0..1

Consumed by [Configure ECUC](#page-437-0) 0..1

Consumed by [Configure MCAL](#page-455-1) 0..1

Consumed by [Configure NvM](#page-445-1) 0..1 Consumed by [Configure OS](#page-439-0) 0..1 Use meta model element EcucModuleDef 1

specific module.

[Specific Module](#page-395-1)

[ware abstraction](#page-454-1)

[Management](#page-444-0)

[former](#page-459-1)

<span id="page-417-0"></span>**3.5.2.11 BSW Module Preconfigured Configuration**

products

*Relation Type Related Element Mul. Note*

[livered Bundle](#page-412-1)

[Configure Trans-](#page-459-1)

*Artifact* **BSW Module Preconfigured Configuration**

AUTOSAR CP Release 4.3.1

implemented by the modules under test. The modules under test are completely

memclasses: Set the parameter values that define generic MemClassSymbols (i.e. those not defined by modules or

Set the parameter values that define the implementation behind all kind of MemClassSymbols (generic and local

Meth.bindingTime = SystemDesignTime

Meth.bindingTime = SystemDesignTime

Meth.bindingTime = SystemDesignTime

Meth.bindingTime = SystemDesignTime

Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

1..\* MemMapAddressingModeSet: Collection of compiler specific configuration elements for memory allocation and

1..\* MemMapAddressingModeSet: Collection of compiler specific configuration elements for memory allocation.

1..\* CompilerMemClassConfiguration: The parameters "MemMapCompilerMem-

> "MemMapGenericCompilerMem-ClassSymbolImpl" define the implementation behind a MemClassSymbol.

1..\* MemMapAddressingModeSet: Collection of compiler specific configuration elements for memory allocation.

ClassSymbolImpl" and

0..\* The predefined configurations

1..\* MemMap config for compiler

1..\* MemMapAddressingModeSet:

addressing modes.

configured.

SWCs.).

ones).

*Relation Type Related Element Mul. Note*

[Bundle](#page-411-1)

[Classes](#page-198-0)

[piler Memory](#page-198-0)

[Addressing Modes](#page-189-1)

[Memmap Allo-](#page-191-0)

[Memory Mapping](#page-193-0)

[Memory Mapping](#page-196-0)

1

**Table 3.240: BSW Module Preconfigured Configuration**

— AUTOSAR CONFIDENTIAL —

figurationValues

[Header](#page-196-0)

<span id="page-418-0"></span>**3.5.2.12 BSW Module Recommended Configuration**

[cation](#page-191-0)

[Header](#page-193-0)

[Configuration](#page-199-1)

Aggregated by [BSW Module ICS](#page-411-1)

Produced by [Configure Com-](#page-198-0)

Produced by [Define Memory](#page-189-1)

Consumed by [Generate BSW](#page-193-0)

Consumed by [Generate Compiler](#page-199-1)

Consumed by [Generate SWC](#page-196-0)

Use meta model element EcucModuleCon-

419 of 520

Consumed by [Configure](#page-191-0)

<span id="page-419-2"></span>AUTOSAR CP Release 4.3.1

*Artifact* **BSW Module Recommended Configuration**

*Brief Description* Recommended "default" configuration parameter values.

products

*Relation Type Related Element Mul. Note*

[livered Bundle](#page-412-1)

figurationValues

products

*Relation Type Related Element Mul. Note*

[dle](#page-409-1)

[sign Bundle](#page-321-2)

[Definition](#page-395-1)

[Code](#page-461-0)

format (ModuleDef).

[Specific Module](#page-395-1)

[Module Generator](#page-401-1)

[W Configuration](#page-461-0)

*Kind* AUTOSAR XML

Aggregated by [BSW Module De-](#page-412-1)

Use meta model element EcucModuleCon-

*Kind* AUTOSAR XML

Aggregated by [Transformer De-](#page-321-2)

Aggregated by [BSW Module Bun-](#page-409-1)

Produced by [Define Vendor](#page-395-1)

Consumed by [Develop BSW](#page-401-1)

Consumed by [Generate BS](#page-461-0)

420 of 520

Use meta model element EcucModuleDef 1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

*Description* Set of configuration parameter values, which are recommended by the

Module Preconfigured Configuration.

0..\*

<span id="page-419-1"></span>1

**Table 3.241: BSW Module Recommended Configuration**

*Artifact* **BSW Module Vendor- Specific Configuration Parameter Definition** *Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

0..1

1

0..\*

0..\*

**Table 3.242: BSW Module Vendor- Specific Configuration Parameter Definition**

— AUTOSAR CONFIDENTIAL —

Consumed by [Configure RTE](#page-441-0) 1 The definitions for the module RTE

*Brief Description* Vendor specific parameter definition for a module. This defines the format of the parameters, not its values. *Description* Vendor specific parameter definition for a module. This defines the

<span id="page-419-0"></span>**3.5.2.13 BSW Module Vendor Specific Configuration Parameter Definition**

module vendor as a default, but are not mandatory for the integration. There can be more than one such set in order to allow for variable usage of the module. This artifact does not include values of so-called published parameters. These must always be given as Basic Software

format of the parameters, not its values. In case of a standardized module, it redefines the existing standardized configuration parameter

> 0..\* The configuration parameter definitions of the modules under test - needed for static check against the standardized

Document ID 068: AUTOSAR\_TR\_Methodology

configuration parameters.

AUTOSAR CP Release 4.3.1

<span id="page-420-0"></span>**3.5.2.14 BSW Types**

*Artifact* **BSW Types**

*Kind* AUTOSAR XML

Aggregated by [BSW Module Bun-](#page-409-1)

Consumed by [Define BSW En-](#page-393-1)

Consumed by [Define BSW Inter-](#page-394-1)

<span id="page-420-1"></span>**3.5.2.15 Basic Software Entries**

Use meta model element AutosarDataType 1

*Artifact* **Basic Software Entries**

*Kind* AUTOSAR XML

Aggregated by [BSW Module Bun-](#page-409-1)

Produced by [Define BSW En-](#page-393-1)

Consumed by [Define BSW Inter-](#page-394-1)

Use meta model element BswModuleEntry 1

<span id="page-420-2"></span>**3.5.2.16 Basic Software Module Description**

421 of 520

<span id="page-420-3"></span>products

Description

[Core Code](#page-404-1)

*Relation Type Related Element Mul. Note*

[dle](#page-409-1)

[tries](#page-393-1)

[faces](#page-394-1)

products

*Relation Type Related Element Mul. Note*

[dle](#page-409-1)

[tries](#page-393-1)

[faces](#page-394-1)

*Brief Description* Set of signatures for calls between BSW modules.

associated properties.

In/out [Define BSW Types](#page-392-2) 1 Consumed by [Compile BSW](#page-404-1)

*Brief Description* Set of data types for usage within the Basic Software.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

*Description* Set of data types (arxml descriptions) for usage by Basic Software

Modules. They will be referred by the Basic Software Module

1 Meth.bindingTime =

CodeGenerationTime

0..\*

1

1

<span id="page-420-4"></span>**Table 3.243: BSW Types**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

*Description* Set of signatures for calls between BSW modules. Defining such a set

0..1

1

1

**Table 3.244: Basic Software Entries**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

as a separate artifact allows for a better reuse by several BSW modules.They are decribed in terms of the meta-model element BswModuleEntry which represents a C-function signature and

<span id="page-421-1"></span>AUTOSAR CP Release 4.3.1

*Artifact* **Basic Software Module Description**

products

improve their reuse.

[Module Prebuild](#page-406-1)

[Contract Header](#page-398-1)

[Memory Mapping](#page-193-0)

*Relation Type Related Element Mul. Note*

[dle](#page-409-1)

[faces](#page-394-1)

[havior](#page-396-1)

[Data Set](#page-406-1)

[Files](#page-398-1)

[Module](#page-400-0)

[Header](#page-193-0)

scription

<span id="page-421-0"></span>**3.5.2.17 Basic Software Module Internal Behavior**

*Kind* AUTOSAR XML

Aggregated by [BSW Module Bun-](#page-409-1)

Produced by [Define BSW Inter-](#page-394-1)

Consumed by [Define BSW Be-](#page-396-1)

Consumed by [Generate BSW](#page-406-1)

Consumed by [Generate BSWM](#page-398-1)

Consumed by [Implement a BSW](#page-400-0)

Consumed by [Generate BSW](#page-193-0)

Use meta model element BswModuleDe-

422 of 520

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

*Brief Description* Description of a single BSW module or a module cluster in terms of its interfaces, dependencies and module Id. *Description* Description of all interfaces (ingoing and outgoing C-function calls,

> triggers and modes) and other dependencies of a single BSW module or a module cluster. In addition, this artifacts defines the so-called module Id, which indicates the role of the module within the architecture (only mandatory for standardized modules).

BswModuleEntry and their ImplementationDataType can be factored out into separate artifacts BSW Entries and BSW Types in order to

1 Meth.bindingTime =

rule applies.

CodeGenerationTime

0..1 shortName: The BSW module's

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

shortName is used as the first part of the generated file name, in case the default

Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

Note that the description of the function signatures (so-called

1..\*

1

1

1

**Table 3.245: Basic Software Module Description**

— AUTOSAR CONFIDENTIAL —

<span id="page-422-2"></span>AUTOSAR CP Release 4.3.1

*Artifact* **Basic Software Module Internal Behavior**

products

CPU.

*Relation Type Related Element Mul. Note*

[havior](#page-396-1)

[ule Timing](#page-397-1)

[Data Set](#page-406-1)

[Files](#page-398-1)

[W](#page-369-0)

ior

[Module](#page-400-0)

[livered Bundle](#page-412-1)

Produced by [Create Library](#page-403-0) 1 Meth.bindingTime =

[Module Prebuild](#page-406-1)

[Contract Header](#page-398-1)

[Component to BS](#page-369-0)

[C Data Support](#page-462-1)

<span id="page-422-0"></span>**3.5.2.18 Basic Software Module Implementation Description**

products

*Relation Type Related Element Mul. Note*

*Artifact* **Basic Software Module Implementation Description**

*Kind* AUTOSAR XML

Aggregated by [BSW Module De-](#page-412-1)

Produced by [Define BSW Be-](#page-396-1)

Consumed by [Define BSW Mod-](#page-397-1)

Consumed by [Generate BSW](#page-406-1)

Consumed by [Generate BSWM](#page-398-1)

Consumed by [Implement a BSW](#page-400-0)

Consumed by [Map Software](#page-369-0)

Consumed by [Generate Local M](#page-462-1)

Use meta model element BswInternalBehav-

*Kind* AUTOSAR XML

423 of 520

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

*Brief Description* Specifies the InternalBehavior of a BSW module or a BSW cluster, especially the scheduling aspect. *Description* Specifies the behavior of a BSW module or a BSW cluster w.r.t. the

1..\*

1

1

1

<span id="page-422-1"></span>1

**Table 3.246: Basic Software Module Internal Behavior**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

— AUTOSAR CONFIDENTIAL —

addition to the generic specification given in Basic Software Module

Description and Basic Software Module Internal Behavior.

*Brief Description* Contains the implementation specific information of a module. *Description* Contains the implementation specific information of a module in

code entities visible by the BSW Scheduler. It is possible to have several different BswInternalBehaviors referring to the same

BswModuleDescription, but only one of them can be integrated on one

CodeGenerationTime

CodeGenerationTime

1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

0..1 Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

1 Meth.bindingTime =

AUTOSAR CP Release 4.3.1

1 The administrative elements (e.g.

CodeGenerationTime

CodeGenerationTime

mapping header file.

1 Meth.bindingTime =

1 Meth.bindingTime =

modules.

0..\* MemorySections:

1

**Table 3.247: Basic Software Module Implementation Description**

— AUTOSAR CONFIDENTIAL —

CodeGenerationTime

1..\* MemorySections: Find referred SwAddrMethods or specific memClassSymbols in the

version info) of the Implementation model needed for the conformance test.

1 DependencyOnArtifact: Can be used to override the default name of the memory

1 MemorySections: MemorySections

1 infixes: Optional infixes (denoting

Meth.bindingTime = SystemDesignTime

defined for a BSW module. This input includes optional prefixes for memory sections overriding the default rule. Meth.bindingTime = SystemDesignTime

instance and vendor ID) to be used within the created header file name. Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

MemorySections defined for BSW

Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

*Relation Type Related Element Mul. Note*

[Bundle](#page-411-1)

[Module](#page-400-0)

[Header](#page-193-0)

[Header](#page-193-0)

[Header](#page-193-0)

[Data Set](#page-406-1)

[Files](#page-398-1)

[cation](#page-191-0)

tion

[livered Bundle](#page-412-1)

Produced by [Create Library](#page-403-0) 1 Meth.bindingTime =

[Memory Mapping](#page-193-0)

[Memory Mapping](#page-193-0)

[Memory Mapping](#page-193-0)

[Module Prebuild](#page-406-1)

[Contract Header](#page-398-1)

[Memmap Allo-](#page-191-0)

[Configuration](#page-199-1)

1..\*

Aggregated by [BSW Module ICS](#page-411-1)

Aggregated by [BSW Module De-](#page-412-1)

Produced by [Implement a BSW](#page-400-0)

Consumed by [Generate BSW](#page-193-0)

Consumed by [Generate BSW](#page-193-0)

Consumed by [Generate BSW](#page-193-0)

Consumed by [Generate BSW](#page-406-1)

Consumed by [Generate BSWM](#page-398-1)

Consumed by [Generate Compiler](#page-199-1)

Consumed by [Configure](#page-191-0)

<span id="page-423-0"></span>**3.5.2.19 Build Action Manifest**

424 of 520

Use meta model element BswImplementa-

<span id="page-424-1"></span>AUTOSAR CP Release 4.3.1

*Artifact* **Build Action Manifest**

*Kind* AUTOSAR XML

Aggregated by [BSW Module De-](#page-412-1)

Produced by [Implement a BSW](#page-400-0)

Consumed by [Compile BSW](#page-404-1)

Consumed by [Compile ECU](#page-472-0)

Consumed by [Connect Service](#page-451-1)

Consumed by [Generate BS](#page-461-0)

Consumed by [Generate ECU Ex-](#page-474-0)

Consumed by [Generate RTE](#page-475-1)

Consumed by [Generate RTE](#page-470-1)

Use meta model element BuildActionMani-

<span id="page-424-0"></span>**3.5.2.20 Basic Software Module Timing**

425 of 520

products

development.

[livered Bundle](#page-412-1)

*Relation Type Related Element Mul. Note*

[Module](#page-400-0)

[Core Code](#page-404-1)

[Source Code](#page-472-0)

[Component](#page-451-1)

[Code](#page-461-0)

fest

[ecutable](#page-474-0)

[W Configuration](#page-461-0)

[Postbuild Dataset](#page-475-1)

[Prebuild Dataset](#page-470-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

*Brief Description* Describes the actions used to build certain artifacts from other artifacts. *Description* Describes the actions used to build certain artifacts from other artifacts

> Note: A build action manifest can include the actions for processing of basic software as well as of application software artifacts. The manifest

> > 0..1 The build action manifest to be used for the delivered basic software.

> > > controlled by a Build Action Manifest.

0..1 The compilation can optionally be

Action Manifest.

Action Manifest.

Action Manifest.

Action Manifest.

Action Manifest.

Action Manifest.

Action Manifest.

Action Manifest.

0..1 The task may be controlled by a Build

0..1 The task may be controlled by a Build

0..1 The task may be controlled by a Build

0..1 The task may be controlled by a Build

0..1 The task may be controlled by a Build

0..1 The task may be controlled by a Build

Document ID 068: AUTOSAR\_TR\_Methodology

itself is however considered as a product of basic software

0..1

Consumed by [Generate A2L](#page-477-0) 0..1 The task may be controlled by a Build

Consumed by [Generate OS](#page-469-1) 0..1 The task may be controlled by a Build

1

**Table 3.248: Build Action Manifest**

— AUTOSAR CONFIDENTIAL —

(generate, compile, link...).

<span id="page-425-3"></span>AUTOSAR CP Release 4.3.1

<span id="page-425-2"></span>0..1 Meth.bindingTime = SystemDesignTime

*Artifact* **Basic Software Module Timing**

*Kind* AUTOSAR XML

Aggregated by [BSW Module Bun-](#page-409-1)

Produced by [Define BSW Mod-](#page-397-1)

Consumed by [Define ECU Tim-](#page-435-1)

Consumed by [Implement a BSW](#page-400-0)

*Kind* Source Code

Aggregated by [BSW Module De-](#page-412-1)

Produced by [Implement a BSW](#page-400-0)

Consumed by [Compile BSW](#page-502-0)

Consumed by [Compile BSW](#page-404-1)

Consumed by [Compile Config-](#page-501-0)

Consumed by [Compile Unconfig-](#page-500-0)

Consumed by [Compile ECU](#page-472-0)

426 of 520

Use meta model element BswModuleTiming 1

<span id="page-425-0"></span>**3.5.2.21 Basic Software Module Core Header**

products

*Relation Type Related Element Mul. Note*

[ule Timing](#page-397-1)

[dle](#page-409-1)

[ing](#page-435-1)

[Module](#page-400-0)

*Artifact* **Basic Software Module Core Header**

products

*Relation Type Related Element Mul. Note*

[Module](#page-400-0)

[Core Code](#page-404-1)

[ured BSW](#page-501-0)

[ured BSW](#page-500-0)

<span id="page-425-1"></span>**3.5.2.22 Basic Software Module Core Source Code**

[Source Code](#page-472-0)

*Brief Description* C-header files delivered with a BSW module.

by other modules.

[livered Bundle](#page-412-1)

[Configuration Data](#page-502-0)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

Behavior of a BSW module (BSWModuleEntities)

0..1

1

0..1

**Table 3.249: Basic Software Module Timing**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

*Description* C-header file delivered with a BSW module. It may have to be included

1..\*

1

1

1

**Table 3.250: Basic Software Module Core Header**

— AUTOSAR CONFIDENTIAL —

1 Meth.bindingTime =

1 Meth.bindingTime =

0..\* Meth.bindingTime =

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

Document ID 068: AUTOSAR\_TR\_Methodology

*Description* TimingDescription and TimingConstraints defined for the Internal

*Brief Description* BSW module's TimingDescription and TimingConstraints

<span id="page-426-1"></span>AUTOSAR CP Release 4.3.1

*Artifact* **Basic Software Module Core Source Code**

products

*Relation Type Related Element Mul. Note*

[Module](#page-400-0)

[Core Code](#page-404-1)

[ured BSW](#page-501-0)

[ured BSW](#page-500-0)

[Source Code](#page-472-0)

*Artifact* **Basic Software Module Interlink Header**

products

Scheduler.

*Relation Type Related Element Mul. Note*

[Files](#page-398-1)

[Core Code](#page-404-1)

[Source Code](#page-472-0)

[Module](#page-400-0)

[livered Bundle](#page-412-1)

[Contract Header](#page-398-1)

[livered Bundle](#page-412-1)

*Kind* Source Code

Aggregated by [BSW Module De-](#page-412-1)

Produced by [Implement a BSW](#page-400-0)

Consumed by [Compile BSW](#page-404-1)

Consumed by [Compile Config-](#page-501-0)

Consumed by [Compile Unconfig-](#page-500-0)

Consumed by [Compile ECU](#page-472-0)

<span id="page-426-0"></span>**3.5.2.23 Basic Software Interlink Header**

*Kind* Source Code

Aggregated by [BSW Module De-](#page-412-1)

Produced by [Generate BSWM](#page-398-1)

Consumed by [Compile BSW](#page-404-1)

Consumed by [Implement a BSW](#page-400-0)

Consumed by [Compile ECU](#page-472-0)

427 of 520

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

*Description* The core source code of a module provided by the vendor. "Core"

generated during the configuration process.

0..\*

1

1

**Table 3.251: Basic Software Module Core Source Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

*Brief Description* Generated Header file used to link a BSW module with the BSW

*Description* Generated Header file used to link a BSW module with the BSW Scheduler during Contract phase.

1..\*

— AUTOSAR CONFIDENTIAL —

means, that it does not include addtional source code, which may be

Manifest.

1 Meth.bindingTime =

0..\* Meth.bindingTime =

1 Meth.bindingTime =

1 Meth.bindingTime =

1..\* Meth.bindingTime =

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

1 Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

Meth.bindingTime = CodeGenerationTime

CodeGenerationTime

<span id="page-426-2"></span>CodeGenerationTime

0..1 The creation of source code is optional,

since it might be generated completely in a later step based on the Build Action

*Brief Description* The core source code of a module provided by the vendor.

<span id="page-427-2"></span>AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

<span id="page-427-0"></span>**3.5.2.24 Basic Software Interlink Types Header**

*Kind* Source Code

Aggregated by [BSW Module De-](#page-412-1)

Produced by [Generate BSWM](#page-398-1)

Consumed by [Compile BSW](#page-404-1)

Consumed by [Implement a BSW](#page-400-0)

Consumed by [Compile ECU](#page-472-0)

*Kind* Bound Source Code

Aggregated by [BSW Module De-](#page-412-1)

Produced by [Generate BSW](#page-406-1)

Consumed by [Compile BSW](#page-404-1)

428 of 520

*Artifact* **Basic Software Interlink Types Header**

the BSW Scheduler

the BSW Scheduler.

products

*Relation Type Related Element Mul. Note*

[Files](#page-398-1)

[Core Code](#page-404-1)

[Source Code](#page-472-0)

*Artifact* **BSW RTE Prebuild Configuration Header**

products

*Relation Type Related Element Mul. Note*

[Data Set](#page-406-1)

[Core Code](#page-404-1)

[livered Bundle](#page-412-1)

[Module Prebuild](#page-406-1)

[Module](#page-400-0)

<span id="page-427-1"></span>**3.5.2.25 BSW RTE Prebuild Configuration Header**

[livered Bundle](#page-412-1)

[Contract Header](#page-398-1)

**Table 3.252: Basic Software Module Interlink Header**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

*Brief Description* Generated Header file with data types used to link a BSW module with

*Description* Generated Header file with data types used to link a BSW module with

**Table 3.253: Basic Software Interlink Types Header**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

*Brief Description* Generated header file used to resolve the prebuild variants in the prebuild RTE contract phase for the BSW. *Description* Generated header file used to resolve the prebuild variants of a basic

0..\*

1 Meth.bindingTime =

1 Meth.bindingTime =

0..\* Meth.bindingTime =

software module in the prebuild RTE contract phase. Contains macros

1 Meth.bindingTime = PreCompileTime

1 Meth.bindingTime = PreCompileTime

Document ID 068: AUTOSAR\_TR\_Methodology

which resolve the variants when compiled with the module.

0..\*

— AUTOSAR CONFIDENTIAL —

CodeGenerationTime

CodeGenerationTime

<span id="page-427-3"></span>CodeGenerationTime

1 Meth.bindingTime = SystemDesignTime

AUTOSAR CP Release 4.3.1

<span id="page-428-2"></span>0..\* Meth.bindingTime = PreCompileTime

1 Meth.bindingTime = CompileTime

0..\* for object code delivery

Meth.bindingTime = CompileTime

Document ID 068: AUTOSAR\_TR\_Methodology

*Relation Type Related Element Mul. Note*

[Source Code](#page-472-0)

*Artifact* **Basic Software Module Object Code**

products

*Brief Description* Object code of a BSW module. *Description* Object code of a BSW module.

*Relation Type Related Element Mul. Note*

[Bundle](#page-411-1)

[livered Bundle](#page-412-1)

[Core Code](#page-404-1)

[ured BSW](#page-501-0)

[ated BSW](#page-503-0)

[ured BSW](#page-500-0)

[ecutable](#page-474-0)

[after Precompile](#page-507-0) [Configuration](#page-507-0)

[during Link Time](#page-508-0) [Configuration](#page-508-0)

*Kind* Object Code

Aggregated by [BSW Module ICS](#page-411-1)

Aggregated by [BSW Module De-](#page-412-1)

Produced by [Compile BSW](#page-404-1)

Produced by [Compile Config-](#page-501-0)

Produced by [Compile Gener-](#page-503-0)

Produced by [Compile Unconfig-](#page-500-0)

Consumed by [Link ECU Code](#page-507-0)

Consumed by [Link ECU Code](#page-508-0)

Consumed by [Generate ECU Ex-](#page-474-0)

<span id="page-428-1"></span>**3.5.2.27 Library Description**

429 of 520

**Table 3.254: BSW RTE Prebuild Configuration Header**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

1..\*

0..\*

1

1

1

1..\*

1..\*

**Table 3.255: Basic Software Module Object Code**

— AUTOSAR CONFIDENTIAL —

Consumed by [Compile ECU](#page-472-0)

<span id="page-428-0"></span>**3.5.2.26 Basic Software Module Object Code**

<span id="page-429-1"></span>AUTOSAR CP Release 4.3.1

*Artifact* **Library Description**

*Kind* AUTOSAR XML

Consumed by [Implement Atomic](#page-366-0)

*Artifact* **Library Header Files**

*Kind* Source Code

Consumed by [Compile BSW](#page-404-1)

Consumed by [Implement a BSW](#page-400-0)

Consumed by [Compile Atomic](#page-367-1)

Consumed by [Compile ECU](#page-472-0)

Consumed by [Implement Atomic](#page-366-0)

Consumed by [Re-compile Com-](#page-371-1)

430 of 520

Use meta model element BswModuleDe-

<span id="page-429-0"></span>**3.5.2.28 Library Header Files**

products *Brief Description* Description of a library in Autosar XML.

*Relation Type Related Element Mul. Note*

[nent](#page-366-0)

scription

products

*Relation Type Related Element Mul. Note*

[Core Code](#page-404-1)

[Module](#page-400-0)

[nent](#page-367-1)

[nent](#page-366-0)

[context](#page-371-1)

component uses.

Produced by [Create Library](#page-403-0) 1 Meth.bindingTime =

[Software Compo-](#page-367-1)

[Software Compo-](#page-366-0)

[ponent in ECU](#page-371-1)

**Table 3.257: Library Header Files**

— AUTOSAR CONFIDENTIAL —

[Source Code](#page-472-0)

Produced by [Create Library](#page-403-0) 1 Meth.bindingTime =

[Software Compo-](#page-366-0)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

*Description* Description of a library in Autosar XML. This uses the same template

as for describing Basic Software Modules, but with restricted content.

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

Document ID 068: AUTOSAR\_TR\_Methodology

0..1 Meth.bindingTime =

0..1 Meth.bindingTime =

0..\* Meth.bindingTime =

0..\* Meth.bindingTime =

0..\* Meth.bindingTime =

0..\* Meth.bindingTime =

0..\* Meth.bindingTime =

Main purpose is to describe the C-interfaces of the library.

<span id="page-429-2"></span>1

**Table 3.256: Library Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

*Brief Description* These additional headers are typically needed for libraries that a

*Description* These additional headers are typically needed for libraries that a

component or a module uses (e.g. a "math-libary").

<span id="page-430-4"></span>AUTOSAR CP Release 4.3.1

<span id="page-430-0"></span>**3.5.2.29 Library Object Code**

*Artifact* **Library Object Code**

*Kind* Object Code

Aggregated by [Delivered Atomic](#page-376-0)

Consumed by [Generate ECU Ex-](#page-474-0)

*Artifact* **Custom Transformer**

*Brief Description* Custom transformation

Produced by [Implement a BSW](#page-400-0)

Consumed by [Define Transfor-](#page-332-1)

meta-model elements refer to [\[11\]](#page-15-10).

<span id="page-430-1"></span>**3.5.2.30 Custom Transformer**

*Kind*

431 of 520

*Brief Description* The object code of a lbrary.

products

*Relation Type Related Element Mul. Note*

[nents](#page-376-0)

[ecutable](#page-474-0)

Work products

AUTOSAR.

*Relation Type Related Element Mul. Note*

[Module](#page-400-0)

<span id="page-430-2"></span>**3.6 ECU Integration and Configuration**

[mation Chain](#page-332-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Bsw::Work

*Description* The object code of a library, to be linked with other object code during a

**Table 3.258: Library Object Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::System::

0..1

0..1

**Table 3.259: Custom Transformer**

This chapter contains the definition of work products and tasks used for the integration and configuration of AUTOSAR software on an ECU. For the definition of the relevant

— AUTOSAR CONFIDENTIAL —

*Description* This is a user defined transformer that is not standardized in

0..\*

CodeGenerationTime

<span id="page-430-3"></span>Meth.bindingTime = CompileTime

Document ID 068: AUTOSAR\_TR\_Methodology

0..\* for object code delivery

build of the ECU executable.

[Software Compo-](#page-376-0)

Produced by [Create Library](#page-403-0) 1 Meth.bindingTime =

AUTOSAR CP Release 4.3.1

<span id="page-431-2"></span>Calibration Parameter Value Set

Calibration Engineer

1

not part of the AUTOSAR methodology, the input data are only shown

1..\* input from calibration process

Document ID 068: AUTOSAR\_TR\_Methodology

The output of this task is a set of calibration values in AUTOSAR format, which can be further processed within AUTOSAR, namely by the RTE generator. The calibration values have to be associated to the corresponding parameter specification via a reference to the ECU Flat

«output»

0..1 «performs»

<span id="page-431-0"></span>**3.6.1 Tasks**

<span id="page-431-1"></span>**3.6.1.1 Provide RTE Calibration Dataset**

ECU Flat Map

General Non Autosar Artifact

1..\*

1

Provide RTE Calibration

1

**Figure 3.122: Provide RTE Calibration Dataset**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks *Brief Description* Provide a data set defining initial values for calibration parameters in

*Description* Since a model of the "downstream" calibration process of an ECU is

as a General Non AUTOSAR Artifact.

0..1

1

**Table 3.260: Provide RTE Calibration Dataset**

— AUTOSAR CONFIDENTIAL —

«performs»

Dataset

«input»

*Task Definition* **Provide RTE Calibration Dataset**

Map. *Relation Type Related Element Mul. Note*

[neer](#page-212-0)

[Autosar Artifact](#page-205-2)

[eter Value Set](#page-490-1)

Performed by [ECU Integrator](#page-213-0) 1 Performed by [Calibration Engi-](#page-212-0)

Consumes [ECU Flat Map](#page-353-0) 1 Consumes [General Non](#page-205-2)

Produces [Calibration Param-](#page-490-1)

432 of 520

the RTE code.

«input»

ECU Integrator

AUTOSAR CP Release 4.3.1

Predefined Variant

Evaluated Variant Set

System Constant Value Set

0..\*

adding a PredefinedVariant related to the ECU extract and the BSW modules in scope. To do so, this task can make use of existing System Constant Value Set and/or Postbuid Variant Sets or define new ones.

Several PredefinedVariants can be combined to one Evaluated Variant

It is up to particular process definition to decide, which variants are allowed to be set at integration time. Technically, since this task is part of ECU integration, it can only resolve variation points which have not yet been resolved in the delivered ECU extract or BSW modules. Especially, variation points which have to be bound at system design

time, should have been already resolved before.

1..\*

0..\*

— AUTOSAR CONFIDENTIAL —

Meth.bindingTime = SystemDesignTime

0..\*

1

0..1

«inoutput»

«inoutput»

«output»

«output»

<span id="page-432-1"></span>Postbuild Variant Set

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-432-0"></span>**3.6.1.2 Define Integration Variant**

ECU Extract

1

BSW Module Delivered Bundle

*Task Definition* **Define Integration Variant**

Set.

*Relation Type Related Element Mul. Note*

[Set](#page-206-1)

[livered Bundle](#page-412-1)

Performed by [ECU Integrator](#page-213-0) 1 Consumes [ECU Extract](#page-346-1) 1 Consumes [BSW Module De-](#page-412-1)

In/out [Postbuild Variant](#page-206-1)

433 of 520

1..\*

«input»

«input»

Define Integration Variant

ECU Integrator

1

**Figure 3.123: Define Integration Variant**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

*Description* Define a variant for the artifacts integrated on an ECU, this means

*Brief Description* Define a variant for the artifacts integrated on an ECU.

«performs»

AUTOSAR CP Release 4.3.1

0..1 Meth.bindingTime = SystemDesignTime

<span id="page-433-1"></span>ECU Configuration Values

«output» 1

This is based on the delivered ECU extract and on the vendor specific configuration parameters and their recommended or pre-configured

configuration for diagnostic related modules, such as DCM and DEM.

Document ID 068: AUTOSAR\_TR\_Methodology

Furthermore the diagnostic extract is used to create the initial

*Relation Type Related Element Mul. Note*

[Set](#page-202-0)

[Value Set](#page-210-1)

0..\*

Produces [Predefined Variant](#page-207-0) 1 Meth.bindingTime = SystemDesignTime

**Table 3.261: Define Integration Variant**

ECU Integrator

1

«performs»

Generate Base Ecu Configuration

**Figure 3.124: Generate Base ECU Configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks *Brief Description* Generate an initial set of ECU configuration values based on the

*Description* Create the ECU configuration module structure including an initial set

Meth.bindingTime = SystemDesignTime

— AUTOSAR CONFIDENTIAL —

values provided with the delivered BSW modules.

In/out [System Constant](#page-210-1)

Produces [Evaluated Variant](#page-202-0)

<span id="page-433-0"></span>**3.6.1.3 Generate Base ECU Configuration**

Diagnostic ECU Extract

ECU Extract

BSW Module Delivered Bundle

1..\*

*Task Definition* **Generate Base Ecu Configuration**

*Relation Type Related Element Mul. Note*

Performed by [ECU Integrator](#page-213-0) 1 Consumes [ECU Extract](#page-346-1) 1

434 of 520

1

«input»

delivered ECU extract.

of ECU configuration values.

«input»

0..1 «input»

AUTOSAR CP Release 4.3.1

1..\* Need vendor specific configuration

pre-configured values.

0..1

Generate Updated ECU Configuration

**Figure 3.125: Generate Updated ECU Configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

*Description* This task generates the updated ECU configuration based on the initial

Meth.bindingTime = SystemDesignTime

1..\*

0..1

— AUTOSAR CONFIDENTIAL —

ECU configuration, the updated ECU Extract and optionally the

1

«performs»

«inoutput»

**Table 3.262: Generate Base Ecu Configuration**

ECU Integrator

parameters and their recommended or

1 Meth.bindingTime = SystemDesignTime

<span id="page-434-1"></span>ECU Configuration Values

Document ID 068: AUTOSAR\_TR\_Methodology

1

*Relation Type Related Element Mul. Note*

[Extract](#page-224-2)

[Values](#page-486-0)

1 «input»

*Task Definition* **Generate Updated ECU Configuration**

*Brief Description* Generates the updated ECU configuration.

[livered Bundle](#page-412-1)

*Relation Type Related Element Mul. Note*

[Extract](#page-224-2)

Performed by [ECU Integrator](#page-213-0) 1 Consumes [ECU Extract](#page-346-1) 1 Consumes [BSW Module De-](#page-412-1)

Consumes [Diagnostic ECU](#page-224-2)

435 of 520

Diagnostic Extract.

«input»

«input»

<span id="page-434-0"></span>**3.6.1.4 Generate Updated ECU Configuration**

0..1

1..\*

[livered Bundle](#page-412-1)

Consumes [BSW Module De-](#page-412-1)

Consumes [Diagnostic ECU](#page-224-2)

Produces [ECU Configuration](#page-486-0)

ECU Extract

Diagnostic ECU Extract

BSW Module Delivered Bundle

AUTOSAR CP Release 4.3.1

1 The task "Generate Updated ECU

ECU Timing

Document ID 068: AUTOSAR\_TR\_Methodology

ECU Integrator

1

«performs»

concrete ECU taking the ECU configuration and the ECU Software

concrete ECU taking the ECU configuration and the ECU Software

Composition (including their implementation) into account.

Composition (including their implementation) into account.

«output» 1

Configuration" consumes the initial ECU configuration values and produces the updated ECU configuration values.

*Relation Type Related Element Mul. Note*

[Values](#page-486-0)

**Table 3.263: Generate Updated ECU Configuration**

ECU Extract

«input»

«input»

1..\*

«input»

**Figure 3.126: Define ECU Timing**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks *Brief Description* Define ECUTiming (TimingDescription and TimingConstraints) for a

*Description* Define ECUTiming (TimingDescription and TimingConstraints) for a

Meth.bindingTime = SystemDesignTime

1

1..\*

— AUTOSAR CONFIDENTIAL —

0..1

«input»

<span id="page-435-1"></span>ECU Service Connectors

Define ECU Timing

In/out [ECU Configuration](#page-486-0)

Basic Software Module Timing

1

ECU Extract of System Timing

0..1

0..1

«SPEM\_Aggregation»

0..1 «input»

ECU Configuration Values

*Task Definition* **Define ECU Timing**

*Relation Type Related Element Mul. Note*

[Values](#page-486-0)

[nectors](#page-483-2)

Performed by [ECU Integrator](#page-213-0) 1 Consumes [ECU Configuration](#page-486-0)

Consumes [ECU Service Con-](#page-483-2)

436 of 520

<span id="page-435-0"></span>**3.6.1.5 Define ECU Timing**

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[Module Timing](#page-425-3)

[System Timing](#page-351-1)

0..1

0..1

Configure ECUC

**Figure 3.127: Configure EcuC**

— AUTOSAR CONFIDENTIAL —

the ECU extract.

ECU Integrator

1

«performs»

«inoutput» <sup>1</sup>

ECU Configuration Values

Document ID 068: AUTOSAR\_TR\_Methodology

Consumes [ECU Extract](#page-346-1) 0..1 Needed to set up links to the elements of

Produces [ECU Timing](#page-484-2) 1 Meth.bindingTime = SystemDesignTime

**Table 3.264: Define ECU Timing**

Consumes [Basic Software](#page-425-3)

Consumes [ECU Extract of](#page-351-1)

AUTOSAR Standardized ECU Configuration Parameter Definition

0..1

0..\*

1

«input»

«input»

«input»

<span id="page-436-0"></span>**3.6.1.6 Configure EcuC**

437 of 520

ECU Extract

BSW Module Delivered Bundle

<span id="page-437-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Configure ECUC**

*Brief Description* Set the general ECU configuration values.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

parameters. These are the configuration parameters which are not related to a particular module, but are relevant for the ECU in general.

• Definition of partitions for the ECU (One partition will be

have to be known before doing the OS configuration.

predefine the logical memory segment for the linker

Note: The usage of EcucMemoryMappingElement is deprecated in R4.0 rev.2, because the configuration of the "MemMap" module has been added which allows a more fined grained memory mapping than SwAddrmethod. A relatonship to hardware elements from this fine grained mapping is currently not provided. See task definition

• Collection of all Pdu objects flowing through the Com-Stack.

implemented using one OS application). The memory partitions

• Collection of PredefinedVariant elements which shall be applied when resolving the variability during ECU Configuration. • Collection of mappings between ECU hardware memory segments (defined in ECU Resources Description) and

SwAddrMethod elements (defined in VFB Types). The name of each such EcucMemoryMappingElement could be used as to

The EcuC parameters consist of the following parts:

*Description* Set the general ECU configuration values, the so-called EcuC

configuration.

Configure Memmap Allocation.

*Relation Type Related Element Mul. Note*

[dardized ECU](#page-417-2) [Configuration Pa](#page-417-2)[rameter Definition](#page-417-2)

[livered Bundle](#page-412-1)

[Values](#page-486-0)

Performed by [ECU Integrator](#page-213-0) 1 Consumes [ECU Extract](#page-346-1) 1 Consumes [AUTOSAR Stan-](#page-417-2)

Consumes [BSW Module De-](#page-412-1)

In/out [ECU Configuration](#page-486-0)

438 of 520

Meth.bindingTime = SystemDesignTime

0..1

0..\*

1

**Table 3.265: Configure ECUC**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR CP Release 4.3.1

ECU Integrator

1

«performs»

«inoutput» <sup>1</sup>

ECU Configuration Values

Document ID 068: AUTOSAR\_TR\_Methodology

ECU Timing

0..1

**Figure 3.128: Configure OS**

— AUTOSAR CONFIDENTIAL —

«input»

<span id="page-438-0"></span>**3.6.1.7 Configure OS**

AUTOSAR Standardized ECU Configuration Parameter Definition

0..1

0..\*

BSW Module Delivered Bundle

439 of 520

Configure OS

«input»

AUTOSAR CP Release 4.3.1

*Task Definition* **Configure OS**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

*Description* The OS configuration process may be highly iterative between RTE

• RTE part of the ECU Configuration • EcuC part of the ECU Configuration

• OS part of the ECU Configuration • RTE part of the ECU Configuration

The following steps are needed to perform the task :

the OSTasks that will invoke them.

all the runnables to the OSTasks

Meth.bindingTime = SystemDesignTime

— AUTOSAR CONFIDENTIAL —

0..1

<span id="page-439-0"></span>and OS, e.g. RTE needs some OsTasks or OsScheduleTables to map Runnables into them. To finalize a ECU Configuration the OS is the last BSW module to configure (with the exception of the debugger). To use

beforehand to the OS Configuration to map the cores. There cannot be specified a precedence which configuration parameter values should be set first for OsAlarm, OsApplication, OsCounter, OsIsr, OsOs, OsResource, OsScheduleTable, OsSpinlock, OsTask. This is

dependent on the development and configuration process. Application + Basic Software requirements and fulfill those with OS artifacts.

• Map OS Configuration to Cores only in the case of multiple core

• Map Runnables into OSTasks and OSSchedule Tables : Assign

• Steps for "OsAlarm, OsApplication, OsCounter, OsIsr, OsOs, OsResource, OsScheduleTable, OsSpinlock, OsTask."

Document ID 068: AUTOSAR\_TR\_Methodology

• Define the OSTasks and OSSchedule : Tables based on the events/runnables of the application & bsw components, create

multi-core ECUs the EcuC Configuration needs to be provided

*Brief Description* Configure the OS by creating the Tasks, events, alarms, etc.

Mandatory Inputs:

ECU.

Outputs:

*Relation Type Related Element Mul. Note*

[dardized ECU](#page-417-2) [Configuration Pa](#page-417-2)[rameter Definition](#page-417-2)

Performed by [ECU Integrator](#page-213-0) 1 Consumes [AUTOSAR Stan-](#page-417-2)

Consumes [ECU Timing](#page-484-2) 0..1

AUTOSAR CP Release 4.3.1

0..\* OS Resources required by Basic

Optional Input: Basic Software Module Timing, e.g. execution order constraints.

ECU Configuration Values

Document ID 068: AUTOSAR\_TR\_Methodology

Software.

1

Configure RTE

1

«input»

**Figure 3.129: Configure RTE**

— AUTOSAR CONFIDENTIAL —

ECU Integrator

«inoutput» 1

ECU Timing

0..1

**Table 3.266: Configure OS**

*Relation Type Related Element Mul. Note*

[Values](#page-486-0)

[livered Bundle](#page-412-1)

BSW Module Vendor-Specific Configuration Parameter Definition

1

«performs» <sup>1</sup>

«input»

BSW Module Delivered Bundle

0..\*

«input»

Consumes [BSW Module De-](#page-412-1)

In/out [ECU Configuration](#page-486-0)

<span id="page-440-0"></span>**3.6.1.8 Configure RTE**

ECU Extract

Delivered Atomic Software Components

1..\* «input»

«input»

«input»

Service Component Description

441 of 520

0..\*

AUTOSAR CP Release 4.3.1

*Task Definition* **Configure RTE**

<span id="page-441-0"></span>RTE.

*Relation Type Related Element Mul. Note*

[Vendor- Specific](#page-419-1) [Configuration Pa](#page-419-1)[rameter Definition](#page-419-1)

[Software Compo-](#page-376-0)

[livered Bundle](#page-412-1)

[nents](#page-376-0)

Consumes [ECU Timing](#page-484-2) 0..1

Consumes [BSW Module De-](#page-412-1)

442 of 520

Performed by [ECU Integrator](#page-213-0) 1 Consumes [BSW Module](#page-419-1)

Consumes [Delivered Atomic](#page-376-0)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks *Brief Description* Describes the steps required to successfully configure the AUTOSAR

*Description* Configure the RTE to correctly interact with AUTOSAR COM and the

must be referenced by the configuration.

Meth.bindingTime = SystemDesignTime

Consumes [ECU Extract](#page-346-1) 1 Elements of the System Description and

— AUTOSAR CONFIDENTIAL —

OS. The specification of the OS objects used by the generated RTE are configured in this task. In addition, configuration includes setting RTE specific options and the handling of measurement and calibration data. Post-build variants which shall be supported by the RTE code

The following steps are usualy done to configure the RTE : 1.Setup

1 The definitions for the module RTE

configuration.

this ECU

on this ECU

0..\* Input from the BSW Module Description is needed related to Scheduling, Exclusive Areas, Triggers and Modes.

> Optional Input: Basic Software Module Timing, e.g. execution order constraints.

Document ID 068: AUTOSAR\_TR\_Methodology

1..\* Required input:

VFB Description are referred by the RTE

Optional Input: ECU Extract of System Timing, e.g. execution order constraints.

> • References to all component implementation descriptions on

• SwcInternalBehavior (for example to map the runnables to tasks) which was used in the contract phase of the software components

RTE General Configuration 2.Select Software Component Implementations 3.Select BSW Module Implementations 4.Each Runnable needs to be assigned to an Operating System Task in order to be invoked. 5.Map BSW Executables to tasks 6.Resolve Exclusive Areas 7.Select Implicit Communication behavior 8.Select Calibration Support 9.Configure Non Volatile Memory Block Component (only needed if decisions on the configuration have to be taken during ECU

Configuration) 10.Select the supported post-build variants

AUTOSAR CP Release 4.3.1

0..\* The Internal Behavior of Service

configuration.

1

ECU Integrator

«inoutput» <sup>1</sup>

1

«performs»

**Table 3.267: Configure RTE**

Configure Watchdog Manager

**Figure 3.130: Configure Watchdog Manager**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks *Brief Description* Describes the steps required to succesfully configure the Watchdog

*Description* Configured Top-Down. Service needs determine what kind of watchdog

Meth.bindingTime = SystemDesignTime

Consumes [ECU Extract](#page-346-1) 1 Application software requirements for

— AUTOSAR CONFIDENTIAL —

manager you need. For each service need there is one interface. You can connect several of these interfaces to one watchdog manager

WdgM, especially

ServiceNeeds.

SwcServiceDependency and

Document ID 068: AUTOSAR\_TR\_Methodology

Components contributes to the RTE

ECU Configuration Values

*Relation Type Related Element Mul. Note*

[Values](#page-486-0)

[nent Description](#page-482-2)

«input»

«input»

«input»

Consumes [Service Compo-](#page-482-2)

In/out [ECU Configuration](#page-486-0)

<span id="page-442-0"></span>**3.6.1.9 Configure Watchdog Manager**

1

0..1

ECU Extract

BSW Module Delivered Bundle

ECU Timing

0..1

*Task Definition* **Configure Watchdog Manager**

<span id="page-442-1"></span>Manager

*Relation Type Related Element Mul. Note*

Performed by [ECU Integrator](#page-213-0) 1

AUTOSAR CP Release 4.3.1

0..1 Predefined or recommended

ECU Integrator

1

«performs»

«inoutput» 1

ECU Configuration Values

Document ID 068: AUTOSAR\_TR\_Methodology

BSW.

1

**Table 3.268: Configure Watchdog Manager**

Configure Mode Management

**Figure 3.131: Configure Mode Management**

— AUTOSAR CONFIDENTIAL —

configuration values, vendor specific parameters, ServiceNeeds defined by

*Relation Type Related Element Mul. Note*

[Values](#page-486-0)

0..1

[livered Bundle](#page-412-1)

Consumes [BSW Module De-](#page-412-1)

In/out [ECU Configuration](#page-486-0)

<span id="page-443-0"></span>**3.6.1.10 Configure Mode Management**

BSW Module Delivered Bundle

0..1

0..1

«input»

«input»

«input»

«input»

AUTOSAR Standardized ECU Configuration Parameter Definition

0..1

ECU Extract

444 of 520

ECU System Description

Consumes [ECU Timing](#page-484-2) 0..1

<span id="page-444-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Configure Mode Management**

*Relation Type Related Element Mul. Note*

[dardized ECU](#page-417-2) [Configuration Pa](#page-417-2)[rameter Definition](#page-417-2)

[livered Bundle](#page-412-1)

[scription](#page-307-1)

[Values](#page-486-0)

Performed by [ECU Integrator](#page-213-0) 1 Consumes [AUTOSAR Stan-](#page-417-2)

Consumes [BSW Module De-](#page-412-1)

Consumes [ECU System De-](#page-307-1)

In/out [ECU Configuration](#page-486-0)

445 of 520

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks *Brief Description* Configure the Mode Managers in the Basic Software for this ECU. *Description* Configure the Mode Managers in the Basic Software for this ECU. In

Meth.bindingTime = SystemDesignTime

Consumes [ECU Extract](#page-346-1) 0..1 Application software requirements for

0..1

1

**Table 3.269: Configure Mode Management**

— AUTOSAR CONFIDENTIAL —

component.

the methodology library this is modeled as a single task (for simplicity) though in practice it may consist of several single tasks. In general, there are two approaches that are supported by AUTOSAR:

• Top-down approach: the software components are available and the mode management can be configured using the data elements, i.e. mode requests, inside a port of a software

• Bottom-up approach: the software components are not available and the mode management can be configured using a reference to a data element (stating the mode requests) in an interface, that is not yet used by a port of a software component.

0..1 Predefined or recommended

BSW.

available)

configuration values, vendor specific parameters, ServiceNeeds defined by

0..1 Input in case ECU Extract is not available (atomic software components not

Document ID 068: AUTOSAR\_TR\_Methodology

NvM, especially SwcServiceDependency and ServiceNeeds. Input in case atomic software components are available.

AUTOSAR CP Release 4.3.1

ECU Integrator

1

«performs»

«inoutput» 1

ECU Configuration Values

Configure NvM

<span id="page-445-1"></span>Service Component Description

**Figure 3.132: Configure NvM**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

*Description* Configure the NvM stack for this ECU. In the methodology library this is

consist of several single tasks.

Services (e.g. DEM)

Meth.bindingTime = SystemDesignTime

Consumes [ECU Extract](#page-346-1) 1 Application software requirements for

— AUTOSAR CONFIDENTIAL —

modeled as a single task (for simplicity) though in practice it may

ServiceNeeds in the ECU Extract and BSW Modules

• from Service Component Descriptions created for other

• from the upstream information about ServiceDependencies and

and ServiceNeeds.

NvM, especially SwcServiceDependency

Document ID 068: AUTOSAR\_TR\_Methodology

Requirements for the configuration of NvM can be collected

• from existing ECU configuration values

0..\*

«input»

<span id="page-445-0"></span>**3.6.1.11 Configure NvM**

ECU Extract

AUTOSAR Standardized ECU Configuration Parameter Definition

*Task Definition* **Configure NvM**

0..1

BSW Module Delivered Bundle

0..1

1 «input»

*Brief Description* Configure the NvM stack for this ECU.

*Relation Type Related Element Mul. Note*

Performed by [ECU Integrator](#page-213-0) 1

446 of 520

«input»

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[dardized ECU](#page-417-2) [Configuration Pa](#page-417-2)[rameter Definition](#page-417-2)

[livered Bundle](#page-412-1)

[nent Description](#page-482-2)

0..1

1

Configure Diagnostics

**Figure 3.133: Configure Diagnostics**

— AUTOSAR CONFIDENTIAL —

**Table 3.270: Configure NvM**

0..1 Predefined or recommended

0..\* The configuration of diagnostics,

then taken into account for the configuration of the NvM.

ECU Integrator

1

«inoutput» 1

«performs»

ECU Configuration Values

Document ID 068: AUTOSAR\_TR\_Methodology

BSW.

configuration values, vendor specific parameters, ServiceNeeds defined by

especially of the DEM, typically leads to the definition of additional data to be stored in NvM. One possibility to handle this is to create ServiceNeeds on the level ServiceComponentType which is

Consumes [AUTOSAR Stan-](#page-417-2)

Consumes [BSW Module De-](#page-412-1)

Consumes [Service Compo-](#page-482-2)

In/out [ECU Configuration](#page-486-0)

BSW Module Delivered Bundle

<span id="page-446-0"></span>**3.6.1.12 Configure Diagnostics**

ECU Extract

447 of 520

[Values](#page-486-0)

AUTOSAR Standardized ECU Configuration Parameter Definition

0..1

1 «input»

0..1

«input»

<span id="page-447-1"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Configure Diagnostics**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

*Description* Configure the diagnostic modules for this ECU. In the methodology

it may consist of several single tasks.

Meth.bindingTime = SystemDesignTime

Consumes [ECU Extract](#page-346-1) 1 Application software requirements for

0..1

**Table 3.271: Configure Diagnostics**

«output»

**Figure 3.134: Create Service Component**

— AUTOSAR CONFIDENTIAL —

Create Service Component

1

0..1

«input»

library this is modeled as a single task (for simplicity) though in practice

diagnostics, especially SwcServiceDependency and

0..1 Predefined or recommended

configuration values, vendor specific parameters, ServiceNeeds defined by

> Atomic Software Component Implementation

1

Service Component Description

Software Component to BSW Mapping

Document ID 068: AUTOSAR\_TR\_Methodology

1 Configuration Values for DEM, DCM,

ServiceNeeds.

BSW.

DLT, FIM.

ECU Integrator

1 «performs»

«output»

«output» <sup>1</sup>

«output»

0..1

*Brief Description* Configure the diagnostic modules for this ECU

[dardized ECU](#page-417-2) [Configuration Pa](#page-417-2)[rameter Definition](#page-417-2)

[livered Bundle](#page-412-1)

[Values](#page-486-0)

ECU Configuration Values

«input»

«input»

*Relation Type Related Element Mul. Note*

Performed by [ECU Integrator](#page-213-0) 1

Consumes [AUTOSAR Stan-](#page-417-2)

Consumes [BSW Module De-](#page-412-1)

In/out [ECU Configuration](#page-486-0)

<span id="page-447-0"></span>**3.6.1.13 Create Service Component**

ECU Extract 0..1

BSW Module Delivered Bundle

ECU Timing

448 of 520

0..1

0..1

AUTOSAR CP Release 4.3.1

449 of 520

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-449-0"></span>AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note Task Definition* **Create Service Component**

Composition.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks *Brief Description* Create an instances for all required Service Components, configure

*Description* The ECU Extract contains all information about which components are

application components on the ECU:

ServiceSwComponentType.

module description.

them, create necessary ports and connectors to the respective application software components. This completes the ECU Software

mapped to a specific ECU. In a new "flat" Software Composition (meta-class RootSwCompositionPrototype) all other compositions have been removed. This has to be extended by an aggregation of the SwComponentPrototypes which describe the Services required by all

• For each mapped SwComponentPrototype of type

particular Service and the asscociated

have their PortPrototype counterpart on the

AtomicSwComponentType, the PortPrototypes requiring a

SwcServiceDependency-s and ServiceNeeds are collected. Based on this information, a ServiceSwComponentType and its

Implementation is created for each ServiceSwComponentType. In particular, the port defined argument values required for the usage of some service interfaces are configured, and the required RunnableEntities and RTEEvents are set up. It is also

generated SWC and existing or generated elements of the BSW

• The evaluation of the input might result in further ServiceNeeds to be added to the generated InternalBehavior - for example a ServiceSwComponentType created for the DEM might include ServiceNeeds for NVRAM blocks. It is assumed, that such interdependencies are incrementally resolved within this task for all involved Service Components such that the outputs are consistent. Note that this is just one possibility to handle the situation - another option is to resolve the interdependencies only within the ECU configuration tasks (Configure Diagnostics, Configure NvM) without creating additional ServiceNeeds.

Depending on the details of the configuration process for the particular module (namely which parts are generated or manually created), the steps described above can be done before, in parallel or after setting up the ECU configuration of the involved BSW modules. Likewise, the information used to create the ServiceSwComponentType(s) can come directly as input from the ECU Extract, or via the ECU Configuration. Therefore both artifacts are shown as optional input. The ECU Configuration is also an output, because a reference to the created

SwComponentPrototype(s) must be entered here.

components is a separate task..

*Relation Type Related Element Mul. Note*

450 of 520

Meth.bindingTime = SystemDesignTime

— AUTOSAR CONFIDENTIAL —

The creation of connectors between the service and application

Document ID 068: AUTOSAR\_TR\_Methodology

prototype is created exactly once per service with the corresponding number of PortPrototypes, thus that all service-type PortPrototypes of the Application Components

• RTE generation requires that an InternalBehavior and

required to define a mapping between elements of the

AUTOSAR CP Release 4.3.1

0..1 Required in order to define a mapping between SWC and BSW.

0..1 The creation of Service Component details may depend on ECU

may be used.

DCM.

Consumes [ECU Extract](#page-346-1) 0..1 Input information about the Service Ports

Consumes [ECU Timing](#page-484-2) 0..1 Additional information for fine tuning

In addition, the Build Action Manifest

configuration values, especially for the

and Service Dependencies of the

1 In order to generate the RTE, one needs

Implementation element for the Service Component, however this should not be filled with descriptive elements, e.g. resource consumption, as these are already defined by the Basic Software Module Implementation Description. Meth.bindingTime = SystemDesignTime

Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

0..1 Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

software components.

configuration decisions.

1 Enter links to the created SwComponentPrototypes.

to create a kind of dummy

*Relation Type Related Element Mul. Note*

[Values](#page-486-0)

[livered Bundle](#page-412-1)

[Component Imple-](#page-380-0)

[mentation](#page-380-0)

[Values](#page-486-0)

[ping](#page-383-1)

[nent Description](#page-482-2)

[nent to BSW Map-](#page-383-1)

**Table 3.272: Create Service Component**

— AUTOSAR CONFIDENTIAL —

Performed by [ECU Integrator](#page-213-0) 1 Consumes [BSW Module De-](#page-412-1)

Consumes [ECU Configuration](#page-486-0)

Produces [Atomic Software](#page-380-0)

Produces [ECU Configuration](#page-486-0)

Produces [Service Compo-](#page-482-2)

Produces [Software Compo-](#page-383-1)

AUTOSAR CP Release 4.3.1

ECU Service Connectors

be connected to the Service Component.

1 Required in order to define the connector links to the ports on the BSW side.

0..1 The task may be controlled by a Build

1..\* Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

Action Manifest.

ECU Integrator

«output» 1..\*

Connect Service Component

**Figure 3.135: Connect Service Component**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

*Description* In order to connect the "isService"-ports of the application components to a particular ServiceSwComponentType, AssemblyConnectorPrototypes are generated.

Meth.bindingTime = SystemDesignTime

Consumes [ECU Extract](#page-346-1) 1 Find the ports on the application side to

**Table 3.273: Connect Service Component**

— AUTOSAR CONFIDENTIAL —

The ECU Extract with its RootSwCompositionPrototype, extended by the Service Components and their connectors, finally serves as input

«performs»

<span id="page-451-0"></span>**3.6.1.14 Connect Service Component**

Service Component Description

*Brief Description*

452 of 520

1

1

Build Action Manifest

*Task Definition* **Connect Service Component**

*Relation Type Related Element Mul. Note*

[fest](#page-424-1)

[nectors](#page-483-2)

Performed by [ECU Integrator](#page-213-0) 1

Consumes [Service Compo-](#page-482-2)

Consumes [Build Action Mani-](#page-424-1)

Produces [ECU Service Con-](#page-483-2)

«input»

«input»

«input»

for generating the RTE.

[nent Description](#page-482-2)

<span id="page-451-1"></span>0..1

ECU Extract

AUTOSAR CP Release 4.3.1

ECU Configuration Values

ECU Integrator

«performs»

1

«inoutput» 1

Configure Com

**Figure 3.136: Configure COM**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

«input»

«input»

<span id="page-452-0"></span>**3.6.1.15 Configure COM**

BSW Module Delivered Bundle

0..1

ECU Extract

453 of 520

AUTOSAR Standardized ECU Configuration Parameter Definition

0..1

AUTOSAR CP Release 4.3.1

*Task Definition* **Configure Com**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

*Description* The ECU Extract of the System Configuration contains the major part

run directly before the generation of the module.

0..1

0..1

1

**Table 3.274: Configure Com**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Meth.bindingTime = SystemDesignTime

*Relation Type Related Element Mul. Note*

[dardized ECU](#page-417-2) [Configuration Pa](#page-417-2)[rameter Definition](#page-417-2)

[livered Bundle](#page-412-1)

[Values](#page-486-0)

Performed by [ECU Integrator](#page-213-0) 1 Consumes [ECU Extract](#page-346-1) 1 Consumes [AUTOSAR Stan-](#page-417-2)

Consumes [BSW Module De-](#page-412-1)

In/out [ECU Configuration](#page-486-0)

454 of 520

<span id="page-453-0"></span>of information that is needed to configure the COM Stack modules. Many parameter values of the ECU configuration can be derived from the ECU extract.The missing ECU specific configuration parameters that can not be derived from the System Description need to be set in this phase, e.g. Vendor-Specific Configuration Parameters. The following steps will be needed to perform the task : 1- Derive configuration parameter values from ECU extract : The System Template Specification describes rules on how the individual ECU configuration parameters shall be derived from the Upstream Templates (SWC Template, System Template, ECU Resource Template). This rules shall be followed. 2- Derive global PDUs from ECU extract : A global PDU has to be configured for each I-PDU flow and is added to the PDU collection of the module EcuC. Derived from the ECU Extract all PDUs that traverse through the COM Stack have to be created. 3- Create PDU References from the BSW Module PDUs to the global PDUs in the module EcuC:As soon as these global PDUs are created the references from the local module PDUs to the appropriate global PDUs need to be configured. 4-Set Missing and Vendor-Specific Parameter Values:Missing and Vendor-Specific Parameter Values need to be set 5-Set BSW Module specific PDU handle IDs:The last step is the assignment of the actual values for the Handle IDs. This can be achieved by an automatic tool which might be

*Brief Description* Configure the COM stack modules within an ECU

AUTOSAR CP Release 4.3.1

<span id="page-454-1"></span>ECU Configuration Values

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-454-0"></span>**3.6.1.16 Configure IO Hardware Abstraction**

AUTOSAR Standardized ECU Configuration Parameter Definition

0..1

«input»

*Task Definition* **Configure IO Hardware abstraction**

*Brief Description* Configure I/O Hardware Abstraction

*Relation Type Related Element Mul. Note*

Performed by [ECU Integrator](#page-213-0) 1 Consumes [AUTOSAR Stan-](#page-417-2)

Consumes [BSW Module De-](#page-412-1)

In/out [ECU Configuration](#page-486-0)

455 of 520

*Description* Configure the I/O Hardware Abstraction modules.

[dardized ECU](#page-417-2) [Configuration Pa](#page-417-2)[rameter Definition](#page-417-2)

[livered Bundle](#page-412-1)

[Values](#page-486-0)

0..\* «input»

BSW Module Delivered Bundle

Configure IO Hardware abstraction

**Figure 3.137: Configure IO Hardware Abstraction**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

Meth.bindingTime = SystemDesignTime

0..1

0..\*

1

**Table 3.275: Configure IO Hardware abstraction**

— AUTOSAR CONFIDENTIAL —

ECU Integrator

1

«performs»

«inoutput»

1

AUTOSAR CP Release 4.3.1

Configure MCAL AUTOSAR Standardized ECU ECU Configuration Values

<span id="page-455-1"></span>**Figure 3.138: Configure MCAL**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

Meth.bindingTime = SystemDesignTime

0..1

0..1

1

**Table 3.276: Configure MCAL**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

*Brief Description* Configure the Microcontroller Abstraction Layer for this ECU. *Description* Configure the Microcontroller Abstraction Layer for this ECU.

«inoutput» 0..1 «input»

1

1

«performs»

ECU Integrator BSW Module

<span id="page-455-0"></span>**3.6.1.17 Configure MCAL**

Configuration Parameter Definition

*Task Definition* **Configure MCAL**

Delivered Bundle

0..1

*Relation Type Related Element Mul. Note*

[dardized ECU](#page-417-2) [Configuration Pa](#page-417-2)[rameter Definition](#page-417-2)

[livered Bundle](#page-412-1)

[Values](#page-486-0)

Performed by [ECU Integrator](#page-213-0) 1 Consumes [AUTOSAR Stan-](#page-417-2)

Consumes [BSW Module De-](#page-412-1)

In/out [ECU Configuration](#page-486-0)

456 of 520

AUTOSAR CP Release 4.3.1

ECU Configuration Values

ECU Integrator

«inoutput» 1

Complex Driver Component

0..1

«performs»

«input»

**Figure 3.139: Configure Debug**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-456-0"></span>**3.6.1.18 Configure Debug**

ECU Extract

457 of 520

1

AUTOSAR Standardized ECU Configuration Parameter Definition

1

BSW Module Delivered Bundle

«input»

0..\*

«input»

«input»

Configure Debug

<span id="page-457-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Configure Debug**

*Brief Description* Configure the AUTOSARdebugger Module

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

between the Debugger Host and the AUTOSAR ECU. It is split into the "core" and the "communication" part. Each BSW has an ID & Each API has an ID. (e.g. module 84, api 5). The Debugger Host (shortly called

1. Existing communication buses which are also used for the functional

2. A dedicated debugging line which is not used for functional behavior

configured quite late in the ECU Configuration steps. Other modules must be configured before the debug. Even after changes of the OS

The input to the Dbg ECU Configuration are: 1. ECU Configuration

• If existing communication buses are used, Dbg needs to transmit and receive I-Pdus which then are handled in the COM-Stack. Those I-Pdus need to be created / referenced.

• Usage of GptChannel (optional, for time stamping)

2. BSW Module Descriptions of the debugged modules in order to identify which variables / functions can be debugged. Prerequisites are: The variables need to be placed in global accessible memory; the data types of these variables need to be defined in the header files.

Since Dbg needs information on the debugged software, it is

*Description* The AUTOSAR Debugger Module (Dbg) handles the interaction

of the ECU. (e.g. via Complex Driver)

configuration, Dbg needs to be updated as well.

Host) may be connected via

behavior of the ECU.

Values description

*Relation Type Related Element Mul. Note*

[dardized ECU](#page-417-2) [Configuration Pa](#page-417-2)[rameter Definition](#page-417-2)

[Component](#page-273-3)

[Values](#page-486-0)

[livered Bundle](#page-412-1)

Performed by [ECU Integrator](#page-213-0) 1 Consumes [AUTOSAR Stan-](#page-417-2)

Consumes [ECU Extract](#page-346-1) 1 Consumes [Complex Driver](#page-273-3)

Consumes [BSW Module De-](#page-412-1)

In/out [ECU Configuration](#page-486-0)

458 of 520

• Usage of OsAlarm

Meth.bindingTime = SystemDesignTime

1

0..1

0..\*

1

**Table 3.277: Configure Debug**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR CP Release 4.3.1

The task to configure the debug module consists of the following detailed steps (not

1. RTE VFB-Tracing if needed : The RTE ECU Configuration shall contain a

2. Periodic Data Collection if needed : Configure the reference to the OsAlarm which will invoke the periodic data collection. Note that the OsAlarm needs to be configured

3. Timestamp Measurement if needed : Configure the size of the timestamp (16 or 32 bit) then configure the reference to the GptChannel which will provide the timestamp information. Note that the GptChannel needs to be configured in the Gpt ECU

4. Configure the Buffering of the Debug : Size, Strategy (last-is-best/queued) and

5. AUTOSAR Communication stack : Configure the used Tx and Rx I-Pdus, the corresponding I-Pdus need to be configured in the EcuC Module and the rest of the COM-

6. Configure the to be debugged elements - BSW only - Prerequisite: The BSW Module shall be already configured and generated therefore there is an updated BSW-Module Description available of the actually generated BSW Module.The first work will be to get the list of traceable API calls out of the BSWMD of the BSW Module. Then select which API calls shall be traced (e.g. call "CanIf\_Transmit" from the "PduR" to the "CanIf") and

7. Configure the to be debugged elements - RTE only - Prerequisite: The RTE has been generated, therefore there is an updated BSW-Module Description available of the actually generated RTE. Attention: The RTE shall not be re-configured after the Dbg has been configured, otherwise the Dbg needs to be re-configured as well. The first work will be get the list of available VFB-Trace functions out of the BSWMD of the RTE. Then, Select which VFB-Trace functions shall be traced (e.g. Rte\_Dbg\_Runnable\_component\_re\_Start() ), configure each VFB-Trace function: Buffering,Timestamp, in case of Rte-Com tracing: which Com-Signal is traced, in case of VFB-Signal tracing: which VariablePrototype is traced, in case of Client-Server tracing: which OperationPrototype is traced, in case of RunnableEntity tracing: which

8. Configure the to be debugged elements - BSW and RTE - Prerequisite: The RTE has been generated, therefore there is an updated BSW-Module Description available . Attention: The RTE shall not be re-configured after the Dbg has been configured.The first step will be out of the BSWMD of the BSW and the RTE to extract the list of available debuggable variables and provide it to the Dbg configuration. Then, select which variables shall be debugged (e.g. internal states of the module), configure each individual DID with symbol name, optional size, optional absolute address, buffering, timestamp, collection frequency Note: Size and address (e.g. for an ECU register)

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Stack. If Complex Driver is used for communication, configure Complex Driver.

shown in the table above due to formating reasons):

in the Os ECU Configuration (before or after).

configure each trace function: buffering, timestamp.

could be resolved by the linker, hence optional here.

"RteVfbTraceClientPrefix = Dbg".

Configuration (before or after).

RunnableEntity is traced.

459 of 520

behavior.

AUTOSAR CP Release 4.3.1

ECU Configuration Values

Document ID 068: AUTOSAR\_TR\_Methodology

«inoutput» 1

9. Generate the Dbg Module: Generate the c and header files of the Dbg, use the additional header files of the to be debugged modules in order to perform a "sizeof()" operation in the compiler, compile Dbg Module (and other to-be-debugged modules), analyze the object file in order to update the ECU Configuration Values description which additional information the length information for each DID (out of the sizeof() operation). Host application uses this information (ECU configuration of debug module, BSW module description of the debug module and the to-be-debugged modules) in

Configure Transformer

**Figure 3.140: Configure Transformer**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

<span id="page-459-1"></span>1

0..1

0..1

— AUTOSAR CONFIDENTIAL —

*Description* Configure the Transformer modules for this ECU.

[ECU Extract](#page-346-1) 1 [AUTOSAR Stan](#page-417-2)[dardized ECU](#page-417-2) [Configuration Pa](#page-417-2)[rameter Definition](#page-417-2)

[BSW Module De](#page-412-1)[livered Bundle](#page-412-1)

1

ECU Integrator

«performs»

order to send the correct DIDs.

<span id="page-459-0"></span>**3.6.1.19 Configure Transformer**

BSW Module Delivered Bundle

0..1

1

ECU Extract

*Brief Description*

460 of 520

AUTOSAR Standardized ECU Configuration Parameter Definition

*Relation Type Related Element Mul. Note*

[Values](#page-486-0)

*Task Definition* **Configure Transformer**

Performed by [ECU Integrator](#page-213-0) 1 In/out [ECU Configuration](#page-486-0)

0..1

AUTOSAR CP Release 4.3.1

BSW Module Configuration Header

BSW Module Configuration Data Source Code

1

1

0..1

File

BSW Module Implementation Extension

Document ID 068: AUTOSAR\_TR\_Methodology

BSW Module Behavior Extension

BSW Module Interface Extension

0..1

«output»

ECU Integrator

«output»

«output»

«output»

0..1

*Relation Type Related Element Mul. Note*

ECU Configuration Values

461 of 520

BSW Module Generator

1 «input»

«input»

«input»

BSW Module Vendor-Specific Configuration Parameter Definition

0..\*

**Table 3.278: Configure Transformer**

<span id="page-460-0"></span>**3.6.1.20 Generate BSW Configuration Code and Model Extensions**

Build Action Manifest

0..1

«input»

0..1 «performs»

Generate BSW Configuration Code

«output»

**Figure 3.141: Generate BSW Code and model extensions**

— AUTOSAR CONFIDENTIAL —

BSW Generator Framework

«used tool»

<span id="page-461-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Generate BSW Configuration Code**

*Relation Type Related Element Mul. Note*

[Values](#page-486-0)

[erator](#page-416-3)

[fest](#page-424-1)

[File](#page-510-0)

[Vendor- Specific](#page-419-1) [Configuration Pa](#page-419-1)[rameter Definition](#page-419-1)

[figuration Data](#page-511-0) [Source Code](#page-511-0)

[figuration Header](#page-510-0)

[havior Extension](#page-485-2)

[Implementation](#page-485-3) [Extension](#page-485-3)

[face Extension](#page-484-3)

[Framework](#page-499-3)

Performed by [ECU Integrator](#page-213-0) 1 Consumes [ECU Configuration](#page-486-0)

Consumes [BSW Module Gen-](#page-416-3)

Consumes [Build Action Mani-](#page-424-1)

Consumes [BSW Module](#page-419-1)

Produces [BSW Module Con-](#page-511-0)

Produces [BSW Module Con-](#page-510-0)

Produces [BSW Module Be-](#page-485-2)

Produces [BSW Module](#page-485-3)

Produces [BSW Module Inter-](#page-484-3)

Used tool [BSW Generator](#page-499-3)

462 of 520

Config Classes::Tasks

compile-time configuration.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU

*Brief Description* Generate source code which implements configuration data for link- or

*Description* A generator reads the relevant parameters from the ECU Configuration

values which are set at integration time.

1

0..\*

1

1

0..1

0..1

0..1

1

**Table 3.279: Generate BSW Configuration Code**

— AUTOSAR CONFIDENTIAL —

Description and creates a separate code file that implements the specified configuration. This task is used for link-time configuration, i.e. the configuration code can be produced at link-time of the core code or for compile-time configuration, if the configuration code cannot be put into a header file (e.g. for tables), even if the core code and the

A header file may be produced in addition, to declare the data.

Furthermore the generator may produce extensions of the BSW module description artifacts as a result of configuration parameter

0..1 This is an input in case a generator

0..1 The task may be controlled by a Build

Action Manifest.

framework is used which has to run some module specific generator code.

Document ID 068: AUTOSAR\_TR\_Methodology

configuration code shall be compiled at the same time.

AUTOSAR CP Release 4.3.1

<span id="page-462-0"></span>**3.6.1.21 Generate Local MC Data Support**

Basic Software Module Internal Behavior

0..1

0..1

BSW Module Behavior Extension

0..1

*Task Definition* **Generate Local MC Data Support**

*Brief Description* Generate Local MC Support Data

Software Component Internal Behavior Generate Local MC Data Support

«input» «performs»

<span id="page-462-1"></span>ECU Flat Map

1

«input»

**Figure 3.142: Generate Local MC Data Support**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

*Description* Generate the support data needed for measurement and calibration of

but it is considered as an independent task.

Meth.bindingTime = CodeGenerationTime

Consumes [ECU Flat Map](#page-353-0) 1 Meth.bindingTime = SystemDesignTime

— AUTOSAR CONFIDENTIAL —

task Generate RTE.

[havior Extension](#page-485-2)

[Module Internal](#page-422-2)

[Behavior](#page-422-2)

*Relation Type Related Element Mul. Note*

Performed by [ECU Integrator](#page-213-0) 1

Consumes [BSW Module Be-](#page-485-2)

Consumes [Basic Software](#page-422-2)

463 of 520

those parameters and variables (roles constantMemory and staticMemory), which are owned locally by the code of a module or component (in contrast to those, which are owned by the RTE).

The declaration of local variables/parameters is read from the Internal Behavior of either a BSW module or an Atomic Software Component, therefore these can be considered as alternative inputs.The ECU Flat Map is needed as input in order to resolve possible name conflicts.

This task can be combined with RTE generation for practical reasons,

Note that calibration data that need software emulation support by the RTE cannot be handled by this task; they need to be processed by the

0..1 Meth.bindingTime = SystemDesignTime

0..1 Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

«input»

«input»

Local Measurement and Calibration Support Data

ECU Integrator

«output» 1

AUTOSAR CP Release 4.3.1

0..1 Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime =

CodeGenerationTime

Calibration Engineer

0..1

*Relation Type Related Element Mul. Note*

[havior](#page-378-1)

[Data](#page-492-1)

[nent Internal Be-](#page-378-1)

[ment and Cali](#page-492-1)[bration Support](#page-492-1)

**Table 3.280: Generate Local MC Data Support**

Create MC Function

0..1

«performs»

ECU Extract Model

«input»

ECU Integrator

Measurement and Calibration Support Data

**Figure 3.143: Create MC Function Model**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

0..\*

Model MC Function

«performs»

«output» 1

Consumes [Software Compo-](#page-378-1)

Produces [Local Measure-](#page-492-1)

<span id="page-463-0"></span>**3.6.1.22 Create MC Function Model**

Delivered Atomic Software Components

RTE Measurement and Calibration

464 of 520

Support Data Local

0..1

0..1

0..\*

«input»

«input»

<span id="page-464-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Create MC Function Model**

*Brief Description* Define a model of McFunctions.

data only.

*Relation Type Related Element Mul. Note*

[neer](#page-212-0)

Performed by [ECU Integrator](#page-213-0) 0..1

Performed by [Calibration Engi-](#page-212-0)

Consumes [RTE Measurement](#page-493-0)

Consumes [Delivered Atomic](#page-376-0)

Consumes [Local Measure-](#page-492-1)

Produces [MC Function](#page-491-1)

465 of 520

feature) or another tool.

[and Calibration](#page-493-0) [Support Data](#page-493-0)

[Software Compo-](#page-376-0)

[ment and Cali](#page-492-1)[bration Support](#page-492-1)

[nents](#page-376-0)

[Data](#page-492-1)

[Model](#page-491-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

*Description* Create (manually or by generator) a functional model of measurement

this transformation are not standardized.

0..1

1

**Table 3.281: Create MC Function Model**

— AUTOSAR CONFIDENTIAL —

Consumes [ECU Extract](#page-346-1) 0..1 The ECU Flat Map can be used to define

and calibration data on an ECU. Such a model may be derived from the logical structure of software components, ports etc. but the rules for

This task may be performed before the RTE code is generated. Then the model will be based on the data defined in the ECU Flat Map.

The task may be supported by the RTE generator (not a standardized

components.

the RTE.

references to variables and parameters

Furthermore, the ECU Extract can be used to find the relevant software

refer to McDataInstances allocated by

refer to McDataInstances allocated by BSW modules without RTE support.

Document ID 068: AUTOSAR\_TR\_Methodology

which are later visible in A2L.

0..1 Used if the MC Function Model shall

0..\* The component model may be used to derive an MC Function Model.

0..\* Used if the MC Function Model shall

The task may also be performed at the same time as or after the generation of Measurement and Calibration Support Data. In this case it is possible (but not mandatory) to base the model on these support

AUTOSAR CP Release 4.3.1

RTE Source Code

1

1

1

0..1

Document ID 068: AUTOSAR\_TR\_Methodology

BSW Scheduler

RTE Implementation Description

RTE Measurement and Calibration Support Data

Calibration Parameter Value Set

0..1

«used tool»

«input»

RTE Generator

<span id="page-465-0"></span>**3.6.1.23 Generate RTE**

ECU Extract

1

0..\*

1..\*

Components

BSW Module Integration Bundle

466 of 520

Generate RTE

«output»

«input»

Software Component to BSW Mapping

**Figure 3.144: Generate RTE**

— AUTOSAR CONFIDENTIAL —

0..\*

«input»

Delivered Atomic Software Code

ECU Integrator

1

«performs»

«output»

«output»

«output»

«output»

ECU Configuration Values

«input»

«input»

«input»

«input»

0..\*

«input»

0..1

1

ECU Service Connectors

Service Component Description

0..\*

AUTOSAR CP Release 4.3.1

*Task Definition* **Generate RTE**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

*Description* Generate the RTE and several further artifacts from the input XML descriptions in the scope of a given ECU:

> <span id="page-466-0"></span>• RTE Core Source Code • BSW Scheduler Code

• RTE Implementation Description

• RTE Measurement and Calibration Support Data

In an optional mode, this task can also write into the ECU

points can still be present in the generated code.

Meth.bindingTime = CodeGenerationTime

Consumes [ECU Extract](#page-346-1) 1 Find the VFB description of all Atomic

— AUTOSAR CONFIDENTIAL —

*Relation Type Related Element Mul. Note*

[Values](#page-486-0)

[nents](#page-376-0)

[Software Compo-](#page-376-0)

[eter Value Set](#page-490-1)

Performed by [ECU Integrator](#page-213-0) 1 Consumes [ECU Configuration](#page-486-0)

Consumes [Delivered Atomic](#page-376-0)

Consumes [Calibration Param-](#page-490-1)

467 of 520

configuration, especially for the configuration of the OS. This mode is used to pre-configure parts of the ECU configuration. It shall support the integrator in setting up the configuration in an iterative way.

In the so-called strict mode, the ECU configuration is not changed but assumed to be complete. This mode shall be used before the final build. A PredefinedVariant in the input data (referred in the EcuC configuration, see task Configure EcuC) can be used to bind variation points at code generation time. For variation points with latest binding time "code generation time" this is mandatory. Unbound variation

description.

1..\* Required input:

this ECU

BSW Mapping

1 Meth.bindingTime = SystemDesignTime

the relevant parts of the system

The ECU Flat Map is also an input. Meth.bindingTime = SystemDesignTime

Software Components on this ECU and

• References to all component implementation descriptions on

• SwcInternalBehavior which was used in the contract phase of the software components on this ECU • (optional) Software Component to

Meth.bindingTime = SystemDesignTime

0..1 Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

*Brief Description* Generate the RTE and several further artifacts.

AUTOSAR CP Release 4.3.1

0..\* Input for BSW scheduling, BSW mode

need RTE support (for software

0..\* Meth.bindingTime = SystemDesignTime

0..\* Meth.bindingTime = SystemDesignTime

0..\* This input is explicitly stated because the mapping may be created during ECU integration and thus is not necessarily part of the Delivered Atomic Software

Meth.bindingTime = SystemDesignTime

emulation).

Components.

1 Meth.bindingTime =

1 Meth.bindingTime =

the OS.

0..1 Meth.bindingTime =

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

Meth.bindingTime = CodeGenerationTime

CodeGenerationTime

0..1 Optional output for the configuration of

Document ID 068: AUTOSAR\_TR\_Methodology

and trigger declaration, BSW exclusive areas, BSW calibration parameters that

Optionally, a Build Action Manifest maybe be used to control the generator steps. Meth.bindingTime = SystemDesignTime

*Relation Type Related Element Mul. Note*

[nectors](#page-483-2)

[ping](#page-383-1)

[Code](#page-494-3)

[Values](#page-486-0)

[nent Description](#page-482-2)

[tion Description](#page-488-1)

Produces [RTE Source Code](#page-494-2) 1 Meth.bindingTime =

[and Calibration](#page-493-0) [Support Data](#page-493-0)

**Table 3.282: Generate RTE**

— AUTOSAR CONFIDENTIAL —

[nent to BSW Map-](#page-383-1)

[gration Bundle](#page-480-2)

Consumes [BSW Module Inte-](#page-480-2)

Consumes [ECU Service Con-](#page-483-2)

Consumes [Service Compo-](#page-482-2)

Consumes [Software Compo-](#page-383-1)

Produces [BSW Scheduler](#page-494-3)

Produces [RTE Implementa-](#page-488-1)

Produces [ECU Configuration](#page-486-0)

Produces [RTE Measurement](#page-493-0)

468 of 520

Used tool [RTE Generator](#page-498-3) 1

AUTOSAR CP Release 4.3.1

BSW Scheduler Code

1

0..1

0..1

RTE Measurement and Calibration Support Data

1 Configuration values for the BSW

1..\* Input for BSW scheduling, BSW mode

1 Meth.bindingTime =

CodeGenerationTime

Scheduler (subset of RTE configuration).

Meth.bindingTime = SystemDesignTime

and trigger declaration, BSW exclusive areas, BSW calibration parameters that need support for software emulation.

Optionally, a Build Action Manifest maybe be used to control the generator steps. Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

RTE Implementation Description

ECU Integrator

1

«performs»

«output»

«output»

«output»

<span id="page-468-0"></span>**3.6.1.24 Generate Scheduler**

ECU Configuration Values

1

1..\*

«input»

«input»

BSW Module Integration Bundle

*Task Definition* **Generate Scheduler**

*Brief Description* Generate the BSW Scheduler

*Relation Type Related Element Mul. Note*

[Values](#page-486-0)

[Code](#page-494-3)

[gration Bundle](#page-480-2)

Performed by [ECU Integrator](#page-213-0) 1 Consumes [ECU Configuration](#page-486-0)

Consumes [BSW Module Inte-](#page-480-2)

Produces [BSW Scheduler](#page-494-3)

469 of 520

Generate Scheduler

<span id="page-468-1"></span>RTE Generator

**Figure 3.145: Generate Scheduler**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

*Description* Optional task of the RTE generator which only produces the code of the BSW Scheduler and related artifacts.

Meth.bindingTime = CodeGenerationTime

— AUTOSAR CONFIDENTIAL —

«used tool»

AUTOSAR CP Release 4.3.1

implementation description that contains only the description of data owned by the

0..1 Creates a subset of the measurement & calibration support data related only to the data owned by the BSW Scheduler.

OS Generated Code

1 Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

0..1 The task may be controlled by a Build

Action Manifest.

CodeGenerationTime

1 Meth.bindingTime =

«output» 1

0..1 Creates a subset of the RTE

BSW Scheduler. Meth.bindingTime = CodeGenerationTime

Meth.bindingTime = CodeGenerationTime

*Relation Type Related Element Mul. Note*

[tion Description](#page-488-1)

[and Calibration](#page-493-0) [Support Data](#page-493-0)

**Table 3.283: Generate Scheduler**

ECU Integrator

«performs»

Generate OS

<span id="page-469-1"></span>**Figure 3.146: Generate OS**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

*Description* Generate the OS Generated Code files using the OS configuration values from the ECU Configuration .

Meth.bindingTime = CodeGenerationTime

**Table 3.284: Generate OS**

— AUTOSAR CONFIDENTIAL —

«input» <sup>1</sup>

Produces [RTE Implementa-](#page-488-1)

Produces [RTE Measurement](#page-493-0)

<span id="page-469-0"></span>**3.6.1.25 Generate OS**

Used tool [RTE Generator](#page-498-3) 1

Build Action Manifest

ECU Configuration Values

*Task Definition* **Generate OS**

1

0..1

«input»

*Brief Description* Generate the OS Generated Code files

*Relation Type Related Element Mul. Note*

[Values](#page-486-0)

[fest](#page-424-1)

[Code](#page-495-3)

Performed by [ECU Integrator](#page-213-0) 1 Consumes [ECU Configuration](#page-486-0)

Consumes [Build Action Mani-](#page-424-1)

Produces [OS Generated](#page-495-3)

AUTOSAR CP Release 4.3.1

RTE Prebuild Configuration Header

<span id="page-470-1"></span>RTE Generator

ECU Integrator

1

«output» 1

which are later than code generation time but before build time. The

The actually supported variant are defined by the PredefinedVariant referred in the EcuC configuration (see task Configure EcuC).

1 find the Predefiined Variant to be used

0..1 The task may be controlled by a Build

Document ID 068: AUTOSAR\_TR\_Methodology

Meth.bindingTime = CodeGenerationTime

CodeGenerationTime

Action Manifest.

output is a configuration header which is used for the build.

«performs»

«used tool»

<span id="page-470-0"></span>**3.6.1.26 Generate RTE Prebuild Dataset**

ECU Configuration Values

Service Component Description

0..\*

1

1

*Task Definition* **Generate RTE Prebuild Dataset**

*Relation Type Related Element Mul. Note*

[Values](#page-486-0)

[Value Set](#page-210-1)

[fest](#page-424-1)

Consumes [ECU Extract](#page-346-1) 1 Meth.bindingTime =

Performed by [ECU Integrator](#page-213-0) 1 Consumes [ECU Configuration](#page-486-0)

Consumes [Predefined Variant](#page-207-0) 1 Consumes [System Constant](#page-210-1)

Consumes [Build Action Mani-](#page-424-1)

471 of 520

System Constant Value Set

Generate RTE Prebuild Dataset

0..1

«input»

«input»

«input»

Predefined Variant Postbuild Variant Set

**Figure 3.147: Generate RTE Prebuild Dataset**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks *Brief Description* Prebuild Data Set Generation Phase for the RTE: It binds all variations which are later than code generation time *Description* Prebuild Data Set Generation Phase for the RTE: It binds all variations

Meth.bindingTime = PreCompileTime

1

— AUTOSAR CONFIDENTIAL —

ECU Extract

1

Build Action Manifest

0..1

«input»

«input»

«input»

1

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[nent Description](#page-482-2)

[figuration Header](#page-489-2)

BSW Module Configuration Data Source Code

«input»

«input»

«input»

«input»

1

«input»

0..1

«input»

«input»

0..\*

«input»

0..1

**Table 3.285: Generate RTE Prebuild Dataset**

Basic Software Interlink Types Header

«input»

«input»

«input»

0..\*

«input»

«input»

1

OS Generated Code RTE Source Code Atomic Software

**Figure 3.148: Compile ECU Source Code**

— AUTOSAR CONFIDENTIAL —

RTE Prebuild Configuration Header

0..\* Meth.bindingTime =

CodeGenerationTime

Compile ECU Source

«input»

«used tool»

«input»

Code

«input»

«input»

0..\*

Component Source Code

0..\*

Optimized Application Header File

Document ID 068: AUTOSAR\_TR\_Methodology

0..\*

1 Meth.bindingTime = PreCompileTime

BSW RTE Prebuild Configuration Header

«performs»

«input»

«output» 1..\*

Library Header Files Interlink Header

«input»

0..\*

BSW Scheduler Code

ECU Integrator

1

1

ECU Object Code

Compiler

0..1

Build Action Manifest

Basic Software Module

1..\*

[Set](#page-206-1)

Consumes [Postbuild Variant](#page-206-1)

Consumes [Service Compo-](#page-482-2)

Produces [RTE Prebuild Con-](#page-489-2)

<span id="page-471-0"></span>**3.6.1.27 Compile ECU Source Code**

Basic Software Module Core Header

0..\*

Application Header File

1..\*

0..\*

0..\*

Standard Header Files

1

Basic Software Module Core Source Code

BSW Module Configuration Header File

0..\*

0..\*

Software Component Data Types Header

472 of 520

Component RTE Prebuild Configuration Header

Used tool [RTE Generator](#page-498-3) 1

<span id="page-472-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Compile ECU Source Code**

*Brief Description* Compile Source Code for an ECU

*Relation Type Related Element Mul. Note*

[Code](#page-494-3)

[Code](#page-495-3)

[Files](#page-208-1)

[File](#page-385-2)

[fest](#page-424-1)

[File](#page-510-0)

[Header](#page-427-3)

[Header](#page-427-2)

[Header](#page-425-2)

[Header](#page-426-2)

Consumes [RTE Source Code](#page-494-2) 1 Meth.bindingTime =

[Module Interlink](#page-426-2)

[figuration Header](#page-489-2)

[ware Component](#page-387-2) [Source Code](#page-387-2)

[figuration Data](#page-511-0) [Source Code](#page-511-0)

[figuration Header](#page-510-0)

[build Configuration](#page-427-3)

[Interlink Types](#page-427-2)

[Module Core](#page-425-2)

[Module Core](#page-426-1) [Source Code](#page-426-1)

[Prebuild Configu](#page-386-2)[ration Header](#page-386-2)

— AUTOSAR CONFIDENTIAL —

Performed by [ECU Integrator](#page-213-0) 1 Consumes [BSW Scheduler](#page-494-3)

Consumes [OS Generated](#page-495-3)

Consumes [Standard Header](#page-208-1)

Consumes [Application Header](#page-385-2)

Consumes [Basic Software](#page-426-2)

Consumes [Build Action Mani-](#page-424-1)

Consumes [RTE Prebuild Con-](#page-489-2)

Consumes [Atomic Soft-](#page-387-2)

Consumes [BSW Module Con-](#page-511-0)

Consumes [BSW Module Con-](#page-510-0)

Consumes [BSW RTE Pre-](#page-427-3)

Consumes [Basic Software](#page-427-2)

Consumes [Basic Software](#page-425-2)

Consumes [Basic Software](#page-426-1)

Consumes [Component RTE](#page-386-2)

473 of 520

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

source code except the code which is delivered as object code.

1 Meth.bindingTime =

1 Meth.bindingTime =

1 Meth.bindingTime =

1..\* Meth.bindingTime =

1..\* Meth.bindingTime =

Action Manifest.

0..\* Meth.bindingTime =

0..\* Meth.bindingTime =

0..\* Meth.bindingTime =

0..\* Meth.bindingTime =

0..\* Meth.bindingTime =

0..\* Meth.bindingTime =

0..\* Meth.bindingTime =

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

Document ID 068: AUTOSAR\_TR\_Methodology

0..\* Meth.bindingTime = PreCompileTime

0..1 The task may be controlled by a Build

0..1 Meth.bindingTime = PreCompileTime

*Description* Compile all the source code required for ECU integration, i.e. all

Meth.bindingTime = CompileTime

AUTOSAR CP Release 4.3.1

0..\* Meth.bindingTime =

0..\* Meth.bindingTime =

0..\* Meth.bindingTime =

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

Map of the ECU Executable

ECU Executable

Document ID 068: AUTOSAR\_TR\_Methodology

Linker

«output»

«output»

1

1

Build Action Manifest

0..1

«input»

**Figure 3.149: Generate ECU Executable**

— AUTOSAR CONFIDENTIAL —

*Relation Type Related Element Mul. Note*

[Files](#page-429-2)

[Header](#page-385-3)

[tion Header File](#page-388-2)

[nent Data Types](#page-385-3)

Produces [ECU Object Code](#page-496-3) 1..\* Meth.bindingTime = CompileTime

Generate ECU Executable

ECU Configuration Values

0..1

«input»

**Table 3.286: Compile ECU Source Code**

ECU Integrator

«used tool»

1

«performs»

Consumes [Library Header](#page-429-2)

Consumes [Optimized Applica-](#page-388-2)

Consumes [Software Compo-](#page-385-3)

<span id="page-473-0"></span>**3.6.1.28 Generate ECU Executable**

Basic Software Module Object Code

0..\*

0..\*

1..\*

Library Object Code

ECU Object Code

474 of 520

ECU Resources Description

0..1

Used tool [Compiler](#page-221-3) 1

Atomic Software Component Object Code

«input»

«input»

«input»

«input»

0..\*

<span id="page-474-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Generate ECU Executable**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks *Brief Description* Generate the executable code of the ECU out of the object files and

information about the memory mapping.

to generate the linker settings.

Meth.bindingTime = LinkTime

Consumes [ECU Object Code](#page-496-3) 1..\* from generated or delivered source code

development practice. However, it is important to note that this activity

configured executable software. The ECU Configuration Description is needed as input to the Generate Executable activity, because it contains the information which BSW modules and SWC implementations are used to create the executable and further

The output of this activity is the ECU Executable and the Map of Executable (which is typically the log file from linking the ECU

The detailed input and output formats of this task are not standardized by AUTOSAR, therefore this task is only included for informative purposes. Note that ECU Configuration is shown as an input to get the overall picture, however in practice more specific artifacts (e.g. linker settings, make file etc.) will have to be generated out of the ECU configuration before the actual software build can be started.

Especially, the information about the mapping of the physical memory

described in the so-called EcuC parameter values, is needed in order

Meth.bindingTime = CompileTime

0..1 may be used to set up build environment Meth.bindingTime = CompileTime

0..1 may be used to set up build environment Meth.bindingTime = CompileTime

Meth.bindingTime = CompileTime

Meth.bindingTime = CompileTime

Document ID 068: AUTOSAR\_TR\_Methodology

0..\* Meth.bindingTime = CompileTime

0..1 The task may be controlled by a Build

Action Manifest.

0..\* for object code delivery

0..\* for object code delivery

1 Meth.bindingTime = LinkTime

sections to the memory section used in the software, which is

is more than a simple linker step. Information from the ECU Configuration Description might be used to generate specially

*Description* The steps to generate the code for an ECU resemble today's

linker configuration.

Executable).

*Relation Type Related Element Mul. Note*

[fest](#page-424-1)

[Values](#page-486-0)

[Code](#page-387-3)

[Code](#page-428-2)

[Code](#page-430-4)

[Executable](#page-497-3)

[Description](#page-316-1)

[Component Object](#page-387-3)

[Module Object](#page-428-2)

Produces [ECU Executable](#page-496-2) 1 Meth.bindingTime = LinkTime

— AUTOSAR CONFIDENTIAL —

Performed by [ECU Integrator](#page-213-0) 1

Consumes [Build Action Mani-](#page-424-1)

Consumes [ECU Configuration](#page-486-0)

Consumes [ECU Resources](#page-316-1)

Consumes [Atomic Software](#page-387-3)

Consumes [Basic Software](#page-428-2)

Consumes [Library Object](#page-430-4)

Produces [Map of the ECU](#page-497-3)

475 of 520

Used tool [Linker](#page-221-4) 1

AUTOSAR CP Release 4.3.1

RTE Postbuild Variants Dataset

*Relation Type Related Element Mul. Note*

[and RTE](#page-115-3)

1

Generate RTE Postbuild Dataset

<span id="page-475-1"></span>Manifest

**Figure 3.150: Generate RTE Postbuild Dataset**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks *Brief Description* Postbuild Data Set Generation Phase for the RTE: It binds all variations

*Description* Data Set Generation Phase for the RTE: It binds all variations which

build an image separately from the main code.

The supported post-build variants are defined by the

which are for postbuild time.

Meth.bindingTime = PostBuild

— AUTOSAR CONFIDENTIAL —

0..1

«input»

ECU Integrator

«output» 1

1

«performs»

Build Action RTE Generator

are for postbuild time. The output is a data set which can be used to

configuration. At runtime, only one of those variants can be active. This selection is done via the initialization structure for the BSW Scheduler.

initialization is defined by the configuration of the ECU State Manager.

1 Meth.bindingTime = LinkTime

Document ID 068: AUTOSAR\_TR\_Methodology

PredefinedVariants referred in the post-build section of the RTE

The actual value for this iniialization structure used for runtime

«used tool»

**Table 3.287: Generate ECU Executable**

Service Component Description

«input»

Predecessor [Encapsulate SW-C](#page-157-0) 1 Predecessor [Generate BSW](#page-115-3)

<span id="page-475-0"></span>**3.6.1.29 Generate RTE Postbuild Dataset**

1

ECU Configuration Values

ECU Extract

1

Postbuild Variant Set Predefined Variant

*Task Definition* **Generate RTE Postbuild Dataset**

*Relation Type Related Element Mul. Note*

[Values](#page-486-0)

Performed by [ECU Integrator](#page-213-0) 1 Consumes [ECU Configuration](#page-486-0)

476 of 520

1 «input»

«input»

0..\*

1

«input»

AUTOSAR CP Release 4.3.1

A2L File

Manifest

Document ID 068: AUTOSAR\_TR\_Methodology

0..1

0..1 The task may be controlled by a Build

Action Manifest.

0..\* Meth.bindingTime = LinkTime

1 Meth.bindingTime = PostBuild

Calibration Engineer

1

«performs»

0..1

«input»

«input»

«output» 1

*Relation Type Related Element Mul. Note*

[Set](#page-206-1)

[fest](#page-424-1)

[nent Description](#page-482-2)

[Variants Dataset](#page-495-4)

Local Measurement and Calibration Support

«input»

«input»

0..1

«input»

«input»

«input»

0..\*

Consumes [Postbuild Variant](#page-206-1)

Consumes [Service Compo-](#page-482-2)

Produces [RTE Postbuild](#page-495-4)

<span id="page-476-0"></span>**3.6.1.30 Generate A2L**

Used tool [RTE Generator](#page-498-3) 1

Data Map of the ECU

1

Executable

MC Driver Support Data

0..\*

RTE Measurement and Calibration Support Data

477 of 520

1

0..1

Consumes [Predefined Variant](#page-207-0) 1 Consumes [Build Action Mani-](#page-424-1)

Consumes [ECU Extract](#page-346-1) 1 Meth.bindingTime = LinkTime

1

**Table 3.288: Generate RTE Postbuild Dataset**

Generate A2L

«input»

0..\*

«input»

Alias Name Set MC Additional Config

MC Function Model ECU Flat Map Build Action

**Figure 3.151: Generate A2L**

— AUTOSAR CONFIDENTIAL —

AUTOSAR CP Release 4.3.1

*Task Definition* **Generate A2L**

*Brief Description* Generate the A2L File for an ECU.

*Relation Type Related Element Mul. Note*

[neer](#page-212-0)

[fest](#page-424-1)

[Config](#page-498-4)

[Model](#page-491-1)

[Data](#page-492-1)

[Data](#page-498-5)

[Executable](#page-497-3)

[and Calibration](#page-493-0) [Support Data](#page-493-0)

[ment and Cali](#page-492-1)[bration Support](#page-492-1)

Produces [A2L File](#page-497-2) 1 Meth.bindingTime =

Performed by [Calibration Engi-](#page-212-0)

Consumes [Map of the ECU](#page-497-3)

Consumes [RTE Measurement](#page-493-0)

Consumes [Build Action Mani-](#page-424-1)

Consumes [MC Additional](#page-498-4)

Consumes [MC Function](#page-491-1)

Consumes [Local Measure-](#page-492-1)

Consumes [MC Driver Support](#page-498-5)

478 of 520

Consumes [Alias Name Set](#page-201-3) 0..\*

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

*Description* The A2L File created by this task is the final representation of the data

Measurement and Calibration Support Data.

by AUTOSAR artifacts (MC Additional Configuration).

resolve addresses of elements of composite C-variables.

1

1

1

0..1

0..\*

0..\*

**Table 3.289: Generate A2L**

— AUTOSAR CONFIDENTIAL —

Consumes [ECU Flat Map](#page-353-0) 0..1 The ECU Flat Map is needed in case the

<span id="page-477-0"></span>given by RTE Measurement and Calibration Support Data and Local

The main purpose of this task is to replace all symbolic information on data location found in these input data by actual addresses. Optionally, it replaces identifiers by alias names given in Alias Name Set(s). Finally is completes the A2L file with configuration from ECU driver software (MC Driver Support Data) and configuration not determined

This task is not part of AUTOSAR, it is only included for completeness of the use cases. The Map of the ECU Executable (linker map file) is shown as input in order to illustrate the principle use case only. Note that one needs additional information, like the .ELF or .COFF file, to

0..1 The task may be controlled by a Build

0..1 This input is needed if the keyword

A2L generator has to process an MC Function Model that relates to data in the

FUNCTION shall be supported in the

Document ID 068: AUTOSAR\_TR\_Methodology

Action Manifest.

ECU Flat Map.

generated A2L.

CodeGenerationTime

AUTOSAR CP Release 4.3.1

Atomic Software Component Implementation

0..\* Add extensions to the Implementation

Meth.bindingTime = PostBuild

Document ID 068: AUTOSAR\_TR\_Methodology

0..\* Meth.bindingTime = PostBuild

0..\*

BSW Module Implementation Extension

<span id="page-478-0"></span>**3.6.1.31 Measure Resources**

ECU Resources Description

*Task Definition* **Measure Resources**

*Relation Type Related Element Mul. Note*

[Description](#page-316-1)

[Executable](#page-497-3)

[mentation](#page-380-0)

[Component Imple-](#page-380-0)

[Implementation](#page-485-3) [Extension](#page-485-3)

Performed by [ECU Integrator](#page-213-0) 1 Consumes [ECU Executable](#page-496-2) 1 Consumes [ECU Resources](#page-316-1)

Consumes [Map of the ECU](#page-497-3)

Produces [Atomic Software](#page-380-0)

Produces [BSW Module](#page-485-3)

479 of 520

ECU Executable

1

Map of the ECU Executable

0..1

«input»

0..1 «input»

«input»

Measure Resources

<span id="page-478-1"></span>**Figure 3.152: Measure Resources**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks *Brief Description* Measure the resource consumption and update the implementation

*Description* Measure the resource consumption and update the implementation

0..1

0..1

**Table 3.290: Measure Resources**

— AUTOSAR CONFIDENTIAL —

1

ECU Integrator

«performs»

«output»

section of the Application SWC and BSW Module Descriptions.

section of the Application SWC and BSW Module Descriptions.

Description.

«output» 0..\*

AUTOSAR CP Release 4.3.1

<span id="page-479-1"></span>ECU Extract of Rapid Prototyping Scenario

Document ID 068: AUTOSAR\_TR\_Methodology

0..1

«SPEM\_Aggregation»

ECU Extract

<span id="page-479-0"></span>**3.6.1.32 Refine Rapid Prototyping Scenario**

Software Component Internal

*Task Definition* **Refine Rapid Prototyping Scenario**

*Relation Type Related Element Mul. Note*

[havior](#page-378-1)

[Scenario](#page-354-3)

[tract](#page-88-2)

[Engineer](#page-220-1)

[nent Internal Be-](#page-378-1)

[Rapid Prototyping](#page-354-3)

Behavior

Performed by [Rapid Prototyping](#page-220-1)

Consumes [Software Compo-](#page-378-1)

In/out [ECU Extract of](#page-354-3)

Predecessor [Generate ECU Ex-](#page-88-2)

*Brief Description*

480 of 520

Refine Rapid Prototyping Scenario

1

«inoutput» 1 «input» 1

**Figure 3.153: Refine Rapid Prototyping Scenario**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Tasks

1

1

1

1

**Table 3.291: Refine Rapid Prototyping Scenario**

— AUTOSAR CONFIDENTIAL —

Scenario, e.g. missing RptHooks or hook implementation decisions.

*Description* Add missing ECU specific information in the Rapid Prototyping

«performs»

Rapid Prototyping Engineer

AUTOSAR CP Release 4.3.1

BSW Module Integration Bundle

<span id="page-480-2"></span>Local Measurement and Calibration Support Data

«SPEM\_Aggregation»

0..\*

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-480-0"></span>**3.6.2 Work Products**

*Brief Description*

481 of 520

*Kind* Delivered

Aggregates [BSW Module Be-](#page-485-2)

Aggregates [BSW Module](#page-485-3)

Aggregates [BSW Module Inter-](#page-484-3)

Aggregates [Local Measure-](#page-492-1)

<span id="page-480-1"></span>**3.6.2.1 BSW Module Integration Bundle**

BSW Module Interface Extension

*Deliverable* **BSW Module Integration Bundle**

*Extends* [BSW Module Delivered Bundle](#page-412-1) *Relation Type Related Element Mul. Note*

Products

during integration.

[havior Extension](#page-485-2)

[Implementation](#page-485-3) [Extension](#page-485-3)

[face Extension](#page-484-3)

[Data](#page-492-1)

[ment and Cali](#page-492-1)[bration Support](#page-492-1)

0..\*

BSW Module Bundle

«extends»

BSW Module Behavior Extension

«SPEM\_Aggregation»

0..\*

«SPEM\_Aggregation»

**Figure 3.154: BSW Module Integration Bundle**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

*Description* Contains the BSW artifacts for one or more BSW modules completed

0..\*

0..\*

0..\*

0..\*

— AUTOSAR CONFIDENTIAL —

BSW Module Implementation Extension

0..\* «SPEM\_Aggregation»

BSW Module Delivered Bundle

«extends»

AUTOSAR CP Release 4.3.1

1..\* Input for BSW scheduling, BSW mode

and trigger declaration, BSW exclusive areas, BSW calibration parameters that need support for software emulation.

Optionally, a Build Action Manifest maybe be used to control the generator steps. Meth.bindingTime = SystemDesignTime

and trigger declaration, BSW exclusive areas, BSW calibration parameters that

Optionally, a Build Action Manifest maybe be used to control the generator steps. Meth.bindingTime = SystemDesignTime

need RTE support (for software

emulation).

0..\*

Document ID 068: AUTOSAR\_TR\_Methodology

«SPEM\_Aggregation»

*Relation Type Related Element Mul. Note*

[uler](#page-468-1)

Consumed by [Generate RTE](#page-466-0) 0..\* Input for BSW scheduling, BSW mode

**Table 3.292: BSW Module Integration Bundle**

ECU Software Delivered

0..\*

«SPEM\_Aggregation»

1..\*

«SPEM\_Aggregation»

ECU Executable A2L File BSW Module Configuration Data Loadable to ECU Memory

**Figure 3.155: ECU Software Delivered**

— AUTOSAR CONFIDENTIAL —

Consumed by [Generate Sched-](#page-468-1)

<span id="page-481-0"></span>**3.6.2.2 ECU Software Delivered**

<span id="page-482-1"></span>AUTOSAR CP Release 4.3.1

*Deliverable* **ECU Software Delivered**

*Kind* Delivered

Products

*Relation Type Related Element Mul. Note*

[Memory](#page-512-0)

[for ECU](#page-105-3)

*Artifact* **Service Component Description**

*Relation Type Related Element Mul. Note*

[Component](#page-449-0)

[Component](#page-451-1)

Products

internal behavior.

Aggregates [ECU Executable](#page-496-2) 1..\* Aggregates [A2L File](#page-497-2) 0..\*

Aggregates [BSW Module Con-](#page-512-0)

Produced by [Integrate Software](#page-105-3)

<span id="page-482-0"></span>**3.6.2.3 Service Component Description**

*Kind* AUTOSAR XML

Produced by [Create Service](#page-449-0)

Consumed by [Connect Service](#page-451-1)

483 of 520

software build.

needed for each processor.

defined by AUTOSAR.

[figuration Data](#page-512-0) [Loadable to ECU](#page-512-0)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

*Brief Description* All the work products that form the deliverable of an AUTOSAR ECU. *Description* All the work products that form the deliverable of an AUTOSAR ECU

> ECU in this context means processor, so if an electronic control unit consists of several processors, one "ECU Software Delivered" will be

Note that the detailed format for all parts of this deliverable is not

0..\*

<span id="page-482-2"></span>1

**Table 3.293: ECU Software Delivered**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

*Brief Description* Describes the RTE relevant part of an AUTOSAR Service on a given

*Description* Describes the RTE relevant part of an AUTOSAR Service on a given

— AUTOSAR CONFIDENTIAL —

ECU in form of a ServcieComponentType with all its ports and an

ECU in form of a ServiceComponentType with all its ports and an internal behavior. This artifact must be generated during the ECU configuration process, latest before the RTE is generated. It depends on the needs of the software components for this AUTOSAR Service.

1 Meth.bindingTime = SystemDesignTime

1 Required in order to define the connector links to the ports on the BSW side.

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR CP Release 4.3.1

especially of the DEM, typically leads to the definition of additional data to be stored in NvM. One possibility to handle this is to create ServiceNeeds on the level ServiceComponentType which is

then taken into account for the configuration of the NvM.

configuration.

0..\* Meth.bindingTime =

0..\* Meth.bindingTime = LinkTime

CodeGenerationTime

Components contributes to the RTE

*Relation Type Related Element Mul. Note*

Consumed by [Generate RTE](#page-475-1)

Consumed by [Generate RTE](#page-470-1)

Use meta model element ServiceSwCompo-

Use meta model element SwcInternalBehav-

<span id="page-483-0"></span>**3.6.2.4 ECU Service Connectors**

*Kind* AUTOSAR XML

Produced by [Connect Service](#page-451-1)

Consumed by [Define ECU Tim-](#page-435-1)

Use meta model element AssemblySw

<span id="page-483-1"></span>**3.6.2.5 ECU Timing**

484 of 520

Consumed by [Configure NvM](#page-445-1) 0..\* The configuration of diagnostics,

Consumed by [Configure RTE](#page-441-0) 0..\* The Internal Behavior of Service

[Postbuild Dataset](#page-475-1)

[Prebuild Dataset](#page-470-1)

nentType

Products

*Relation Type Related Element Mul. Note*

[ing](#page-435-1)

[Component](#page-451-1)

Connector

ior

*Artifact* **ECU Service Connectors**

Consumed by [Generate RTE](#page-466-0) 0..\* Meth.bindingTime = SystemDesignTime

1

<span id="page-483-2"></span>1

**Table 3.294: Service Component Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

*Description* The assembly connectors to the Service Components which complete

1..\*

1

Consumed by [Generate RTE](#page-466-0) 0..\* Meth.bindingTime = SystemDesignTime

**Table 3.295: ECU Service Connectors**

— AUTOSAR CONFIDENTIAL —

complete Software Composition predefined in the ECU extract.

the Software Composition predefined in the ECU extract. These connectores are added during ECU integration as a separate artifact to the already defined composition of Atomic Software Components.

1..\* Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

*Brief Description* The conectors to the Service Components which complete the

AUTOSAR CP Release 4.3.1

1 Meth.bindingTime = SystemDesignTime

<span id="page-484-3"></span>0..1 Additional information for fine tuning configuration decisions.

Document ID 068: AUTOSAR\_TR\_Methodology

*Artifact* **ECU Timing**

*Kind* AUTOSAR XML

Produced by [Define ECU Tim-](#page-435-1)

Consumed by [Configure Watch-](#page-442-1)

Consumed by [Create Service](#page-449-0)

Use meta model element EcuTiming 1

<span id="page-484-0"></span>**3.6.2.6 BSW Module Interface Extension**

*Kind* AUTOSAR XML

Aggregated by [BSW Module Inte-](#page-480-2)

Produced by [Generate BS](#page-461-0)

Use meta model element BswModuleEntry 1

<span id="page-484-1"></span>**3.6.2.7 BSW Module Behavior Extension**

Use meta model element BswModuleDe-

*Brief Description*

485 of 520

<span id="page-484-2"></span>Products

*Relation Type Related Element Mul. Note*

[dog Manager](#page-442-1)

[Component](#page-449-0)

*Artifact* **BSW Module Interface Extension**

*Relation Type Related Element Mul. Note*

[Code](#page-461-0)

scription

[gration Bundle](#page-480-2)

[W Configuration](#page-461-0)

Products

[ing](#page-435-1)

Consumed by [Configure OS](#page-439-0) 0..1 Consumed by [Configure RTE](#page-441-0) 0..1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

*Description* TimingDescription and TimingConstraints defined for a concrete ECU

(including their implementation) into account.

0..1

**Table 3.296: ECU Timing**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

*Description* Additions to the BSW Module on the interface level during integration.

0..\*

0..1

1

**Table 3.297: BSW Module Interface Extension**

— AUTOSAR CONFIDENTIAL —

It is used for example to add Basic Software Module Entries in

response to the ECU configuration, for example callback declarations.

taking the ECU configuration and the ECU Software Composition

*Brief Description* TimingDescription and TimingConstraints for a concrete ECU

<span id="page-485-2"></span>AUTOSAR CP Release 4.3.1

*Artifact* **BSW Module Behavior Extension**

*Relation Type Related Element Mul. Note*

[Code](#page-461-0)

ior

<span id="page-485-0"></span>**3.6.2.8 BSW Module Implementation Extension**

[gration Bundle](#page-480-2)

[W Configuration](#page-461-0)

[C Data Support](#page-462-1)

*Artifact* **BSW Module Implementation Extension**

consumption.

[gration Bundle](#page-480-2)

[W Configuration](#page-461-0)

*Relation Type Related Element Mul. Note*

[Code](#page-461-0)

tion

[sources](#page-478-1)

Products

*Kind* AUTOSAR XML

Aggregated by [BSW Module Inte-](#page-480-2)

Produced by [Generate BS](#page-461-0)

Consumed by [Generate Local M](#page-462-1)

Use meta model element BswInternalBehav-

*Kind* AUTOSAR XML

Aggregated by [BSW Module Inte-](#page-480-2)

Produced by [Generate BS](#page-461-0)

Produced by [Measure Re-](#page-478-1)

Use meta model element BswImplementa-

<span id="page-485-1"></span>**3.6.2.9 ECU Configuration Values**

*Brief Description*

*Brief Description*

486 of 520

Products

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

*Description* Additions to the BSW Module on the behavior level during integration.

It can for example be used to add local data declaration

0..\*

0..1

<span id="page-485-3"></span>1

**Table 3.298: BSW Module Behavior Extension**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

0..\*

0..1

1

**Table 3.299: BSW Module Implementation Extension**

— AUTOSAR CONFIDENTIAL —

integration. It is used for example to add information on resource

0..\* Meth.bindingTime = PostBuild

Document ID 068: AUTOSAR\_TR\_Methodology

*Description* Additions to the BSW Module on the implementation level during

(constantMemory, staticMemory, perInstanceMemory) for debug or calibration purposes in response to configuration parameters.

0..1 Meth.bindingTime = SystemDesignTime

<span id="page-486-0"></span>AUTOSAR CP Release 4.3.1

*Artifact* **ECU Configuration Values**

*Kind* AUTOSAR XML

Produced by [Create Service](#page-449-0)

Produced by [Generate Base](#page-433-1)

Produced by [Prepare ECU Con-](#page-106-2)

In/out [Configure BSW](#page-108-1)

In/out [Configure Com](#page-453-0) 1 In/out [Configure Debug](#page-457-0) 1 In/out [Configure Diag-](#page-447-1)

In/out [Configure ECUC](#page-437-0) 1 In/out [Configure IO Hard-](#page-454-1)

In/out [Configure MCAL](#page-455-1) 1

487 of 520

Produced by [Configure](#page-191-0)

*Relation Type Related Element Mul. Note*

[cation](#page-191-0)

[Component](#page-449-0)

[figuration](#page-106-2)

[and RTE](#page-108-1)

[nostics](#page-447-1)

[ware abstraction](#page-454-1)

[Memmap Allo-](#page-191-0)

[Ecu Configuration](#page-433-1)

Products

*Brief Description* The collection of all configuration values for an ECU.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

*Description* First of all, the ECU Configuration Values contain a link to the System

root element for integration on this ECU.

element which comes with the ECU Extract thus it can be used as a

Furtheron, it contains a collection of all configuration values for an ECU, which is gradually filled. Starting with the root element EcucValueCollection it contains the actual configuration settings EcucModuleConfigurationValues for each module including the RTE.

considered as separate artifacts in the use cases for ECU integration.

1 MemMapAllocation:

the OS.

DLT, FIM.

1 Enter links to the created SwComponentPrototypes.

> Meth.bindingTime = CodeGenerationTime

Meth.bindingTime = SystemDesignTime

Meth.bindingTime = SystemDesignTime

1 Meth.bindingTime = SystemDesignTime

1 Configuration Values for DEM, DCM,

Document ID 068: AUTOSAR\_TR\_Methodology

EcuC-configuration: It contains the configuration values which are relevant for the whole ECU. Tools that interpret the configuration values

need to know the underlying parameter definition. Therefore, in addition to the configuration values, each EcucValueCollection contains a link and the version of the parameter definition to which it adheres. This parameter definition is either part of the AUTOSAR Standardized ECU Configuration Parameter Definition or, in case of vendor specific extensions, is given by the artifact Basic Software Module Vendor-Specific Configuration Parameter Definition.

Note that due to their strong interrelation, these parts are not

A special set of configuration values is the so-called

1

1

1

— AUTOSAR CONFIDENTIAL —

Produced by [Generate RTE](#page-466-0) 0..1 Optional output for the configuration of

AUTOSAR CP Release 4.3.1

1 The task "Generate Updated ECU

1 MemMapAllocation: Mapping of the

for generic mapping resp.

1 Meth.bindingTime = LinkTime

Meth.bindingTime = CodeGenerationTime

1 find the Predefiined Variant to be used

1 MemMapAllocation: Mapipng of the

for generic mapping resp.

abstract sections (SwAddressMethods

MemorySection Elements for specific mapping) to the compiler specific MemMapAddressingModes.

Meth.bindingTime = SystemDesignTime

Document ID 068: AUTOSAR\_TR\_Methodology

abstract sections (SwAddressMethods

MemorySection Elements for specific mapping) to the compiler specific MemMapAddressingModes.

Meth.bindingTime = SystemDesignTime

Configuration" consumes the initial ECU configuration values and produces the updated ECU configuration values.

*Relation Type Related Element Mul. Note*

[former](#page-459-1)

[ing](#page-435-1)

[Code](#page-461-0)

[Header](#page-193-0)

[Management](#page-444-0)

[dog Manager](#page-442-1)

[ECU Configuration](#page-434-1)

[W Configuration](#page-461-0)

[Memory Mapping](#page-193-0)

[Postbuild Configu-](#page-507-1)

[Precompile Con](#page-503-1)[figuration Header](#page-503-1)

[ration Code](#page-507-1)

[Source Code](#page-504-0)

[Postbuild Dataset](#page-475-1)

[Prebuild Dataset](#page-470-1)

[Memory Mapping](#page-196-0)

[Header](#page-196-0)

[and RTE](#page-115-3)

1

1

1

1

1

1

1

1

1

Consumed by [Generate OS](#page-469-1) 1 Meth.bindingTime = SystemDesignTime Consumed by [Generate RTE](#page-466-0) 1 Meth.bindingTime = SystemDesignTime

— AUTOSAR CONFIDENTIAL —

In/out [Configure Mode](#page-444-0)

In/out [Configure Watch-](#page-442-1)

In/out [Generate Updated](#page-434-1)

Consumed by [Define ECU Tim-](#page-435-1)

Consumed by [Generate BS](#page-461-0)

Consumed by [Generate BSW](#page-193-0)

Consumed by [Generate BSW](#page-507-1)

Consumed by [Generate BSW](#page-503-1)

Consumed by [Generate BSW](#page-504-0)

Consumed by [Generate BSW](#page-115-3)

Consumed by [Generate RTE](#page-475-1)

Consumed by [Generate RTE](#page-470-1)

Consumed by [Generate SWC](#page-196-0)

488 of 520

In/out [Configure NvM](#page-445-1) 1 In/out [Configure OS](#page-439-0) 1 In/out [Configure RTE](#page-441-0) 1 In/out [Configure Trans-](#page-459-1)

AUTOSAR CP Release 4.3.1

1 Configuration values for the BSW

0..1 The creation of Service Component details may depend on ECU

0..1 moduleDescription: List of used BSW modules (EcucValueCollection.ecucValue.moduleDescription) Meth.bindingTime = SystemDesignTime

0..1 ModuleDescription: List of used BSW modules (EcucValueCollection.ecucValue.moduleDescription) Meth.bindingTime = SystemDesignTime

0..1 RteImplementationRef: Existence of

0..1 may be used to set up build environment Meth.bindingTime = CompileTime

0..1 RteImplementationRef: Existence of

SWCs could be identified by usage of the RTE ECU Configuration "RteSwComponentType.RteImplementationRef" Meth.bindingTime = SystemDesignTime

SWCs could be identified by usage of the RTE ECU Configuration "RteSwComponentType.RteImplementationRef" Meth.bindingTime = SystemDesignTime

DCM.

Scheduler (subset of RTE configuration).

Meth.bindingTime = SystemDesignTime

configuration values, especially for the

*Relation Type Related Element Mul. Note*

[uler](#page-468-1)

[Component](#page-449-0)

[Header](#page-193-0)

[Configuration](#page-199-1)

[Configuration](#page-199-1)

[ecutable](#page-474-0)

[Header](#page-196-0)

tion

*Artifact* **RTE Implementation Description**

Products

generator.

*Relation Type Related Element Mul. Note*

[Memory Mapping](#page-196-0)

figurationValues

1

<span id="page-488-1"></span>1

**Table 3.300: ECU Configuration Values**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

which is considered as a separate artifact.

— AUTOSAR CONFIDENTIAL —

generator. Uses the format of BswImplementation. This artifact is required to provide information for other generators and the build process, namely debugging information, memory section. It

aggregates also the support data for measurement and calibration,

Document ID 068: AUTOSAR\_TR\_Methodology

*Brief Description* Implementation Description for the RTE, generated by the RTE

*Description* Implementation Description for the RTE, generated by the RTE

[Memory Mapping](#page-193-0)

Consumed by [Generate Sched-](#page-468-1)

Consumed by [Create Service](#page-449-0)

Consumed by [Generate BSW](#page-193-0)

Consumed by [Generate Compiler](#page-199-1)

Consumed by [Generate Compiler](#page-199-1)

Consumed by [Generate ECU Ex-](#page-474-0)

Consumed by [Generate SWC](#page-196-0)

Use meta model element EcucModuleCon-

Use meta model element EcucValueCollec-

<span id="page-488-0"></span>**3.6.2.10 RTE Implementation Description**

*Kind* AUTOSAR XML

AUTOSAR CP Release 4.3.1

implementation description that contains only the description of data owned by the

CodeGenerationTime

0..1 Creates a subset of the RTE

BSW Scheduler. Meth.bindingTime = CodeGenerationTime

RTE code which have to be bound later than code generation time but

variants for the RTE code (via macro code) which have to be bound

1 Meth.bindingTime = PreCompileTime

0..1 Meth.bindingTime = PreCompileTime

Document ID 068: AUTOSAR\_TR\_Methodology

later than code generation time but before build time.

<span id="page-489-2"></span>1

**Table 3.301: RTE Implementation Description**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

*Brief Description* RTE Prebuild Configuration Header File. It defines all variants for the

*Description* RTE Prebuild Configuration Header File. It defines the setting of all

**Table 3.302: RTE Prebuild Configuration Header**

— AUTOSAR CONFIDENTIAL —

*Relation Type Related Element Mul. Note*

[uler](#page-468-1)

tion

*Artifact* **RTE Prebuild Configuration Header**

Products

*Relation Type Related Element Mul. Note*

before build time.

[Prebuild Dataset](#page-470-1)

[Source Code](#page-472-0)

<span id="page-489-0"></span>**3.6.2.11 RTE Prebuild Configuration Header**

*Kind* Bound Source Code

Produced by [Generate RTE](#page-470-1)

Consumed by [Compile ECU](#page-472-0)

<span id="page-489-1"></span>**3.6.2.12 Calibration Parameter Value Set**

490 of 520

Produced by [Generate Sched-](#page-468-1)

Use meta model element BswImplementa-

Produced by [Generate RTE](#page-466-0) 1 Meth.bindingTime =

<span id="page-490-1"></span>AUTOSAR CP Release 4.3.1

*Artifact* **Calibration Parameter Value Set**

*Kind* AUTOSAR XML

Produced by [Provide RTE Cali-](#page-431-2)

Use meta model element CalibrationParam-

<span id="page-490-0"></span>**3.6.2.13 MC Function Model**

491 of 520

*Relation Type Related Element Mul. Note*

[bration Dataset](#page-431-2)

eterValueSet

Products *Brief Description* Calibration Parameter Value Setting

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

*Description* A set of calibration parameter values used to initialize the memory

for RTE generation anyhow).

objects which implement calibration parameters. The values are specific for the software component instances in ECU scope. They will override any initial values defined for those parameters within the ECU Extract. The parameter values can be defined as ApplicationDataTypes or as ImplementationDataTypes which has several use cases. These

two use cases are supported by the RTE generation phase:

within components as soon as the respective

are only defined with ApplicationDataTypes.

The next case is not modelled within AUTOSAR in detail:

1

1

Consumed by [Generate RTE](#page-466-0) 0..1 Meth.bindingTime = SystemDesignTime

**Table 3.303: Calibration Parameter Value Set**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

publishing the transformation algorithm between ApplicationDataTypes and ImplementationDataTypes

• Parameter values defined as ImplementationDataTypes can be used as instance specific initialization for calibration parameters

ImplementationDataTypes are available (which must be the case

• Parameter values defined as ApplicationDataTypes can be used as instance specific initialization for calibration parameters which

• Parameter values defined as ApplicationDataTypes can be used to exchange initial values with the component vendor not

<span id="page-491-1"></span>AUTOSAR CP Release 4.3.1

*Artifact* **MC Function Model**

Products

Data.

*Relation Type Related Element Mul. Note*

[tion Model](#page-464-0)

<span id="page-491-0"></span>**3.6.2.14 Local Measurement and Calibration Support Data**

*Kind* AUTOSAR XML

492 of 520

Produced by [Create MC Func-](#page-464-0)

Use meta model element McFunction 1

*Brief Description* A functional model to be used for A2L generation.

A2L. Its purpose is to

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

*Description* As set of nested McFunction elements to be used as input to generate

• structure functions hierarchically

elements defined in ASAM MCD-2 MC.

Consumed by [Generate A2L](#page-477-0) 0..1 This input is needed if the keyword

**Table 3.304: MC Function Model**

— AUTOSAR CONFIDENTIAL —

1

• assign calibration parameters to a logical function • assign measurement variables to a logical function

It shall support the generation of the FUNCTION keyword and related

AUTOSAR XML artifacts either via entries in the ECU Flat Map or via McDataInstances being part of Measurement and Calibration Support

generated A2L.

FUNCTION shall be supported in the

Document ID 068: AUTOSAR\_TR\_Methodology

An MC Function Model refers to the data descriptions in other

<span id="page-492-1"></span>AUTOSAR CP Release 4.3.1

*Artifact* **Local Measurement and Calibration Support Data**

component or module.

whithin a Complex Driver).

considered as a separate artifact.

Products

*Kind* AUTOSAR XML

Aggregated by [BSW Module Inte-](#page-480-2)

Produced by [Generate Local M](#page-462-1)

Consumed by [Create MC Func-](#page-464-0)

493 of 520

Consumed by [Generate A2L](#page-477-0) 0..\* Use meta model element McSupportData 1

*Relation Type Related Element Mul. Note*

[gration Bundle](#page-480-2)

[C Data Support](#page-462-1)

[tion Model](#page-464-0)

<span id="page-492-0"></span>**3.6.2.15 RTE Measurement and Calibration Support Data**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

*Brief Description* Generated artifact, which supports the later generation of "A2L"-files

*Description* Generated artifact which is used as an input for the later generation of

for measurement and calibration data which are owned locally by a

This XML-artifact is linked via a (splitable) aggregation to the Implementation Description of the component or module, but it is

0..\*

**Table 3.305: Local Measurement and Calibration Support Data**

— AUTOSAR CONFIDENTIAL —

"A2L"-files for measurement and calibration. It relates the measurment and calibration data listed in the ECU FlatMap to the C-variables used locally within a component or module (this is relevant only valid for those parameters and variables, which are not implemented by the RTE) . In addition, it contains all configuration data which are relevant for the A2L generator (e.g. the access method to calibration data

1 Meth.bindingTime =

CodeGenerationTime

0..\* Used if the MC Function Model shall

refer to McDataInstances allocated by BSW modules without RTE support.

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-493-0"></span>AUTOSAR CP Release 4.3.1

*Artifact* **RTE Measurement and Calibration Support Data**

as a separate artifact.

descriptions.

Produced by [Generate RTE](#page-466-0) 0..1 Meth.bindingTime =

*Kind* AUTOSAR XML

Produced by [Generate Sched-](#page-468-1)

Consumed by [Generate A2L](#page-477-0) 1 Consumed by [Create MC Func-](#page-464-0)

Use meta model element McSupportData 1

494 of 520

*Relation Type Related Element Mul. Note*

[uler](#page-468-1)

[tion Model](#page-464-0)

Products

by the RTE.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

"A2L"-files for the measurement and calibration data which are owned

generation of "A2L"-files for measurement and calibration. It relates the measurement and calibration data listed in the ECU FlatMap to the C-variables of the generated RTE code. For all these data it contains copies of the attributes which are relevant for A2L generation. In additions it contains all configuration data which are relevant for the A2L generator (namely the access method to calibration data which is supported by the RTE). This XML-artifact is linked via a (splitable) aggregation to the RTE Implementation Description, but is considered

• Its shortName copied from the ECU Flat Map to be used as

• The symbol used in the programing language. It will be used to find out the actual memory address by the final generation tool

• All aggregated and referred elements like CompuMethod or BaseType describing the data (with the exception of the Flat Map) are completely copied from "upstream" information. Therefore this artifact is a self-contained description which can be forwarded to the A2L generator without needing related

CodeGenerationTime

Meth.bindingTime = CodeGenerationTime

the RTE.

**Table 3.306: RTE Measurement and Calibration Support Data**

— AUTOSAR CONFIDENTIAL —

0..1 Creates a subset of the measurement & calibration support data related only to the data owned by the BSW Scheduler.

0..1 Used if the MC Function Model shall

refer to McDataInstances allocated by

Document ID 068: AUTOSAR\_TR\_Methodology

• The category copied from the corresponding data type

The most important attributes for each data instance are:

identifier and for display by the MC system.

(ApplicationDataType if defined, otherwise ImplementationDataType) as far as applicable.

with the help of linker generated information.

*Brief Description* RTE generator output, which supports the later generation of

*Description* RTE generator output, which is used as an input for the later

AUTOSAR CP Release 4.3.1

<span id="page-494-0"></span>**3.6.2.16 RTE Source Code**

*Artifact* **RTE Source Code**

*Kind* Source Code

Produced by [Generate BSW](#page-115-3)

Consumed by [Compile ECU](#page-472-0)

*Artifact* **BSW Scheduler Code**

<span id="page-494-1"></span>**3.6.2.17 BSW Scheduler Code**

*Kind* Source Code

Produced by [Generate Sched-](#page-468-1)

Consumed by [Compile ECU](#page-472-0)

495 of 520

*Relation Type Related Element Mul. Note*

[and RTE](#page-115-3)

[Source Code](#page-472-0)

Products

macro code.

[Source Code](#page-472-0)

*Relation Type Related Element Mul. Note*

[uler](#page-468-1)

*Brief Description* Generated Code implementing the BSW Scheduler.

Produced by [Generate RTE](#page-466-0) 1 Meth.bindingTime =

Produced by [Generate RTE](#page-466-0) 1 Meth.bindingTime =

<span id="page-494-2"></span>Products

*Brief Description* Source code implementiing the RTE on a CPU. *Description* Source code implementing the RTE on a CPU.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

details refer to AUTOSAR\_SWS\_RTE.pdf.

files which are part of the RTE module.

**Table 3.307: RTE Source Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

*Description* Generated Code implementing the BSW Scheduler. It can be source or

— AUTOSAR CONFIDENTIAL —

1

The output of an RTE generator can consist of both generated code and configuration for "library" code that may be supplied as either object code or source code. Both configured and generated code reference standard definitions that are defined in one of two standardized header files: The RTE Header File and the Lifecycle Header File. These header files are not explicitly shown in the

methodology, as in all tasks they appear with the RTE source code. For

CodeGenerationTime

<span id="page-494-3"></span>CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

CodeGenerationTime

Document ID 068: AUTOSAR\_TR\_Methodology

1 Meth.bindingTime =

1 Meth.bindingTime =

1 Meth.bindingTime =

Apart from this, the file structure is not standardized, and therefore represented as one single artifact in the methodology. In general, the RTE code can be partitioned in several files. The partitioning depends

on the RTE vendor's software design and generation strategy. Nevertheless it shall be possible to clearly identify code and header

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

Products *Brief Description* OS configuration generated code

*Relation Type Related Element Mul. Note*

*Artifact* **RTE Postbuild Variants Dataset**

Products

Produced by [Generate OS](#page-469-1) 1 Meth.bindingTime =

[Source Code](#page-472-0)

<span id="page-495-0"></span>**3.6.2.18 OS Generated Code**

*Artifact* **OS Generated Code**

*Kind* Source Code

Consumed by [Compile ECU](#page-472-0)

<span id="page-495-1"></span>**3.6.2.19 RTE Postbuild Variants Dataset**

*Kind* Bound Source Code

Produced by [Generate RTE](#page-475-1)

<span id="page-495-2"></span>**3.6.2.20 ECU Object Code**

496 of 520

*Relation Type Related Element Mul. Note*

[Postbuild Dataset](#page-475-1)

<span id="page-495-3"></span>**Table 3.308: BSW Scheduler Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

**Table 3.309: OS Generated Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

**Table 3.310: RTE Postbuild Variants Dataset**

— AUTOSAR CONFIDENTIAL —

*Brief Description* Generated code used to resolve postbuild variants in the RTE. *Description* Generated code used to resolve postbuild variants in the RTE. It consists of a c-file and a header file:

composed of header and C files. These will be compiled with the source code in the build process (see Compile Source Code).

CodeGenerationTime

<span id="page-495-4"></span>CodeGenerationTime

1 Meth.bindingTime =

• The RTE generator must generate a Rte\_PBCfg.c file containing the declarations and initializations of one or more RTE post build variants. Only one of these variants can be active at runtime. • The RTE generator shall generate in the Rte\_PBCfg.h file the SchM\_ConfigType type declaration of the predefined post build variants data structure. This header file must be used by other

1 Meth.bindingTime = PostBuild

Document ID 068: AUTOSAR\_TR\_Methodology

RTE modules to resolve their runtime variabilities.

*Description* OS configuration generated code. OS configuration code are

<span id="page-496-3"></span>AUTOSAR CP Release 4.3.1

*Artifact* **ECU Object Code**

*Kind* Object Code

Produced by [Compile ECU](#page-472-0)

Consumed by [Generate ECU Ex-](#page-474-0)

Consumed by [Link ECU Code](#page-508-0)

*Artifact* **ECU Executable**

*Kind* Executable

Aggregated by [ECU Software De-](#page-482-1)

Produced by [Generate ECU Ex-](#page-474-0)

Produced by [Link ECU Code](#page-507-0)

Produced by [Link ECU Code](#page-508-0)

Consumed by [Measure Re-](#page-478-1)

<span id="page-496-1"></span>**3.6.2.22 Map of the ECU Executable**

497 of 520

<span id="page-496-0"></span>**3.6.2.21 ECU Executable**

*Brief Description*

Products

*Relation Type Related Element Mul. Note*

[Source Code](#page-472-0)

[during Link Time](#page-508-0) [Configuration](#page-508-0)

[ecutable](#page-474-0)

<span id="page-496-2"></span>Products

*Relation Type Related Element Mul. Note*

[livered](#page-482-1)

[ecutable](#page-474-0)

[sources](#page-478-1)

[after Precompile](#page-507-0) [Configuration](#page-507-0)

[during Link Time](#page-508-0) [Configuration](#page-508-0)

to download to an ECU.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

*Description* Object code file produced by compilation during ECU integration.

Atomic Software Component Object Code).

1..\*

**Table 3.311: ECU Object Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

*Brief Description* The executable image containing all the fully integrated software ready

*Description* The executable image containing all the fully integrated software ready

1..\*

1

1

1

**Table 3.312: ECU Executable**

— AUTOSAR CONFIDENTIAL —

to download to an ECU. This work product and its format is not defined by AUTOSAR, it is only included for completeness of the use cases.

1 Meth.bindingTime = LinkTime

Document ID 068: AUTOSAR\_TR\_Methodology

To be distinguished from code files which are already delivered as object code for integration (see Basic Software Module Object Code or

1..\* Meth.bindingTime = CompileTime

1..\* from generated or delivered source code Meth.bindingTime = CompileTime

<span id="page-497-3"></span>AUTOSAR CP Release 4.3.1

*Artifact* **Map of the ECU Executable**

*Kind* Text

*Artifact* **A2L File**

*Kind* Text

<span id="page-497-0"></span>**3.6.2.23 A2L File**

Products *Brief Description* Linker map file of the excecutable.

use cases.

*Relation Type Related Element Mul. Note*

[ecutable](#page-474-0)

[sources](#page-478-1)

<span id="page-497-2"></span>Products

*Brief Description* Input file for measurment and calibration tools.

the use cases.

Produced by [Generate A2L](#page-477-0) 1 Meth.bindingTime =

*Relation Type Related Element Mul. Note*

[livered](#page-482-1)

Aggregated by [ECU Software De-](#page-482-1)

<span id="page-497-1"></span>**3.6.2.24 MC Driver Support Data**

498 of 520

Produced by [Generate ECU Ex-](#page-474-0)

Consumed by [Generate A2L](#page-477-0) 1 Consumed by [Measure Re-](#page-478-1)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

*Description* Linker map file of the excecutable. This work product and its format is

0..1

**Table 3.313: Map of the ECU Executable**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

*Description* Input file for measurement and calibration tools related to one ECU.

0..\*

**Table 3.314: A2L File**

— AUTOSAR CONFIDENTIAL —

not defined by AUTOSAR, it is only included for completeness of the

This format is not in the scope of AUTOSAR, it is defined by the ASAM organization. The work product is only included for completeness of

CodeGenerationTime

Document ID 068: AUTOSAR\_TR\_Methodology

1 Meth.bindingTime = LinkTime

<span id="page-498-5"></span>AUTOSAR CP Release 4.3.1

*Artifact* **MC Driver Support Data**

*Kind* Custom

<span id="page-498-0"></span>**3.6.2.25 MC Additional Config**

*Kind* Custom

<span id="page-498-1"></span>**3.6.3 Tools**

*Brief Description*

*Kind*

499 of 520

<span id="page-498-2"></span>**3.6.3.1 RTE Generator**

*Tool* **RTE Generator**

Products

use cases.

*Relation Type Related Element Mul. Note*

<span id="page-498-4"></span>Products

*Relation Type Related Element Mul. Note*

<span id="page-498-3"></span>Guidance

*Relation Type Related Element Mul. Note*

[Postbuild Dataset](#page-475-1)

Used [Generate RTE](#page-466-0) 1 Used [Generate RTE](#page-475-1)

Consumed by [Generate A2L](#page-477-0) 0..1

Consumed by [Generate A2L](#page-477-0) 0..\*

*Artifact* **MC Additional Config**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

*Brief Description* Support data describing the specific access of a driver (e.g. XCP) for

*Description* Support data describing the specific access method of a driver (e.g.

**Table 3.315: MC Driver Support Data**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::Work

*Description* Additional configuration data needed to generate the A2L file. This

**Table 3.316: MC Additional Config**

for completeness of the use cases.

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::

*Description* RTE Generator used for several tasks during ECU integration.

1

Document ID 068: AUTOSAR\_TR\_Methodology

— AUTOSAR CONFIDENTIAL —

*Brief Description* External configuration data nedded to generate the A2L file.

exchange of data for measurement and calibration.

These are the so-called IF-DATA needed in the A2L files.

XCP) in order to exchange data for measurement and calibration.

format is not defined by AUTOSAR. The work product is only included

This artifact shall be generated by a driver( e.g. XCP) specific generator out of its ECU configuration. This format is not defined by AUTOSAR. The work product is only included for completeness of the

AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

[uler](#page-468-1)

*Tool* **BSW Generator Framework**

Guidance

*Relation Type Related Element Mul. Note*

[Code](#page-461-0)

Used [Generate BS](#page-461-0)

**3.6.4.1.1 Compile Unconfigured Bsw**

Basic Software Module Core Header

1

Basic Software Module Core Source Code

1

«input»

«input»

<span id="page-499-1"></span>**3.6.4 ECU Config Classes**

<span id="page-499-2"></span>**3.6.4.1 Tasks**

500 of 520

of individual modules.

[W Configuration](#page-461-0)

[Prebuild Dataset](#page-470-1)

1

<span id="page-499-3"></span>1

**Table 3.317: RTE Generator**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::

*Description* Framework that uses BSW generators that are being delivered as part

**Table 3.318: BSW Generator Framework**

Compile Unconfigured BSW

**Figure 3.156: Compile Unconfigured Bsw**

— AUTOSAR CONFIDENTIAL —

Compiler

«used tool»

Basic Software Module Object Code

Document ID 068: AUTOSAR\_TR\_Methodology

«output» 1

1

Used [Generate RTE](#page-470-1)

Used [Generate Sched-](#page-468-1)

<span id="page-499-0"></span>**3.6.3.2 BSW Generator Framework**

*Brief Description*

*Kind*

<span id="page-500-0"></span>AUTOSAR CP Release 4.3.1

Basic Software Module Object Code

Document ID 068: AUTOSAR\_TR\_Methodology

*Task Definition* **Compile Unconfigured BSW**

*Relation Type Related Element Mul. Note*

[Header](#page-425-2)

[Code](#page-428-2)

Consumes [Basic Software](#page-425-2)

Consumes [Basic Software](#page-426-1)

Produces [Basic Software](#page-428-2)

**3.6.4.1.2 Compile Configured Bsw**

Used tool [Compiler](#page-221-3) 1

BSW Module Configuration Header

1 «input»

1

«input»

«input»

Basic Software Module Core Source Code

1

File

Basic Software Module Core Header

501 of 520

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU

any configuration data when no configuration is needed. This can be

use either in the pre-compile, link or post-build time.

1

1

1

**Table 3.319: Compile Unconfigured BSW**

Compile Configured BSW

**Figure 3.157: Compile Configured Bsw**

— AUTOSAR CONFIDENTIAL —

Compiler

«used tool»

«output» 1

*Brief Description* Compile unconfigured BSW to get a BSW Module Object Code. *Description* Compile Unconfigured BSW is the usual step to compile files without

Config Classes::Tasks

[Module Core](#page-425-2)

[Module Core](#page-426-1) [Source Code](#page-426-1)

[Module Object](#page-428-2)

<span id="page-501-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Compile Configured BSW**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU

*Description* Compile Configured BSW to get a Basic Software Module Object Code

1

1

1

1

**Table 3.320: Compile Configured BSW**

Compile BSW Configuration Data

Compiler

**Figure 3.158: Compile BSW Configuration Data**

— AUTOSAR CONFIDENTIAL —

«used tool»

«output» 1

BSW Module Configuration Data Object Code

Document ID 068: AUTOSAR\_TR\_Methodology

used in the link steps. This Configured BSW is representing C files that have already included all needed configured data. This is done in the

*Brief Description* Compile Configured BSW to get a BSW Module Object Code

Config Classes::Tasks

pre-compile time.

[figuration Header](#page-510-0)

[Module Core](#page-425-2)

[Module Core](#page-426-1) [Source Code](#page-426-1)

[Module Object](#page-428-2)

*Relation Type Related Element Mul. Note*

[File](#page-510-0)

[Header](#page-425-2)

[Code](#page-428-2)

Consumes [BSW Module Con-](#page-510-0)

Consumes [Basic Software](#page-425-2)

Consumes [Basic Software](#page-426-1)

Produces [Basic Software](#page-428-2)

Used tool [Compiler](#page-221-3) 1

**3.6.4.1.3 Compile BSW Configuration Data**

Basic Software Module Core Header

BSW Module Configuration Data Source Code

502 of 520

1

«input»

1

«input»

«input»

BSW Module Configuration Header File

1

<span id="page-502-0"></span>AUTOSAR CP Release 4.3.1

Module Object Code

Document ID 068: AUTOSAR\_TR\_Methodology

«output» 1

*Task Definition* **Compile BSW Configuration Data**

*Relation Type Related Element Mul. Note*

[File](#page-510-0)

[Header](#page-425-2)

[ject Code](#page-511-1)

«input»

«input»

Consumes [BSW Module Con-](#page-511-0)

Consumes [BSW Module Con-](#page-510-0)

Consumes [Basic Software](#page-425-2)

Produces [BSW Module Con-](#page-511-1)

**3.6.4.1.4 Compile Generated BSW**

BSW Module Configuration Header File

1

BSW Module Completely

503 of 520

1

Used tool [Compiler](#page-221-3) 1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU

configuration to get the Basic Software Module Configuration Data

*Description* Compile BSW Configuration Data during link-time- or post-build

Object Code used in the link steps.

1

1

1

1

**Table 3.321: Compile BSW Configuration Data**

Compile Generated BSW

Compiler

«used tool»

Generated Source Code Basic Software

**Figure 3.159: Compile Generated BSW**

— AUTOSAR CONFIDENTIAL —

Config Classes::Tasks *Brief Description* Compile BSW Configuration Data during link time

> [figuration Data](#page-511-0) [Source Code](#page-511-0)

> [figuration Header](#page-510-0)

[Module Core](#page-425-2)

[figuration Data Ob-](#page-511-1)

<span id="page-503-0"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Compile Generated BSW**

*Relation Type Related Element Mul. Note*

[Code](#page-510-1)

[File](#page-510-0)

[Code](#page-428-2)

Consumes [BSW Module](#page-510-1)

Consumes [BSW Module Con-](#page-510-0)

Produces [Basic Software](#page-428-2)

ECU Configuration Values

1

Used tool [Compiler](#page-221-3) 1

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU

*Description* Compile generated BSW in the pre-compile time: this generated BSW

has been generated with a BSW Configuration generator which

generates the complete configuration-specific code.

1

1

1

**Table 3.322: Compile Generated BSW**

Generate BSW Precompile

**Figure 3.160: Generate BSW Precompile Configuration Header**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU

*Description* Generate BSW Pre-compile Configuration Header. The header is used

**Table 3.323: Generate BSW Precompile Configuration Header**

— AUTOSAR CONFIDENTIAL —

1

1

pre-compile configuration data code.

«output» 1 «input»

Configuration Header BSW Module

for definition or declaration (in case source code is needed) of the

Configuration Header

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-503-1"></span>File

Config Classes::Tasks *Brief Description* Compile generated BSW in the pre-compile time:

> [Completely Gen](#page-510-1)[erated Source](#page-510-1)

> [figuration Header](#page-510-0)

[Module Object](#page-428-2)

**3.6.4.1.5 Generate BSW Precompile Configuration Header**

*Task Definition* **Generate BSW Precompile Configuration Header**

Config Classes::Tasks *Brief Description* Generate BSW Precompile Configuration Header

[figuration Header](#page-510-0)

*Relation Type Related Element Mul. Note*

[Values](#page-486-0)

[File](#page-510-0)

Consumes [ECU Configuration](#page-486-0)

Produces [BSW Module Con-](#page-510-0)

AUTOSAR CP Release 4.3.1

BSW Module Completely Generated Source Code

BSW Module Configuration Header

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-504-0"></span>File

1

1

«output»

«output»

pre-compile configuration. A header file may be produced in addition, if

**3.6.4.1.6 Generate BSW Source Code**

ECU Configuration Values

1

«input»

*Task Definition* **Generate BSW Source Code**

Generate BSW Source

Config Classes::Tasks

configuration.

required. *Relation Type Related Element Mul. Note*

[Values](#page-486-0)

[Code](#page-510-1)

[File](#page-510-0)

[Completely Gen](#page-510-1)[erated Source](#page-510-1)

[figuration Header](#page-510-0)

Consumes [ECU Configuration](#page-486-0)

Produces [BSW Module](#page-510-1)

Produces [BSW Module Con-](#page-510-0)

505 of 520

**Figure 3.161: Generate BSW Source Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU

*Brief Description* Generate the source code of a module completely from its precompile

1

1

1

**Table 3.324: Generate BSW Source Code**

— AUTOSAR CONFIDENTIAL —

*Description* Generate the source code of a BSW module completely from its

Code

AUTOSAR CP Release 4.3.1

BSW Module Configuration Header

BSW Module Configuration Data Source Code

1

File

0..1 This is an input in case a generator

0..1 The task may be controlled by a Build

Action Manifest.

framework is used which has to run some module specific generator code.

Document ID 068: AUTOSAR\_TR\_Methodology

1

**3.6.4.1.7 Generate BSW Configuration Code**

ECU Configuration Values

1 «input»

*Task Definition* **Generate BSW Configuration Code**

*Relation Type Related Element Mul. Note*

[Values](#page-486-0)

[erator](#page-416-3)

[fest](#page-424-1)

Performed by [ECU Integrator](#page-213-0) 1 Consumes [ECU Configuration](#page-486-0)

Consumes [BSW Module Gen-](#page-416-3)

Consumes [Build Action Mani-](#page-424-1)

506 of 520

Config Classes::Tasks

compile-time configuration.

Generate BSW Configuration Code

**Figure 3.162: Generate BSW Configuration Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU

*Brief Description* Generate source code which implements configuration data for link- or

*Description* A generator reads the relevant parameters from the ECU Configuration

values which are set at integration time.

— AUTOSAR CONFIDENTIAL —

1

«output»

«output»

Description and creates a separate code file that implements the specified configuration. This task is used for link-time configuration, i.e. the configuration code can be produced at link-time of the core code or for compile-time configuration, if the configuration code cannot be put into a header file (e.g. for tables), even if the core code and the

A header file may be produced in addition, to declare the data.

Furthermore the generator may produce extensions of the BSW module description artifacts as a result of configuration parameter

configuration code shall be compiled at the same time.

AUTOSAR CP Release 4.3.1

BSW Module Configuration Header File

Document ID 068: AUTOSAR\_TR\_Methodology

BSW Module Configuration Data Source Code

1

1

«output»

«output»

*Relation Type Related Element Mul. Note*

[File](#page-510-0)

[Vendor- Specific](#page-419-1) [Configuration Pa](#page-419-1)[rameter Definition](#page-419-1)

[figuration Data](#page-511-0) [Source Code](#page-511-0)

[figuration Header](#page-510-0)

[havior Extension](#page-485-2)

[Implementation](#page-485-3) [Extension](#page-485-3)

[face Extension](#page-484-3)

[Framework](#page-499-3)

**3.6.4.1.8 Generate BSW Postbuild Configuration Code**

0..\*

1

1

0..1

0..1

0..1

1

**Table 3.325: Generate BSW Configuration Code**

Generate BSW Postbuild Configuration Code

**Figure 3.163: Generate BSW Postbuild Configuration Code**

— AUTOSAR CONFIDENTIAL —

«input»

Consumes [BSW Module](#page-419-1)

Produces [BSW Module Con-](#page-511-0)

Produces [BSW Module Con-](#page-510-0)

Produces [BSW Module Be-](#page-485-2)

Produces [BSW Module](#page-485-3)

Produces [BSW Module Inter-](#page-484-3)

Used tool [BSW Generator](#page-499-3)

ECU Configuration Values

507 of 520

1

<span id="page-507-1"></span>AUTOSAR CP Release 4.3.1

*Task Definition* **Generate BSW Postbuild Configuration Code**

[figuration Data](#page-511-0) [Source Code](#page-511-0)

[figuration Header](#page-510-0)

configuration.

*Relation Type Related Element Mul. Note*

[Values](#page-486-0)

[File](#page-510-0)

**3.6.4.1.9 Link ECU after Precompile Configuration**

Consumes [ECU Configuration](#page-486-0)

Produces [BSW Module Con-](#page-511-0)

Produces [BSW Module Con-](#page-510-0)

Module Object Code

Config Classes::Tasks

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU

*Brief Description* Generate the code for data structures that can be used for postbuild

*Description* Generate the source code and associated header for data structures that can be used for postbuild configuration.

1

1

1

**Table 3.326: Generate BSW Postbuild Configuration Code**

Link ECU Code after Precompile Configuration Basic Software ECU Executable

1..\* «input» «output» 1

<span id="page-507-0"></span>Linker

1..\*

**Table 3.327: Link ECU Code after Precompile Configuration**

— AUTOSAR CONFIDENTIAL —

**Figure 3.164: Link ECU after Precompile Configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU

*Brief Description* Link the ECU code in the pre-compile time Configuration Class *Description* Link the different BSW modules object code in the pre-compile

*Task Definition* **Link ECU Code after Precompile Configuration**

Config Classes::Tasks

[Module Object](#page-428-2)

*Relation Type Related Element Mul. Note*

[Code](#page-428-2)

Consumes [Basic Software](#page-428-2)

508 of 520

Produces [ECU Executable](#page-496-2) 1 Used tool [Linker](#page-221-4) 1 «used tool»

Configuration Class. All parameters values for configurable elements have been already fixed and are effective after compilation time.

Document ID 068: AUTOSAR\_TR\_Methodology

AUTOSAR CP Release 4.3.1

**3.6.4.1.10 Link ECU Code During Link Time Configuration**

«input»

«input»

*Task Definition* **Link ECU Code during Link Time Configuration**

Config Classes::Tasks

[figuration Data Ob-](#page-511-1)

[Module Object](#page-428-2)

[ject Code](#page-511-1)

[Code](#page-428-2)

Consumes [ECU Object Code](#page-496-3) 1..\* Produces [ECU Executable](#page-496-2) 1 Used tool [Linker](#page-221-4) 1

«input»

BSW Module Configuration Data Object Code

1..\*

1..\*

*Brief Description* Link ECU Code during Link Time *Description* Link ECU Code during Link Time *Relation Type Related Element Mul. Note*

ECU Object Code

Consumes [BSW Module Con-](#page-511-1)

Consumes [Basic Software](#page-428-2)

509 of 520

Basic Software Module Object Code

1..\*

Link ECU Code during Link Time

**Figure 3.165: Link ECU Code During Link Time Configuration**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU

1..\*

1..\*

**Table 3.328: Link ECU Code during Link Time Configuration**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

Configuration ECU Executable

«used tool»

«output» 1

<span id="page-508-0"></span>Linker

AUTOSAR CP Release 4.3.1

Data Loadable to ECU Memory

Document ID 068: AUTOSAR\_TR\_Methodology

**3.6.4.1.11 Link ECU Code During Post-build Time**

*Task Definition* **Link ECU Code during Post-Build Time**

Config Classes::Tasks *Brief Description* Link ECU Code during post-build time loadable .

the ECU memory.

[figuration Data Ob-](#page-511-1)

[figuration Data](#page-512-0) [Loadable to ECU](#page-512-0)

*Relation Type Related Element Mul. Note*

[ject Code](#page-511-1)

[Memory](#page-512-0)

**3.6.4.2.1 BSW Module Configuration Header File**

Consumes [BSW Module Con-](#page-511-1)

Produces [BSW Module Con-](#page-512-0)

<span id="page-509-0"></span>**3.6.4.2 Work Products**

510 of 520

Used tool [Linker](#page-221-4) 1

1..\* «input»

BSW Module Configuration Data Object Code

Link ECU Code during Post-Build

Time BSW Module Configuration

are coming from configuration data file that contain all configured parameters. The result of the link is a hex file that will be loadable in

«used tool»

«output» <sup>1</sup>

<span id="page-509-1"></span>Linker

**Figure 3.166: Link ECU Code During Post-build Time**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU

*Description* Link ECU Code during post-build time. The objects used for this link

1..\*

1

**Table 3.329: Link ECU Code during Post-Build Time**

— AUTOSAR CONFIDENTIAL —

<span id="page-510-0"></span>AUTOSAR CP Release 4.3.1

*Artifact* **BSW Module Configuration Header File**

code only).

[W Configuration](#page-461-0)

[Postbuild Configu-](#page-507-1)

[Precompile Con](#page-503-1)[figuration Header](#page-503-1)

[Configuration Data](#page-502-0)

[ration Code](#page-507-1)

[Source Code](#page-504-0)

[and RTE](#page-115-3)

[ured BSW](#page-501-0)

[ated BSW](#page-503-0)

[Source Code](#page-472-0)

**3.6.4.2.2 BSW Module Completely Generated Source Code**

*Artifact* **BSW Module Completely Generated Source Code**

*Relation Type Related Element Mul. Note*

[Code](#page-461-0)

*Kind* Bound Source Code

Produced by [Generate BS](#page-461-0)

Produced by [Generate BSW](#page-507-1)

Produced by [Generate BSW](#page-503-1)

Produced by [Generate BSW](#page-504-0)

Produced by [Generate BSW](#page-115-3)

Consumed by [Compile BSW](#page-502-0)

Consumed by [Compile Config-](#page-501-0)

Consumed by [Compile Gener-](#page-503-0)

Consumed by [Compile ECU](#page-472-0)

*Kind* Source Code

511 of 520

Produced by [Generate BSW](#page-504-0)

Consumed by [Compile Gener-](#page-503-0)

*Relation Type Related Element Mul. Note*

[Source Code](#page-504-0)

[ated BSW](#page-503-0)

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU

*Brief Description* C-header file generated from the configuration data of a BSW module. *Description* C-header file generated from the configuration data of a BSW module,

1

1

1

1

1

1

1

1

**Table 3.330: BSW Module Configuration Header File**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU

*Brief Description* Generated BSW source code implementing the complete module after inclusion of pre-compilation configuration data. *Description* Generated BSW source code implementing the complete module after

code is delivered by the module vendor.

1

1

— AUTOSAR CONFIDENTIAL —

Config Classes::Work Products

0..\* Meth.bindingTime =

inclusion of pre-compilation configuration data. In this case, no core

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-510-1"></span>CodeGenerationTime

defining the data (only possible for pre-compile configuration) or containing additional declarations (needed by generated configuration

Config Classes::Work Products

<span id="page-511-0"></span>AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

**3.6.4.2.3 BSW Module Configuration Data Source Code**

only the data.

only the data.

[W Configuration](#page-461-0)

[Postbuild Configu-](#page-507-1)

[Configuration Data](#page-502-0)

*Artifact* **BSW Module Configuration Data Object Code**

[Configuration Data](#page-502-0)

[during Link Time](#page-508-0) [Configuration](#page-508-0)

[during Post-Build](#page-509-1)

[Source Code](#page-472-0)

**3.6.4.2.4 BSW Module Configuration Data Object Code**

module.

*Relation Type Related Element Mul. Note*

[Time](#page-509-1)

[ration Code](#page-507-1)

[and RTE](#page-115-3)

*Relation Type Related Element Mul. Note*

[Code](#page-461-0)

*Kind* Bound Source Code

Produced by [Generate BS](#page-461-0)

Produced by [Generate BSW](#page-507-1)

Produced by [Generate BSW](#page-115-3)

Consumed by [Compile BSW](#page-502-0)

Consumed by [Compile ECU](#page-472-0)

*Kind* Object Code

Produced by [Compile BSW](#page-502-0)

Consumed by [Link ECU Code](#page-508-0)

Consumed by [Link ECU Code](#page-509-1)

512 of 520

*Artifact* **BSW Module Configuration Data Source Code**

**Table 3.331: BSW Module Completely Generated Source Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU

*Brief Description* BSW source code generated from configuration data, implementing

*Description* BSW source code generated from configuration data, implementing

1

1

1

1

**Table 3.332: BSW Module Configuration Data Source Code**

*Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU

*Description* Generated & compiled configuration data for link-time or postbuild configuration of a BSW module.

1

1..\*

1..\*

— AUTOSAR CONFIDENTIAL —

Config Classes::Work Products *Brief Description* Generated data for link-time or postbuild configuration of a BSW

0..\* Meth.bindingTime =

<span id="page-511-1"></span>CodeGenerationTime

Document ID 068: AUTOSAR\_TR\_Methodology

Config Classes::Work Products

<span id="page-512-0"></span>AUTOSAR CP Release 4.3.1

*Relation Type Related Element Mul. Note*

**Table 3.333: BSW Module Configuration Data Object Code**

*Brief Description* Generated loadable configuration data for post-build configuration of a

*Description* Generated loadable configuration data for post-build configuration of a

0..\*

1

**Table 3.334: BSW Module Configuration Data Loadable to ECU Memory**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

**3.6.4.2.5 BSW Module Configuration Data Loadable to ECU Memory**

*Artifact* **BSW Module Configuration Data Loadable to ECU Memory** *Package* AUTOSAR Root::M2::Methodology::Methodology Library::Ecu::ECU

Config Classes::Work Products

BSW module.

BSW module.

[during Post-Build](#page-509-1)

*Relation Type Related Element Mul. Note*

[livered](#page-482-1)

[Time](#page-509-1)

*Kind* Configuration Data Set

Aggregated by [ECU Software De-](#page-482-1)

Produced by [Link ECU Code](#page-509-1)

AUTOSAR CP Release 4.3.1

<span id="page-513-0"></span>**A History of Constraints and Specification Items**

**R4.1.1**

**Number Heading**

<span id="page-513-2"></span>**A.1.1 Added Specification Items in R4.1.1**

[\[TR\\_METH\\_00001\]](#page-165-3) Definition of Binding Time for Tasks [\[TR\\_METH\\_00002\]](#page-166-0) Definition of Binding Time for Artifacts

[\[TR\\_METH\\_01001\]](#page-18-1) AUTOSAR methodology assets [\[TR\\_METH\\_01002\]](#page-18-2) AUTOSAR methodology use cases [\[TR\\_METH\\_01003\]](#page-17-4) Scope of the AUTOSAR methodology

[\[TR\\_METH\\_01008\]](#page-19-4) Method Library Element

[\[TR\\_METH\\_01014\]](#page-22-2) Work Product Definition

[\[TR\\_METH\\_01007\]](#page-19-6) Method Library

[\[TR\\_METH\\_01011\]](#page-20-3) Task Definition [\[TR\\_METH\\_01012\]](#page-21-1) Task semantics [\[TR\\_METH\\_01013\]](#page-21-2) Task usage

[\[TR\\_METH\\_01017\]](#page-22-4) Artifact Definition [\[TR\\_METH\\_01018\]](#page-22-1) Kinds of Artifacts [\[TR\\_METH\\_01019\]](#page-23-0) Properties of Artifacts

[\[TR\\_METH\\_01021\]](#page-23-1) Deliverable Definition

[\[TR\\_METH\\_01023\]](#page-25-1) Role Definition [\[TR\\_METH\\_01024\]](#page-26-0) Role assignment [\[TR\\_METH\\_01025\]](#page-27-4) Tool Definition [\[TR\\_METH\\_01026\]](#page-27-2) Guidance definition [\[TR\\_METH\\_01027\]](#page-27-3) Guidance kinds [\[TR\\_METH\\_01028\]](#page-20-4) Usage of tables

[\[TR\\_METH\\_01032\]](#page-28-2) Use case elements [\[TR\\_METH\\_01033\]](#page-29-4) Definition of Activities [\[TR\\_METH\\_01034\]](#page-29-5) Composition of Activities [\[TR\\_METH\\_01035\]](#page-29-6) Definition of Processes

514 of 520

[\[TR\\_METH\\_01022\]](#page-23-2) Aggregation of Work Products

[\[TR\\_METH\\_01029\]](#page-29-3) Capability Patterns definition [\[TR\\_METH\\_01030\]](#page-30-3) Composition of Capability Patterns [\[TR\\_METH\\_01031\]](#page-28-1) Adaptability of the AUTOSAR methodology

[\[TR\\_METH\\_01036\]](#page-30-4) Description of overall Use Cases [\[TR\\_METH\\_01037\]](#page-31-1) Precise description of Use Cases [\[TR\\_METH\\_01038\]](#page-32-1) Detailed description of the work flow [\[TR\\_METH\\_01039\]](#page-41-5) AUTOSAR System development overview

[\[TR\\_METH\\_01000\]](#page-18-3) Domains of the AUTOSAR methodology

[\[TR\\_METH\\_01005\]](#page-18-4) Restrictions of AUTOSAR methodology [\[TR\\_METH\\_01006\]](#page-19-5) General AUTOSAR methodology concepts

meta model [\[TR\\_METH\\_01010\]](#page-19-7) Overview of Method Library Elements

[\[TR\\_METH\\_01015\]](#page-22-3) Relationship between Roles and Work Products

[\[TR\\_METH\\_01020\]](#page-23-3) Relationship between Artifacts and meta model elements

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

<span id="page-513-1"></span>**A.1 Constraint History of this Document according to AUTOSAR**

[\[TR\\_METH\\_00003\]](#page-166-1) Definition of Binding Time for Artifacts in the context of particular tasks

[\[TR\\_METH\\_01009\]](#page-19-3) Relation of Method Library and Method Library Element to the SPEM

[\[TR\\_METH\\_01004\]](#page-17-5) Support for various stakeholders by the AUTOSAR methodology

AUTOSAR CP Release 4.3.1

[\[TR\\_METH\\_01040\]](#page-41-6) Support of different system views

[\[TR\\_METH\\_01044\]](#page-42-1) Development of a functional view on the system [\[TR\\_METH\\_01045\]](#page-42-2) Development of the [Overall VFB System](#page-264-1)

[\[TR\\_METH\\_01050\]](#page-49-3) [Abstract System Description](#page-308-0) activity [\[TR\\_METH\\_01051\]](#page-49-4) Creation of an overall abstract system

[\[TR\\_METH\\_01059\]](#page-53-2) Kinds of [VFB Atomic Software Component](#page-271-1)s [\[TR\\_METH\\_01060\]](#page-60-2) [Develop an Atomic Software Component](#page-62-0) activity

[\[TR\\_METH\\_01065\]](#page-73-4) [Develop System](#page-75-0) and [Develop Sub-System](#page-76-0) activities [\[TR\\_METH\\_01066\]](#page-73-5) Creation of a [System Extract](#page-306-0) and a [ECU Extract](#page-346-1) [\[TR\\_METH\\_01067\]](#page-74-0) [Abstract System Description](#page-308-0) deliverable [\[TR\\_METH\\_01068\]](#page-77-3) Inputs and Output of the [Design System](#page-81-0) activity [\[TR\\_METH\\_01069\]](#page-77-7) Deployment of AUTOSAR Software Components

[\[TR\\_METH\\_01077\]](#page-86-0) Transformation changes during the [Design Sub-System](#page-87-3) activity

[\[TR\\_METH\\_01082\]](#page-86-5) Use Case: Description of changes between different versions of [System De-](#page-304-0)

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

[\[TR\\_METH\\_01061\]](#page-66-4) [Develop Application Software](#page-67-3) activity

[\[TR\\_METH\\_01076\]](#page-85-4) Collaboration between different organizations

[\[TR\\_METH\\_01079\]](#page-86-2) Use Case: Substitution of existing components [\[TR\\_METH\\_01080\]](#page-86-3) Use Case: Mapping of requirements to the solution [\[TR\\_METH\\_01081\]](#page-86-4) Use Case: Reorganization of the software structure

[\[TR\\_METH\\_01084\]](#page-95-1) Separation of design and development of basic software

[\[TR\\_METH\\_01087\]](#page-101-3) Scope of [Integrate Software for ECU](#page-105-3) activity

[\[TR\\_METH\\_01092\]](#page-111-4) Generating BSW modules, RTE, and OS source files

[scription](#page-304-0)s [\[TR\\_METH\\_01083\]](#page-94-3) [Design Basic Software](#page-96-0) activity

[\[TR\\_METH\\_01086\]](#page-100-2) [Integrate Software for ECU](#page-105-3) activity

[\[TR\\_METH\\_01088\]](#page-105-2) [Prepare ECU Configuration](#page-106-2) activity [\[TR\\_METH\\_01089\]](#page-107-4) [Configure BSW and RTE](#page-108-1) activity

[\[TR\\_METH\\_01095\]](#page-118-2) Configuration Class: Pre-compile Time

[\[TR\\_METH\\_01085\]](#page-97-3) [Develop BSW Module](#page-100-3) activity

[\[TR\\_METH\\_01090\]](#page-107-2) [Configure RTE](#page-441-0) task [\[TR\\_METH\\_01091\]](#page-107-3) [Configure Debug](#page-457-0) task

515 of 520

[\[TR\\_METH\\_01093\]](#page-115-2) Building [ECU Executable](#page-496-2)

[\[TR\\_METH\\_01096\]](#page-118-3) Generating header files only [\[TR\\_METH\\_01097\]](#page-119-0) Generating header and source files [\[TR\\_METH\\_01098\]](#page-122-1) Configuration Class: Link Time

[\[TR\\_METH\\_01052\]](#page-49-5) Definition of a constraints in the context of an abstract system

[\[TR\\_METH\\_01053\]](#page-50-0) Definition of a [System Description](#page-304-0) in the context of an abstract system

[\[TR\\_METH\\_01041\]](#page-41-7) Abstract system

[\[TR\\_METH\\_01048\]](#page-43-1) The overall system

[\[TR\\_METH\\_01056\]](#page-52-5) Definition of the VFB [\[TR\\_METH\\_01057\]](#page-53-0) Top-Down approach [\[TR\\_METH\\_01058\]](#page-53-1) Bottom-Up approach

[\[TR\\_METH\\_01043\]](#page-41-9) Sub-System

[\[TR\\_METH\\_01042\]](#page-41-8) Overall technical system

[\[TR\\_METH\\_01046\]](#page-43-2) Development of the system [\[TR\\_METH\\_01047\]](#page-43-0) Two phase development approach

[\[TR\\_METH\\_01049\]](#page-43-3) Interaction between organizations

[\[TR\\_METH\\_01054\]](#page-52-3) Virtual Functional Bus

[\[TR\\_METH\\_01070\]](#page-77-5) Description of network signals [\[TR\\_METH\\_01071\]](#page-77-4) Description of design constraints [\[TR\\_METH\\_01075\]](#page-85-3) [Design Sub-System](#page-87-3) activity

[\[TR\\_METH\\_01078\]](#page-86-1) Mapping of different views

[\[TR\\_METH\\_01055\]](#page-52-4) [Data Model Development](#page-57-0) activity

AUTOSAR CP Release 4.3.1

[\[TR\\_METH\\_01099\]](#page-122-3) Generation and compilation of BSW Configuration Code

[\[TR\\_METH\\_01103\]](#page-122-2) Re-generation in case of configuration value changes

[\[TR\\_METH\\_01101\]](#page-122-5) Separate compilation of module source and configuration file

[\[TR\\_METH\\_01100\]](#page-122-4) Definition of configuration data

[\[TR\\_METH\\_01104\]](#page-124-1) Configuration Class: Post-build Time

[\[TR\\_METH\\_01109\]](#page-44-1) Producing ECU-specific deliverables [\[TR\\_METH\\_01110\]](#page-44-0) Development of Software Components [\[TR\\_METH\\_01111\]](#page-45-1) Development of Basic Software modules

[\[TR\\_METH\\_01120\]](#page-39-1) Definition of [Consistency Needs](#page-389-1)

[\[TR\\_METH\\_02005\]](#page-141-2) Memory sections for data and code

[\[TR\\_METH\\_02009\]](#page-162-6) Variation points in Variant Handling [\[TR\\_METH\\_02010\]](#page-162-7) Predefined Variants in Variant Handling

[TR\_METH\_02007] Define E2E Protection Set activity

[\[TR\\_METH\\_01121\]](#page-39-0) Building the AUTOSAR methodology document [\[TR\\_METH\\_01122\]](#page-40-0) Relations between AUTOSAR Work Products

[\[TR\\_METH\\_02002\]](#page-135-4) [Define Local Calibration Parameters](#page-139-0) activity [\[TR\\_METH\\_02003\]](#page-135-5) [Provide Unique Parameter Names](#page-139-1) activity

[TR\_METH\_02008] Regenerate E2E Protection Wrapper activity

[\[TR\\_METH\\_03001\]](#page-172-5) Reasons for name conflicts in "downstream" artifacts

[\[TR\\_METH\\_02004\]](#page-136-1) [Re-generate RTE and Calibration Support](#page-140-2) activity

[\[TR\\_METH\\_02001\]](#page-135-3) [Define Cross-component Calibration Parameters](#page-138-0) activity

[\[TR\\_METH\\_02020\]](#page-169-2) Definition of latest Binding Time for a variation point in the meta-model

**Table A.1: Added Specification Items in 4.1.1**

Document ID 068: AUTOSAR\_TR\_Methodology

— AUTOSAR CONFIDENTIAL —

[\[TR\\_METH\\_01112\]](#page-45-0) Integration of AUTOSAR ECUs

[\[TR\\_METH\\_01123\]](#page-40-1) Traceability to external artifacts [\[TR\\_METH\\_01124\]](#page-40-2) Documentation of Work Products

[\[TR\\_METH\\_02000\]](#page-129-4) Use of AUTOSAR Services

[\[TR\\_METH\\_01113\]](#page-20-5) Usage of hyperlinks

[\[TR\\_METH\\_02006\]](#page-145-5) E2E Protection

[\[TR\\_METH\\_02011\]](#page-162-3) Types of binding times [\[TR\\_METH\\_02012\]](#page-162-4) Definition of a binding time [\[TR\\_METH\\_02013\]](#page-163-2) Latest Binding Time [\[TR\\_METH\\_02014\]](#page-163-3) Actual Binding Time [\[TR\\_METH\\_02015\]](#page-164-2) Definition of variants

[\[TR\\_METH\\_02018\]](#page-165-2) Choosing variants

516 of 520

[\[TR\\_METH\\_02016\]](#page-164-3) [Evaluated Variant Set](#page-202-0) [\[TR\\_METH\\_02017\]](#page-164-4) Use of [Predefined Variant](#page-207-0)

[\[TR\\_METH\\_03000\]](#page-172-4) Name spaces via ARPackages

[\[TR\\_METH\\_03003\]](#page-174-2) Conflict solution at coding time

[\[TR\\_METH\\_03008\]](#page-175-2) Conflict solution via FlatMap [\[TR\\_METH\\_03009\]](#page-176-1) Conflict solution via AliasNameSet [\[TR\\_METH\\_03010\]](#page-176-0) Conflict solution via API Infixes

[\[TR\\_METH\\_03002\]](#page-173-1) Conflict solution at system design time

[\[TR\\_METH\\_03004\]](#page-174-3) Conflict solution at ECU integration time [\[TR\\_METH\\_03005\]](#page-174-1) Conflict solution via SymbolProps [\[TR\\_METH\\_03006\]](#page-175-0) Conflict solution via literal prefixes

[\[TR\\_METH\\_03007\]](#page-175-1) Conflict solution in names of runnable entities

[\[TR\\_METH\\_01105\]](#page-125-0) Generate BSW Postbuild Configuration Code [TR\_METH\_01106] Generate BSW Configuration Data Loadable [TR\_METH\_01107] Configuration Class: Post-build Time Selectable [\[TR\\_METH\\_01108\]](#page-128-1) Generating multiple post-build configuration variants

[\[TR\\_METH\\_01102\]](#page-122-6) Linking process

AUTOSAR CP Release 4.3.1

<span id="page-516-0"></span>**A.2 Constraint History of this Document according to AUTOSAR**

[\[TR\\_METH\\_01115\]](#page-118-1) A mix of parameters with different configuration classes within a BSW module

[\[TR\\_METH\\_01116\]](#page-103-0) ECU Configuration Value description contains the configuration of all BSW

[\[TR\\_METH\\_01117\]](#page-106-1) BSW implementation shall be chosen for each BSW module that is present in

**Table A.2: Added Specification Items in 4.1.2**

<span id="page-516-2"></span>**A.3 Constraint History of this Document according to AUTOSAR**

[\[TR\\_METH\\_01126\]](#page-84-1) Using the [System Extract](#page-306-0) as the structural basis for the ECU development

**Table A.3: Added Specification Items in 4.1.3**

**Table A.4: Changed Specification Items in 4.1.3**

<span id="page-516-5"></span>**A.4 Constraint History of this Document according to AUTOSAR**

[\[TR\\_METH\\_01128\]](#page-50-1) Integration of Non AUTOSAR Systems in the context of an abstract system

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

[\[TR\\_METH\\_01129\]](#page-53-3) [Integrate Non AUTOSAR System at VFB level](#page-59-3) activity

**R4.1.2**

**R4.1.3**

**Number Heading**

**Number Heading**

**R4.2.1**

517 of 520

**Number Heading**

**Number Heading**

<span id="page-516-1"></span>**A.2.1 Added Specification Items in R4.1.2**

[\[TR\\_METH\\_01114\]](#page-102-0) Input sources for ECU Configuration

is allowed

the ECU

<span id="page-516-3"></span>**A.3.1 Added Specification Items in R4.1.3**

<span id="page-516-4"></span>**A.3.2 Changed Specification Items in R4.1.3**

[\[TR\\_METH\\_01049\]](#page-43-3) Interaction between organizations

[\[TR\\_METH\\_01075\]](#page-85-3) [Design Sub-System](#page-87-3) activity

<span id="page-516-6"></span>**A.4.1 Added Specification Items in R4.2.1**

[\[TR\\_METH\\_01130\]](#page-89-3) Design Transformer activity

modules in a single ECU

[\[TR\\_METH\\_01125\]](#page-83-5) [Create ECU System Description](#page-85-5) activity

[\[TR\\_METH\\_01127\]](#page-84-2) Creating a new structure for the ECU development

[\[TR\\_METH\\_01066\]](#page-73-5) Creation of a [System Extract](#page-306-0) and an [ECU Extract](#page-346-1)

[\[TR\\_METH\\_01076\]](#page-85-4) Collaboration between different organizations

AUTOSAR CP Release 4.3.1

[\[TR\\_METH\\_01131\]](#page-90-0) Output of Design Transformer activity

[\[TR\\_METH\\_01134\]](#page-154-1) Component wrapper method [\[TR\\_METH\\_01135\]](#page-154-2) Direct buffer access method

[\[TR\\_METH\\_01139\]](#page-148-0) Roles

[\[TR\\_METH\\_01136\]](#page-147-0) Content of [Diagnostic Extract](#page-222-2) [\[TR\\_METH\\_01137\]](#page-147-1) [Diagnostic Extract](#page-222-2) category [\[TR\\_METH\\_01138\]](#page-147-2) Decentralized configuration

[\[TR\\_METH\\_01141\]](#page-148-2) Development of diagnostic requirements

[\[TR\\_METH\\_01143\]](#page-149-0) Integration of diagnostic information [\[TR\\_METH\\_01144\]](#page-158-3) Activity [Define Safety Information](#page-161-0) [\[TR\\_METH\\_01145\]](#page-159-0) Creation of [Safety Requirement](#page-235-0)s [\[TR\\_METH\\_01146\]](#page-159-1) Allocation of [Safety Requirement](#page-235-0)s [\[TR\\_METH\\_01147\]](#page-159-2) Decomposition of [Safety Requirement](#page-235-0)s

[\[TR\\_METH\\_01148\]](#page-159-3) Definition of [Safety Measure](#page-236-0)s

<span id="page-517-0"></span>**A.4.2 Changed Specification Items in R4.2.1**

[\[TR\\_METH\\_01046\]](#page-43-2) Development of the system

<span id="page-517-1"></span>**A.4.3 Deleted Specification Items in R4.2.1**

[\[TR\\_METH\\_01104\]](#page-124-1) Configuration Class: Post-build Time

[\[TR\\_METH\\_01105\]](#page-125-0) Generate BSW Postbuild Configuration Code [\[TR\\_METH\\_01108\]](#page-128-1) Generating multiple post-build configuration variants

[TR\_METH\_01106] Generate BSW Configuration Data Loadable [TR\_METH\_01107] Configuration Class: Post-build Time Selectable [TR\_METH\_02007] Define E2E Protection Set activity

[TR\_METH\_02008] Regenerate E2E Protection Wrapper activity

**Number Heading**

[\[TR\\_METH\\_02006\]](#page-145-5) E2E Protection

**Number Heading**

518 of 520

[\[TR\\_METH\\_01150\]](#page-128-2) Including different post-build variants [\[TR\\_METH\\_01151\]](#page-109-2) [Update ECU Configuration](#page-110-1) activity

[\[TR\\_METH\\_01149\]](#page-54-0) Definition of VFB relevant safety information

[\[TR\\_METH\\_01153\]](#page-145-3) Configuration and Generation of the E2E Transformer [\[TR\\_METH\\_01154\]](#page-145-4) [Define E2E Transformer Technology](#page-332-0) Task

[\[TR\\_METH\\_01059\]](#page-53-2) Kinds of [VFB Atomic Software Component](#page-271-1)s

[\[TR\\_METH\\_01065\]](#page-73-4) [Develop System](#page-75-0) and [Develop Sub-System](#page-76-0) activities [\[TR\\_METH\\_01060\]](#page-60-2) [Develop an Atomic Software Component](#page-62-0) activity [\[TR\\_METH\\_01065\]](#page-73-4) [Develop System](#page-75-0) and [Develop Sub-System](#page-76-0) activities

[\[TR\\_METH\\_01132\]](#page-153-3) Definition of a [Rapid Prototyping Scenario](#page-322-3) [\[TR\\_METH\\_01133\]](#page-154-0) Content of [Rapid Prototyping Scenario](#page-322-3) artifact

[\[TR\\_METH\\_01140\]](#page-148-1) [Develop Diagnostic Abstract System Description](#page-152-0) activity

**Table A.5: Added Specification Items in 4.2.1**

**Table A.6: Changed Specification Items in 4.2.1**

**Table A.7: Deleted Specification Items in 4.2.1**

Document ID 068: AUTOSAR\_TR\_Methodology

— AUTOSAR CONFIDENTIAL —

[\[TR\\_METH\\_01142\]](#page-148-3) Diagnostic information in the context of SW-C development

AUTOSAR CP Release 4.3.1

<span id="page-518-0"></span>**A.5 Constraint History of this Document according to AUTOSAR**

<span id="page-518-1"></span>**A.6 Constraint History of this Document according to AUTOSAR**

[\[TR\\_METH\\_01205\]](#page-178-2) Validation based on an [Agreed Profile of Data Exchange Point](#page-238-1)

**Table A.8: Added Specification Items in 4.3.0**

**Table A.9: Changed Specification Items in 4.3.0**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

[\[TR\\_METH\\_01156\]](#page-78-1) Use case: Serialization based on network representation [\[TR\\_METH\\_01157\]](#page-78-2) Use case: Serialization based on implementation data types

[\[TR\\_METH\\_01202\]](#page-177-3) Create a [Profile of Data Exchange Point](#page-238-0) [\[TR\\_METH\\_01204\]](#page-178-1) Agreement on a profile for data exchange points

**R4.2.2**

**R4.3.0**

**Number Heading**

**Number Heading**

519 of 520

[\[TR\\_METH\\_01013\]](#page-21-2) Task usage [\[TR\\_METH\\_01032\]](#page-28-2) Use case elements

<span id="page-518-2"></span>**A.6.1 Added Specification Items in R4.3.0**

[\[TR\\_METH\\_01155\]](#page-77-6) Definition of serialization

<span id="page-518-3"></span>**A.6.2 Changed Specification Items in R4.3.0**

[\[TR\\_METH\\_01036\]](#page-30-4) Description of overall Use Cases [\[TR\\_METH\\_01037\]](#page-31-1) Precise description of Use Cases [\[TR\\_METH\\_01000\]](#page-18-3) Domains of the AUTOSAR methodology

[\[TR\\_METH\\_01039\]](#page-41-5) Virtual Functional Bus View [\[TR\\_METH\\_01040\]](#page-41-6) Support of different system views

[\[TR\\_METH\\_01046\]](#page-43-2) Development of the system [\[TR\\_METH\\_01047\]](#page-43-0) Two phase development approach [\[TR\\_METH\\_01049\]](#page-43-3) Interaction between organizations [\[TR\\_METH\\_01109\]](#page-44-1) Producing ECU-specific deliverables [\[TR\\_METH\\_01110\]](#page-44-0) Development of Software Components

[\[TR\\_METH\\_01112\]](#page-45-0) Integration of AUTOSAR ECUs [\[TR\\_METH\\_01093\]](#page-115-2) Building [ECU Executable](#page-496-2) [\[TR\\_METH\\_01071\]](#page-77-4) Description of design constraints

[\[TR\\_METH\\_01130\]](#page-89-3) [Design Custom Transformer](#page-91-3) activity [\[TR\\_METH\\_01131\]](#page-90-0) Output of Design Transformer activity

[\[TR\\_METH\\_01006\]](#page-19-5) General AUTOSAR methodology concepts

[\[TR\\_METH\\_01044\]](#page-42-1) Development of a functional view on the system [\[TR\\_METH\\_01045\]](#page-42-2) Development of the [Overall VFB System](#page-264-1)

No changes.

AUTOSAR CP Release 4.3.1

<span id="page-519-0"></span>**A.7 Constraint History of this Document according to AUTOSAR**

**Table A.10: Changed Specification Items in 4.3.1**

— AUTOSAR CONFIDENTIAL —

Document ID 068: AUTOSAR\_TR\_Methodology

**R4.3.1**

**Number Heading**

N/A

N/A

520 of 520

<span id="page-519-1"></span>**A.7.1 Added Specification Items in R4.3.1**

<span id="page-519-2"></span>**A.7.2 Changed Specification Items in R4.3.1**

[\[TR\\_METH\\_01014\]](#page-22-2) Work Product Definition

<span id="page-519-3"></span>**A.7.3 Deleted Specification Items in R4.3.1**