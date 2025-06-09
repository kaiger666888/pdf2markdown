1 of 16 Document ID 429: AUTOSAR\_SRS\_XCP - AUTOSAR confidential -

**Document Change History**

Document Title Requirements on Module XCP

No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

purposes" Editorial changes

Editorial changes

feature documents formal updates to

(TPS\_STDT\_00078)

Initial Release

transmission capabilities

Added requirements tracing

Removing the limitation "Flash

Link SRS requirements to new

TPS\_standardizationTemplate

Added support for deactivation of

Programming for ECU development

Changed Document Status from

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release

Release Management

Release Management

Administration

Administration

Administration

Management

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 429

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2 of 16 Document ID 429: AUTOSAR\_SRS\_XCP - AUTOSAR confidential -

3 of 16 Document ID 429: AUTOSAR\_SRS\_XCP - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

5 of 16 Document ID 429: AUTOSAR\_SRS\_XCP - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Scope of Document**

This document defines general rules and formats for requirements specification within AUTOSAR. It shall be used as a basis for each requirements document.

supported by the AUTOSAR XCP Software Specification document.

A detailed list can be found on Chapter 4.2 "Functional Requirements".

The AUTOSAR Requirements on XCP specifies the XCP feature-set, which shall be

6 of 16 Document ID 429: AUTOSAR\_SRS\_XCP - AUTOSAR confidential -

<span id="page-5-0"></span>**2 Conventions to be used**

Internet Engineering Task Force IETF).

of the specification.

provides.)

prohibition of the specification.

"OPTIONAL" in this document are to be interpreted as:

of the specification due to legal issues.

specified in [1].

The representation of requirements in AUTOSAR documents follows the table

In requirements, the following specific semantics shall be used (based on the

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and

SHALL: This word means that the definition is an absolute requirement

MUST: This word means that the definition is an absolute requirement

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

before implementing any behavior described with this label.

SHALL NOT: This phrase means that the definition is an absolute

MUST NOT: This phrase means that the definition is an absolute

prohibition of the specification due to legal constraints.

carefully weighed before choosing a different course.

7 of 16 Document ID 429: AUTOSAR\_SRS\_XCP - AUTOSAR confidential -

XCP is an ASAM standard for calibration purpose of an ECU. This protocol provides

- Various transportation layers (CAN, Ethernet (TCP/IP, UDP), USB,…)

**XCP improves the following features compared to CCP 2.1:**

**XCP was designed according to the following principles:**

- Minimal Slave resource consumption (RAM, ROM, runtime)

<span id="page-6-0"></span>**3 Functional Overview**

**XCP provides the following basic features:**

- Online memory calibration (read / write access) - Calibration data page initialization and switching - Flash Programming for ECU development purposes

the following functionality:

- Synchronous data acquisition - Synchronous data stimulation

- Block communication mode

- Timestamped data transfer - Synchronization of data transfer - Priorization of data transfer - Atomic bit modification - Bitwise data stimulation

- compatibility and specification - efficiency and throughput - power-up data transfer - data page freezing - auto configuration - flash programming.

- Efficient communication - Simple Slave implementation

- Interleaved communication mode - Dynamic data transfer configuration

8 of 16 Document ID 429: AUTOSAR\_SRS\_XCP - AUTOSAR confidential -

**4.1.1.4 [SRS\_Xcp\_29004] The XCP Specification Version 1.1 shall be used**

<span id="page-7-0"></span>**4 Requirements Specification**

**the bus interfaces / Socket Adaptor**

*Supporting Material:* BSW Layered Software Architecture

**4.1.1.1 [SRS\_Xcp\_29001] The AUTOSAR XCP module shall be located above** 

Ethernet on top of the Socket Adaptor. *Rationale:* Due to performance reason, the AUTOSAR XCP is located as low as possible within the layered architecture.

**4.1.1.2 [SRS\_Xcp\_29002] The AUTOSAR XCP shall make use of the data** 

*Description:* For sending and transmission of XCP Messages, the corresponding APIs provided by the bus specific interfaces shall be used

**4.1.1.3 [SRS\_Xcp\_29003] The AUTOSAR XCP messages shall be identified by** 

*Rationale:* PDU-IDs are used by the Bus Interfaces to route the PDUs to the assigned

target AUTOSAR modules (PDUR, NM, TP, XCP, CDD)

*Supporting Material:* SWS FlexRay Interface, SWS CAN Interface, SWS Socket Adaptor

*Description:* Unique PDU-IDs have to be assigned to the the XCP messages by

**transmit- and receive APIs of the Bus Interfaces**

*Description:* Within the AUTOSAR layered architecture, the AUTOSAR XCP module shall

be located above the bus specific interfaces (CAN, FlexRay) and for

<span id="page-7-1"></span>**4.1 Functional Requirements**

<span id="page-7-2"></span>**4.1.1 General**

*Type:* valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01016,RS\_BRF\_01656)

*Rationale:* Usage of available APIs

⌋(RS\_BRF\_01656,RS\_BRF\_02264)

**unique PDU-IDs**

*Use Case:* Routing / Scheduling

⌋( RS\_BRF\_01656,RS\_BRF\_01024)

*Type:* valid

*Dependencies:* --

*Use Case:* Transmit and receive XCP Messages

configuration

*Supporting Material:* BSW Layered Software Architecture

⌈

⌈

⌈

⌈

9 of 16 Document ID 429: AUTOSAR\_SRS\_XCP - AUTOSAR confidential -

*Type:* Valid

*Dependencies:* --

*Type:* valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01656,RS\_BRF\_01752)

⌋( RS\_BRF\_01656,RS\_BRF\_01776)

⌋( RS\_BRF\_01656,RS\_BRF\_01704)

⌋( RS\_BRF\_01656)

⌈

⌈

⌈

*Use Case:* Calibration purpose

*Description:* The XCP Specification Version 1.1 shall be used for implementation

*Supporting Material:* [http://www.asam.net/doc\\_int/getfile/getfile.php?id=238&memberlogin=](http://www.asam.net/doc_int/getfile/getfile.php?id=238&memberlogin)

*Description:* XCP on CAN shall be supported as described within the ASAM "XCP Transport Layer on CAN" specification

*Supporting Material:* [http://www.asam.net/doc\\_int/getfile/getfile.php?id=239&memberlogin=](http://www.asam.net/doc_int/getfile/getfile.php?id=239&memberlogin)

*Description:* XCP on FlexRay shall be supported as described within the ASAM "XCP Transport Layer on FlexRay" specification

*Supporting Material:* [http://www.asam.net/doc\\_int/getfile/getfile.php?id=376&memberlogin=](http://www.asam.net/doc_int/getfile/getfile.php?id=376&memberlogin)

*Description:* XCP on Ethernet shall be supported as described within the ASAM "XCP

*Supporting Material:* [http://www.asam.net/doc\\_int/getfile/getfile.php?id=240&memberlogin=](http://www.asam.net/doc_int/getfile/getfile.php?id=240&memberlogin)

*Rationale:* It shall be possible to exchange XCP data using the Ethernet

Transport Layer on Ethernet" specification, using TCP/IP and/or UDP

*Rationale:* It shall be possible to exchange XCP data using the FlexRay

*Rationale:* It shall be possible to exchange XCP data using the CAN communications

at this time

**4.1.1.5 [SRS\_Xcp\_29005] XCP on CAN shall be supported**

**4.1.1.6 [SRS\_Xcp\_29006] XCP on FlexRay shall be supported**

communications bus

**4.1.1.7 [SRS\_Xcp\_29007] XCP on Ethernet shall be supported**

communications bus

bus *Use Case:* Calibration/Stimulation purpose

*Use Case:* Calibration/Stimulation purpose

*Use Case:* Calibration/Stimulation purpose

*Rationale:* XCP Specification Version 1.1 is the latest Version available for AUTOSAR

10 of 16 Document ID 429: AUTOSAR\_SRS\_XCP - AUTOSAR confidential -

**4.1.2.1 [SRS\_Xcp\_29008] The code generator of the XCP Module shall** 

*Use Case:* Ensure consistency of XCP Master and XCP Slave configuration.

**defined in each ODT of the DAQ-list to the master**

of the DAQ-list to the master.

**mode of Synchronous Data Acquisition**

**acknowledge shall be sent / received**

received *Rationale:* Speed up memory uploads and downloads

*Use Case:* Stimulation/Calibration purpose

*Supporting Material:* [http://www.asam.net/doc\\_int/getfile/getfile.php?id=240&memberlogin=](http://www.asam.net/doc_int/getfile/getfile.php?id=240&memberlogin)

**4.1.2.2 [SRS\_Xcp\_29009] The slave shall transfer the contents of the elements** 

*Description:* The slave has to transfer the contents of the elements defined in each ODT

*Supporting Material:* [http://www.asam.net/doc\\_int/getfile/getfile.php?id=238&memberlogin=](http://www.asam.net/doc_int/getfile/getfile.php?id=238&memberlogin)

**4.1.2.3 [SRS\_Xcp\_29010] Synchronous Data Stimulation shall be the inverse** 

*Description:* Synchronous Data Stimulation is the inverse mode of Synchronous Data

in each ODT of the DAQ-list to the slave.

*Supporting Material:* [http://www.asam.net/doc\\_int/getfile/getfile.php?id=238&memberlogin=](http://www.asam.net/doc_int/getfile/getfile.php?id=238&memberlogin)

*Description:* Multiple direct successive packets without acknowledge can be sent /

*Supporting Material:* [http://www.asam.net/doc\\_int/getfile/getfile.php?id=238&memberlogin=](http://www.asam.net/doc_int/getfile/getfile.php?id=238&memberlogin)

**4.1.2.4 [SRS\_Xcp\_29011] Multiple direct successive packets without** 

Acquisition. The master has to transfer the contents of the elements defined

*Description:* The code generator of the XCP Module shall generate the A2L IF\_DATA section, based on the configuration of XCP. *Rationale:* The configuration information of the XCP Slave (AUTOSAR XCP Module)

should also be used for the configuration of the XCP Master.

**generate the A2L IF\_DATA section**

<span id="page-9-0"></span>**4.1.2 Features**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Rationale:* -

*Dependencies:* --

*Type:* Valid

*Rationale:* -

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

⌋( RS\_BRF\_01656, RS\_BRF\_02264)

*Use Case:* Calibration purpose

⌋( RS\_BRF\_01656, RS\_BRF\_02264)

*Use Case:* Stimulation purpose

⌋( RS\_BRF\_01656, RS\_BRF\_02264)

⌈

⌈

⌈

⌈

11 of 16 Document ID 429: AUTOSAR\_SRS\_XCP - AUTOSAR confidential -

Stimulation, interaction with AUTSAR RTE required

⌋( RS\_BRF\_01656, RS\_BRF\_02264)

*Rationale:* Speed up data transfer

⌋( RS\_BRF\_01656, RS\_BRF\_02264)

⌋( RS\_BRF\_01656, RS\_BRF\_02264)

⌋( RS\_BRF\_01656, RS\_BRF\_02264)

**simultaneously**

*Type:* Valid

**dynamically** 

*Type:* Valid

*Dependencies:* --

**XCP packet**

*Type:* Valid

*Dependencies:* --

*Use Case:* Stimulation/Calibration purpose

*Use Case:* Stimulation/Calibration purpose

*Use Case:* Reordering received XCP packets

*Use Case:* Calibration / Stimulation purpose

*Type:* Valid

*Dependencies:* --

⌈

⌈

⌈

⌈

**4.1.2.5 [SRS\_Xcp\_29012] The XCP master shall already send the next request before having received the response on the previous request**

*Description:* The XCP master may already send the next request before having received

the response on the previous request.

*Supporting Material:* [http://www.asam.net/doc\\_int/getfile/getfile.php?id=238&memberlogin=](http://www.asam.net/doc_int/getfile/getfile.php?id=238&memberlogin)

**4.1.2.6 [SRS\_Xcp\_29013] It shall be possible to configure the DAQ Lists** 

*Rationale:* Allow flexibility for selection of different data/signal values to be transmitted

**4.1.2.7 [SRS\_Xcp\_29014] It shall be possible to transmit a timestamp within the** 

*Rationale:* Timing information of the XCP packets are important for the XCP master to

*Supporting Material:* [http://www.asam.net/doc\\_int/getfile/getfile.php?id=238&memberlogin=](http://www.asam.net/doc_int/getfile/getfile.php?id=238&memberlogin)

**4.1.2.8 [SRS\_Xcp\_29015] It shall be possible to bypass data by making use of Synchronous Data Acquisition and Synchronous Data Stimulation** 

*Description:* It shall be possible to bypass data by making use of Synchronous Data

*Dependencies:* Support of Synchronous Data Acquisition and Synchronous Data

*Rationale:* Including additional calculation / manipulation of data

Acquisition and Synchronous Data Stimulation simultaneously.

be able to reorder the received XCP packets if necessary

*Supporting Material:* [http://www.asam.net/doc\\_int/getfile/getfile.php?id=238&memberlogin=](http://www.asam.net/doc_int/getfile/getfile.php?id=238&memberlogin)

*Description:* It shall be possible to transmit a timestamp within the XCP packet

*Description:* It shall be possible to configure the DAQ Lists dynamically

12 of 16 Document ID 429: AUTOSAR\_SRS\_XCP - AUTOSAR confidential -

*Supporting Material:* [http://www.asam.net/doc\\_int/getfile/getfile.php?id=238&memberlogin=](http://www.asam.net/doc_int/getfile/getfile.php?id=238&memberlogin)

**4.1.2.9 [SRS\_Xcp\_29016] The feature "Seed&Key" shall be used for protection** 

*Use Case:* The need for information hiding is different, depending on the project phase

*Description:* The master can request the slave to answer the current active PAGE. The

*Use Case:* Data Page switching is required for high end ECUs because of the huge

*Supporting Material:* [http://www.asam.net/doc\\_int/getfile/getfile.php?id=238&memberlogin=](http://www.asam.net/doc_int/getfile/getfile.php?id=238&memberlogin)

**4.1.2.11 [SRS\_Xcp\_29019] DAQ configuration storing with power-up data** 

*Description:* The XCP master requests the XCP slave to set the RESUME bit of selected

*Use Case:* Calibration data are immediately needed after power-up of an ECU for

*Supporting Material:* [http://www.asam.net/doc\\_int/getfile/getfile.php?id=238&memberlogin=](http://www.asam.net/doc_int/getfile/getfile.php?id=238&memberlogin)

the RESUME mode to the XCP master autonomously. *Rationale:* The purpose of the resume mode is to enable automatic data transfer (DAQ, STIM) directly after the power up of the XCP slave

optimization purpose (e.g. optimization of engine start behaviour).

amount of different data/variables to be transmitted via XCP

XCP slave shall be able to switch to another page if this is requested by the

DAQ lists. After power-up, the slave has to restore the DAQ lists and indicate

*Supporting Material:* [http://www.asam.net/doc\\_int/getfile/getfile.php?id=238&memberlogin=](http://www.asam.net/doc_int/getfile/getfile.php?id=238&memberlogin)

*Description:* The feature "Seed&Key" is used for protection handling purpose.

**4.1.2.10 [SRS\_Xcp\_29018] Page switching shall be supported**

XCP master at any point in time.

**transfer (RESUME mode) shall be supported**

SWS RTE

*Rationale:* Secure access to the XCP slave's memory

⌋( RS\_BRF\_01656, RS\_BRF\_02264)

**handling purpose**

⌋( RS\_BRF\_01656, RS\_BRF\_02264)

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

⌋( RS\_BRF\_01656, RS\_BRF\_02264)

⌋( RS\_BRF\_01656, RS\_BRF\_02264)

⌈

⌈

⌈

*Rationale:*

13 of 16 Document ID 429: AUTOSAR\_SRS\_XCP - AUTOSAR confidential -

**4.1.2.12 [SRS\_Xcp\_29021] The XCP shall provide a feature to enable and** 

*Description:* The XCP shall provide a feature to enable and disable communication on

*Use Case:* Allowing only requested channel communication in order to use bandwidth

*Description:* XCP shall support flash programming as described within the ASAM "XCP

*Rationale:* Speeding up ECU development purposes through enabling programming

specific channel (TX capabilities)

**4.1.2.13 [SRS\_Xcp\_29020] Flash Programming for ECU development** 

Protocol Layer Specification".

*Supporting Material:* ASAM\_XCP\_Part2-Protocol-Layer-Specification\_V1-1-0.pdf

**4.1.3.1 [SRS\_Xcp\_29017] The AUTOSAR XCP module shall implement an** 

*Description:* The AUTOSAR XCP module implements an interface for initialization.

The AUTOSAR XCP module shall operate as described within the ASAM XCP

[http://www.asam.net/doc\\_int/getfile/getfile.php?id=238&memberlogin=](http://www.asam.net/doc_int/getfile/getfile.php?id=238&memberlogin)

*Use Case:* Set the AUTOSAR XCP module into a defined state

⌋( RS\_BRF\_01656, RS\_BRF\_02264,RS\_BRF\_01136)

This service shall initialize all global variables of the module.

**disable communication on specific channel**

effectively

feature.

⌈

⌈

⌈

*Rationale:*

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**purposes**

*Type:* Valid

*Use Case:* -- *Dependencies:* --

<span id="page-12-0"></span>**4.1.3 Initialisation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-12-1"></span>**4.1.4 Normal Operation**

⌋( RS\_BRF\_01656, RS\_BRF\_02264)

⌋( RS\_BRF\_01656, RS\_BRF\_02264)

**interface for initialization.**

*Rationale:* Basic functionality.

Specification Version 1.1. Please refer to

14 of 16 Document ID 429: AUTOSAR\_SRS\_XCP - AUTOSAR confidential -

<span id="page-13-0"></span>**4.1.5 Shutdown Operation**

<span id="page-13-1"></span>**4.1.6 Fault Operation**

Specification Version 1.1. Please refer to

Specification Version 1.1. Please refer to

The AUTOSAR XCP module shall operate as described within the ASAM XCP

The AUTOSAR XCP module shall operate as described within the ASAM XCP

[http://www.asam.net/doc\\_int/getfile/getfile.php?id=238&memberlogin=](http://www.asam.net/doc_int/getfile/getfile.php?id=238&memberlogin)

[http://www.asam.net/doc\\_int/getfile/getfile.php?id=238&memberlogin=](http://www.asam.net/doc_int/getfile/getfile.php?id=238&memberlogin)

15 of 16 Document ID 429: AUTOSAR\_SRS\_XCP - AUTOSAR confidential -

<span id="page-14-0"></span>**5 Requirements Tracing**

layers

start-up

support XCP

provide a modular design inside software

provide naming rules for public symbols

support variants of configured BSW data resolved after system

communication shall

communication shall support the CAN communication bus

communication shall support FlexRay

communication shall support Ethernet

support XCP for setting measurement and calibration data

RS\_BRF\_01016 AUTOSAR shall

RS\_BRF\_01024 AUTOSAR shall

RS\_BRF\_01136 AUTOSAR shall

RS\_BRF\_01656 AUTOSAR

RS\_BRF\_01704 AUTOSAR

RS\_BRF\_01752 AUTOSAR

RS\_BRF\_01776 AUTOSAR

RS\_BRF\_02264 AUTOSAR shall

**Requirement Description Satisfied by**

SRS\_Xcp\_29001

SRS\_Xcp\_29003

SRS\_Xcp\_29017

SRS\_Xcp\_29005

SRS\_Xcp\_29006

SRS\_Xcp\_29007

SRS\_Xcp\_29001, SRS\_Xcp\_29002, SRS\_Xcp\_29003, SRS\_Xcp\_29004, SRS\_Xcp\_29005, SRS\_Xcp\_29006, SRS\_Xcp\_29007, SRS\_Xcp\_29008, SRS\_Xcp\_29009, SRS\_Xcp\_29010, SRS\_Xcp\_29011, SRS\_Xcp\_29012, SRS\_Xcp\_29013, SRS\_Xcp\_29014, SRS\_Xcp\_29015, SRS\_Xcp\_29016, SRS\_Xcp\_29017, SRS\_Xcp\_29018, SRS\_Xcp\_29019, SRS\_Xcp\_29020, SRS\_Xcp\_29021

SRS\_Xcp\_29002, SRS\_Xcp\_29008, SRS\_Xcp\_29009, SRS\_Xcp\_29010, SRS\_Xcp\_29011, SRS\_Xcp\_29012, SRS\_Xcp\_29013, SRS\_Xcp\_29014, SRS\_Xcp\_29015, SRS\_Xcp\_29016, SRS\_Xcp\_29017, SRS\_Xcp\_29018, SRS\_Xcp\_29019, SRS\_Xcp\_29020, SRS\_Xcp\_29021

16 of 16 Document ID 429: AUTOSAR\_SRS\_XCP - AUTOSAR confidential -

<span id="page-15-0"></span>**6 References**

[1] Software Standardization Template

AUTOSAR\_TPS\_StandardizationTemplate.pdf