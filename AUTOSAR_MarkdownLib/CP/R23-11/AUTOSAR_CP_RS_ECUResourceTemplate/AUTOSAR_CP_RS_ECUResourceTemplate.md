**Document Title** Requirements on ECU Resource Template

**Document Change History**

• No content changes

• Editorial changes

• Editorial changes

• No content changes

• Changed Document Status from Final to

• Editorial changes

• Editorial changes

• Layout update.

• Layout update.

5

1 of 19 Document ID 252: AUTOSAR\_CP\_RS\_ECUResourceTemplate

published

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

2016-11-30 4.3.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 252

4

Administration • Initial release

2 of 19 Document ID 252: AUTOSAR\_CP\_RS\_ECUResourceTemplate

• Layout update.

• Layout update.

• Layout update.

• Layout update.

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 19 Document ID 252: AUTOSAR\_CP\_RS\_ECUResourceTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of this Document](#page-6-0) 7

[2 Related Documentation](#page-8-0) 9

[3 Requirements Tracing](#page-9-0) 10

[4 Requirements](#page-10-0) 11

[4.1 General Requirements](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [\[RS\\_ECUR\\_00005\] Support configuration of Basic Software](#page-10-2) . . . . . . . . 11

[\[RS\\_ECUR\\_00003\] Describe characteristic properties of specific hard-](#page-10-3)

[\[RS\\_ECUR\\_00004\] Describe generic hardware](#page-10-4) . . . . . . . . . . . . . . . 11 [\[RS\\_ECUR\\_00006\] Describe connections between hardware elements](#page-11-0) . 12 [\[RS\\_ECUR\\_00014\] Timing properties of hardware](#page-11-1) . . . . . . . . . . . . . 12 [\[RS\\_ECUR\\_00015\] Describe variability of the hardware](#page-11-2) . . . . . . . . . . 12 [\[RS\\_ECUR\\_00017\] Documentation Support](#page-12-0) . . . . . . . . . . . . . . . . . 13 [\[RS\\_ECUR\\_00018\] Support hardware descriptions from several sources](#page-12-1) 13 [4.2 Requirements to describe dedicated hardware](#page-12-2) . . . . . . . . . . . . . . . 13 [\[RS\\_ECUR\\_00007\] Processing Unit specification](#page-12-3) . . . . . . . . . . . . . . 13 [\[RS\\_ECUR\\_00008\] Available memory](#page-13-0) . . . . . . . . . . . . . . . . . . . . 14 [\[RS\\_ECUR\\_00009\] Available communication means](#page-13-1) . . . . . . . . . . . . 14 [\[RS\\_ECUR\\_00010\] Available IO HW-Peripherals](#page-14-0) . . . . . . . . . . . . . . 15 [\[RS\\_ECUR\\_00016\] IO-HW-Abstraction specification](#page-14-1) . . . . . . . . . . . . 15 [\[RS\\_ECUR\\_00011\] Available sensors and actuators](#page-14-2) . . . . . . . . . . . . 15 [4.3 Requirements on the ECU Resource template development](#page-15-0) . . . . . . . 16 [\[RS\\_ECUR\\_00012\] Development according to the AUTOSAR Generic](#page-15-1)

[ware elements](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[Structure Template document](#page-15-1) . . . . . . . . . . . . . . . . . . . 16

[ing according to the AUTOSAR XML Schema Production Rules](#page-15-2) 16

[\[RS\\_ECUR\\_00013\] Transformation of ECU Resource template model-](#page-15-2)

[5.1 Change History for AUTOSAR 4.0.1 against 3.1.5](#page-16-1) . . . . . . . . . . . . . 17 [5.2 Change History for AUTOSAR 4.0.2 against 4.0.1](#page-16-2) . . . . . . . . . . . . . 17 [5.3 Change History for AUTOSAR 4.0.3 against 4.0.2](#page-16-3) . . . . . . . . . . . . . 17 [5.4 Change History for AUTOSAR 4.1.1 against 4.0.3](#page-16-4) . . . . . . . . . . . . . 17 [5.5 Change History for AUTOSAR 4.1.2 against 4.1.1](#page-16-5) . . . . . . . . . . . . . 17 [5.6 Change History for AUTOSAR 4.2.1 against 4.1.2](#page-16-6) . . . . . . . . . . . . . 17 [5.7 Change History for AUTOSAR 4.2.2 against 4.2.1](#page-16-7) . . . . . . . . . . . . . 17 [5.8 Change History for AUTOSAR 4.3.0 against 4.2.2](#page-16-8) . . . . . . . . . . . . . 17 [5.9 Change History for AUTOSAR 4.3.1 against 4.3.0](#page-17-0) . . . . . . . . . . . . . 18

[5 Change History](#page-16-0) 17

4 of 19 Document ID 252: AUTOSAR\_CP\_RS\_ECUResourceTemplate

[1.1 Document Conventions](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[2.1 Input Documents](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2 Specification Documents](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

[5.10 Constraint and Specification Item History of this document according](#page-17-1)

[5.11 Constraint and Specification Item History of this document according](#page-18-0)

[5.12 Constraint and Specification Item History of this document according](#page-18-4)

5 of 19 Document ID 252: AUTOSAR\_CP\_RS\_ECUResourceTemplate

[to AUTOSAR Release 21-11](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.10.1 Added Requirements in R21-11](#page-17-2) . . . . . . . . . . . . . . . . . 18 [5.10.2 Changed Requirements in R21-11](#page-17-3) . . . . . . . . . . . . . . . . 18 [5.10.3 Deleted Requirements in R21-11](#page-17-4) . . . . . . . . . . . . . . . . . 18

[to AUTOSAR Release 22-11](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.11.1 Added Requirements in R22-11](#page-18-1) . . . . . . . . . . . . . . . . . 19 [5.11.2 Changed Requirements in R22-11](#page-18-2) . . . . . . . . . . . . . . . . 19 [5.11.3 Deleted Requirements in R22-11](#page-18-3) . . . . . . . . . . . . . . . . . 19

[to AUTOSAR Release 23-11](#page-18-4) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.12.1 Added Requirements in R23-11](#page-18-5) . . . . . . . . . . . . . . . . . 19 [5.12.2 Changed Requirements in R23-11](#page-18-6) . . . . . . . . . . . . . . . . 19 [5.12.3 Deleted Requirements in R23-11](#page-18-7) . . . . . . . . . . . . . . . . . 19

**References**

<span id="page-5-0"></span>[1] Specification of ECU Resource Template

AUTOSAR\_CP\_RS\_ECUConfiguration

<span id="page-5-1"></span>[2] Requirements on ECU Configuration

<span id="page-5-2"></span>[3] Standardization Template

AUTOSAR\_FO\_RS\_Main

<span id="page-5-4"></span>[5] Methodology for Classic Platform AUTOSAR\_CP\_TR\_Methodology

AUTOSAR\_FO\_TR\_Glossary

<span id="page-5-6"></span>[7] Generic Structure Template

<span id="page-5-3"></span>[4] Main Requirements

<span id="page-5-5"></span>[6] Glossary

AUTOSAR\_CP\_TPS\_ECUResourceTemplate

AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

AUTOSAR\_FO\_TPS\_XMLSchemaProductionRules

6 of 19 Document ID 252: AUTOSAR\_CP\_RS\_ECUResourceTemplate

<span id="page-5-7"></span>[8] AUTOSAR XML Schema Production Rules

AUTOSAR\_FO\_RS\_TimingExtensions

<span id="page-5-8"></span>[9] Requirements on Timing Extensions

<span id="page-5-9"></span>[10] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

<span id="page-6-0"></span>**1 Scope of this Document**

used to build an AUTOSAR system.

The context of EcuR does enclose

• IO and communication peripherals

• Available memory on each ECU

mation about the hardware and their connections.

the available hardware resources and their connections.

• Available micro-controller / processor cores on each ECU

• Available bus communication interfaces on each ECU

• Processing units

• Micro-controllers

• Ecu electronics

to the Ecu)

• Memory segments

This document collects the requirements on the ECU Resource Template (EcuR).

The main goal of the EcuR is to provide the scheme for the ECU Resource Description. The ECU Resource Description [\[1\]](#page-5-0) holds information about the hardware components

• Sensor and actuators (internal in the Ecu housing but also externally connected

One usage of the EcuR is to support the system design by providing information about

Another usage is the support of the ECU Configuration [\[2\]](#page-5-1) by providing detailed infor-

• How the Ecu electronics is connected to the micro-controller peripherals

• Which micro-controller core has access to which memory and peripherals

7 of 19 Document ID 252: AUTOSAR\_CP\_RS\_ECUResourceTemplate

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

8 of 19 Document ID 252: AUTOSAR\_CP\_RS\_ECUResourceTemplate

<span id="page-7-0"></span>**1.1 Document Conventions**

([\[3\]](#page-5-2)).

Traceability ([\[3\]](#page-5-2)).

<span id="page-8-0"></span>**2 Related Documentation**

• AUTOSAR Main Requirements [\[4\]](#page-5-3)

• AUTOSAR Generic Structure Template [\[7\]](#page-5-6)

• AUTOSAR XML Schema Production Rules [\[8\]](#page-5-7)

• AUTOSAR Requirements on Timing Extensions [\[9\]](#page-5-8)

• AUTOSAR Methodology [\[5\]](#page-5-4)

<span id="page-8-2"></span>**2.2 Specification Documents**

ECU Resource Template [\[1\]](#page-5-0) document.

• AUTOSAR Glossary [\[6\]](#page-5-5)

The following input documents have been used in the development of these require-

The requirements collected in this document will be satisfied by the Specification of the

9 of 19 Document ID 252: AUTOSAR\_CP\_RS\_ECUResourceTemplate

<span id="page-8-1"></span>**2.1 Input Documents**

ments:

<span id="page-9-0"></span>**3 Requirements Tracing**

<span id="page-9-3"></span>**Requirement Description Satisfied by [RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_ECUR\\_00006\]](#page-11-0)

<span id="page-9-1"></span>**[RS\_Main\_00100]** AUTOSAR shall provide standardized Basic Software

<span id="page-9-6"></span>**[RS\_Main\_00310]** AUTOSAR shall support hierarchical

<span id="page-9-8"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats to

analysis

<span id="page-9-2"></span>**[RS\_Main\_00435]** AUTOSAR shall support automotive microcontrollers

<span id="page-9-4"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

of these.

The following table references the features specified in [\[10\]](#page-5-9) and links to the fulfillments

<span id="page-9-7"></span>**[RS\_Main\_00130]** Hardware Abstraction Layer [\[RS\\_ECUR\\_00007\]](#page-12-3) [\[RS\\_ECUR\\_00008\]](#page-13-0)

<span id="page-9-9"></span>**[RS\_Main\_00507]** Development Collaboration Support [\[RS\\_ECUR\\_00012\]](#page-15-1) [\[RS\\_ECUR\\_00013\]](#page-15-2)

**Table 3.1: RequirementsTracing**

10 of 19 Document ID 252: AUTOSAR\_CP\_RS\_ECUResourceTemplate

Application Software design methods

specify system development

continuous timing requirement

<span id="page-9-5"></span>**[RS\_Main\_00360]** Variant Management Support [\[RS\\_ECUR\\_00015\]](#page-11-2)

[\[RS\\_ECUR\\_00005\]](#page-10-2)

[\[RS\\_ECUR\\_00018\]](#page-12-1)

[\[RS\\_ECUR\\_00016\]](#page-14-1)

[\[RS\\_ECUR\\_00014\]](#page-11-1)

[\[RS\\_ECUR\\_00017\]](#page-12-0)

[\[RS\\_ECUR\\_00009\]](#page-13-1) [\[RS\\_ECUR\\_00010\]](#page-14-0) [\[RS\\_ECUR\\_00011\]](#page-14-2) [\[RS\\_ECUR\\_00016\]](#page-14-1)

[\[RS\\_ECUR\\_00003\]](#page-10-3) [\[RS\\_ECUR\\_00004\]](#page-10-4)

<span id="page-10-0"></span>**4 Requirements**

*Description:*

*Supporting Material:*

**ments** d

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*[\(RS\\_Main\\_00435\)](#page-9-2)*

c*[\(RS\\_Main\\_00435\)](#page-9-2)*

*Dependencies:* –

c*[\(RS\\_Main\\_00100\)](#page-9-1)*

<span id="page-10-1"></span>**4.1 General Requirements**

Software.

–

*Dependencies:* [\[RS\\_ECUR\\_00004\]](#page-10-4)

*Dependencies:* [\[RS\\_ECUR\\_00003\]](#page-10-3)

–

–

<span id="page-10-2"></span>**[RS\_ECUR\_00005] Support configuration of Basic Software** d

The ECU Resource template shall provide means to describe hardware properties which are supporting the configuration of the AUTOSAR Basic

hardware and can therefore be derived from the ECU Resource description.

*Rationale:* Some ECU Configuration Parameter values can be derived from the ECU Resource description of the configured hardware. *Use Case:* The maximum number of ADC channels is determined by the available

<span id="page-10-3"></span>**[RS\_ECUR\_00003] Describe characteristic properties of specific hardware ele-**

*Description:* The ECU Resource template shall provide means to describe the common and

*Rationale:* Due to the diversity in hardware kinds a dedicated description of the properties

*Use Case:* Description of the guaranteed number of erase cycles for EEPROM.

*Description:* The ECU Resource template shall provide means to describe hardware

*Use Case:* Special ASIC hardware can not be described with dedicated description means

11 of 19 Document ID 252: AUTOSAR\_CP\_RS\_ECUResourceTemplate

per hardware kind is needed.

<span id="page-10-4"></span>**[RS\_ECUR\_00004] Describe generic hardware** d

elements of any kind.

shall be available.

but only with generic attributes.

characteristic properties of hardware elements based on their kind.

Some hardware elements can already be described using dedicated means of

hardware elements which have not been considered in the development of the ECU Resource template. For such hardware generic description mechanisms

the ECU Resource template ([\[RS\\_ECUR\\_00003\]](#page-10-3)) – however there are

<span id="page-11-0"></span>**[RS\_ECUR\_00006] Describe connections between hardware elements** d

essential for the configuration of the ECU.

association is formally defined.

*Rationale:* The way how the individual hardware elements are connected to each other is

the ECU – are connected.

described.

<span id="page-11-1"></span>**[RS\_ECUR\_00014] Timing properties of hardware** d

*Use Case:* Analysis and validation of timing behavior.

<span id="page-11-2"></span>**[RS\_ECUR\_00015] Describe variability of the hardware** d

hardware port.

–

–

peripheral.

–

The ECU Resource template shall provide means to describe in an abstracted way how the individual hardware elements – in an ECU and on the outside of

accessed by one core. With the dedicated description of the individual cores and their connections to the memory segments the accessibility can be

description of the connection between the DIO ports and the transceiver the

• In a dual-core micro-controller some memory segments can only be

• A Can-Transceiver needs several DIO ports for the control. With a

The ECU Resource template shall provide means to describe the timing properties for hardware I/O, e.g. the latency introduced by a digital I/O

taken into account for the analysis and validation of a system's timing behavior.

A pin of a controller can be either configured to be ADC or DIO. When the choice is done the other pins of that group are implicitly connected to the same

*Rationale:* Hardware I/O can introduce an additional significant latency, which must be

*Description:* It shall be possible to describe the variability the actual hardware provides.

12 of 19 Document ID 252: AUTOSAR\_CP\_RS\_ECUResourceTemplate

*Rationale:* Most hardware is highly configurable, however there are restrictions and constraints on how the configuration can happen.

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00360\)](#page-9-5)*

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-9-3)*

*Dependencies:* –

c*[\(RS\\_Main\\_00340\)](#page-9-4)*

<span id="page-12-0"></span>**[RS\_ECUR\_00017] Documentation Support** d

*Dependencies:* –

c*[\(RS\\_Main\\_00435\)](#page-9-2)*

–

–

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_Main\\_00310\)](#page-9-6)*

hardware elements.

elaborate text, figures and tables. *Use Case:* Provide schematic figures on the ECU Electronics.

descriptions from several sources.

<span id="page-12-2"></span>**4.2 Requirements to describe dedicated hardware**

microcontroller vendor.

<span id="page-12-3"></span>**[RS\_ECUR\_00007] Processing Unit specification** d

controller / processor.

cores need to be known.

ECU.

*Description:* The ECU Resource template shall provide means to add documentation to the

*Rationale:* To provide additional documentation about ECUs and peripherals, including

<span id="page-12-1"></span>**[RS\_ECUR\_00018] Support hardware descriptions from several sources** d

*Description:* The ECU Resource template shall provide means to combine the hardware

The different partners in AUTOSAR supplying hardware can contribute their hardware descriptions. The hardware integrator can utilize the individual hardware descriptions to deliver the complete hardware description.

The microcontroller vendor provides an ECU Resource Description for the microcontroller. The ECU vendor creates an ECU Resource Description for the ECU and uses the ECU Resource Description for the microcontroller from the

The ECU Resource template shall provide dedicated means to describe a processing unit. A processing unit shall be defined as the core of the micro

• In order to map the context of software execution to cores the individual

accessed by one core. With the dedicated description of the individual cores

• In a dual-core micro-controller some memory segments can only be

the access to these memory segments can be described.

5

13 of 19 Document ID 252: AUTOSAR\_CP\_RS\_ECUResourceTemplate

*Rationale:* The number of processing units is essential for the design of a System and

4

*Rationale:* The amount of memory segments and their attributes is essential for the design

memory segments shall be described for each ECU.

*Description:* The ECU Resource template shall provide dedicated means to describe

communication design between ECUs.

the access to these memory segments can be described.

The ECU Resource template shall provide dedicated means to describe memory segments. This includes all possible memory kinds like RAM, ROM,

• The available memory amount is require to be able to allocate software to the different ECUs in the system and check whether the software will fit from

• During the linker run the software's memory needs are mapped onto the physical available hardware memory. In order to support this activity the

accessed by one core. With the dedicated description of the individual cores

• In a multi-core micro-controller some memory segments can only be

The communication of the ECU is essential and shall be described in a coordinated way together with the System Description and the ECU

• Describe the network ports used for the System Description and the

network ports to access intelligent sensors/actuators).

14 of 19 Document ID 252: AUTOSAR\_CP\_RS\_ECUResourceTemplate

• Describe network ports which are not part of the System Description (local

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00130\)](#page-9-7)*

*Dependencies:* –

c*[\(RS\\_Main\\_00130\)](#page-9-7)*

–

–

c*[\(RS\\_Main\\_00130\)](#page-9-7)*

–

<span id="page-13-0"></span>**[RS\_ECUR\_00008] Available memory** d

EEPROM, Flash, etc.

of a System and ECU.

a memory point of view.

<span id="page-13-1"></span>**[RS\_ECUR\_00009] Available communication means** d

communication hardware.

Configuration.

<span id="page-14-0"></span>**[RS\_ECUR\_00010] Available IO HW-Peripherals** d

IO-HW-Peripherals.

and to the outside.

<span id="page-14-1"></span>**[RS\_ECUR\_00016] IO-HW-Abstraction specification** d

IO-HW-Abstraction layer.

<span id="page-14-2"></span>**[RS\_ECUR\_00011] Available sensors and actuators** d

sensors and actuators.

the corresponding IO-HW-Peripherals.

proper connection information.

(pin 87) in order to initiate wake-up.

*Description:* The ECU Resource template shall provide dedicated means to describe

5

15 of 19 Document ID 252: AUTOSAR\_CP\_RS\_ECUResourceTemplate

*Rationale:* Allow to establish the relationship between Sensor/Actuator Software Components and the actual hardware elements.

*Dependencies:* [\[RS\\_ECUR\\_00015\]](#page-11-2)

–

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

–

c*[\(RS\\_Main\\_00130,](#page-9-7) [RS\\_Main\\_00320\)](#page-9-8)*

c*[\(RS\\_Main\\_00130\)](#page-9-7)*

*Description:* The ECU Resource template shall provide dedicated means to describe

The different IO-HW-Peripherals require dedicated means to describe their attributes from a hardware point of view. The different IO-HW-Peripherals require dedicated means to describe their connectivity in the micro controller

• Variant Handling: If the micro controller is configured to have ADC channel 7

The ECU Resource template shall provide the abstract connection information between the hardware sensor / actuator and the IO-HW peripheral using the

For the configuration of the IO-HW-Peripherals it is essential to know which sensors / actuators are connected and how the IO-HW-Abstraction will access

• Speed sensor is connected via complex electronics to the IO-Port of the ADC channel 7, micro-controller pin 53. The behavior of the complex electronics will not be described; however the connection itself shall be specified. Thus allowing the implementer of the IO-HW-Abstraction software to get the

• Transceiver electronics is connected to the Can-Bus, has a connection to the Can Communication Controller, connection to the DIO channel 8 (pin 47) in order to enable the communication and a connection to the DIO channel 5

• ADC channel 5 is available on pin 87 of the micro controller.

on pin 53, DIO can not use the pins 50-57 for its purposes.

4

<span id="page-15-0"></span>**4.3 Requirements on the ECU Resource template development**

<span id="page-15-1"></span>**[RS\_ECUR\_00012] Development according to the AUTOSAR Generic Structure**

*Description:* The UML representation of the ECU Resource template SHALL be developed according to the AUTOSAR Generic Structure Template. *Rationale:* The experience and tools already available for the AUTOSAR Metamodeling

*Use Case:* The ECU Resource template is similar to other templates already done with the

<span id="page-15-2"></span>**[RS\_ECUR\_00013] Transformation of ECU Resource template modeling accord-**

*Rationale:* The experience and tools already available for the AUTOSAR Modeling shall be

*Use Case:* The ECU Resource template is similar to other templates already done with the

16 of 19 Document ID 252: AUTOSAR\_CP\_RS\_ECUResourceTemplate

The XML representation for the ECU Resource template shall be derived from its UML representation according to the AUTOSAR XML Schema Production

Software Component.

Component.

shall be reused.

AUTOSAR Metamodeling Guide.

**ing to the AUTOSAR XML Schema Production Rules** d

AUTOSAR Metamodeling Guide.

XML Schema Production Rules [\[8\]](#page-5-7)

Rules.

reused.

AUTOSAR Generic Structure Template [\[7\]](#page-5-6)

–

• Describe the wheel speed sensor hardware and the corresponding Sensor

• Describe the window lifter motor and the corresponding Actuator Software

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00130\)](#page-9-7)*

**Template document** d

*Dependencies:* –

c*[\(RS\\_Main\\_00507\)](#page-9-9)*

*Dependencies:* –

c*[\(RS\\_Main\\_00507\)](#page-9-9)*

*Supporting Material:*

*Description:*

*Supporting Material:*

<span id="page-16-0"></span>**5 Change History**

none

none

none

none

none

none

none

This document is new in AUTOSAR R4.0.1.

<span id="page-16-1"></span>**5.1 Change History for AUTOSAR 4.0.1 against 3.1.5**

<span id="page-16-2"></span>**5.2 Change History for AUTOSAR 4.0.2 against 4.0.1**

<span id="page-16-3"></span>**5.3 Change History for AUTOSAR 4.0.3 against 4.0.2**

<span id="page-16-4"></span>**5.4 Change History for AUTOSAR 4.1.1 against 4.0.3**

<span id="page-16-5"></span>**5.5 Change History for AUTOSAR 4.1.2 against 4.1.1**

<span id="page-16-6"></span>**5.6 Change History for AUTOSAR 4.2.1 against 4.1.2**

<span id="page-16-7"></span>**5.7 Change History for AUTOSAR 4.2.2 against 4.2.1**

<span id="page-16-8"></span>**5.8 Change History for AUTOSAR 4.3.0 against 4.2.2**

17 of 19 Document ID 252: AUTOSAR\_CP\_RS\_ECUResourceTemplate

<span id="page-17-0"></span>**5.9 Change History for AUTOSAR 4.3.1 against 4.3.0**

**according to AUTOSAR Release 21-11**

<span id="page-17-2"></span>**5.10.1 Added Requirements in R21-11**

<span id="page-17-3"></span>**5.10.2 Changed Requirements in R21-11**

[\[RS\\_ECUR\\_00004\]](#page-10-4) Describe generic hardware

[\[RS\\_ECUR\\_00007\]](#page-12-3) Processing Unit specification

[\[RS\\_ECUR\\_00009\]](#page-13-1) Available communication means [\[RS\\_ECUR\\_00010\]](#page-14-0) Available IO HW-Peripherals [\[RS\\_ECUR\\_00011\]](#page-14-2) Available sensors and actuators

document

[\[RS\\_ECUR\\_00014\]](#page-11-1) Timing properties of hardware

[\[RS\\_ECUR\\_00017\]](#page-12-0) Documentation Support

<span id="page-17-4"></span>**5.10.3 Deleted Requirements in R21-11**

[\[RS\\_ECUR\\_00008\]](#page-13-0) Available memory

[\[RS\\_ECUR\\_00005\]](#page-10-2) Support configuration of Basic Software

**Number Heading**

[\[RS\\_ECUR\\_00012\]](#page-15-1)

[\[RS\\_ECUR\\_00013\]](#page-15-2)

none

<span id="page-17-1"></span>**5.10 Constraint and Specification Item History of this document**

[\[RS\\_ECUR\\_00003\]](#page-10-3) Describe characteristic properties of specific hardware elements

AUTOSAR XML Schema Production Rules

**Table 5.1: Changed Requirements in R21-11**

18 of 19 Document ID 252: AUTOSAR\_CP\_RS\_ECUResourceTemplate

Development according to the AUTOSAR Generic Structure Template

Transformation of ECU Resource template modeling according to the

none

none

<span id="page-18-0"></span>**5.11 Constraint and Specification Item History of this document**

<span id="page-18-4"></span>**5.12 Constraint and Specification Item History of this document**

19 of 19 Document ID 252: AUTOSAR\_CP\_RS\_ECUResourceTemplate

**according to AUTOSAR Release 22-11**

**according to AUTOSAR Release 23-11**

<span id="page-18-1"></span>**5.11.1 Added Requirements in R22-11**

<span id="page-18-2"></span>**5.11.2 Changed Requirements in R22-11**

<span id="page-18-3"></span>**5.11.3 Deleted Requirements in R22-11**

<span id="page-18-5"></span>**5.12.1 Added Requirements in R23-11**

<span id="page-18-6"></span>**5.12.2 Changed Requirements in R23-11**

<span id="page-18-7"></span>**5.12.3 Deleted Requirements in R23-11**

none

none

none

none

none

none