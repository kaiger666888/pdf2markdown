**Document Title** Specification of I2C Driver

**Document Change History**

1 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

• Initial release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1101

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-7-0) 8

[5 Dependencies to other modules](#page-8-0) 9

[6 Requirements Tracing](#page-9-0) 10

[7 Functional specification](#page-11-0) 12

[8 API specification](#page-14-0) 15

3 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

[8.1 Imported types](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.2 Type definitions](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.2.1 I2C\\_ConfigType](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.2.2 I2C\\_AddressType](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [8.2.3 I2C\\_DataType](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [8.2.4 I2C\\_DataPtrType](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.2.5 I2C\\_DataConstPtrType](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . 17 [8.2.6 I2C\\_SequenceResultType](#page-17-0) . . . . . . . . . . . . . . . . . . . . 18 [8.2.7 I2C\\_HwUnitType](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.2.8 I2C\\_JobType](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2.9 I2C\\_SequenceType](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2.10 I2C\\_NumberOfDataType](#page-19-0) . . . . . . . . . . . . . . . . . . . . . 20 [8.3 Function definitions](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.3.1 I2C\\_Init](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.3.2 I2C\\_DeInit](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.3.3 I2C\\_SetupEB](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.3.4 I2C\\_AsyncTransmit](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.3.5 I2C\\_SyncTransmit](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3.6 I2C\\_GetVersionInfo](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28

[7.1 Background & Rationale](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.2 Error Classification](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.2.1 Development Errors](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.2.2 Runtime Errors](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.2.3 Production Errors](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2.4 Extended Production Errors](#page-13-1) . . . . . . . . . . . . . . . . . . . . 14

[4.1 Limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Applicability to car domains](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . 8

[3.1 Input documents](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2 Related standards and norms](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.3 Related specification](#page-6-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

[8.3.7 I2C\\_GetSequenceResult](#page-27-1) . . . . . . . . . . . . . . . . . . . . . 28 [8.3.8 I2C\\_StartListening](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.4 Callback notifications](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.5 Scheduled functions](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.5.1 I2C\\_MainFunction](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.6 Expected interfaces](#page-31-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.6.1 Mandatory interfaces](#page-31-4) . . . . . . . . . . . . . . . . . . . . . . . 32 [8.6.2 Optional interfaces](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.6.3 Configurable interfaces](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . 33 [8.6.3.1 I2C\\_SeqEndNotification](#page-33-0) . . . . . . . . . . . . . . . . . 34

[9 Sequence diagrams](#page-34-0) 35

[10 Configuration specification](#page-37-0) 38

[A Not applicable requirements](#page-47-0) 48

[B Change history of AUTOSAR traceable items](#page-48-0) 49

4 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

[lease R24-11](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [B.1.1 Added Specification Items in R24-11](#page-48-2) . . . . . . . . . . . . . . . 49 [B.1.2 Changed Specification Items in R24-11](#page-51-0) . . . . . . . . . . . . . 52 [B.1.3 Deleted Specification Items in R24-11](#page-51-1) . . . . . . . . . . . . . . 52

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-48-1)

[10.1 How to read this chapter](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [10.2 Containers and configuration parameters](#page-37-2) . . . . . . . . . . . . . . . . . . 38 [10.2.1 I2C](#page-37-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [10.2.2 I2CGeneral](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [10.2.3 I2cConfigSet](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [10.2.4 I2cChannel](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [10.2.5 I2cJob](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [10.2.6 I2cSequence](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [10.3 Published Information](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47

[9.1 SetupEB/ AsyncTransmit](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [9.2 SetupEB/ SyncTransmit](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [9.3 SetupEB/ StartListening](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 36

<span id="page-4-0"></span>**1 Introduction and functional overview**

EEPROM).

I2C Driver.

as defined in AUTOSAR.

data in a sorted way.

The I2C Driver provides services for reading from and writing to devices connected via I2C busses. It provides access to I2C communication to several [Target](#page-5-1)s (e.g.

This specification describes the functionality, API and the configuration of the module

The I2C Driver implements [Controller](#page-5-2) mode and [Target](#page-5-1) mode. The Driver offers a hardware independent API to the upper layer that can be used to configure the I2C and initiate synchronous and asynchronous data transfers. Hardware and software settings can be configured using an AUTOSAR standard configuration tool. The information required for an I2C data transfer will be configured in a data structure that will be sent as parameter to the API of the Driver. The Driver reports errors to the error manager

**Figure 1.1: Terminology for Sequence and Job**

• I2C [Job](#page-5-3)s shall be defined according to data usage provided by the user ([EB](#page-5-4)).

5 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

• I2C [Sequence](#page-5-5)s consisting of multiple [Job](#page-5-3)s shall be defined in order to transmit

To configure the I2C Driver these steps shall be followed:

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym Description**

SCL Serial Clock SDA Serial Data

module that are not included in the [\[1,](#page-6-4) AUTOSAR glossary].

The glossary below includes acronyms and abbreviations relevant to the I2C Driver

<span id="page-5-2"></span>Controller A device controlling other devices ([Target](#page-5-1)s). Further it initiates

Formerly known as "Master".

Formerly known as "Slave".

<span id="page-5-4"></span><span id="page-5-3"></span>EB Externally buffered Jobs. Buffers containing data to transfer are outside the I2C Driver. Job A Job is a software exchange medium for data that are defined

6 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

ments with the same size and data pointers.

Rx Reception (in the context of bus communication)

<span id="page-5-1"></span>Target A device being addressed by a Controller device.

TX Transmission (in the context of bus communication)

<span id="page-5-5"></span>Sequence A Sequence is a number of consecutive Jobs to transmit.

a transfer, generates clock signals and terminates a transfer.

with the same criteria: Config. Parameters, Number of Data ele-

<span id="page-6-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-6-6"></span>[3] Specification of MCU Driver

<span id="page-6-3"></span>**3.3 Related specification**

quired specification for I2C Driver.

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-6-2"></span>**3.2 Related standards and norms**

General], which is also valid for I2C Driver.

<span id="page-6-5"></span>[2] General Specification of Basic Software Modules

UM10204 - I2C-bus specification and user manual, NXP Semiconductors, 2021

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-6-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

7 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

<span id="page-6-1"></span>**3.1 Input documents**

<span id="page-6-4"></span>[1] Glossary

<span id="page-7-0"></span>**4 Constraints and assumptions**

<span id="page-7-2"></span>**4.2 Applicability to car domains**

8 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

<span id="page-7-1"></span>**4.1 Limitations**

No Limitations.

No restrictions.

<span id="page-8-0"></span>**5 Dependencies to other modules**

the clock settings of the I2C hardware.

[\[3\]](#page-6-6).

The I2C Driver module does not take care of setting the registers which configure the clock, prescaler(s) and PLL in its init function. This has to be done by the MCU module

Note: I2C peripherals may depend on the system clock, prescaler(s) and PLL. Thus, any change of the system clock (e.g. PLL on / PLL off / clock dividers) may also affect

9 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

[\[CP\\_SWS\\_I2C\\_00103\]](#page-22-2) [\[CP\\_SWS\\_I2C\\_00104\]](#page-23-1) [\[CP\\_SWS\\_I2C\\_00105\]](#page-22-3) [\[CP\\_SWS\\_I2C\\_00106\]](#page-22-4)

[\[CP\\_SWS\\_I2C\\_00823\]](#page-23-2) [\[CP\\_SWS\\_I2C\\_80701\]](#page-28-0) [\[CP\\_SWS\\_I2C\\_82304\]](#page-24-0) [\[CP\\_SWS\\_I2C\\_82308\]](#page-24-1)

[\[CP\\_SWS\\_I2C\\_00310\]](#page-25-1) [\[CP\\_SWS\\_I2C\\_00823\]](#page-23-2) [\[CP\\_SWS\\_I2C\\_00828\]](#page-27-2) [\[CP\\_SWS\\_I2C\\_00832\]](#page-33-1) [\[CP\\_SWS\\_I2C\\_80701\]](#page-28-0) [\[CP\\_SWS\\_I2C\\_80702\]](#page-28-1) [\[CP\\_SWS\\_I2C\\_82303\]](#page-23-3) [\[CP\\_SWS\\_I2C\\_82304\]](#page-24-0) [\[CP\\_SWS\\_I2C\\_82305\]](#page-24-2) [\[CP\\_SWS\\_I2C\\_82307\]](#page-24-3) [\[CP\\_SWS\\_I2C\\_82308\]](#page-24-1) [\[CP\\_SWS\\_I2C\\_82309\]](#page-25-2)

[\[CP\\_SWS\\_I2C\\_00410\]](#page-26-0) [\[CP\\_SWS\\_I2C\\_00824\]](#page-25-3) [\[CP\\_SWS\\_I2C\\_82403\]](#page-26-1) [\[CP\\_SWS\\_I2C\\_82404\]](#page-26-2) [\[CP\\_SWS\\_I2C\\_82407\]](#page-26-3) [\[CP\\_SWS\\_I2C\\_82409\]](#page-26-4)

[\[CP\\_SWS\\_I2C\\_00704\]](#page-12-3) [\[CP\\_SWS\\_I2C\\_00705\]](#page-12-4)

[\[CP\\_SWS\\_I2C\\_80802\]](#page-29-3) [\[CP\\_SWS\\_I2C\\_80803\]](#page-30-0) [\[CP\\_SWS\\_I2C\\_80804\]](#page-30-1) [\[CP\\_SWS\\_I2C\\_80805\]](#page-30-2) [\[CP\\_SWS\\_I2C\\_80806\]](#page-29-4) [\[CP\\_SWS\\_I2C\\_82806\]](#page-30-3)

[\[CP\\_SWS\\_I2C\\_00823\]](#page-23-2) [\[CP\\_SWS\\_I2C\\_00824\]](#page-25-3) [\[CP\\_SWS\\_I2C\\_80802\]](#page-29-3) [\[CP\\_SWS\\_I2C\\_80804\]](#page-30-1) [\[CP\\_SWS\\_I2C\\_80805\]](#page-30-2) [\[CP\\_SWS\\_I2C\\_82002\]](#page-20-1) [\[CP\\_SWS\\_I2C\\_82303\]](#page-23-3) [\[CP\\_SWS\\_I2C\\_82304\]](#page-24-0) [\[CP\\_SWS\\_I2C\\_82308\]](#page-24-1) [\[CP\\_SWS\\_I2C\\_82403\]](#page-26-1)

[\[CP\\_SWS\\_I2C\\_00822\]](#page-21-1)

[\[CP\\_SWS\\_I2C\\_82002\]](#page-20-1)

[\[CP\\_SWS\\_I2C\\_00828\]](#page-27-2)

[\[CP\\_SWS\\_I2C\\_82404\]](#page-26-2)

[\[CP\\_SWS\\_I2C\\_82002\]](#page-20-1)

[\[CP\\_SWS\\_I2C\\_82601\]](#page-27-3)

[\[CP\\_SWS\\_I2C\\_00821\]](#page-20-2)

[\[CP\\_SWS\\_I2C\\_00820\]](#page-19-3)

[\[CP\\_SWS\\_I2C\\_82002\]](#page-20-1)

[\[CP\\_SWS\\_I2C\\_00820\]](#page-19-3)

[\[CP\\_SWS\\_I2C\\_82407\]](#page-26-3)

[\[CP\\_SWS\\_I2C\\_80803\]](#page-30-0) [\[CP\\_SWS\\_I2C\\_80806\]](#page-29-4) [\[CP\\_SWS\\_I2C\\_82307\]](#page-24-3) [\[CP\\_SWS\\_I2C\\_82308\]](#page-24-1)

<span id="page-9-0"></span>**6 Requirements Tracing**

<span id="page-9-6"></span>**[CP\_RS\_I2C\_00005]** I2C Driver 7-bit and 10-bit Bus

<span id="page-9-12"></span>**[CP\_RS\_I2C\_00006]** I2C Driver Queuing Mechanism for Sequences

<span id="page-9-13"></span>**[CP\_RS\_I2C\_00007]** I2C Driver Support for Asynchronous,

Operations

<span id="page-9-15"></span>**[CP\_RS\_I2C\_00008]** I2C Driver Support for Synchronous,

<span id="page-9-7"></span>**[CP\_RS\_I2C\_00017]** Independent Treatment of Each

<span id="page-9-9"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-9-16"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-9-10"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-9-2"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-9-8"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-9-3"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-9-14"></span>**[SRS\_SPAL\_00157]** All drivers and handlers of the

Hardware Unit

able to initialize variables and hardware in a separate initialization

Modules shall check passed API

implemented by AUTOSAR Basic Software Modules shall be void

configuration structure as single

AUTOSAR Basic Software shall implement notification mechanisms of

5

10 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

drivers and handlers

parameters for validity

Operations

**Requirement Description Satisfied by**

Addressing Modes

<span id="page-9-5"></span><span id="page-9-4"></span>**[CP\_RS\_I2C\_00003]** I2C Driver Data Transfer Speeds [\[CP\\_SWS\\_I2C\\_82002\]](#page-20-1) **[CP\_RS\_I2C\_00004]** I2C Driver Multi Controller Mode [\[CP\\_SWS\\_I2C\\_82002\]](#page-20-1)

Interrupt Driven Transmit/ Read

Non-interrupt Driven Transmit/ Read

<span id="page-9-11"></span>**[CP\_RS\_I2C\_00002]** I2C Driver Transmission Setup [\[CP\\_SWS\\_I2C\\_00101\]](#page-22-0) [\[CP\\_SWS\\_I2C\\_00102\]](#page-22-1)

<span id="page-9-1"></span>**[CP\_RS\_I2C\_00012]** I2C Driver Error Handling [\[CP\\_SWS\\_I2C\\_00702\]](#page-12-1) [\[CP\\_SWS\\_I2C\\_00703\]](#page-12-2)

<span id="page-9-17"></span>**[CP\_RS\_I2C\_00015]** I2C Target device support [\[CP\\_SWS\\_I2C\\_00835\]](#page-29-1) [\[CP\\_SWS\\_I2C\\_80801\]](#page-29-2)

[\[CP\\_SWS\\_I2C\\_82002\]](#page-20-1) [\[CP\\_SWS\\_I2C\\_82105\]](#page-20-3)

[\[CP\\_SWS\\_I2C\\_82108\]](#page-21-2)

[\[CP\\_SWS\\_I2C\\_82002\]](#page-20-1)

4

**Table 6.1: Requirements Tracing**

11 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

**Requirement Description Satisfied by**

interface for initialization

the configured resources

<span id="page-10-0"></span>**[SRS\_SPAL\_12057]** All driver modules shall implement an

<span id="page-10-1"></span>**[SRS\_SPAL\_12125]** All driver modules shall only initialize

<span id="page-11-0"></span>**7 Functional specification**

The I2C Driver is widely used in the automotive industry. Due to the fact that there was no standard for I2C in AUTOSAR, each company developed its own I2C Driver. In consequence the individuality of their interfaces results in incompatibility with drivers from other manufacturers. For instance, drivers for external hardware that use an I2C Driver among themselves may not cooperate with the I2C Drivers of other companies upon delivery. This principle contradicts the AUTOSAR philosophy, which stands for manufacturer-independent components and aims to reduce the constant redevelopment of similar software components. For this reason, an AUTOSAR standard for I2C

Section "Error Handling" of the document "General Specification of Basic Software Modules" [\[2\]](#page-6-5) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-11-9"></span>**[CP\_SWS\_I2C\_00700] Definiton of development errors in module I2C**

*Type of error Related error code Error value* API service called with wrong parameter I2C\_E\_PARAM\_JOB 0x00 API service called with wrong parameter I2C\_E\_PARAM\_SEQUENCE 0x01

API service used without module initialization I2C\_E\_UNINIT 0x03 API is called under wrong condition I2C\_E\_WRONG\_CONDITION 0x04

12 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

<span id="page-11-8"></span><span id="page-11-7"></span><span id="page-11-6"></span><span id="page-11-5"></span><span id="page-11-4"></span>I2C\_E\_PARAM\_POINTER 0x02

<span id="page-11-1"></span>**7.1 Background & Rationale**

<span id="page-11-2"></span>**7.2 Error Classification**

the respective subsections below.

API service called with an unexpected value for

<span id="page-11-3"></span>**7.2.1 Development Errors**

is beneficial.

BSW modules.

*Status:* DRAFT

d

c

the pointer

<span id="page-12-0"></span>**7.2.2 Runtime Errors**

Error is reported if the master loses arbitration. This usually happens if the SDA is stuck low or another master has won the arbitration procedure.

The function I2C\_StartListening is called while the Target listening mode is set to always listening

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

the arbitration procedure.

[BUS\\_FAILURE](#page-12-8).c

*Status:* DRAFT

[FAILURE](#page-12-7).c

*Upstream requirements:* [CP\\_RS\\_I2C\\_00012](#page-9-1)

*Upstream requirements:* [CP\\_RS\\_I2C\\_00012](#page-9-1)

*Upstream requirements:* [CP\\_RS\\_I2C\\_00012](#page-9-1)

<span id="page-12-4"></span>**[CP\_SWS\_I2C\_00705] [I2C\\_E\\_BUS\\_FAILURE](#page-12-8)**

*Upstream requirements:* [CP\\_RS\\_I2C\\_00012](#page-9-1)

as Runtime Error as [I2C\\_E\\_FIFO\\_HANDLING](#page-12-5).c

<span id="page-12-1"></span>**[CP\_SWS\_I2C\_00702] Error [I2C\\_E\\_FIFO\\_HANDLING](#page-12-5)**

<span id="page-12-2"></span>**[CP\_SWS\_I2C\_00703] Error [I2C\\_E\\_NACK\\_RECEIVED](#page-12-6)**

<span id="page-12-3"></span>**[CP\_SWS\_I2C\_00704] [I2C\\_E\\_ARBITRATION\\_FAILURE](#page-12-7)**

*Status:* DRAFT

d

c

<span id="page-12-10"></span>**[CP\_SWS\_I2C\_00701] Definiton of runtime errors in module I2C**

*Type of error Related error code Error value* Error is reported if NACK was received I2C\_E\_NACK\_RECEIVED 0x00

dIn case the I2C hardware supports a FIFO, any FIFO related error shall be reported

dA loss in arbitration shall be reported as Runtime Error [I2C\\_E\\_ARBITRATION\\_-](#page-12-7)

Note: This usually happens if the SDA is stuck low or another [Controller](#page-5-2) has won

dIf the SCL line is stuck low or high, it shall be reported as Runtime Error [I2C\\_E\\_-](#page-12-8)

13 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

dA NACK error shall be reported as Runtime Error [I2C\\_E\\_NACK\\_RECEIVED](#page-12-6).c

Error is reported in case of FIFO overflow I2C\_E\_FIFO\_HANDLING 0x02 Error is reported if the SCL line is stuck low I2C\_E\_BUS\_FAILURE 0x03

<span id="page-12-7"></span><span id="page-12-6"></span><span id="page-12-5"></span>I2C\_E\_ARBITRATION\_FAILURE 0x01

<span id="page-12-9"></span><span id="page-12-8"></span>I2C\_E\_WRONG\_MODE 0x04

<span id="page-13-0"></span>**7.2.3 Production Errors**

There are no production errors.

<span id="page-13-1"></span>**7.2.4 Extended Production Errors**

There are no extended production errors.

14 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

<span id="page-14-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std Std\_Types.h Std\_ReturnType

<span id="page-14-6"></span>**[CP\_SWS\_I2C\_00833] Definition of imported datatypes of module I2C**

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

<span id="page-14-5"></span>**[CP\_SWS\_I2C\_00801] Definition of datatype I2C\_ConfigType**

*Comment* The contents of the initialization data structure are I2C specific.

*Description* This type of external data structure shall contain the initialization data for the I2C Driver.

15 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

<span id="page-14-4"></span>Implementation Specific *Type* –

**Tags:** atp.Status=draft

<span id="page-14-1"></span>**8.1 Imported types**

<span id="page-14-2"></span>**8.2 Type definitions**

*Name* I2C\_ConfigType (draft)

*Kind* Structure

*Available via* I2c.h

<span id="page-14-3"></span>**8.2.1 I2C\_ConfigType**

*Status:* DRAFT

*Status:* DRAFT

d

c

d

c

*Elements*

<span id="page-15-0"></span>**8.2.2 I2C\_AddressType**

*Name* I2C\_AddressType (draft)

<span id="page-15-2"></span>**Tags:** atp.Status=draft

<span id="page-15-4"></span>**[CP\_SWS\_I2C\_00804] Definition of datatype I2C\_DataType**

*Description* This type defines the data to be transmitted using the I2C Driver.

16 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

**Tags:** atp.Status=draft

*Status:* DRAFT

*Kind* Type *Derived from* uint16 *Description* –

*Available via* I2c.h

<span id="page-15-1"></span>**8.2.3 I2C\_DataType**

*Kind* Type *Derived from* uint8

*Available via* I2c.h

*Name* I2C\_DataType (draft)

*Status:* DRAFT

d

c

d

c

<span id="page-15-3"></span>**[CP\_SWS\_I2C\_00803] Definition of datatype I2C\_AddressType**

<span id="page-16-0"></span>**8.2.4 I2C\_DataPtrType**

*Kind* Pointer *Type* uint8\*

*Available via* I2c.h

*Status:* DRAFT

<span id="page-16-1"></span>**8.2.5 I2C\_DataConstPtrType**

*Kind* Const Pointer *Type* const uint8\*

*Available via* I2c.h

<span id="page-16-2"></span>*Name* I2C\_DataConstPtrType (draft)

*Description* Definition for the pointer type for TX buffer handling. **Tags:** atp.Status=draft

<span id="page-16-3"></span>*Name* I2C\_DataPtrType (draft)

*Status:* DRAFT

d

c

d

c

<span id="page-16-4"></span>**[CP\_SWS\_I2C\_00805] Definition of datatype I2C\_DataPtrType**

*Description* Definition for the pointer type for general buffer handling. **Tags:** atp.Status=draft

<span id="page-16-5"></span>**[CP\_SWS\_I2C\_00806] Definition of datatype I2C\_DataConstPtrType**

17 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

<span id="page-17-0"></span>**8.2.6 I2C\_SequenceResultType**

*Name* I2C\_SequenceResultType (draft)

*Kind* Enumeration

*Available via* I2c.h

<span id="page-17-1"></span>**8.2.7 I2C\_HwUnitType**

*Kind* Type *Derived from* uint8

*Available via* I2c.h

*Name* I2C\_HwUnitType (draft)

*Status:* DRAFT

*Status:* DRAFT

d

c

d

c

*Range*

<span id="page-17-8"></span>**[CP\_SWS\_I2C\_00807] Definition of datatype I2C\_SequenceResultType**

*Description* This type defines a range of specific Sequences status for the I2C Driver.

<span id="page-17-9"></span>**[CP\_SWS\_I2C\_00808] Definition of datatype I2C\_HwUnitType**

*Description* Specifies the identification (ID) for a I2C Hardware microcontroller peripheral (unit).

18 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-17-3"></span>I2C\_SEQ\_OK 0x00 The last transmission of the Sequence has

<span id="page-17-7"></span>I2C\_SEQ\_QUEUED 0x02 An I2C Sequence is queued and waiting to be

<span id="page-17-6"></span>I2C\_SEQ\_NACK 0x03 An I2C Sequence encountered a NACK

<span id="page-17-5"></span>I2C\_SEQ\_FAILED 0x04 The last transmission of the Sequence has

<span id="page-17-4"></span>I2C\_SEQ\_PENDING 0x01 The I2C Driver is performing an I2C

<span id="page-17-2"></span>been finished successfully.

equal to I2C\_BUSY.

transmitted.

signal.

failed.

Sequence. The meaning of this status is

<span id="page-18-0"></span>**8.2.8 I2C\_JobType**

*Status:* DRAFT

*Kind* Type *Derived from* uint8

*Available via* I2c.h

<span id="page-18-1"></span>**8.2.9 I2C\_SequenceType**

*Name* I2C\_SequenceType (draft)

*Description* This is the type for a Sequence identifier.

<span id="page-18-3"></span>**Tags:** atp.Status=draft

*Status:* DRAFT

*Kind* Type *Derived from* uint8

*Available via* I2c.h

*Name* I2C\_JobType (draft)

*Description* This is the type for a Job identifier.

<span id="page-18-2"></span>**Tags:** atp.Status=draft

d

c

d

c

<span id="page-18-4"></span>**[CP\_SWS\_I2C\_00809] Definition of datatype I2C\_JobType**

<span id="page-18-5"></span>**[CP\_SWS\_I2C\_00810] Definition of datatype I2C\_SequenceType**

19 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

<span id="page-19-0"></span>**8.2.10 I2C\_NumberOfDataType**

*Name* I2C\_NumberOfDataType (draft)

<span id="page-19-5"></span>**Tags:** atp.Status=draft

<span id="page-19-3"></span>**[CP\_SWS\_I2C\_00820] Definition of API function I2C\_Init**

<span id="page-19-4"></span>[const I2C\\_ConfigType\\*](#page-14-4) ConfigPtr

20 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

*Parameters (in)* ConfigPtr Pointer to I2C Driver configuration set.

*Upstream requirements:* [SRS\\_BSW\\_00358,](#page-9-2) [SRS\\_BSW\\_00414](#page-9-3)

*Status:* DRAFT

*Kind* Type *Derived from* uint16

*Available via* I2c.h

<span id="page-19-2"></span>**8.3.1 I2C\_Init**

<span id="page-19-1"></span>**8.3 Function definitions**

*Status:* DRAFT

*Service Name* I2C\_Init (draft) *Syntax* void I2C\_Init (

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* I2c.h

)

*Description* This service initializes the I2C Driver.

**Tags:** atp.Status=draft

d

c

d

c

<span id="page-19-6"></span>**[CP\_SWS\_I2C\_00811] Definition of datatype I2C\_NumberOfDataType**

*Description* Type to define the number of data elements to be sent and / or received during a transmission.

<span id="page-20-1"></span>**[CP\_SWS\_I2C\_82002] Initialzation**

*Upstream requirements:* [CP\\_RS\\_I2C\\_00003,](#page-9-4) [CP\\_RS\\_I2C\\_00004,](#page-9-5) [CP\\_RS\\_I2C\\_00005,](#page-9-6) [CP\\_RS\\_-](#page-9-7)

• initialize the I2C hardware for each [I2cChannel](#page-40-1) using the [I2cHwUnitBaseAddress](#page-41-0) and configure the [I2cBaudRate](#page-41-1) accordingly.

A re-initialization of an I2C Driver by executing the [I2C\\_Init](#page-19-4) function requires a deini-

dThe function [I2C\\_DeInit](#page-20-4) shall de-initialize the I2C peripheral(s) into a state such as

21 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

• set the Sequences result to I2C\_SEQ\_OK for each [I2cSequence](#page-44-1).

[SRS\\_SPAL\\_12125](#page-10-1)

<span id="page-20-2"></span>**[CP\_SWS\_I2C\_00821] Definition of API function I2C\_DeInit**

tialization before by executing an [I2C\\_DeInit](#page-20-4).

[I2C\\_00017,](#page-9-7) [SRS\\_BSW\\_00405,](#page-9-8) [SRS\\_BSW\\_00101,](#page-9-9) [SRS\\_SPAL\\_12057,](#page-10-0)

*Status:* DRAFT

dThe function [I2C\\_Init](#page-19-4) shall

c

d

c

<span id="page-20-0"></span>**8.3.2 I2C\_DeInit**

*Status:* DRAFT

*Service Name* I2C\_DeInit (draft) *Syntax* void I2C\_DeInit (

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x1

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* I2c.h

Power On Reset .c

*Upstream requirements:* [SRS\\_BSW\\_00336](#page-9-10)

<span id="page-20-4"></span>void )

*Description* This service de-initializes the I2C Driver.

<span id="page-20-3"></span>**[CP\_SWS\_I2C\_82105] Deinitialization**

*Upstream requirements:* [SRS\\_SPAL\\_12057](#page-10-0)

*Status:* DRAFT

**Tags:** atp.Status=draft

<span id="page-21-2"></span>**[CP\_SWS\_I2C\_82108] Development Error Detection**

<span id="page-21-1"></span>**[CP\_SWS\_I2C\_00822] Definition of API function I2C\_SetupEB**

<span id="page-21-3"></span>[I2C\\_JobType](#page-18-2) JobId,

[I2C\\_AddressType](#page-15-2) NodeAddress,

[I2C\\_DataConstPtrType\\*](#page-16-2) TxDataBufferPtr, [I2C\\_DataPtrType\\*](#page-16-3) RxDataBufferPtr, [I2C\\_NumberOfDataType](#page-19-5) Length

<span id="page-21-7"></span>JobId Job to be used in the transmission.

*Description* Service to setup the buffers and the length of data for the EB I2C Driver Job specified.

22 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

<span id="page-21-5"></span>node address. TxDataBufferPtr Pointer to the TX transmission data location. RxDataBufferPtr Pointer to the RX transmission data location.

<span id="page-21-6"></span>NodeAddress Any other value then zero will override the statically configured

<span id="page-21-8"></span>Length Length (number of data elements) of the data to be transmitted

E\_NOT\_OK: Request rejected.

<span id="page-21-4"></span>from TxDataBufferPtr and/or received from RxDataBufferPtr.

dIf development error detection is enabled ([I2cDevErrorDetect](#page-38-1) == True), the function [I2C\\_DeInit](#page-20-4) shall raise the development error [I2C\\_E\\_UNINIT](#page-11-4) if the driver is not

*Status:* DRAFT

*Status:* DRAFT

*Service ID [hex]* 0x2

*Parameters (inout)* None *Parameters (out)* None

*Available via* I2c.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [CP\\_RS\\_I2C\\_00002](#page-9-11)

*Syntax* Std\_ReturnType I2C\_SetupEB (

*Return value* Std\_ReturnType E\_OK: Success.

**Tags:** atp.Status=draft

)

*Service Name* I2C\_SetupEB (draft)

initialzed.c

d

c

<span id="page-21-0"></span>**8.3.3 I2C\_SetupEB**

*Upstream requirements:* [SRS\\_SPAL\\_12057](#page-10-0)

<span id="page-22-0"></span>**[CP\_SWS\_I2C\_00101] Development Error Detection**

dIf development error detection is enabled ([I2cDevErrorDetect](#page-38-1) == True), the function [I2C\\_SetupEB](#page-21-3) shall raise the development error [I2C\\_E\\_PARAM\\_POINTER](#page-11-5) if:

dWhen the function [I2C\\_SetupEB](#page-21-3) is called with the parameter [RxDataBufferPtr](#page-21-4) being a NULL pointer, the according transmission(s) (triggered by [I2C\\_AsyncTrans](#page-23-4)[mit](#page-23-4) or [I2C\\_SyncTransmit](#page-25-4)) shall be a write operation on the I2C bus, otherwise parameter [TxDataBufferPtr](#page-21-5) being a NULL pointer, the according transmission shall

dWhen the function [I2C\\_SetupEB](#page-21-3) is called with the parameter [TxDataBufferPtr](#page-21-5) being a NULL pointer, the according listening(s) (triggered by [I2C\\_StartListening](#page-29-5))

dWhen the function [I2C\\_SetupEB](#page-21-3) is called with the parameter [RxDataBufferPtr](#page-21-4) being a NULL pointer, the according listening(s) (triggered by [I2C\\_StartListening](#page-29-5))

dWhen the function [I2C\\_SetupEB](#page-21-3) is called with the parameter [NodeAddress](#page-21-6) set to

23 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

• [RxDataBufferPtr](#page-21-4) and [TxDataBufferPtr](#page-21-5) are both NULL pointer

<span id="page-22-1"></span>**[CP\_SWS\_I2C\_00102] Buffer Pointer Setup EB - [Controller](#page-5-2) mode**

<span id="page-22-3"></span>**[CP\_SWS\_I2C\_00105] Buffer Pointer Setup EB - [Target](#page-5-1) mode**

<span id="page-22-4"></span>**[CP\_SWS\_I2C\_00106] Buffer Pointer Setup EB - [Target](#page-5-1) mode**

<span id="page-22-2"></span>**[CP\_SWS\_I2C\_00103] Node Address override Setup EB**

the node address given by the parameter [NodeAddress](#page-21-6)

the configured node address [I2cDeviceAddress](#page-43-1)

• [RxDataBufferPtr](#page-21-4) and [TxDataBufferPtr](#page-21-5) are both not NULL pointer

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

• other than zero

• zero

be a read operation.c

*Upstream requirements:* [CP\\_RS\\_I2C\\_00002](#page-9-11)

*Upstream requirements:* [CP\\_RS\\_I2C\\_00002](#page-9-11)

shall be a read operation on the I2C bus.c

*Upstream requirements:* [CP\\_RS\\_I2C\\_00002](#page-9-11)

shall be a write operation on the I2C bus.c

*Upstream requirements:* [CP\\_RS\\_I2C\\_00002](#page-9-11)

c

*Upstream requirements:* [CP\\_RS\\_I2C\\_00002](#page-9-11)

shall be used in the according transmission(s) (triggered by [I2C\\_AsyncTransmit](#page-23-4) or

dIf development error detection is enabled ([I2cDevErrorDetect](#page-38-1) == True), the function [I2C\\_SetupEB](#page-21-3) shall raise the development error [I2C\\_E\\_PARAM\\_JOB](#page-11-6) if [JobId](#page-21-7) is

<span id="page-23-2"></span>**[CP\_SWS\_I2C\_00823] Definition of API function I2C\_AsyncTransmit**

<span id="page-23-4"></span>[I2C\\_SequenceType](#page-18-3) SequenceId

*Parameters (in)* SequenceId Sequence used for data exchange.

the asynchronous operation has finished.

*Upstream requirements:* [CP\\_RS\\_I2C\\_00017,](#page-9-7) [CP\\_RS\\_I2C\\_00006,](#page-9-12) [CP\\_RS\\_I2C\\_00007](#page-9-13)

*Description* The service conducts an asynchronous data transmission according to the parameters

dWhen the function [I2C\\_AsyncTransmit](#page-23-4) is called and no other Sequence on the same [I2cChannel](#page-40-1) is in state I2C\_SEQ\_PENDING, the I2C Driver shall take over the given parameter set by [I2C\\_SetupEB](#page-21-3), initiate a transmission of [Length](#page-21-8) bytes, set the

24 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

E\_NOT\_OK: Request rejected.

provided to the I2c\_SetupEB() service. The callback I2c\_SeqEndNotification() is called, when

[I2C\\_SyncTransmit](#page-25-4)).c

*Status:* DRAFT

<span id="page-23-0"></span>**8.3.4 I2C\_AsyncTransmit**

*Status:* DRAFT

*Service ID [hex]* 0x3

*Parameters (inout)* None *Parameters (out)* None

*Available via* I2c.h

*Status:* DRAFT

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service Name* I2C\_AsyncTransmit (draft)

<span id="page-23-5"></span>)

*Syntax* Std\_ReturnType I2C\_AsyncTransmit (

*Return value* Std\_ReturnType E\_OK: Success.

**Tags:** atp.Status=draft

<span id="page-23-3"></span>**[CP\_SWS\_I2C\_82303] No transmission is ongoing**

*Upstream requirements:* [CP\\_RS\\_I2C\\_00007,](#page-9-13) [CP\\_RS\\_I2C\\_00017](#page-9-7)

sequence result to I2C\_SEQ\_PENDING and return E\_OK.c

d

c

*Upstream requirements:* [CP\\_RS\\_I2C\\_00002](#page-9-11)

invalid (i.e. is not configured in [I2cJobId](#page-44-2)).c

<span id="page-23-1"></span>**[CP\_SWS\_I2C\_00104] Development Error Detection**

<span id="page-24-0"></span>**[CP\_SWS\_I2C\_82304] Another transmission is ongoing**

the request, set the state I2C\_SEQ\_QUEUED, and return E\_OK.c

<span id="page-24-2"></span>**[CP\_SWS\_I2C\_82305] The same transmission is ongoing**

*Upstream requirements:* [CP\\_RS\\_I2C\\_00007,](#page-9-13) [SRS\\_SPAL\\_00157](#page-9-14)

• I2C\_SEQ\_NACK, if a NACK message was recived

• I2C\_SEQ\_OK, if everything was successfully executed.

<span id="page-24-1"></span>**[CP\_SWS\_I2C\_82308] Continuation with Queued Elements**

[I2C\\_00006](#page-9-12)

• I2C\_SEQ\_FAILED, if any failure occured

*Upstream requirements:* [CP\\_RS\\_I2C\\_00007,](#page-9-13) [CP\\_RS\\_I2C\\_00017,](#page-9-7) [CP\\_RS\\_I2C\\_00006](#page-9-12)

dWhen the function [I2C\\_AsyncTransmit](#page-23-4) is called and any other Sequence on the same [I2cChannel](#page-40-1) is in state I2C\_SEQ\_PENDING, the I2C Driver shall queue in FIFO

dWhen the function [I2C\\_AsyncTransmit](#page-23-4) is called and the requested Sequence is already in state I2C\_SEQ\_PENDING, the I2C Driver shall not take this new request

dIf the [I2cSequence](#page-44-1) consisting of multiple Jobs ([I2cAssignedJob](#page-46-1)), the function [I2C\\_AsyncTransmit](#page-23-4) shall transmit from the first Job up to the last Job in the Sequence. After the last job is executed or if any error occured, the I2C driver shall set

and afterwards invoke the sequence notification callback function [I2C\\_SeqEndNoti-](#page-33-2)

*Upstream requirements:* [CP\\_RS\\_I2C\\_00007,](#page-9-13) [SRS\\_SPAL\\_00157,](#page-9-14) [CP\\_RS\\_I2C\\_00017,](#page-9-7) [CP\\_RS\\_-](#page-9-12)

dAfter the last job is executed and FIFO queue is not empty (i.e. any other Sequence on the same [I2cChannel](#page-40-1) is in state I2C\_SEQ\_QUEUED), the I2C driver shall transmit the next FIFO element similar to [\[CP\\_SWS\\_I2C\\_82303\]](#page-23-3) and remove this element from

25 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

into account. In that case, the function shall return with value E\_NOT\_OK.c

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [CP\\_RS\\_I2C\\_00007](#page-9-13)

<span id="page-24-3"></span>**[CP\_SWS\_I2C\_82307] Multiple Jobs**

*Status:* DRAFT

*Status:* DRAFT

the state to

[fication](#page-33-2).

the queue.c

c

<span id="page-25-2"></span>**[CP\_SWS\_I2C\_82309] Development Error Detection**

<span id="page-25-1"></span>**[CP\_SWS\_I2C\_00310] Development Error Detection**

dIf development error detection is enabled ([I2cDevErrorDetect](#page-38-1) == True), the function [I2C\\_AsyncTransmit](#page-23-4) shall raise the development error [I2C\\_E\\_PARAM\\_SE-](#page-11-7)[QUENCE](#page-11-7) if the function [I2C\\_SetupEB](#page-21-3) is a not called once in advance for all Jobs

Note: [I2C\\_SetupEB](#page-21-3) does not need to be called every time before a call to [I2C\\_-](#page-23-4) [AsyncTransmit](#page-23-4), e.g. if the EB parameter have not changed a single call of [I2C\\_-](#page-21-3)

dIf development error detection is enabled ([I2cDevErrorDetect](#page-38-1) == True), the function [I2C\\_AsyncTransmit](#page-23-4) shall raise the development error [I2C\\_E\\_PARAM\\_SE-](#page-11-7)

[QUENCE](#page-11-7) if [SequenceId](#page-23-5) is invalid (i.e. is not configured in [I2cSequenceId](#page-45-0)).c

<span id="page-25-3"></span>**[CP\_SWS\_I2C\_00824] Definition of API function I2C\_SyncTransmit**

<span id="page-25-4"></span>[I2C\\_SequenceType](#page-18-3) SequenceId

*Parameters (in)* SequenceId Sequence used for data exchange.

*Return value* Std\_ReturnType E\_OK: Success. E\_NOT\_OK: Request rejected.

provided to the I2c\_SetupEB() service.

**Tags:** atp.Status=draft

*Description* This service sends or receives data using a blocking mechanism according to the parameters

26 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

*Upstream requirements:* [CP\\_RS\\_I2C\\_00017,](#page-9-7) [CP\\_RS\\_I2C\\_00008](#page-9-15)

*Syntax* Std\_ReturnType I2C\_SyncTransmit (

*Status:* DRAFT

*Status:* DRAFT

<span id="page-25-0"></span>**8.3.5 I2C\_SyncTransmit**

*Service ID [hex]* 0x4

*Parameters (inout)* None *Parameters (out)* None

*Available via* I2c.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

c

*Status:* DRAFT

*Service Name* I2C\_SyncTransmit (draft)

<span id="page-25-5"></span>)

*Upstream requirements:* [CP\\_RS\\_I2C\\_00007](#page-9-13)

in the Sequence.c

[SetupEB](#page-21-3) is enough.

*Upstream requirements:* [CP\\_RS\\_I2C\\_00007](#page-9-13)

<span id="page-26-1"></span>**[CP\_SWS\_I2C\_82403] No transmission is ongoing**

*Upstream requirements:* [CP\\_RS\\_I2C\\_00008,](#page-9-15) [CP\\_RS\\_I2C\\_00017](#page-9-7)

<span id="page-26-2"></span>**[CP\_SWS\_I2C\_82404] Another transmission is ongoing**

*Upstream requirements:* [CP\\_RS\\_I2C\\_00008,](#page-9-15) [CP\\_RS\\_I2C\\_00017](#page-9-7)

*Upstream requirements:* [CP\\_RS\\_I2C\\_00008,](#page-9-15) [SRS\\_SPAL\\_00157](#page-9-14)

<span id="page-26-4"></span>**[CP\_SWS\_I2C\_82409] Development Error Detection**

<span id="page-26-0"></span>**[CP\_SWS\_I2C\_00410] Development Error Detection**

quence. After the last job is executed, I2C driver shall return E\_OK.c

shall reject the request and return E\_NOT\_OK.c

<span id="page-26-3"></span>**[CP\_SWS\_I2C\_82407] Multiple Jobs**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [CP\\_RS\\_I2C\\_00008](#page-9-15)

the Sequence.c

[SetupEB](#page-21-3) is enough.

*Upstream requirements:* [CP\\_RS\\_I2C\\_00008](#page-9-15)

set the sequence result to I2C\_SEQ\_PENDING and return E\_OK.c

dWhen the function [I2C\\_SyncTransmit](#page-25-4) is called and no other Sequence on the same [I2cChannel](#page-40-1) is in state I2C\_SEQ\_PENDING, the I2C Driver shall take over the given parameter set by [I2C\\_SetupEB](#page-21-3), initiate a transmission of [Length](#page-21-8) bytes,

dWhen the function [I2C\\_SyncTransmit](#page-25-4) is called and any other asynchronous Sequence on the same [I2cChannel](#page-40-1) is in state I2C\_SEQ\_PENDING, the I2C Driver

dIf the [I2cSequence](#page-44-1) consisting of multiple Jobs ([I2cAssignedJob](#page-46-1)), the function [I2C\\_SyncTransmit](#page-25-4) shall transmit from the first Job up to the last Job in the Se-

dIf development error detection is enabled ([I2cDevErrorDetect](#page-38-1) == True), the function [I2C\\_SyncTransmit](#page-25-4) shall raise the development error [I2C\\_E\\_PARAM\\_SE-](#page-11-7)[QUENCE](#page-11-7) if the function [I2C\\_SetupEB](#page-21-3) is a not called once in advance for all Jobs in

Note: [I2C\\_SetupEB](#page-21-3) does not need to be called every time before a call to [I2C\\_-](#page-25-4) [SyncTransmit](#page-25-4), e.g. if the EB parameter have not changed a single call of [I2C\\_-](#page-21-3)

dIf development error detection is enabled ([I2cDevErrorDetect](#page-38-1) == True), the function [I2C\\_SyncTransmit](#page-25-4) shall raise the development error [I2C\\_E\\_PARAM\\_SE-](#page-11-7)

27 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

[QUENCE](#page-11-7) if [SequenceId](#page-25-5) is invalid (i.e. is not configured in [I2cSequenceId](#page-45-0)).c

*Status:* DRAFT

*Status:* DRAFT

<span id="page-27-0"></span>**8.3.6 I2C\_GetVersionInfo**

*Service Name* I2C\_GetVersionInfo (draft) *Syntax* void I2C\_GetVersionInfo (

<span id="page-27-5"></span>)

*Status:* DRAFT

*Service ID [hex]* 0x7

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* I2c.h

*Status:* DRAFT

<span id="page-27-1"></span>**8.3.7 I2C\_GetSequenceResult**

*Status:* DRAFT

*Service ID [hex]* 0x9

*Service Name* I2C\_GetSequenceResult (draft)

)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-9-16)

*Sync/Async* Synchronous *Reentrancy* Reentrant

d

c

d

<span id="page-27-7"></span>**[CP\_SWS\_I2C\_00827] Definition of API function I2C\_GetVersionInfo**

<span id="page-27-4"></span>Std\_VersionInfoType\* VersionInfo

*Description* This service returns the version information of this module. **Tags:** atp.Status=draft

<span id="page-27-3"></span>**[CP\_SWS\_I2C\_82601] Development Error Detection**

[POINTER](#page-11-5) if the parameter [VersionInfo](#page-27-5) is a NULL pointer.c

*Upstream requirements:* [CP\\_RS\\_I2C\\_00007,](#page-9-13) [CP\\_RS\\_I2C\\_00012](#page-9-1)

*Syntax* [I2C\\_SequenceResultType](#page-17-2) I2C\_GetSequenceResult ( [I2C\\_SequenceType](#page-18-3) SequenceId

*Parameters (in)* VersionInfo Pointer to where to store the version information of this module.

dIf development error detection is enabled ([I2cDevErrorDetect](#page-38-1) == True), the function [I2C\\_GetVersionInfo](#page-27-4) shall raise the development error [I2C\\_E\\_PARAM\\_-](#page-11-5)

<span id="page-27-2"></span>**[CP\_SWS\_I2C\_00828] Definition of API function I2C\_GetSequenceResult**

<span id="page-27-6"></span>5

28 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

<span id="page-28-2"></span>4

• [I2C\\_SEQ\\_OK](#page-17-3) when the current transmission of the Sequence has been finished

• [I2C\\_SEQ\\_PENDING](#page-17-4) when the I2C Driver is performing an I2C Sequence.

• [I2C\\_SEQ\\_FAILED](#page-17-5) when the curent transmission of the Sequence has failed.

• [I2C\\_SEQ\\_QUEUED](#page-17-7) when an I2C Sequence is queued and waiting to be transmit-

dIf development error detection is enabled ([I2cDevErrorDetect](#page-38-1) == True), the function [I2C\\_GetSequenceResult](#page-27-6) shall raise the development error [I2C\\_E\\_PARAM\\_-](#page-11-7) [SEQUENCE](#page-11-7) if [SequenceId](#page-28-2) is invalid (i.e. is not configured in [I2cSequenceId](#page-45-0)).c

29 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* I2c.h

successfully.

ted.

c

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [CP\\_RS\\_I2C\\_00007](#page-9-13)

c

*Parameters (in)* SequenceId Sequence to query.

*Return value* [I2C\\_SequenceResultType](#page-17-2) Return the current status

**Tags:** atp.Status=draft

*Upstream requirements:* [CP\\_RS\\_I2C\\_00006,](#page-9-12) [CP\\_RS\\_I2C\\_00007](#page-9-13)

• [I2C\\_SEQ\\_NACK](#page-17-6) a NACK signal was encountered.

<span id="page-28-1"></span>**[CP\_SWS\_I2C\_80702] Development Error Detection**

d[I2C\\_GetSequenceResult](#page-27-6) function shall return

<span id="page-28-0"></span>**[CP\_SWS\_I2C\_80701] Sequence Result**

*Description* This service returns the current status of the given SequenceId.

<span id="page-29-0"></span>**8.3.8 I2C\_StartListening**

*Status:* DRAFT

*Service ID [hex]* 0x0A *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* I2c.h

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

shall return E\_NOT\_OK.c

d

c

*Upstream requirements:* [CP\\_RS\\_I2C\\_00015](#page-9-17)

*Service Name* I2C\_StartListening (draft)

)

*Syntax* Std\_ReturnType I2C\_StartListening (

<span id="page-29-1"></span>**[CP\_SWS\_I2C\_00835] Definition of API function I2C\_StartListening**

<span id="page-29-5"></span>[I2C\\_SequenceType](#page-18-3) SequenceId

*Parameters (in)* SequenceId Sequence used for data exchange.

**Tags:** atp.Status=draft

<span id="page-29-2"></span>**[CP\_SWS\_I2C\_80801] No listening is ongoing**

<span id="page-29-3"></span>**[CP\_SWS\_I2C\_80802] Driver is in listening mode**

*Upstream requirements:* [CP\\_RS\\_I2C\\_00015,](#page-9-17) [CP\\_RS\\_I2C\\_00017](#page-9-7)

*Upstream requirements:* [CP\\_RS\\_I2C\\_00015,](#page-9-17) [SRS\\_SPAL\\_00157](#page-9-14)

*Upstream requirements:* [CP\\_RS\\_I2C\\_00015](#page-9-17)

I2C\_SEQ\_PENDING and return E\_OK.c

<span id="page-29-4"></span>**[CP\_SWS\_I2C\_80806] Message received**

*Return value* Std\_ReturnType E\_OK: Success. E\_NOT\_OK: Request rejected.

*Description* Makes a target channel available for processing requests (addressing). When called, the target channel becomes available for starting incoming or outgoing transfers.

dWhen the function [I2C\\_StartListening](#page-29-5) is called the I2C Driver shall take over the given parameter set by [I2C\\_SetupEB](#page-21-3), initiate a listening, set the sequence result to

dWhen the function [I2C\\_StartListening](#page-29-5) is called and the driver is already in state listening (i.e. in state I2C\_SEQ\_PENDING) on the same [I2cChannel](#page-40-1), the I2C Driver

dIn case the received message is a read message, the I2C driver shall copy the data into the corresponding [RxDataBufferPtr](#page-21-4). In case of write message the I2C driver

30 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

shall copy the data from the [TxDataBufferPtr](#page-21-5) into the response message.c

<span id="page-30-0"></span>**[CP\_SWS\_I2C\_80803] Last Message or any error received**

dIf the last message of the sequence or any error is received after setting the driver into listening mode (i.e. call of [I2C\\_StartListening](#page-29-5)), I2C driver shall set the Sequence

and afterwards invoke the sequence notification callback function [I2C\\_SeqEndNoti-](#page-33-2)

dIf development error detection is enabled ([I2cDevErrorDetect](#page-38-1) == True), the function [I2C\\_StartListening](#page-29-5) shall raise the development error [I2C\\_E\\_PARAM\\_SE-](#page-11-7)[QUENCE](#page-11-7) if the function [I2C\\_SetupEB](#page-21-3) is a not called once in advance for all Jobs

Note: [I2C\\_SetupEB](#page-21-3) does not need to be called every time before a call to [I2C\\_-](#page-25-4) [SyncTransmit](#page-25-4), e.g. if the EB parameter have not changed a single call of [I2C\\_-](#page-21-3)

dIf development error detection is enabled ([I2cDevErrorDetect](#page-38-1) == True), the function [I2C\\_StartListening](#page-29-5) shall raise the development error [I2C\\_E\\_WRONG\\_CON-](#page-11-8)

dThe function [I2C\\_StartListening](#page-29-5) shall report the runtime error [I2C\\_E\\_WRONG\\_-](#page-12-9)

31 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

[DITION](#page-11-8) if [I2cHwUnitMode](#page-42-0) is NOT set to [I2C\\_HW\\_UNIT\\_MODE\\_TARGET](#page-42-1).c

*Upstream requirements:* [CP\\_RS\\_I2C\\_00015,](#page-9-17) [SRS\\_SPAL\\_00157](#page-9-14)

• I2C\_SEQ\_NACK, if a NACK message was recived

<span id="page-30-3"></span>**[CP\_SWS\_I2C\_82806] Development Error Detection**

<span id="page-30-1"></span>**[CP\_SWS\_I2C\_80804] Development Error Detection**

<span id="page-30-2"></span>**[CP\_SWS\_I2C\_80805] I2C\_E\_WRONG\_MODE**

[MODE](#page-12-9) if [I2cTargetListening](#page-42-2) is NOT set.c

*Upstream requirements:* [CP\\_RS\\_I2C\\_00015,](#page-9-17) [CP\\_RS\\_I2C\\_00017](#page-9-7)

*Upstream requirements:* [CP\\_RS\\_I2C\\_00015,](#page-9-17) [CP\\_RS\\_I2C\\_00017](#page-9-7)

• I2C\_SEQ\_OK, if everything was successfully recived.

• I2C\_SEQ\_FAILED, if any failure occured

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [CP\\_RS\\_I2C\\_00015](#page-9-17)

state to

[fication](#page-33-2).c

in the Sequence.c

[SetupEB](#page-21-3) is enough.

<span id="page-31-0"></span>**8.4 Callback notifications**

<span id="page-31-1"></span>**8.5 Scheduled functions**

*Service Name* I2C\_MainFunction (draft) *Syntax* void I2C\_MainFunction ( void )

**Tags:** atp.Status=draft

<span id="page-31-6"></span>**[CP\_SWS\_I2C\_80901] Permanent listening ([Target](#page-5-1) Mode)**

In this chapter all interfaces required from other modules are listed.

The I2C Driver module requires some interfaces to fulfill its core functionality.

32 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

<span id="page-31-2"></span>**8.5.1 I2C\_MainFunction**

*Service ID [hex]* 0x10

*Available via* I2c.h

<span id="page-31-3"></span>**8.6 Expected interfaces**

<span id="page-31-4"></span>**8.6.1 Mandatory interfaces**

*Status:* DRAFT

*Status:* DRAFT

d

c

This chapter lists all functions provided by the I2C module to lower layer modules. The I2C Driver module belongs to the lowest layer of AUTOSAR Software Architecture

hence this module specification has not identified any callback functions.

<span id="page-31-5"></span>**[CP\_SWS\_I2C\_00834] Definition of scheduled function I2C\_MainFunction**

*Description* Makes a target channel available for processing requests (addressing). When called, the target channel becomes available for starting incoming or outgoing transfers.

dIf [I2cTargetListening](#page-42-2) is set, the I2C driver shall listen permanently for new message after the function [I2C\\_SetupEB](#page-21-3) is called. For each received message the sequence notification callback function [I2C\\_SeqEndNotification](#page-33-2) shall be invoked.c

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

been configured then this callout shall be called.

<span id="page-32-3"></span>**[CP\_SWS\_I2C\_00831] Definition of mandatory interfaces required by module I2C**

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-32-2"></span>**[CP\_SWS\_I2C\_00830] Definition of optional interfaces requested by module I2C**

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

33 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

*API Function Header File Description*

*API Function Header File Description*

*Status:* DRAFT

There are no mandatory interfaces.

<span id="page-32-0"></span>**8.6.2 Optional interfaces**

of the I2C Driver module.

<span id="page-32-1"></span>**8.6.3 Configurable interfaces**

are not fixed because they are configurable.

*Status:* DRAFT

d

c

d

c

<span id="page-33-0"></span>**8.6.3.1 I2C\_SeqEndNotification**

*Status:* DRAFT

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* I2c\_Externals.h

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Upstream requirements:* [CP\\_RS\\_I2C\\_00007](#page-9-13)

*Service Name* (\*I2C\_SeqEndNotification) (draft)

)

*Syntax* void (\*I2C\_SeqEndNotification) (

*Parameters (in)* SequenceId Sequence which is finished.

has been finished. **Tags:** atp.Status=draft

<span id="page-33-2"></span>[I2C\\_SequenceType](#page-18-3) SequenceId, [I2C\\_SequenceResultType](#page-17-2) Result

**tion)**

d

c

<span id="page-33-1"></span>**[CP\_SWS\_I2C\_00832] Definition of configurable interface (\*I2C\_SeqEndNotifica-**

Result Status of currently executed sequence.

*Description* Callback routine provided by the user for each Sequence to notify the caller that a Sequence

Note: This routine might be called on interrupt level, depending on the calling function.

34 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

<span id="page-34-0"></span>**9 Sequence diagrams**

<span id="page-34-1"></span>**9.1 SetupEB/ AsyncTransmit**

ized and at the end again de-initialized.

<span id="page-34-2"></span>**9.2 SetupEB/ SyncTransmit**

ized and at the end again de-initialized.

The following sequence diagram shows an example of the process of [I2C\\_Setu](#page-21-3)[pEB](#page-21-3)/[I2C\\_AsyncTransmit](#page-23-4) calls for one Sequence transmission composed of 3 Jobs. Write or Read accesses are "User Dependant". In the beginning the module is initial-

**Figure 9.1: SetupEB/ AsyncTransmit**

The following sequence diagram shows an example of the process of [I2C\\_SetupEB](#page-21-3)[/](#page-25-4) [I2C\\_SyncTransmit](#page-25-4) calls for two Sequence transmissions composed of 2 Jobs each. Write or Read accesses are "User Dependant". In the beginning the module is initial-

35 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

**Figure 9.2: SetupEB/ SyncTransmit**

The following sequence diagram shows an example of the process of [I2C\\_Setu](#page-21-3)[pEB](#page-21-3)/[I2C\\_StartListening](#page-29-5) calls for Sequence receptions composed of 3 Jobs each. Write or Read accesses are "User Dependant". In the beginning the module is initial-

36 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

<span id="page-35-0"></span>**9.3 SetupEB/ StartListening**

ized and at the end again de-initialized.

**Figure 9.3: SetupEB/ StartListening**

37 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

<span id="page-37-0"></span>**10 Configuration specification**

<span id="page-37-1"></span>**10.1 How to read this chapter**

I2C driver.

<span id="page-37-3"></span>**10.2.1 I2C**

d

c

*Status:* DRAFT

**Included Containers**

**Module Name** I2c

**Post-Build Variant Support** true

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-37-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-37-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[2\]](#page-6-5).

The following chapters summarize all configuration parameters. The detailed meanings of the parameters describe Chapter [7](#page-11-0) and Chapter [8.](#page-14-0) Further hardware/ implementa-

intend to leave Chapter [10.1](#page-37-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-46-0) specifies published information of the module I2C driver.

<span id="page-37-2"></span>**10.2 Containers and configuration parameters**

tion specific parameters can be added if necessary.

<span id="page-37-5"></span>**[ECUC\_I2c\_00001] Definition of EcucModuleDef I2c**

**Description** Configuration of the I2c (Inter-Integrated Circuit) module.

[I2cConfigSet](#page-39-1) 1..\* The base for a multiple configuration set.

[I2cGeneral](#page-38-2) 1 General configuration parameters of the I2c.

<span id="page-37-4"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

38 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

<span id="page-38-0"></span>**10.2.2 I2CGeneral**

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Container Name** I2cGeneral **Parent Container** [I2c](#page-37-4)

**Parameter Name** I2cDevErrorDetect **Parent Container** [I2cGeneral](#page-38-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency**

**Default value** false **Post-Build Variant Value** false

**Description** General configuration parameters of the I2c.

<span id="page-38-2"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[I2cDevErrorDetect](#page-38-1) 1 [\[ECUC\\_I2c\\_00004\]](#page-38-3) [I2cVersionInfoApi](#page-39-2) 1 [\[ECUC\\_I2c\\_00005\]](#page-39-3)

<span id="page-38-3"></span>**[ECUC\_I2c\_00004] Definition of EcucBooleanParamDef I2cDevErrorDetect**

**Description** This parameter switches the Development Error Detection and Notification ON or OFF. • True: Development error detection is enabled. • False: Development error detection is disabled.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

39 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

<span id="page-38-1"></span>**Tags:** atp.Status=draft

d

c

d

c

<span id="page-38-4"></span>**[ECUC\_I2c\_00002] Definition of EcucParamConfContainerDef I2cGeneral**

<span id="page-39-3"></span>**[ECUC\_I2c\_00005] Definition of EcucBooleanParamDef I2cVersionInfoApi**

**Description** This parameter enables/disables the function I2c\_GetVersionInfo() to get major, minor

**Pre-compile time** X All Variants

<span id="page-39-2"></span>and patch version information. **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

<span id="page-39-4"></span>**[ECUC\_I2c\_00003] Definition of EcucParamConfContainerDef I2cConfigSet**

**Link time** –

**Post-build time** –

40 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

**Pre-compile time** X All Variants

*Status:* DRAFT

**Parameter Name** I2cVersionInfoApi **Parent Container** [I2cGeneral](#page-38-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

<span id="page-39-0"></span>**10.2.3 I2cConfigSet**

**Container Name** I2cConfigSet

**Description** The base for a multiple configuration set.

<span id="page-39-1"></span>**Tags:** atp.Status=draft

**Parent Container** [I2c](#page-37-4)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

*Status:* DRAFT

**Scope / Dependency**

**Default value** false **Post-Build Variant Value** false

d

c

d

**Included Containers**

<span id="page-40-0"></span>**10.2.4 I2cChannel**

*Status:* DRAFT

**Container Name** I2cChannel **Parent Container** [I2cConfigSet](#page-39-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

d

**Container Name Multiplicity Scope / Dependency**

[I2cChannel](#page-40-1) 1..\* The Hardware specific configuration parameters of the I2c.

[I2cJob](#page-43-2) 1..\* Job specific configuration parameters of the I2c.

[I2cSequence](#page-44-1) 1..\* Sequence specific configuration parameters of the I2c.

<span id="page-40-2"></span>**[ECUC\_I2c\_00008] Definition of EcucParamConfContainerDef I2cChannel**

**Link time** –

**Post-build time** –

41 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

<span id="page-40-1"></span>**Pre-compile time** X All Variants

**Description** The Hardware specific configuration parameters of the I2c. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[I2cBaudRate](#page-41-1) 1 [\[ECUC\\_I2c\\_00014\]](#page-41-2) [I2cHwUnitBaseAddress](#page-41-0) 1 [\[ECUC\\_I2c\\_00015\]](#page-41-3) [I2cHwUnitMode](#page-42-0) 1 [\[ECUC\\_I2c\\_00016\]](#page-42-3) [I2cTargetListening](#page-42-2) 1 [\[ECUC\\_I2c\\_00019\]](#page-42-4)

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-41-2"></span>**[ECUC\_I2c\_00014] Definition of EcucIntegerParamDef I2cBaudRate**

<span id="page-41-1"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

42 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

**Link time** –

**Post-build time** –

<span id="page-41-3"></span>**[ECUC\_I2c\_00015] Definition of EcucIntegerParamDef I2cHwUnitBaseAddress**

*Status:* DRAFT

**Parameter Name** I2cBaudRate **Parent Container** [I2cChannel](#page-40-1)

**Multiplicity** 1

**Default value** 100 **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency**

*Status:* DRAFT

**Description** The baud rate of the bus in kbit/s.

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parameter Name** I2cHwUnitBaseAddress

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Description** The register address of the HW unit.

<span id="page-41-0"></span>**Tags:** atp.Status=draft

**Parent Container** [I2cChannel](#page-40-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency**

d

c

d

c

HW unit will be used in Controller mode

<span id="page-42-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

I2C\_HW\_UNIT\_MODE\_TARGET HW unit will be used in Target mode

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-42-4"></span>**[ECUC\_I2c\_00019] Definition of EcucBooleanParamDef I2cTargetListening**

**Description** This parameter specifies the Target mode, always listening or on demand only.

**Link time** –

**Post-build time** –

43 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

**Pre-compile time** X All Variants

<span id="page-42-2"></span>**Tags:** atp.Status=draft

<span id="page-42-3"></span>**[ECUC\_I2c\_00016] Definition of EcucEnumerationParamDef I2cHwUnitMode**

**Description** Select whether the HW unit will be used in Controller or Target mode.

<span id="page-42-0"></span>**Tags:** atp.Status=draft

<span id="page-42-5"></span>I2C\_HW\_UNIT\_MODE\_ CONTROLLER

*Status:* DRAFT

**Parameter Name** I2cHwUnitMode **Parent Container** [I2cChannel](#page-40-1)

**Type** EcucEnumerationParamDef

**Default value** [I2C\\_HW\\_UNIT\\_MODE\\_CONTROLLER](#page-42-5)

**Multiplicity** 1

**Post-Build Variant Value** false

**Parameter Name** I2cTargetListening **Parent Container** [I2cChannel](#page-40-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency**

*Status:* DRAFT

d

**Range**

c

d

c

<span id="page-43-0"></span>**10.2.5 I2cJob**

*Status:* DRAFT

**Container Name** I2cJob **Parent Container** [I2cConfigSet](#page-39-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** I2cDeviceAddress

**Type** EcucIntegerParamDef

**Parent Container** [I2cJob](#page-43-2)

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency**

**Range** 0 .. 1023 **Default value** 0 **Post-Build Variant Value** false

d

c

d

c

<span id="page-43-4"></span>**[ECUC\_I2c\_00006] Definition of EcucParamConfContainerDef I2cJob**

**Description** Job specific configuration parameters of the I2c.

<span id="page-43-2"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[I2cDeviceAddress](#page-43-1) 1 [\[ECUC\\_I2c\\_00018\]](#page-43-3) [I2cJobId](#page-44-2) 1 [\[ECUC\\_I2c\\_00017\]](#page-44-3)

<span id="page-43-3"></span>**[ECUC\_I2c\_00018] Definition of EcucIntegerParamDef I2cDeviceAddress**

**Description** The address of a Target device which is accessed by the Controller.

**Tags:** atp.Status=draft

<span id="page-43-1"></span>Values bigger than 0x7F (127) lead to Extended Addressing.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

44 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-44-3"></span>**[ECUC\_I2c\_00017] Definition of EcucIntegerParamDef I2cJobId**

<span id="page-44-2"></span>**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-44-4"></span>**[ECUC\_I2c\_00007] Definition of EcucParamConfContainerDef I2cSequence**

**Link time** –

**Post-build time** –

45 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

<span id="page-44-1"></span>**Pre-compile time** X All Variants

**Description** Sequence specific configuration parameters of the I2c. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[I2cEndNotification](#page-45-1) 1 [\[ECUC\\_I2c\\_00009\]](#page-45-2) [I2cSequenceId](#page-45-0) 1 [\[ECUC\\_I2c\\_00011\]](#page-45-3) [I2cAssignedChannel](#page-46-2) 1 [\[ECUC\\_I2c\\_00012\]](#page-46-3) [I2cAssignedJob](#page-46-1) 1..\* [\[ECUC\\_I2c\\_00010\]](#page-46-4)

**Pre-compile time** X All Variants

*Status:* DRAFT

**Parameter Name** I2cJobId **Parent Container** [I2cJob](#page-43-2)

**Multiplicity** 1

**Value Configuration Class**

<span id="page-44-0"></span>**10.2.6 I2cSequence**

**Container Name** I2cSequence **Parent Container** [I2cConfigSet](#page-39-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Scope / Dependency**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Value** false

**Description** The identifier of a Job.

d

c

d

<span id="page-45-2"></span>**[ECUC\_I2c\_00009] Definition of EcucFunctionNameDef I2cEndNotification**

**Description** The transmission end notification to inform the user that a transmission request has

**Link time** –

**Post-build time** –

<span id="page-45-3"></span>**[ECUC\_I2c\_00011] Definition of EcucIntegerParamDef I2cSequenceId**

<span id="page-45-0"></span>**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

46 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-45-1"></span>been serviced. **Tags:** atp.Status=draft

c

d

c

d

c

*Status:* DRAFT

**Parameter Name** I2cEndNotification **Parent Container** [I2cSequence](#page-44-1)

**Type** EcucFunctionNameDef

**Parameter Name** I2cSequenceId **Parent Container** [I2cSequence](#page-44-1)

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency**

**Range** 0 .. 254 **Default value** 0 **Post-Build Variant Value** false

**Description** The Id of a I2c Sequence.

**Multiplicity** 1

**Default value** – **Regular Expression** –

**Value Configuration Class**

**Scope / Dependency**

*Status:* DRAFT

<span id="page-46-3"></span>**[ECUC\_I2c\_00012] Definition of EcucReferenceDef I2cAssignedChannel**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-46-4"></span>**[ECUC\_I2c\_00010] Definition of EcucReferenceDef I2cAssignedJob**

<span id="page-46-1"></span>**Tags:** atp.Status=draft

**Attributes:** requiresIndex=true

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

47 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

For details refer to the chapter 10.3 "Published Information" in [\[2\]](#page-6-5).

*Status:* DRAFT

**Parameter Name** I2cAssignedChannel **Parent Container** [I2cSequence](#page-44-1)

**Type** Reference to [I2cChannel](#page-40-1)

**Parameter Name** I2cAssignedJob **Parent Container** [I2cSequence](#page-44-1) **Description** Reference to a Job.

**Type** Reference to [I2cJob](#page-43-2)

<span id="page-46-0"></span>**10.3 Published Information**

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

c

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency**

*Status:* DRAFT

**Post-Build Variant Value** false

**Description** References the bus which is assigned to the Job.

<span id="page-46-2"></span>**Tags:** atp.Status=draft

d

c

d

<span id="page-47-0"></span>**A Not applicable requirements**

SRS\_SPAL\_12265 dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_SPAL\_12267, SRS\_SPAL\_12463, SRS\_SPAL\_12068, SRS\_-

48 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

SPAL\_12069, SRS\_SPAL\_12169, SRS\_SPAL\_12064, SRS\_SPAL\_- 12067, SRS\_SPAL\_12077, SRS\_SPAL\_12078, SRS\_SPAL\_12092,

**[CP\_SWS\_I2C\_NA\_00999]** *Status:* DRAFT

<span id="page-48-0"></span>**B Change history of AUTOSAR traceable items**

Development Error Detection

Node Address override Setup EB

Buffer Pointer Setup EB - [Target](#page-5-1) mode

Buffer Pointer Setup EB - [Target](#page-5-1) mode

Definiton of development errors in module I2C

Definiton of runtime errors in module I2C

Development Error Detection

Development Error Detection

Development Error Detection

Error [I2C\\_E\\_FIFO\\_HANDLING](#page-12-5)

Error [I2C\\_E\\_NACK\\_RECEIVED](#page-12-6)

[I2C\\_E\\_ARBITRATION\\_FAILURE](#page-12-7)

Definition of datatype I2C\_ConfigType

Definition of datatype I2C\_AddressType

Definition of datatype I2C\_DataType

Definition of datatype I2C\_DataPtrType

5

49 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

[I2C\\_E\\_BUS\\_FAILURE](#page-12-8)

**TOSAR Release R24-11**

**Number Heading**

[\[CP\\_SWS\\_I2C\\_-](#page-22-0)

[\[CP\\_SWS\\_I2C\\_-](#page-22-1)

[\[CP\\_SWS\\_I2C\\_-](#page-22-2)

[\[CP\\_SWS\\_I2C\\_-](#page-23-1)

[\[CP\\_SWS\\_I2C\\_-](#page-22-3)

[\[CP\\_SWS\\_I2C\\_-](#page-22-4)

[\[CP\\_SWS\\_I2C\\_-](#page-25-1)

[\[CP\\_SWS\\_I2C\\_-](#page-26-0)

[\[CP\\_SWS\\_I2C\\_-](#page-11-9)

[\[CP\\_SWS\\_I2C\\_-](#page-12-10)

[\[CP\\_SWS\\_I2C\\_-](#page-12-1)

[\[CP\\_SWS\\_I2C\\_-](#page-12-2)

[\[CP\\_SWS\\_I2C\\_-](#page-12-3)

[\[CP\\_SWS\\_I2C\\_-](#page-12-4)

[\[CP\\_SWS\\_I2C\\_-](#page-14-5)

[\[CP\\_SWS\\_I2C\\_-](#page-15-3)

[\[CP\\_SWS\\_I2C\\_-](#page-15-4)

[\[CP\\_SWS\\_I2C\\_-](#page-16-4)

[00101\]](#page-22-0)

[00102\]](#page-22-1)

[00103\]](#page-22-2)

[00104\]](#page-23-1)

[00105\]](#page-22-3)

[00106\]](#page-22-4)

[00310\]](#page-25-1)

[00410\]](#page-26-0)

[00700\]](#page-11-9)

[00701\]](#page-12-10)

[00702\]](#page-12-1)

[00703\]](#page-12-2)

[00704\]](#page-12-3)

[00705\]](#page-12-4)

[00801\]](#page-14-5)

[00803\]](#page-15-3)

[00804\]](#page-15-4)

[00805\]](#page-16-4)

<span id="page-48-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-48-1"></span>**B.1 Traceable item history of this document according to AU-**

Buffer Pointer Setup EB - [Controller](#page-5-2) mode

4

Definition of datatype I2C\_DataConstPtrType

Definition of datatype I2C\_HwUnitType

Definition of datatype I2C\_SequenceType

Definition of datatype I2C\_NumberOfDataType

Definition of datatype I2C\_JobType

Definition of API function I2C\_Init

Definition of API function I2C\_DeInit

Definition of API function I2C\_SetupEB

Definition of API function I2C\_AsyncTransmit

Definition of API function I2C\_SyncTransmit

Definition of API function I2C\_GetVersionInfo

Definition of API function I2C\_GetSequenceResult

Definition of imported datatypes of module I2C

Definition of API function I2C\_StartListening

Sequence Result

Development Error Detection

No listening is ongoing

Definition of scheduled function I2C\_MainFunction

5

50 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

Definition of optional interfaces requested by module I2C

Definition of mandatory interfaces required by module I2C

Definition of configurable interface (\*I2C\_SeqEndNotification)

Definition of datatype I2C\_SequenceResultType

**Number Heading**

[\[CP\\_SWS\\_I2C\\_-](#page-16-5)

[\[CP\\_SWS\\_I2C\\_-](#page-17-8)

[\[CP\\_SWS\\_I2C\\_-](#page-17-9)

[\[CP\\_SWS\\_I2C\\_-](#page-18-4)

[\[CP\\_SWS\\_I2C\\_-](#page-18-5)

[\[CP\\_SWS\\_I2C\\_-](#page-19-6)

[\[CP\\_SWS\\_I2C\\_-](#page-19-3)

[\[CP\\_SWS\\_I2C\\_-](#page-20-2)

[\[CP\\_SWS\\_I2C\\_-](#page-21-1)

[\[CP\\_SWS\\_I2C\\_-](#page-23-2)

[\[CP\\_SWS\\_I2C\\_-](#page-25-3)

[\[CP\\_SWS\\_I2C\\_-](#page-27-7)

[\[CP\\_SWS\\_I2C\\_-](#page-27-2)

[\[CP\\_SWS\\_I2C\\_-](#page-32-2)

[\[CP\\_SWS\\_I2C\\_-](#page-32-3)

[\[CP\\_SWS\\_I2C\\_-](#page-33-1)

[\[CP\\_SWS\\_I2C\\_-](#page-14-6)

[\[CP\\_SWS\\_I2C\\_-](#page-31-5)

[\[CP\\_SWS\\_I2C\\_-](#page-29-1)

[\[CP\\_SWS\\_I2C\\_-](#page-28-0)

[\[CP\\_SWS\\_I2C\\_-](#page-28-1)

[\[CP\\_SWS\\_I2C\\_-](#page-29-2)

[00806\]](#page-16-5)

[00807\]](#page-17-8)

[00808\]](#page-17-9)

[00809\]](#page-18-4)

[00810\]](#page-18-5)

[00811\]](#page-19-6)

[00820\]](#page-19-3)

[00821\]](#page-20-2)

[00822\]](#page-21-1)

[00823\]](#page-23-2)

[00824\]](#page-25-3)

[00827\]](#page-27-7)

[00828\]](#page-27-2)

[00830\]](#page-32-2)

[00831\]](#page-32-3)

[00832\]](#page-33-1)

[00833\]](#page-14-6)

[00834\]](#page-31-5)

[00835\]](#page-29-1)

[80701\]](#page-28-0)

[80702\]](#page-28-1)

[80801\]](#page-29-2)

4

Driver is in listening mode

Development Error Detection

I2C\_E\_WRONG\_MODE

Message received

Initialzation

Deinitialization

Multiple Jobs

Multiple Jobs

[\[ECUC\\_I2c\\_00001\]](#page-37-5) Definition of EcucModuleDef I2c

Last Message or any error received

Permanent listening ([Target](#page-5-1) Mode)

Development Error Detection

No transmission is ongoing

Another transmission is ongoing

The same transmission is ongoing

Continuation with Queued Elements

Development Error Detection

No transmission is ongoing

Another transmission is ongoing

Development Error Detection

Development Error Detection

Development Error Detection

[\[ECUC\\_I2c\\_00002\]](#page-38-4) Definition of EcucParamConfContainerDef I2cGeneral

5

51 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

**Number Heading**

[\[CP\\_SWS\\_I2C\\_-](#page-29-3)

[\[CP\\_SWS\\_I2C\\_-](#page-30-0)

[\[CP\\_SWS\\_I2C\\_-](#page-30-1)

[\[CP\\_SWS\\_I2C\\_-](#page-30-2)

[\[CP\\_SWS\\_I2C\\_-](#page-29-4)

[\[CP\\_SWS\\_I2C\\_-](#page-31-6)

[\[CP\\_SWS\\_I2C\\_-](#page-20-1)

[\[CP\\_SWS\\_I2C\\_-](#page-20-3)

[\[CP\\_SWS\\_I2C\\_-](#page-21-2)

[\[CP\\_SWS\\_I2C\\_-](#page-23-3)

[\[CP\\_SWS\\_I2C\\_-](#page-24-0)

[\[CP\\_SWS\\_I2C\\_-](#page-24-2)

[\[CP\\_SWS\\_I2C\\_-](#page-24-3)

[\[CP\\_SWS\\_I2C\\_-](#page-24-1)

[\[CP\\_SWS\\_I2C\\_-](#page-25-2)

[\[CP\\_SWS\\_I2C\\_-](#page-26-1)

[\[CP\\_SWS\\_I2C\\_-](#page-26-2)

[\[CP\\_SWS\\_I2C\\_-](#page-26-3)

[\[CP\\_SWS\\_I2C\\_-](#page-26-4)

[\[CP\\_SWS\\_I2C\\_-](#page-27-3)

[\[CP\\_SWS\\_I2C\\_-](#page-30-3)

[80802\]](#page-29-3)

[80803\]](#page-30-0)

[80804\]](#page-30-1)

[80805\]](#page-30-2)

[80806\]](#page-29-4)

[80901\]](#page-31-6)

[82002\]](#page-20-1)

[82105\]](#page-20-3)

[82108\]](#page-21-2)

[82303\]](#page-23-3)

[82304\]](#page-24-0)

[82305\]](#page-24-2)

[82307\]](#page-24-3)

[82308\]](#page-24-1)

[82309\]](#page-25-2)

[82403\]](#page-26-1)

[82404\]](#page-26-2)

[82407\]](#page-26-3)

[82409\]](#page-26-4)

[82601\]](#page-27-3)

[82806\]](#page-30-3)

4

[\[ECUC\\_I2c\\_00003\]](#page-39-4) Definition of EcucParamConfContainerDef I2cConfigSet [\[ECUC\\_I2c\\_00004\]](#page-38-3) Definition of EcucBooleanParamDef I2cDevErrorDetect [\[ECUC\\_I2c\\_00005\]](#page-39-3) Definition of EcucBooleanParamDef I2cVersionInfoApi [\[ECUC\\_I2c\\_00006\]](#page-43-4) Definition of EcucParamConfContainerDef I2cJob

[\[ECUC\\_I2c\\_00007\]](#page-44-4) Definition of EcucParamConfContainerDef I2cSequence [\[ECUC\\_I2c\\_00008\]](#page-40-2) Definition of EcucParamConfContainerDef I2cChannel [\[ECUC\\_I2c\\_00009\]](#page-45-2) Definition of EcucFunctionNameDef I2cEndNotification

[\[ECUC\\_I2c\\_00015\]](#page-41-3) Definition of EcucIntegerParamDef I2cHwUnitBaseAddress [\[ECUC\\_I2c\\_00016\]](#page-42-3) Definition of EcucEnumerationParamDef I2cHwUnitMode

**Table B.1: Added Specification Items in R24-11**

52 of 52 Document ID 1101: AUTOSAR\_CP\_SWS\_I2CDriver

[\[ECUC\\_I2c\\_00018\]](#page-43-3) Definition of EcucIntegerParamDef I2cDeviceAddress [\[ECUC\\_I2c\\_00019\]](#page-42-4) Definition of EcucBooleanParamDef I2cTargetListening

[\[ECUC\\_I2c\\_00010\]](#page-46-4) Definition of EcucReferenceDef I2cAssignedJob [\[ECUC\\_I2c\\_00011\]](#page-45-3) Definition of EcucIntegerParamDef I2cSequenceId [\[ECUC\\_I2c\\_00012\]](#page-46-3) Definition of EcucReferenceDef I2cAssignedChannel [\[ECUC\\_I2c\\_00014\]](#page-41-2) Definition of EcucIntegerParamDef I2cBaudRate

[\[ECUC\\_I2c\\_00017\]](#page-44-3) Definition of EcucIntegerParamDef I2cJobId

<span id="page-51-0"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-51-1"></span>**B.1.3 Deleted Specification Items in R24-11**

none

none

**Number Heading**