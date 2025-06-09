**Document Title** Requirements on ECU Resource Template

**Document Change History**

• Editorial changes

• Editorial changes

• Layout update.

• Layout update.

• Layout update.

• Layout update.

• Layout update.

Document ID 252: AUTOSAR\_RS\_ECUResourceTemplate

Administration • Layout update.

Administration • Initial release

— AUTOSAR CONFIDENTIAL —

Final to published

• Changed Document Status from

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

1 of 18

2013-03-15 4.1.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 252

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 252: AUTOSAR\_RS\_ECUResourceTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 18

writing from the publisher.

[1 Scope of this Document](#page-4-0) 5

[2 Related Documentation](#page-6-0) 7

[3 Requirements Tracing](#page-7-0) 8

[4 Requirements](#page-8-0) 9

[4.1 General Requirements](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [\[RS\\_ECUR\\_00005\] Support configuration of Basic Software](#page-8-2) . . . . . . . 9

[\[RS\\_ECUR\\_00003\] Describe characteristic properties of specific hard-](#page-8-3)

[\[RS\\_ECUR\\_00004\] Describe generic hardware](#page-8-4) . . . . . . . . . . . . . . 9 [\[RS\\_ECUR\\_00006\] Describe connections between hardware elements](#page-9-0) 10 [\[RS\\_ECUR\\_00014\] Timing properties of hardware](#page-9-1) . . . . . . . . . . . . 10 [\[RS\\_ECUR\\_00015\] Describe variability of the hardware](#page-10-0) . . . . . . . . . 11 [\[RS\\_ECUR\\_00017\] Documentation Support](#page-10-1) . . . . . . . . . . . . . . . . 11 [\[RS\\_ECUR\\_00018\] Support hardware descriptions from several sources](#page-10-2) 11 [4.2 Requirements to describe dedicated hardware](#page-11-0) . . . . . . . . . . . . . . 12 [\[RS\\_ECUR\\_00007\] Processing Unit specification](#page-11-1) . . . . . . . . . . . . . 12 [\[RS\\_ECUR\\_00008\] Available memory](#page-11-2) . . . . . . . . . . . . . . . . . . . 12 [\[RS\\_ECUR\\_00009\] Available communication means](#page-12-0) . . . . . . . . . . . 13 [\[RS\\_ECUR\\_00010\] Available IO HW-Peripherals](#page-12-1) . . . . . . . . . . . . . 13 [\[RS\\_ECUR\\_00016\] IO-HW-Abstraction specification](#page-13-0) . . . . . . . . . . . 14 [\[RS\\_ECUR\\_00011\] Available sensors and actuators](#page-13-1) . . . . . . . . . . . 14 [4.3 Requirements on the ECU Resource template development](#page-14-0) . . . . . . 15 [\[RS\\_ECUR\\_00012\] Development according to the AUTOSAR Generic](#page-14-1)

[ware elements](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[Structure Template document](#page-14-1) . . . . . . . . . . . . . . . . . . 15

[ing according to the AUTOSAR XML Schema Production Rules](#page-14-2) 15

Document ID 252: AUTOSAR\_RS\_ECUResourceTemplate

[\[RS\\_ECUR\\_00013\] Transformation of ECU Resource template model-](#page-14-2)

[5.1 Change History for AUTOSAR 4.0.1 against 3.1.5](#page-16-1) . . . . . . . . . . . . 17 [5.2 Change History for AUTOSAR 4.0.2 against 4.0.1](#page-16-2) . . . . . . . . . . . . 17 [5.3 Change History for AUTOSAR 4.0.3 against 4.0.2](#page-16-3) . . . . . . . . . . . . 17 [5.4 Change History for AUTOSAR 4.1.1 against 4.0.3](#page-16-4) . . . . . . . . . . . . 17 [5.5 Change History for AUTOSAR 4.1.2 against 4.1.1](#page-16-5) . . . . . . . . . . . . 17 [5.6 Change History for AUTOSAR 4.2.1 against 4.1.2](#page-16-6) . . . . . . . . . . . . 17 [5.7 Change History for AUTOSAR 4.2.2 against 4.2.1](#page-16-7) . . . . . . . . . . . . 17 [5.8 Change History for AUTOSAR 4.3.0 against 4.2.2](#page-16-8) . . . . . . . . . . . . 17 [5.9 Change History for AUTOSAR 4.3.1 against 4.3.0](#page-17-0) . . . . . . . . . . . . 18

[5 Change History](#page-16-0) 17

— AUTOSAR CONFIDENTIAL —

[1.1 Document Convention](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

[2.1 Input Documents](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2 Specification Documents](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Table of Contents**

3 of 18

**References**

<span id="page-3-2"></span>[3] System Template

<span id="page-3-3"></span>[4] Main Requirements

<span id="page-3-4"></span>[5] Methodology

<span id="page-3-5"></span>[6] Glossary

4 of 18

AUTOSAR\_RS\_Main

AUTOSAR\_TR\_Methodology

AUTOSAR\_TPS\_GenericStructureTemplate

AUTOSAR\_TPS\_XMLSchemaProductionRules

— AUTOSAR CONFIDENTIAL —

Document ID 252: AUTOSAR\_RS\_ECUResourceTemplate

AUTOSAR\_TR\_Glossary

<span id="page-3-6"></span>[7] Generic Structure Template

<span id="page-3-7"></span>[8] XML Schema Production Rules

<span id="page-3-8"></span>[9] Requirements on Timing Extensions AUTOSAR\_RS\_TimingExtensions

<span id="page-3-9"></span>[10] Requirements on AUTOSAR Features

AUTOSAR\_RS\_Features

<span id="page-3-0"></span>[1] Specification of ECU Resource Template AUTOSAR\_TPS\_ECUResourceTemplate

<span id="page-3-1"></span>[2] Requirements on ECU Configuration AUTOSAR\_RS\_ECUConfiguration

AUTOSAR\_TPS\_SystemTemplate

<span id="page-4-0"></span>**1 Scope of this Document**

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

5 of 18

• Memory segments

This document collects the requirements on the ECU Resource Template (EcuR).

The main goal of the EcuR is to provide the scheme for the ECU Resource Description. The ECU Resource Description [\[1\]](#page-3-0) holds information about the hardware components

• Sensor and actuators (internal in the Ecu housing but also externally connected

One usage of the EcuR is to support the system design by providing information about

Another usage is the support of the ECU Configuration [\[2\]](#page-3-1) by providing detailed infor-

• How the Ecu electronics is connected to the micro-controller peripherals

• Which micro-controller core has access to which memory and peripherals

— AUTOSAR CONFIDENTIAL —

Document ID 252: AUTOSAR\_RS\_ECUResourceTemplate

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[3\]](#page-3-2), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[3\]](#page-3-2), chapter Support

— AUTOSAR CONFIDENTIAL —

Document ID 252: AUTOSAR\_RS\_ECUResourceTemplate

<span id="page-5-0"></span>**1.1 Document Convention**

Traceability.

for Traceability.

6 of 18

<span id="page-6-0"></span>**2 Related Documentation**

• AUTOSAR Main Requirements [\[4\]](#page-3-3)

• AUTOSAR Generic Structure Template [\[7\]](#page-3-6)

• AUTOSAR XML Schema Production Rules [\[8\]](#page-3-7)

• AUTOSAR Requirements on Timing Extensions [\[9\]](#page-3-8)

• AUTOSAR Methodology [\[5\]](#page-3-4)

<span id="page-6-2"></span>**2.2 Specification Documents**

ECU Resource Template [\[1\]](#page-3-0) document.

• AUTOSAR Glossary [\[6\]](#page-3-5)

The following input documents have been used in the development of these require-

The requirements collected in this document will be satisfied by the Specification of the

— AUTOSAR CONFIDENTIAL —

Document ID 252: AUTOSAR\_RS\_ECUResourceTemplate

<span id="page-6-1"></span>**2.1 Input Documents**

ments:

7 of 18

<span id="page-7-0"></span>**3 Requirements Tracing**

of these.

<span id="page-7-2"></span>**[RS\_TIMEX\_- 00001]**

8 of 18

The following table references the features specified in [\[10\]](#page-3-9) and links to the fulfillments

**Feature Description Satisfied by**

<span id="page-7-3"></span>**[RS\_Main\_00360]** AUTOSAR shall support variant management [\[RS\\_ECUR\\_00015\]](#page-10-0)

— AUTOSAR CONFIDENTIAL —

Document ID 252: AUTOSAR\_RS\_ECUResourceTemplate

Timing properties [\[RS\\_ECUR\\_00014\]](#page-9-1)

<span id="page-7-1"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

<span id="page-7-5"></span>**[RS\_Main\_00130]** AUTOSAR shall provide an abstraction from

<span id="page-7-6"></span>**[RS\_Main\_00160]** AUTOSAR shall provide means to describe

interfaces of the entire system

<span id="page-7-4"></span>**[RS\_Main\_00310]** AUTOSAR shall support hierarchical Application Software design methods

hardware

AUTOSAR CP R19-11

[\[RS\\_ECUR\\_00006\]](#page-9-0)

[\[RS\\_ECUR\\_00016\]](#page-13-0)

[\[RS\\_ECUR\\_00016\]](#page-13-0)

[\[RS\\_ECUR\\_00018\]](#page-10-2)

<span id="page-8-0"></span>**4 Requirements**

*Type:* valid

*Dependencies:* –

*Type:* valid

*Type:* valid

*Description:*

*Supporting Material:*

c*()*

**ments** d

*Supporting Material:*

<span id="page-8-4"></span>c*()*

9 of 18

<span id="page-8-1"></span>**4.1 General Requirements**

Software.

–

*Dependencies:* [\[RS\\_ECUR\\_00004\]](#page-8-4)

–

**[RS\_ECUR\_00004] Describe generic hardware** d

elements of any kind.

<span id="page-8-2"></span>**[RS\_ECUR\_00005] Support configuration of Basic Software** d

The ECU Resource template shall provide means to describe hardware properties which are supporting the configuration of the AUTOSAR Basic

hardware and can therefore be derived from the ECU Resource description.

*Rationale:* Some ECU Configuration Parameter values can be derived from the ECU Resource description of the configured hardware. *Use Case:* The maximum number of ADC channels is determined by the available

<span id="page-8-3"></span>**[RS\_ECUR\_00003] Describe characteristic properties of specific hardware ele-**

*Description:* The ECU Resource template shall provide means to describe the common and

*Rationale:* Due to the diversity in hardware kinds a dedicated description of the properties

*Use Case:* Description of the guaranteed number of erase cycles for EEPROM.

*Description:* The ECU Resource template shall provide means to describe hardware

5

— AUTOSAR CONFIDENTIAL —

Document ID 252: AUTOSAR\_RS\_ECUResourceTemplate

per hardware kind is needed.

characteristic properties of hardware elements based on their kind.

4

*Use Case:* Special ASIC hardware can not be described with dedicated description means

<span id="page-9-0"></span>**[RS\_ECUR\_00006] Describe connections between hardware elements** d

essential for the configuration of the ECU.

the association is formally defined.

*Rationale:* The way how the individual hardware elements are connected to each other is

shall be available.

*Dependencies:* [\[RS\\_ECUR\\_00003\]](#page-8-3)

–

but only with generic attributes.

the ECU – are connected.

can be described.

**[RS\_ECUR\_00014] Timing properties of hardware** d

*Use Case:* Analysis and validation of timing behavior.

hardware port.

Some hardware elements can already be described using dedicated means of

hardware elements which have not been considered in the development of the ECU Resource template. For such hardware generic description mechanisms

The ECU Resource template shall provide means to describe in an abstracted way how the individual hardware elements – in an ECU and on the outside of

• In a dual-core micro-controller some memory segments can only be accessed by one core. With the dedicated description of the individual cores and their connections to the memory segments the accessibility

• A Can-Transceiver needs several DIO ports for the control. With a

The ECU Resource template shall provide means to describe the timing properties for hardware I/O, e.g. the latency introduced by a digital I/O

taken into account for the analysis and validation of a system's timing behavior.

Document ID 252: AUTOSAR\_RS\_ECUResourceTemplate

*Rationale:* Hardware I/O can introduce an additional significant latency, which must be

5

— AUTOSAR CONFIDENTIAL —

description of the connection between the DIO ports and the transceiver

the ECU Resource template ([\[RS\\_ECUR\\_00003\]](#page-8-3)) – however there are

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

10 of 18

*Dependencies:* –

<span id="page-9-1"></span>c*[\(RS\\_Main\\_00011\)](#page-7-1)*

*Type:* valid

–

*Type:* valid

c*()*

4

*Description:* It shall be possible to describe the variability the actual hardware provides.

*Description:* The ECU Resource template shall provide means to add documentation to the

*Rationale:* To provide additional documentation about ECUs and peripherals, including

<span id="page-10-2"></span>**[RS\_ECUR\_00018] Support hardware descriptions from several sources** d

*Description:* The ECU Resource template shall provide means to combine the hardware

5

— AUTOSAR CONFIDENTIAL —

The different partners in AUTOSAR supplying hardware can contribute their hardware descriptions. The hardware integrator can utilize the individual hardware descriptions to deliver the complete hardware description.

Document ID 252: AUTOSAR\_RS\_ECUResourceTemplate

A pin of a controller can be either configured to be ADC or DIO. When the choice is done the other pins of that group are implicitly connected to the same

*Rationale:* Most hardware is highly configurable, however there are restrictions and constraints on how the configuration can happen.

*Dependencies:* –

<span id="page-10-0"></span>c*[\(RS\\_TIMEX\\_00001\)](#page-7-2)*

*Type:* valid

*Dependencies:* –

<span id="page-10-1"></span>c*[\(RS\\_Main\\_00360\)](#page-7-3)*

*Type:* valid

*Dependencies:* –

*Type:* valid

*Supporting Material:*

*Rationale:*

11 of 18

c*()*

–

peripheral.

**[RS\_ECUR\_00017] Documentation Support** d

hardware elements.

elaborate text, figures and tables. *Use Case:* Provide schematic figures on the ECU Electronics.

descriptions from several sources.

–

–

**[RS\_ECUR\_00015] Describe variability of the hardware** d

*Supporting Material:*

*Use Case:*

*Supporting Material:*

4

microcontroller vendor.

<span id="page-11-1"></span>**[RS\_ECUR\_00007] Processing Unit specification** d

controller / processor.

ECU.

–

<span id="page-11-2"></span>**[RS\_ECUR\_00008] Available memory** d

EEPROM, Flash, etc.

of a System and ECU.

<span id="page-11-0"></span>**4.2 Requirements to describe dedicated hardware**

cores need to be known.

The microcontroller vendor provides an ECU Resource Description for the microcontroller. The ECU vendor creates an ECU Resource Description for the ECU and uses the ECU Resource Description for the microcontroller from the

The ECU Resource template shall provide dedicated means to describe a processing unit. A processing unit shall be defined as the core of the micro

• In order to map the context of software execution to cores the individual

• In a dual-core micro-controller some memory segments can only be accessed by one core. With the dedicated description of the individual cores the access to these memory segments can be described.

The ECU Resource template shall provide dedicated means to describe memory segments. This includes all possible memory kinds like RAM, ROM,

*Rationale:* The amount of memory segments and their attributes is essential for the design

5

— AUTOSAR CONFIDENTIAL —

Document ID 252: AUTOSAR\_RS\_ECUResourceTemplate

*Rationale:* The number of processing units is essential for the design of a System and

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00310\)](#page-7-4)*

*Type:* valid

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

12 of 18

c*()*

*Dependencies:* –

*Type:* valid

–

4

memory segments shall be described for each ECU.

fit from a memory point of view.

*Description:* The ECU Resource template shall provide dedicated means to describe

communication design between ECUs.

*Description:* The ECU Resource template shall provide dedicated means to describe

5

— AUTOSAR CONFIDENTIAL —

The communication of the ECU is essential and shall be described in a coordinated way together with the System Description and the ECU

• Describe the network ports used for the System Description and the

• Describe network ports which are not part of the System Description (local network ports to access intelligent sensors/actuators).

The different IO-HW-Peripherals require dedicated means to describe their attributes from a hardware point of view. The different IO-HW-Peripherals require dedicated means to describe their connectivity in the micro controller

Document ID 252: AUTOSAR\_RS\_ECUResourceTemplate

• The available memory amount is require to be able to allocate software to the different ECUs in the system and check whether the software will

• During the linker run the software's memory needs are mapped onto the physical available hardware memory. In order to support this activity the

• In a multi-core micro-controller some memory segments can only be accessed by one core. With the dedicated description of the individual cores the access to these memory segments can be described.

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

13 of 18

c*()*

*Dependencies:* –

*Type:* valid

c*()*

*Dependencies:* –

*Type:* valid

–

<span id="page-12-0"></span>**[RS\_ECUR\_00009] Available communication means** d

communication hardware.

Configuration.

<span id="page-12-1"></span>**[RS\_ECUR\_00010] Available IO HW-Peripherals** d

IO-HW-Peripherals.

and to the outside.

–

4

• ADC channel 5 is available on pin 87 of the micro controller.

• Variant Handling: If the micro controller is configured to have ADC channel 7 on pin 53, DIO can not use the pins 50-57 for its purposes.

The ECU Resource template shall provide the abstract connection information between the hardware sensor / actuator and the IO-HW peripheral using the

For the configuration of the IO-HW-Peripherals it is essential to know which sensors / actuators are connected and how the IO-HW-Abstraction will access

software to get the proper connection information.

channel 5 (pin 87) in order to initiate wake-up.

*Description:* The ECU Resource template shall provide dedicated means to describe

5

— AUTOSAR CONFIDENTIAL —

Document ID 252: AUTOSAR\_RS\_ECUResourceTemplate

*Rationale:* Allow to establish the relationship between Sensor/Actuator Software Components and the actual hardware elements.

• Speed sensor is connected via complex electronics to the IO-Port of the ADC channel 7, micro-controller pin 53. The behavior of the complex electronics will not be described; however the connection itself shall be specified. Thus allowing the implementer of the IO-HW-Abstraction

• Transceiver electronics is connected to the Can-Bus, has a connection to the Can Communication Controller, connection to the DIO channel 8 (pin 47) in order to enable the communication and a connection to the DIO

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

14 of 18

*Dependencies:* –

*Type:* valid

–

c*[\(RS\\_Main\\_00130,](#page-7-5) [RS\\_Main\\_00160\)](#page-7-6)*

*Type:* valid

c*()*

*Dependencies:* [\[RS\\_ECUR\\_00015\]](#page-10-0)

–

<span id="page-13-0"></span>**[RS\_ECUR\_00016] IO-HW-Abstraction specification** d

IO-HW-Abstraction layer.

<span id="page-13-1"></span>**[RS\_ECUR\_00011] Available sensors and actuators** d

sensors and actuators.

the corresponding IO-HW-Peripherals.

4

<span id="page-14-0"></span>**4.3 Requirements on the ECU Resource template development**

<span id="page-14-1"></span>**[RS\_ECUR\_00012] Development according to the AUTOSAR Generic Structure**

*Description:* The UML representation of the ECU Resource template SHALL be developed according to the AUTOSAR Generic Structure Template. *Rationale:* The experience and tools already available for the AUTOSAR Metamodeling

*Use Case:* The ECU Resource template is similar to other templates already done with the

**[RS\_ECUR\_00013] Transformation of ECU Resource template modeling accord-**

*Rationale:* The experience and tools already available for the AUTOSAR Modeling shall be

*Use Case:* The ECU Resource template is similar to other templates already done with the

5

— AUTOSAR CONFIDENTIAL —

The XML representation for the ECU Resource template shall be derived from its UML representation according to the AUTOSAR XML Schema Production

Document ID 252: AUTOSAR\_RS\_ECUResourceTemplate

Sensor Software Component.

Software Component.

entire system [\[4\]](#page-3-3)

shall be reused.

AUTOSAR Metamodeling Guide.

**ing to the AUTOSAR XML Schema Production Rules** d

AUTOSAR Metamodeling Guide.

Rules.

reused.

AUTOSAR Generic Structure Template [\[7\]](#page-3-6)

• Describe the wheel speed sensor hardware and the corresponding

• Describe the window lifter motor and the corresponding Actuator

[\[RS\\_Main\\_00160\]](#page-7-6) AUTOSAR shall provide means to describe interfaces of the

*Use Case:*

*Supporting Material:*

c*()*

*Dependencies:* –

**Template document** d

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Supporting Material:*

*Description:*

15 of 18

<span id="page-14-2"></span>c*()*

4

— AUTOSAR CONFIDENTIAL —

Document ID 252: AUTOSAR\_RS\_ECUResourceTemplate

XML Schema Production Rules [\[8\]](#page-3-7)

*Supporting Material:*

c*()*

16 of 18

<span id="page-16-0"></span>**5 Change History**

-

-

-

-

-

-

-

17 of 18

This document is new in AUTOSAR R4.0.1.

<span id="page-16-1"></span>**5.1 Change History for AUTOSAR 4.0.1 against 3.1.5**

<span id="page-16-2"></span>**5.2 Change History for AUTOSAR 4.0.2 against 4.0.1**

<span id="page-16-3"></span>**5.3 Change History for AUTOSAR 4.0.3 against 4.0.2**

<span id="page-16-4"></span>**5.4 Change History for AUTOSAR 4.1.1 against 4.0.3**

<span id="page-16-5"></span>**5.5 Change History for AUTOSAR 4.1.2 against 4.1.1**

<span id="page-16-6"></span>**5.6 Change History for AUTOSAR 4.2.1 against 4.1.2**

<span id="page-16-7"></span>**5.7 Change History for AUTOSAR 4.2.2 against 4.2.1**

<span id="page-16-8"></span>**5.8 Change History for AUTOSAR 4.3.0 against 4.2.2**

— AUTOSAR CONFIDENTIAL —

Document ID 252: AUTOSAR\_RS\_ECUResourceTemplate

<span id="page-17-0"></span>**5.9 Change History for AUTOSAR 4.3.1 against 4.3.0**

— AUTOSAR CONFIDENTIAL —

Document ID 252: AUTOSAR\_RS\_ECUResourceTemplate

-

18 of 18