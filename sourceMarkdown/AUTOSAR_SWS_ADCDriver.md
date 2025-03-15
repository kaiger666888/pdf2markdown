Header file structure removed

parameter passing

Editorial changes

runtime errors

Adc\_ReadGroup

Editorial changes

Editorial changes

removed

Tracer'.

updated

Sequence chart and state diagram

Minor modification in API for input

 Runtime error introduced; part of development errors changed into

Exclude delta sigma ADC hardware

from scope of ADC driver Minor modifications in API

Header file structure update

Adc\_SetupResultBuffer and

Variant-Post-Build requirements

 Variant specific requirements for initialization API removed Error classification table update

 DET changed from 'Development Error Tracer' to 'Default Error

AdcGroupId is changed to pre-

compile time value in all variants.

1 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of ADC Driver

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2018-10-31 4.4.0 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 010

**Document Status** Final

**Part of Standard Release** 4.4.0

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

"Common" Published Information

Removed chapter(s) on change

API and configuration parameter

Common Published Information

Adc\_ResultAlignmentType

SWS\_Adc\_00337 reformulation

SWS\_Adc\_00124 version number

Limitation of ranges for AdcPrescale

SWS\_Adc\_00458 introduced , DET

added to support ECU degradation

 Requirement of ADC group status to be available for debugging removed

corrected

concept

removed

ADC444 add

BSW General rework

check correction

and AdcChannelId InstanceId removed ADC324 removed,

for Adc\_GetVersionInfo

ARXML adaptations

Editorial changes

documentation

2 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

Administration

Administration

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

 Limit checking support included; new config parameters added

AdcEnableLimitCheck, AdcChannelLimitCheck, AdcChannelLowLimit, AdcChannelHighLimit and AdcChannelRangeSelect

ADC debug support added.

alignment added.

Legal disclaimer revised

Legal disclaimer revised

Correction of: Table of Content

ADC configurable ADC data buffer

 Min/max values for AdcGroupId, AdcStreamingNumSamples, AdcMaxChannelResolution and AdcChannelResolution added.

introduced.

3 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

New API Adc\_ReadGroup

Adc\_ValueReadGroup

 \*AdcGroupReplacement \*AdcPriorityImplementation \*AdcResultBufferPointer \*AdcEnableQueuing \*AdcReadGroupApi

Adc\_GetStreamLastPointer

New configuration parameter added

 Configuration parameter removed \*ADC\_GRP\_PRIORITY\_IMP\_LEVE

\*ADC\_STREAMING\_BUFFER\_POI

 Priority mechanism improved Type definitions modified and

New state transitions defined

ADC\_STREAM\_COMPLETED

 State based requirements added Sequence charts modified and

ADC buffer access mode example

ADC\_E\_ALREADY\_INITIALIZED

ADC\_E\_PARAM\_CONFIG

ADC\_E\_BUFFER\_UNINIT

introduced Removed API

Modified API

L

NTER

extended

New state

added

extended

New DET's defined

added

\*new DET

\*new DET

\*new DET

State diagrams added

4 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

2007-12-21 3.0.1 AUTOSAR

Part of existing requirments

Added new requirement ID's

Document meta information

 "Advice for users" revised "Revision Information" added

available anymore.

not available anymore.

Removed the "On Demand"

functionality. Related services not

conversion mode. Related services

Removed the "Gated Continuous"

 Removed the distinction between internal and external hardware

 Introduced a priority mechanism for channel groups for allowing channel

interrupt ongoing conversions (can

groups with higher priority to

cover also the "On demand"

 Reworked the "Streaming Access Mode". A dedicated data structure

conversion is now clearly defined.

for the returned values of a

 Conversion values access now allowed only through channel groups (no single channel value available. Related service not

 Document structure adapted to common Release 2.0 SWS

available anymore).

Template.

Initial Release.

Small layout adaptations made

SWS\_Adc\_00321-SWS\_Adc\_00432

reformulated

extended

trigger.

functionality).

5 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

Administration

Administration

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1.14 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

6 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

7 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

1 Introduction and functional overview [................................................................10](#page-9-0) 2 [Acronyms and abbreviations............................................................................11](#page-10-0) 3 Related documentation [....................................................................................12](#page-11-0)

3.1 [Input documents..........................................................................................12](#page-11-1) 3.2 Related specification [...................................................................................12](#page-11-2)

4 [Constraints and assumptions...........................................................................14](#page-13-0)

5 [Dependencies to other modules.......................................................................15](#page-14-0) 6 [Requirements traceability.................................................................................16](#page-15-0) 7 [Functional specification....................................................................................24](#page-23-0)

7.1 [General behavior.........................................................................................24](#page-23-1) 7.1.1 Background & Rationale [.........................................................................24](#page-23-2) 7.1.2 Requirements [.........................................................................................24](#page-23-3) 7.1.3 ADC Buffer Access Mode Example [........................................................32](#page-31-0) 7.2 [Conversion processing and interaction](#page-34-0) .......................................................35 7.2.1 Background & Rationale [.........................................................................35](#page-34-1) 7.2.2 Requirements [.........................................................................................36](#page-35-0) 7.3 State Diagrams [...........................................................................................37](#page-36-0) 7.3.1 [ADC State Diagram for One-Shot/Continuous Group Conversion](#page-36-1) 

[Mode.......................................................................................................37](#page-36-1)

[Conversion Mode....................................................................................38](#page-37-0)

[Trigger Source, Single Access Mode......................................................40](#page-39-0)

Source, Single Access Mode [..................................................................41](#page-40-0)

[Trigger Source, Linear and Circular Streaming Access Mode](#page-41-0) ................42

[Trigger Source, Single Access Mode......................................................43](#page-42-0)

[Trigger Source, Linear and Circular Streaming Access Mode](#page-43-0) ................44

7.3.2 [ADC State Diagram for HW/SW Trigger in One-Shot Group](#page-37-0) 

7.3.5 [ADC State Diagram for One-Shot Conversion, Hardware Trigger](#page-40-0) 

7.3.6 [ADC State Diagram for One-Shot Conversion Mode, Hardware](#page-41-0) 

7.3.7 [ADC State Diagram for Continuous Conversion Mode, Software](#page-42-0) 

7.3.8 [ADC State Diagram for Continuous Conversion Mode, Software](#page-43-0) 

7.4 [Support and management of HW low power states](#page-44-0) ....................................45 7.4.1 [Background.............................................................................................45](#page-44-1) 7.4.2 Requirements [.........................................................................................45](#page-44-2) 7.5 [Version check..............................................................................................47](#page-46-0) 7.5.1 Background & Rationale [.........................................................................47](#page-46-1) 7.6 [Error detection.............................................................................................51](#page-50-0) 7.6.1 [Development Error..................................................................................51](#page-50-1) 7.6.2 Runtime Error [.........................................................................................53](#page-52-0)

7.3.3 [ADC State Diagram for SW Trigger in Continuous Conversion Mode](#page-38-0) ....39 7.3.4 [ADC State Diagram for One-Shot Conversion Mode, Software](#page-39-0) 

4.1 [Limitations...................................................................................................14](#page-13-1) 4.2 [Applicability to car domains.........................................................................14](#page-13-2)

**Table of Contents**

9 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

8.6 Expected Interfaces [....................................................................................92](#page-91-0) 8.6.1 Mandatory Interfaces [..............................................................................92](#page-91-1) 8.6.2 [Optional Interfaces..................................................................................92](#page-91-2) 8.6.3 Configurable interfaces [...........................................................................92](#page-91-3)

9 Sequence diagrams [.........................................................................................95](#page-94-0)

10 Configuration specification [.............................................................................107](#page-106-0)

11 [Not applicable requirements...........................................................................129](#page-128-0)

10.1 How to read this chapter [...........................................................................107](#page-106-1) 10.2 [Configuration and configuration parameters](#page-106-2) .............................................107 10.2.1 [Adc........................................................................................................107](#page-106-3) 10.2.2 [AdcGeneral...........................................................................................108](#page-107-0) 10.2.3 [AdcPowerStateConfig...........................................................................113](#page-112-0) 10.2.4 [AdcConfigSet........................................................................................114](#page-113-0) 10.2.5 AdcChannel [..........................................................................................114](#page-113-1) 10.2.6 [AdcGroup..............................................................................................119](#page-118-0) 10.2.7 AdcHwUnit [............................................................................................125](#page-124-0) 10.3 [Published information................................................................................126](#page-125-0) 10.3.1 [AdcPublishedInformation......................................................................126](#page-125-1) 10.4 Configuration of symbolic names [..............................................................127](#page-126-0)

9.1 Initialization of the ADC Driver [....................................................................95](#page-94-1) 9.2 [De-Initialization of the ADC Driver...............................................................95](#page-94-2) 9.3 [Software triggered One-Shot conversion without notification......................95](#page-94-3) 9.4 [Software triggered continuous conversion with notification.........................97](#page-96-0) 9.5 [Hardware triggered One-Shot conversion with notification](#page-97-0) .........................98 9.6 HW Trigger- One-Shot conversion - [Linear Streaming...............................99](#page-98-0) 9.7 No Priority Mechanism – No Queuing [.......................................................100](#page-99-0) 9.8 No Priority Mechanism – [SW Queuing......................................................101](#page-100-0) 9.9 HW\_SW Priority Mechanism – [SW Queuing.............................................102](#page-101-0) 9.10 HW Priority Mechanism – HW Queuing [....................................................103](#page-102-0) 9.11 HW\_SW Priority Mechanism – [HW/SW Queuing......................................104](#page-103-0)

10 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

<span id="page-9-0"></span>**1 Introduction and functional overview**

are out of scope of this specification.

query the status and result of a conversion.

This specification describes the functionality, API and the configuration of the AUTOSAR Basic Software module ADC Driver. The ADC driver is targeting Successive Approximation ADC Hardware. Delta Sigma ADC conversion use cases

The ADC module initializes and controls the internal Analogue Digital Converter Unit(s) of the microcontroller. It provides services to start and stop a conversion respectively to enable and disable the trigger source for a conversion. Furthermore it provides services to enable and disable a notification mechanism and routines to

The ADC module works on so called ADC Channel Groups, which are build from so called ADC Channels.An ADC Channel Group combines an analogue input pin (ADC Channel), the needed ADC circuitry itself and conversion result register into an entity

that can be individually controlled and accessed via the ADC module.

*Description:*

ADC HW Unit Represents a microcontroller input electronic device that includes all parts necessary to perform an "analogue to digital conversion". ADC Module ADC Basic Software module ADC Driver, abbreviated also with ADC Driver

Software Trigger Software API call that starts the conversion of one ADC channel group or a continuous series of ADC channel group conversions.

> the results are written to the assigned result buffer. A trigger can be a software API call or a hardware event.

Conversion Time Time during which the sampled analogue value is converted into digital

Hardware Trigger ADC internal trigger signal that starts one conversion of an ADC channel group.

channel group conversion after the hardware trigger is detected.

be mapped to the same port pin.

is held in the buffer.

*conversion can be started.* 

Continuous:

representation. Acquisition Time Sample Time + Conversion Time.

(stop).

Sample&Hold and one A/D converter).

ADC Channel Represents a logical ADC entity bound to one port pin. Multiple ADC entities can

A group of ADC channels linked to the same ADC hardware unit (e.g. one

The user of the ADC Driver has to provide a buffer for every group. This buffer can hold multiple samples of the same group channel if streaming access mode is selected. If single access mode is selected one sample of each group channel

ADC hardware trigger are generated internally in the ADC hardware, e.g. based on an ADC timer or a trigger edge signal. The trigger hardware is tightly coupled or integrated in the ADC hardware. No software is required to start the ADC

*Note: If the ADC hardware does not support hardware trigger, a similar behavior can be realized with software trigger in combination with the GPT/ICU driver. E.g. in a GPT timer notification function a software triggered ADC channel group* 

The conversion of an ADC channel group is performed once after a trigger and

The conversions of an ADC channel group are performed continuously after a software API call (start) and the results are written to the assigned result buffer. The conversions themselves are running automatically (hardware/interrupt controlled). The Continuous conversions can be stopped by a software API call

Time during which the analogue value is sampled (e.g. loading the capacitor, …)

The conversion of the whole group is triggered by one trigger source.

11 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Table 1: Acronyms and abbreviations used in this document**

<span id="page-10-0"></span>**2 Acronyms and abbreviations**

API Application Programming Interface

DEM Diagnostic Event Manager DET Default Error Tracer ADC Analogue Digital Converter

MCU Microcontroller Unit

HW Hardware SW Software

*Abbreviation / Acronym:*

ADC Channel

ADC Result Buffer (ADC Streaming Buffer, ADC Stream Buffer)

Conversion Mode One-Shot:

Sampling Time, Sample Time

Group

12 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[13\]](#page-11-3) (SWS

<span id="page-11-0"></span>**3 Related documentation**

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_SWS\_StandardTypes.pdf

AUTOSAR\_TR\_BSWModuleList.pdf

[6] Specification of Default Error Tracer,

AUTOSAR\_SRS\_ADCDriver.pdf

[8] Specification of ECU Configuration,

[9] Layered Software Architecture,

[7] Requirements on ADC Driver,

[5] Specification of Diagnostic Event Manager,

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

[10] Specification of ECU State Manager, AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-11-2"></span>**3.2 Related specification**

[11] Specification of I/O Hardware Abstraction, AUTOSAR\_SWS\_IOHardwareAbstraction.pdf

[12] Basic Software Module Description Template,

<span id="page-11-3"></span>[13] General Specification of Basic Software Modules

BSW General), which is also valid for ADC Driver.

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

AUTOSAR\_SWS\_DiagnosticEventManager.pdf

[2] General Requirements on SPAL,

[3] Specification of Standard Types,

[4] List of Basic Software Modules,

[1] General Requirements on Basic Software Modules,

<span id="page-11-1"></span>**3.1 Input documents**

13 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

Thus, the specification SWS BSW General shall be considered as additional and

required specification for ADC Driver.

14 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

<span id="page-13-0"></span>**4 Constraints and assumptions**

<span id="page-13-2"></span>**4.2 Applicability to car domains**

Power State Control APIs are implementable only if the MCAL driver owns the complete underlying HW peripheral i.e. the HW peripheral is not accessed by

<span id="page-13-1"></span>**4.1 Limitations**

other MCAL modules.

No restrictions.

15 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

<span id="page-14-0"></span>**5 Dependencies to other modules**

The Microcontroller Unit Driver (MCU Driver) is primarily responsible for initializing and controlling the chip's internal clock sources and clock prescalers. The clock

The PORT module shall configure the port pins used by the ADC module. Both

analogue input pins and external trigger pins have to be considered.

**Module MCU Driver**

frequency may affect:

**Module PORT driver** 

 Trigger frequency Conversion time Sampling time

SWS\_Adc\_00140, SWS\_Adc\_00382,

SWS\_Adc\_00219, SWS\_Adc\_00220, SWS\_Adc\_00221, SWS\_Adc\_00222, SWS\_Adc\_00224, SWS\_Adc\_00226, SWS\_Adc\_00325, SWS\_Adc\_00326, SWS\_Adc\_00327, SWS\_Adc\_00328, SWS\_Adc\_00329, SWS\_Adc\_00330,

SWS\_Adc\_00104, SWS\_Adc\_00155,

SWS\_Adc\_00057, SWS\_Adc\_00058, SWS\_Adc\_00077, SWS\_Adc\_00156,

SWS\_Adc\_00060, SWS\_Adc\_00061, SWS\_Adc\_00145, SWS\_Adc\_00146, SWS\_Adc\_00157, SWS\_Adc\_00356, SWS\_Adc\_00357, SWS\_Adc\_00385,

SWS\_Adc\_00090, SWS\_Adc\_00091, SWS\_Adc\_00098, SWS\_Adc\_00099, SWS\_Adc\_00100, SWS\_Adc\_00101, SWS\_Adc\_00104, SWS\_Adc\_00277,

SWS\_Adc\_00214, SWS\_Adc\_00216,

SWS\_Adc\_00146, SWS\_Adc\_00279, SWS\_Adc\_00283, SWS\_Adc\_00356,

SWS\_Adc\_00383

SWS\_Adc\_00122

SWS\_Adc\_00331

SWS\_Adc\_00099

SWS\_Adc\_00157

SWS\_Adc\_00386

SWS\_Adc\_00280

SWS\_Adc\_00219

SWS\_Adc\_00113, SWS\_Adc\_00214

SWS\_Adc\_00156, SWS\_Adc\_00157

16 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

<span id="page-15-0"></span>**6 Requirements traceability**

SRS\_Adc\_12280 The ADC Driver shall allow a

SRS\_Adc\_12283 The ADC driver shall mask

SRS\_Adc\_12291 The ADC Driver shall provide

SRS\_Adc\_12292 If the ADC provides signed

SRS\_Adc\_12307 The ADC Driver shall support

SRS\_Adc\_12317 The ADC Driver shall provide

SRS\_Adc\_12318 The ADC driver shall provide

SRS\_Adc\_12364 The ADC driver shall provide

SRS\_Adc\_12447 The ADC Driver shall allow to

SRS\_Adc\_12802 The ADC driver shall provide

channel group

SRS\_Adc\_12817 The ADC Driver shall allow for

unit

function separately

conversion modes

Group

of the return value

Group

**Requirement Description Satisfied by**

specific result access modes for each ADC Channel Group

out information bits from the conversion result not belonging to the ADC value

a service for querying the status of an ADC Channel

values, the ADC driver shall put the sign bit into the MSB

a specific basic static configurations per channel

notification functions to inform the caller about the end of a conversion for a Channel

a service to enable and disable each notification

services to start and stop the conversion of an ADC Channel Group for all

group ADC channels that belong to the same ADC HW

(for streaming access mode) a service to identify most recent sample and number of available samples of a

each ADC channel group the

SWS\_Adc\_00113, SWS\_Adc\_00122,

SWS\_Adc\_00288, SWS\_Adc\_00289, SWS\_Adc\_00310, SWS\_Adc\_00340,

SWS\_Adc\_00114, SWS\_Adc\_00116, SWS\_Adc\_00144, SWS\_Adc\_00273,

SWS\_Adc\_00281, SWS\_Adc\_00282

17 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

static configuration of exactly

assigning one ADC channel to more than one ADC Channel

a synchronous service for reading the last valid conversion results of the

configuration of a priority level

results of a channel group conversion shall be generated with a uniform dimension

services to enable and disable HW triggers for each channel

configurable between rightalignment and left-alignment

of a channel group configured in streaming access mode shall be returned into a buffer with a fixed number of

Layer (MCAL) may not have hard coded horizontal

modules above the µC Abstraction Layer (MCAL) shall not be processor and

in C language shall conform to the MISRA C 2012

be documented according to a

all Basic SW Modules shall be documented for a defined configuration for all supported

compiler dependent.

common standard.

selected channel group

for each channel group

SWS\_Adc\_00357

SWS\_Adc\_00092

SWS\_Adc\_00318

SWS\_Adc\_00341

SWS\_Adc\_00320

SWS\_Adc\_00113

SWS\_Adc\_00319

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

one trigger source

SRS\_Adc\_12818 The ADC Driver shall allow

SRS\_Adc\_12819 The ADC Driver shall provide

SRS\_Adc\_12820 The ADC driver shall allow the

SRS\_Adc\_12822 The structure containing the

SRS\_Adc\_12823 The ADC driver shall provide

SRS\_Adc\_12824 The result alignment shall be

SRS\_Adc\_12825 The results of the conversion

elements

SRS\_BSW\_00005 Modules of the µC Abstraction

interfaces

SRS\_BSW\_00006 The source code of software

SRS\_BSW\_00007 All Basic SW Modules written

Standard.

SRS\_BSW\_00009 All Basic SW Modules shall

SRS\_BSW\_00010 The memory consumption of

platforms.

group

Group

18 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

SRS\_BSW\_00101 The Basic Software Module

SRS\_BSW\_00160 Configuration files of

SRS\_BSW\_00161 The AUTOSAR Basic

SRS\_BSW\_00162 The AUTOSAR Basic

SRS\_BSW\_00164 The Implementation of

modules

SRS\_BSW\_00167 All AUTOSAR Basic Software

SRS\_BSW\_00168 SW components shall be

SRS\_BSW\_00170 The AUTOSAR SW

demands

SRS\_BSW\_00171 Optional functionality of a

compile-time

SRS\_BSW\_00301 All AUTOSAR Basic Software

SRS\_BSW\_00302 All AUTOSAR Basic Software

modules

SRS\_BSW\_00306 AUTOSAR Basic Software

SW

plausibility checks

beings

shall be able to initialize variables and hardware in a separate initialization function

AUTOSAR Basic SW module shall be readable for human

Software shall provide a microcontroller abstraction layer which provides a standardized interface to

Software shall provide a hardware abstraction layer

interrupt service routines shall be done by the Operating System, complex drivers or

Modules shall provide configuration rules and constraints to enable

tested by a function defined in a common API in the Basis-

Components shall provide information about their dependency from faults, signal qualities, driver

Basic-SW component that is not required in the ECU shall be configurable at pre-

Modules shall only import the

Modules shall only export information needed by other

Modules shall be compiler and platform independent

SRS\_BSW\_00307 Global variables naming SWS\_Adc\_00460

necessary information

higher software layers

SWS\_Adc\_00054

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00266

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00120, SWS\_Adc\_00121, SWS\_Adc\_00228, SWS\_Adc\_00259, SWS\_Adc\_00260, SWS\_Adc\_00265,

SWS\_Adc\_00125, SWS\_Adc\_00126, SWS\_Adc\_00128, SWS\_Adc\_00129, SWS\_Adc\_00131, SWS\_Adc\_00152,

SWS\_Adc\_00221, SWS\_Adc\_00222,

SWS\_Adc\_00225, SWS\_Adc\_00241

19 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

convention SRS\_BSW\_00308 AUTOSAR Basic Software

SRS\_BSW\_00312 Shared code shall be reentrant

SRS\_BSW\_00323 All AUTOSAR Basic Software

SRS\_BSW\_00325 The runtime of interrupt

SRS\_BSW\_00328 All AUTOSAR Basic Software

SRS\_BSW\_00330 It shall be allowed to use

SRS\_BSW\_00334 All Basic Software Modules

SRS\_BSW\_00335 Status values naming convention

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00341 Module documentation shall

informations

SRS\_BSW\_00342 It shall be possible to create

SRS\_BSW\_00343 The unit of time for

SRS\_BSW\_00344 BSW Modules shall support

SRS\_BSW\_00347 A Naming seperation of

SRS\_BSW\_00357 For success/failure of an API

shall be defined

link-time configuration

drivers shall be in place

duplication of code

and runtime is critical

contains the meta data

Modules shall not define global data in their header

Modules shall check passed API parameters for validity

service routines and functions that are running in interrupt context shall be kept short

Modules shall avoid the

macros instead of functions where source code is used

shall provide an XML file that

contains all needed

an AUTOSAR ECU out of modules provided as source code and modules provided as object code, even mixed

specification and configuration of Basic SW modules shall be preferably in physical time unit

different instances of BSW

call a standard return type

SRS\_BSW\_00359 All AUTOSAR Basic Software SWS\_Adc\_00082

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00224

SWS\_Adc\_00111

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

files, but in the C file

20 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

Modules callback functions shall avoid return types other

Modules callback functions are allowed to have

pointers as API parameter is forbidden for all AUTOSAR Basic Software Modules

of each AUTOSAR Basic Software Module shall be named according the defined

configuration for detecting an

achieved on object code basis in the stage after compiling

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

the instances of BSW

pointer to a configuration structure as single parameter

be initialized shall be

the SW-C shall report error events only after the DEM is

SRS\_BSW\_00423 BSW modules with SWS\_Adc\_00460

modules shall be done

multiple configuration sets

report wake-up reasons

SWS\_Adc\_00082

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00241

SWS\_Adc\_00460

SWS\_Adc\_00054

SWS\_Adc\_00460

SWS\_Adc\_00054

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00107, SWS\_Adc\_00125, SWS\_Adc\_00126, SWS\_Adc\_00128, SWS\_Adc\_00129, SWS\_Adc\_00131, SWS\_Adc\_00133, SWS\_Adc\_00136, SWS\_Adc\_00137, SWS\_Adc\_00152, SWS\_Adc\_00154, SWS\_Adc\_00164, SWS\_Adc\_00165, SWS\_Adc\_00166, SWS\_Adc\_00218, SWS\_Adc\_00225,

SWS\_Adc\_00107, SWS\_Adc\_00154, SWS\_Adc\_00294, SWS\_Adc\_00295, SWS\_Adc\_00297, SWS\_Adc\_00298, SWS\_Adc\_00299, SWS\_Adc\_00300,

SWS\_Adc\_00301, SWS\_Adc\_00302

than void if possible

SRS\_BSW\_00360 AUTOSAR Basic Software

parameters

SRS\_BSW\_00371 The passing of function

SRS\_BSW\_00373 The main processing function

convention

SRS\_BSW\_00375 Basic Software Modules shall

SRS\_BSW\_00386 The BSW shall specify the

SRS\_BSW\_00398 The link-time configuration is

SRS\_BSW\_00405 BSW Modules shall support

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00413 An index-based accessing of

SRS\_BSW\_00414 Init functions shall have a

SRS\_BSW\_00416 The sequence of modules to

configurable

fully operational.

SRS\_BSW\_00417 Software which is not part of

and before linking

error

21 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

AUTOSAR interfaces shall be describable with the means of

functions shall not be allowed

template shall provide means to model the defined trigger conditions of schedulable

data consistency of data which is shared between

and documented in the BSW module description template

its main processing function(s) has to be executed in a specific order or

SRS\_BSW\_00429 Access to OS is restricted SWS\_Adc\_00460

separate main processing functions for read/receive and

only allowed to be called from task bodies provided by the

AUTOSAR Basic Software shall implement notification mechanisms of drivers and

the static configuration of

implement an interface for

an error if the change of the operation mode leads to degradation of running

SRS\_SPAL\_12067 All driver modules shall set SWS\_Adc\_00460

notification mechanism

support raw value mode

write/transmit data path

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00104

SWS\_Adc\_00085

SWS\_Adc\_00054

SWS\_Adc\_00113

SWS\_Adc\_00460

SWS\_Adc\_00057, SWS\_Adc\_00058, SWS\_Adc\_00082, SWS\_Adc\_00083,

SWS\_Adc\_00080, SWS\_Adc\_00084,

the SW-C Template

to enter a wait state

SRS\_BSW\_00424 BSW module main processing

SRS\_BSW\_00425 The BSW module description

objects

SRS\_BSW\_00426 BSW Modules shall ensure

SRS\_BSW\_00427 ISR functions shall be defined

SRS\_BSW\_00428 A BSW module shall state if

sequence

SRS\_BSW\_00432 Modules should have

SRS\_BSW\_00433 Main processing functions are

SRS\_SPAL\_00157 All drivers and handlers of the

handlers

SRS\_SPAL\_12056 All driver modules shall allow

SRS\_SPAL\_12057 All driver modules shall

initialization

SRS\_SPAL\_12063 All driver modules shall only

SRS\_SPAL\_12064 All driver modules shall raise

operations

BSW Scheduler

BSW modules

22 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

their wake-up conditions depending on the selected

shall be initialized in a defined

wake up from a wake-up interrupt shall report the

a way that is most efficient in terms of memory and runtime

accessed by its handler or

initialize the configured

for resetting the interrupt flags and calling the according

implement an interface for de-

different operation modes shall provide a service for

initialized by MCAL drivers

a specific behavior after a development error detection

initialization of controller registers shall apply to all

SRS\_SPAL\_12463 The register initialization SWS\_Adc\_00460

driver implementations

and/or the MCU driver

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00056

SWS\_Adc\_00078

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00460

SWS\_Adc\_00110, SWS\_Adc\_00111

SWS\_Adc\_00107, SWS\_Adc\_00125, SWS\_Adc\_00126, SWS\_Adc\_00128, SWS\_Adc\_00129, SWS\_Adc\_00131, SWS\_Adc\_00133, SWS\_Adc\_00136, SWS\_Adc\_00137, SWS\_Adc\_00152, SWS\_Adc\_00154, SWS\_Adc\_00164, SWS\_Adc\_00165, SWS\_Adc\_00166,

SWS\_Adc\_00054, SWS\_Adc\_00246, SWS\_Adc\_00247, SWS\_Adc\_00248,

SWS\_Adc\_00225, SWS\_Adc\_00241

SWS\_Adc\_00249, SWS\_Adc\_00250

operation mode

SRS\_SPAL\_12068 The modules of the MCAL

sequence

SRS\_SPAL\_12069 All drivers of the SPAL that

SRS\_SPAL\_12077 All drivers shall provide a non

SRS\_SPAL\_12078 The drivers shall be coded in

resources

SRS\_SPAL\_12092 The driver's API shall be

manager

SRS\_SPAL\_12125 All driver modules shall only

resources

SRS\_SPAL\_12129 The ISRs shall be responsible

SRS\_SPAL\_12163 All driver modules shall

initialization

SRS\_SPAL\_12169 All driver modules that provide

SRS\_SPAL\_12265 Configuration data shall be kept constant

SRS\_SPAL\_12267 Wakeup sources shall be

SRS\_SPAL\_12448 All driver modules shall have

SRS\_SPAL\_12461 Specific rules regarding

mode selection

notification function

wake-up reason

blocking implementation

23 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

settings shall be combined

and forwarded

*Derivate Wording*

Fixed channel, single conversion, software

Fixed channel, single conversion, hardware

Fixed channel,continuous

trigger.

trigger.

trigger.

trigger.

conversion.

conversion.

Auto scan, single conversion, software

Auto scan, single conversion, hardware

Auto scan, continuous

24 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

The table below shows a list of possible desired functionalities of an ADC user and in which way they are provided by the ADC module. Furthermore the table also depicts a possible realization and the mapping of these functionalities to the capabilities of a

*Desired Functionality ADC Driver Function Example: C16x* 

exactly one channel.

exactly one channel.

more than one channel.

more than one channel.

channel.

one channel.

channels into so called ADC Channel groups.⌋ (SRS\_Adc\_12447)

Channel group contains at least one ADC Channel.⌋ (SRS\_Adc\_12447)

Software triggered one-shot conversion where the converted group consists of

Hardware triggered one-shot conversion where the converted group consists of

Software triggered one-shot conversion where the converted group consists of

Hardware triggered one-shot conversion where the converted group consists of

Continuous conversion where the converted group consists of exactly one

Continuous conversion where the converted group consists of more than

**Table 2: Different possibilities of One-shot and Continuous conversions**

**[SWS\_Adc\_00090]**⌈The ADC module shall allow grouping of one or more ADC

**[SWS\_Adc\_00091]**⌈The ADC module's configuration shall be such that an ADC

**[SWS\_Adc\_00451]**⌈The ADC module's configuration shall be such that an ADC Channel group contains exactly one ADC Channel if the global limit checking feature is enabled and the channel specific limit checking is enabled for the ADC Channel.⌋

<span id="page-23-0"></span>**7 Functional specification**

<span id="page-23-1"></span>**7.1 General behavior**

<span id="page-23-2"></span>**7.1.1 Background & Rationale**

commercial microcontroller (C16x).

Just one conversion result of

Cyclic conversion of a single

Repeated conversion of a

Just one conversion result of each channel within a group.

Cyclic conversion of each channel within a group.

Repeated conversion of each channel within a group.

<span id="page-23-3"></span>**7.1.2 Requirements**

()

a single channel.

single channel.

channel.

25 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**[SWS\_Adc\_00092]**⌈The ADC module shall allow the assignment of an ADC channel

**[SWS\_Adc\_00277]**⌈The ADC module's configuration shall be such that all channels contained in one ADC Channel group shall belong to the same ADC HW Unit.⌋

 **[SWS\_Adc\_00380]** ⌈The ADC module shall support the conversion mode "One-shot Conversion" for all ADC Channel groups. One-shot conversion means that exactly one conversion is executed for each channel configured

**[SWS\_Adc\_00381]** ⌈The ADC module shall support the conversion mode

or in parallel depending on hardware and/or software capabilities.⌋ ()

 **[SWS\_Adc\_00356]** ⌈The ADC module shall support the start condition "Software API Call" for all conversion modes. The trigger source "Software API Call" means that the conversion of an ADC Channel group is started/stopped with a service provided by the ADC module.⌋

 **[SWS\_Adc\_00357]** ⌈The ADC module shall support the start condition "Hardware Event" for groups configured in One-Shot conversion mode. The trigger source "Hardware Event" means that the conversion of an ADC Channel group can be started by a hardware event, e.g. an expired timer or an

edge detected on an input line.⌋ (SRS\_Adc\_12817, SRS\_Adc\_12364)

**[SWS\_Adc\_00279]** ⌈The ADC module shall allow configuring exactly one trigger

 **[SWS\_Adc\_00382]**⌈The ADC module shall support result access using the API function Adc\_GetStreamLastPointer. Calling Adc\_GetStreamLastPointer informs the user about the position of the group conversion results of the latest conversion round in the result buffer and about the number of valid conversion

The ADC module supports the following start conditions or trigger sources:

software."Continuous Conversion" means that after the conversion has been completed, the conversion of the whole group is repeated. The conversions of the individual ADC channels within the group as well as the repetition of the whole group don't need any additional trigger events to be executed. Converting the individual channels within the group can be done sequentially

" for all ADC Channel groups with trigger source

to more than one group.⌋ (SRS\_Adc\_12818)

for the group being converted.⌋ ()

(SRS\_Adc\_12817, SRS\_Adc\_12364)

source for each ADC Channel group.⌋ (SRS\_Adc\_12817)

<sup>1</sup>On some microcontroller also called "auto-scan mode".

The ADC module supports the following result access modes:

"Continuous Conversion<sup>1</sup>

The ADC module supports the following conversion modes:

(SRS\_Adc\_12447)

results in the result buffer. The result buffer is an external buffer provided from

*Note: The function is used for both types of groups, configured in Streaming Access Mode and in Single Access Mode (Single Access Mode is handled* 

 **[SWS\_Adc\_00383]**⌈The ADC module shall support result access using the API function Adc\_ReadGroup, if the generation of this API function is statically configured. Calling Adc\_ReadGroup copies the group conversion results of the latest conversion round to an application buffer which start address is

*Note: The function is used for both types of groups, configured in Streaming* 

*equal to Streaming Access Mode with Streaming Counter equal to 1).*

specified as API parameter of Adc\_ReadGroup.⌋ (SRS\_Adc\_12280)

**[SWS\_Adc\_00140]**⌈The ADC module shall guarantee the consistency of the

returned result value for each completed conversion.⌋ (SRS\_Adc\_12280)

*The consistency of the group channel results can be obtained with the following* 

*In any case, new result data must be read out from the result buffer (e.g. via* 

*responsible to access the results in the result buffer, before the ADC driver* 

*Adc\_ReadGroup) before they are overwritten. If the function Adc\_GetGroupStatus reports state ADC\_STREAM\_COMPLETED and conversions for the same group are still ongoing (continuous conversion or hardware triggered conversion), the user is* 

**[SWS\_Adc\_00384]** ⌈The ADC module's environment shall ensure that a conversion has been completed for the requested group before requesting the conversion

*Note: If no conversion has been completed for the requested channel group (e.g. because the conversion of the ADC Channel group has been stopped by the user) the value returned by the ADC module will be arbitrary (Adc\_GetStreamLastPointer* 

*will return 0 and read NULL\_PTR; Adc\_ReadGroup will return E\_NOT\_OK).*

the application.⌋ (SRS\_Adc\_12280)

*Access Mode and in Single Access Mode*.

*Note:* 

result.⌋ ()

*methods on the application side:*

*overwrites the group result buffer.* 

for each channel group.⌋ (SRS\_Adc\_12820)

*always with the HW prioritization mechanism.*

*Using group notification mechanism*

*Polling via API function Adc\_GetGroupStatus*

26 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**[SWS\_Adc\_00288]** ⌈The ADC module shall allow the configuration of a priority level

*Note: This implies a prioritization mechanism, implemented in SW, or where available, supported by the HW. Groups with trigger source HW are prioritized* 

27 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**[SWS\_Adc\_00341]** ⌈If the priority mechanism is supported by the hardware: The ADC module shall support the static configuration option ADC\_PRIORITY\_HW to enable the priority mechanism using only the hardware priority mechanism.⌋

**[SWS\_Adc\_00310]** ⌈The ADC module's priority mechanism shall allow aborting and

**[SWS\_Adc\_00345]** ⌈The ADC module's priority mechanism shall allow suspending

**[SWS\_Adc\_00430]**⌈The ADC module shall allow a group specific configuration whether the abort/restart or suspend/resume mechanism is used for interrupted

*Note: In contrast to the software controlled abort/restart or suspend/resume* 

*mechanism on channel group level, the ADC hardware can support abort/restart and suspend/resume mechanism on ADC channel level. It is up to the implementation* 

**[SWS\_Adc\_00311]** ⌈The ADC module's priority mechanism shall allow the queuing

*Note: Higher priority groups can abort or suspend lower priority groups. In this case the priority handler should put the interrupted channel group conversion in the queue and this channel group conversion will be restarted or resumed later, transparently to* 

**[SWS\_Adc\_00312]** ⌈In the ADC module's priority mechanism the lowest priority is

**[SWS\_Adc\_00289]**⌈The ADC module's priority mechanism shall allow the

**[SWS\_Adc\_00315]** ⌈The ADC module shall support the static configuration option to

**[SWS\_Adc\_00340]** ⌈The ADC module shall support the static configuration option to enable the priority mechanism ADC\_PRIORITY\_HW\_SW, using both hardware and software prioritization mechanism. If the hardware does not provide the hardware

prioritization mechanism a pure software prioritization mechanism shall be

restarting of channel group conversions.⌋ (SRS\_Adc\_12820)

*which of both mechanisms is implemented on channel level.*

configuration of 256 priority levels (0...255).⌋ (SRS\_Adc\_12820)

and resuming of channel group conversions.⌋ ()

channel groups.⌋ ()

*the user.*

0.⌋ ()

of requests for different groups.⌋ ()

disable the priority mechanism.⌋ ()

implemented.⌋ (SRS\_Adc\_12820)

(SRS\_Adc\_12820)

28 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Note: If hardware priority mechanism is selected, also groups with software trigger* 

**[SWS\_Adc\_00339]**⌈If hardware priority mechanism is supported and selected: The ADC module shall allow the mapping of the configured priority levels (0-255) to the

*Note: The specific implementation of the ADC module describes restrictions concerning the available hardware priority levels and the possible mapping of the* 

**[SWS\_Adc\_00332]** ⌈If the priority mechanism is active, the ADC module shall support a queuing of conversion requests. The conversion requsts shall be queued when, if channel group with higher priority is requested for conversion while lower priority channel group conversion is ongoing (here lower priority group shall be queued) OR channel group conversion requests can not immediately be handled,

**[SWS\_Adc\_00417]** ⌈If the priority mechanism is active, the ADC module shall

handle channel group conversion requests for groups with the same priority level, in

**[SWS\_Adc\_00333]**⌈If the priority mechanism is not active and if the static configuration parameter AdcEnableQueuing is set to ON, the ADC module shall support a queuing of conversion requests and shall service the software groups in a

*Note: Software conversion requests storage shall be supported in a software* 

**[SWS\_Adc\_00335]** ⌈If the queuing mechanism is active (priority mechanism active or queuing explicitly activated), the ADC module shall store each software conversion

*Note: The ADC module shall only store one conversion request per channel group, not multiple requests, which may occur if a high priority long-term conversion blocks* 

**[SWS\_Adc\_00336]** ⌈'Enable hardware trigger requests', generated with API function

**[SWS\_Adc\_00337]** ⌈The hardware prioritization mechanism shall be used in case of

request per channel group at most one time in the software queue.⌋ ()

Adc\_EnableHardwareTrigger, shall not be stored in any queue.⌋ ()

*available hardware priorities to the priorities of the ADC channel groups.* 

because a higher priority channel group conversion is ongoing.⌋ ()

*source are prioritized from the hardware prioritization mechanism*.

available hardware priority levels.⌋ ()

a 'first come first served' order.⌋ ()

'first come first served' order.⌋ ()

*the hardware.*

*implemented queue or by the hardware.*

hardware triggered conversion requests.⌋ ()

29 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**[SWS\_Adc\_00338]** ⌈The ADC module shall not store additional software conversion

requests for the same group, whose group status is not equal to ADC\_IDLE.⌋ ()

30 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**[SWS\_Adc\_00060]**⌈The ADC module shall call the group notification function,

notification is configured and enabled.⌋ (SRS\_Adc\_12364)

Adc\_GetTargetPowerState, Adc\_GetCurrentPowerState and

*there is no simultaneous usage of the same group.*

mechanisms (e.g. disabling/enabling interrupts.⌋ ()

updating the user specified ADC result buffer.⌋ ()

triggering state transitions of the ADC group status.⌋ ()

runtime in different tasks or ISR's.⌋ ()

different tasks or ISRs.⌋ ()

conversion is reiterated.⌋ ()

Channels.⌋ ()

Adc\_PreparePowerState.⌋ ()

whenever a conversion of all channels of the requested group is completed and if the

**[SWS\_Adc\_00413]** ⌈The ADC module functions shall be reentrant, if the functions are called for different channel groups. This requirement shall be applicable for all API functions, except Adc\_Init, Adc\_DeInit,Adc\_GetVersionInfo, Adc\_SetPowerState,

*Note: The reentrancy of the API functions applies only if the caller takes care that* 

**[SWS\_Adc\_00503]** ⌈Simple read calls,as implemented in Adc\_ReadGroup and Adc\_GetGroupStatus,shall always be reentrant even if the functions are called for same channel groups. It is up to the implementation to use adequate protection

**[SWS\_Adc\_00414]** ⌈The ADC module's environment shall check the integrity (see Note SWS\_Adc\_00413) if several calls for the same ADC group are used during

SWS\_Adc\_00413) if several calls for the same ADC group are used during runtime in

**[SWS\_Adc\_00445]**⌈The ADC module shall allow configuring limit checking for ADC

**[SWS\_Adc\_00415]**⌈The ADC module shall not check the integrity (see Note

**[SWS\_Adc\_00446]**⌈If limit checking is active for an ADC Channel, only ADC conversion results, which are in the configured range, are taken into account for

**[SWS\_Adc\_00447]**⌈If limit checking is active for an ADC Channel, only ADC conversion results, which are in the configured range, are taken into account for

**[SWS\_Adc\_00448]**⌈If continuous conversion mode with SW trigger source is selected: if limit checking is active for an ADC Channel, ADC conversion results, which are not in the configured range, are neglected from the ADC driver, and the

*Note: Calling Adc\_ReadGroup can implicitely change the group status.*

31 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**[SWS\_Adc\_00449]**⌈If one-shot conversion mode with SW trigger source is selected: if limit checking is active for an ADC Channel, an ADC conversion result, which is not in the configured range, is neglected from the ADC driver, and the ADC group,

*Note: Before a new SW triggered one-shot conversion can be reissued, it is required* 

**[SWS\_Adc\_00450]**⌈If one-shot conversion mode with HW trigger source is selected: if limit checking is active for an ADC Channel, ADC conversion results, which are not in the configured range, are neglected from the ADC driver, and the conversion is

containing the ADC channel, will stay in state ADC\_BUSY.⌋ ()

*to set the ADC group status to ADC\_IDLE, using the API* 

reissued, triggered by the next HW trigger.⌋ ()

*Adc\_StopGroupConversion().*

32 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Figure 1: Example for Group and Result Buffer configuration – Result pointer initialization and calling Adc\_GetStreamLastPointer for accessing results of latest conversion round in the Result Buffer**

<span id="page-31-0"></span>**7.1.3 ADC Buffer Access Mode Example**

33 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Figure 2: Example for calling Adc\_ReadGroup which copies results from Result Buffer to optional Read Buffer**

The example configuration consists of three ADC groups. Group 1 consists of 2 channels, group 2 and group 3 consist of one channel each. For group 1 and 2 the group access mode ADC\_ACCESS\_MODE\_STREAMING is configured. The group access mode of group 3 is ADC\_ACCESS\_MODE\_SINGLE. The ADC driver will store the conversion results of group 1-3 in three application buffers, accessed with

The user has to provide application result buffers for the ADC group results. One buffer is required for each group. The buffer size depends on the number of group channels, the group access mode and from the number of streaming samples, if streaming access mode is selected. Before starting a group conversion, the user has to initialize the group result pointer using API function Adc\_SetupResultBuffer which initializes the group result pointer to point to the specified application result buffer.

**7.1.3.1 Example: Configuration**

**7.1.3.2 Example: Initialization**

three configured ADC\_RESULT\_POINTER : G1\_ResultPtr, G2\_ResultPtr and G3\_ResultPtr.

34 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**7.1.3.3 Example: Adc\_GetStreamLastPointer Usage**

not supported from the ADC driver.

always to G3\_CH3.

aligned to NULL).

**7.1.3.4 Example: Adc\_ReadGroup Usage**

The ADC driver stores the conversion results of group G1, G2 and G3 in the according result buffer G1\_ResultBuffer[], G2\_ResultBuffer[] and G3\_ResultBuffer[]. A direct access from the ADC API functions to the ADC hardware result register is

The user provides three pointers G1\_SamplePtr, G2\_SamplePtr and G3\_SamplePtr which will point to the ADC application result buffer after calling Adc\_GetStreamLastPointer.Precisely pointer G1\_SamplePtr points, after calling Adc\_GetStreamLastPointer, to the latest G1\_CH0 result of the latest completed conversion round (G1\_CH0 is the first channel in G1 group definition).The application result buffer layout is shown in Figure 2. The application result buffer of group 1 holds three times the streaming results of G1\_CH0 and then three times the streaming results of G1\_CH1. Knowing the application result buffer layout, the user is able to access all group channel results of the latest conversion round. G2\_SamplePtr and G3\_SamplePtr are also aligned, after calling Adc\_GetStreamLastPointer, to point to the latest result of the first group channel of the according group. Both groups have only one channel. G2\_SamplePtr points to one of the G2\_CH2 results (the latest result). Because group 3 is configured in single access mode, G3\_SamplePtr points

Adc\_GetStreamLastPointer returns the number of valid samples per channel, stored in the application result buffer (number of complete group conversion rounds). If the return value is equal to the configured parameter 'number of streaming samples', all conversion results in the streaming buffer are valid. If the return value is 0, no conversion results are available in the streaming buffer (the sample pointer will be

To enable Adc\_GetStreamLastPointer to align the sample pointer (G1\_SamplePtr, G2\_SamplePtr and G3\_SamplePtr) to point to the latest channel result, the API is

If the optional API function Adc\_ReadGroup is enabled, the user has to provide additional buffers for the selected groups, which can hold the results of one group conversion round. Calling Adc\_ReadGroup copies the latest results from the application result buffer to the application read group buffer. In the example, one

defined to pass a pointer to the result pointer instead the result pointer itself.

application read buffer (G2\_G3\_ReadBuffer) is used for group G2 and G3.

35 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Figure 3: Conversion Mode behavior examples**

Notification (if enabled)

CH2

Channels or groups continue to be converted

<span id="page-34-0"></span>**7.2 Conversion processing and interaction**

notification (if enabled) is called.

The following examples specify the order of channel conversion depending on group

 **Example 1**: Channel group containing channels [CH0, CH1, CH2, CH3, and CH4] is configured in Continuous conversion mode. After finishing each scan, the notification (if enabled) is called. Then a new scan is started automatically. **Example 2**: Channel group containing channels [CH0, CH1, CH2, CH3, and CH4] is configured in One-Shot conversion mode. After finishing the scan the

 **Example 3**: Channel group containing channel [CH3] is configured in Continuous conversion mode. After finishing each scan the notification (if

 **Example 4**: Channel group containing channel [CH4] is configured in One-Shot conversion mode. After finishing the scan the notification (if enabled) is

CH0 CH1 CH2 CH3 CH4 CH0 CH1 CH2 CH3 CH4 CH0 CH1 CH2

enabled) is called. Then a new scan is started automatically.

**Type Process**

CH0 CH1 CH2 CH3 CH4

CH3 CH3 CH3 CH3 CH3 CH3

<span id="page-34-1"></span>**7.2.1 Background & Rationale**

and conversion type:

called.

Multi-channel Group

Multi-channel Group

Single Channel Group

Single Channel Group

**Channel Type Conversion**

Continuous

One-Shot

Continuous

One-Shot

ADC Channel being converted CH4 CH4

Start of conversions (hardware or sofware trigger)

36 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**[SWS\_Adc\_00280]** ⌈The ADC module shall convert only one ADC Channel group per ADC HW Unit at a time. The ADC module shall not support the concurrent conversion of different (even exclusive) ADC Channel groups on the same ADC HW

*Note: Concurrent conversion of ADC Channel groups on different ADC HW Units may be possible, depending on the capabilities of the hardware. Also concurrent conversion of individual channels within one channel group may be possible if* 

*Note: If a channel shall be used in different conversion modes (e.g. continuous conversion mode during normal operation and one-shot conversion mode for a special conversion at a dedicated point in time), this channel shall be assigned to* 

*Note: In order to request the conversion of a channel shared between two groups, the ADC user has to stop the conversion of the first group containing the specified channel and then start the conversion of the second group containing the specified* 

*different groups configured with the respective conversion modes.*

<span id="page-35-0"></span>**7.2.2 Requirements**

Unit.⌋ (SRS\_Adc\_12447)

*supported by the hardware.*

*channel.*

37 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Figure 4: ADC State Diagram for One-Shot/Continuous Group Conversion Mode**

The ADC module has a state machine that is shown in the following figures. The states are group specific and not module specific. The diagrams show all possible configuration options for ADC groups. The state transitions depend on the ADC

<span id="page-36-1"></span>**7.3.1 ADC State Diagram for One-Shot/Continuous Group Conversion Mode**

[ONE\_SHOT]

[CONTINUOUS]

Adc\_Init Adc\_DeInit ADC\_INIT

ONE-SHOT

CONTINUOUS

The 'concurrent states' ONE-SHOT and CONTINUOUS are configuration options for

ADC groups. One ADC group can be only in one of the two states.

<span id="page-36-0"></span>**7.3 State Diagrams**

group configuration.

ADC\_UNINIT

Reset

38 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Figure 5: State Diagram HW/SW Trigger in One-Shot Group Conversion Mode**

<span id="page-37-0"></span>**7.3.2 ADC State Diagram for HW/SW Trigger in One-Shot Group Conversion** 

ONE-SHOT

SW-TRIGGER

SINGLE-ACCESS

HW-TRIGGER

SINGLE-ACCESS

STREAMING-ACCESS

**Mode**

[SW-TRIGGER]

[HW-TRIGGER]

[SINGLE-ACCESS]

[STREAMING-ACCESS]

Initial

The 'concurrent states' SW-TRIGGER and HW-TRIGGER are configuration options for

The 'concurrent states' SINGLE-ACCESS and STREAMING-ACCESS are configuration options for

ADC groups. One ADC group can be only in one of the two states.

ADC groups. One ADC group can be only in one of the two states.

39 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Figure 6: State Diagram SW Trigger in Continuous Conversion Mode**

<span id="page-38-0"></span>**7.3.3 ADC State Diagram for SW Trigger in Continuous Conversion Mode**

[SINGLE-ACCESS]

[STREAMING-ACCESS]

The 'concurrent states' SINGLE-ACCESS and STREAMING-ACCESS are configuration options for

ADC groups. One ADC group can be only in one of the two states.

CONTINUOUS

SW-TRIGGER

SINGLE-ACCESS

STREAMING-ACCESS

ADC\_STREAM\_COMPLETED

conversion of all group channels completed

Adc\_StartGroupConversion

Adc\_StopGroupConversion

Adc\_ReadGroup, Adc\_GetStreamLastPointer

40 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Figure 7: State Diagram On-Shot, SW Trigger, Single Access**

<span id="page-39-0"></span>**7.3.4 ADC State Diagram for One-Shot Conversion Mode, Software Trigger** 

Adc\_StopGroupConversion

**Source, Single Access Mode**

ADC group configuration: - one-shot conversion - software trigger source - single access

Adc\_StartGroupConversion

ADC\_IDLE

Adc\_ReadGroup, Adc\_GetStreamLastPointer

ADC\_BUSY

Adc\_ReadGroup, Adc\_GetStreamLastPointer

ADC\_STREAM\_COMPLETED

conversion of all group channels completed

41 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Figure 8: State Diagram One-Shot, HW Trigger, Single Access**

<span id="page-40-0"></span>**7.3.5 ADC State Diagram for One-Shot Conversion, Hardware Trigger Source,** 

Adc\_DisableHardwareTrigger

Adc\_DisableHardwareTrigger Adc\_GetStreamLastPointer,

Adc\_ReadGroup

**Single Access Mode**

ADC group configuration: - one-shot conversion - hardware trigger source - single access

Adc\_EnableHardwareTrigger

ADC\_IDLE

Adc\_ReadGroup, Adc\_GetStreamLastPointer

ADC\_BUSY

Adc\_ReadGroup, Adc\_GetStreamLastPointer

ADC\_STREAM\_COMPLETED

streaming buffer filled completely

42 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Figure 9: State Diagram One-Shot, HW Trigger, Streaming Access**

ADC\_BUSY ADC\_COMPLETED

Adc\_DisableHardwareTrigger

conversion of all group channels completed [remaining nr of streaming samples >= 1]

Adc\_ReadGroup, Adc\_GetStreamLastPointer

Adc\_EnableHardwareTrigger [linear streaming buffer]

> streaming buffer filled completely

Adc\_DisableHardwareTrigger

Adc\_ReadGroup, Adc\_GetStreamLastPointer [linear streaming buffer]

> Adc\_ReadGroup, Adc\_GetStreamLastPointer [circular streaming buffer]

<span id="page-41-0"></span>**7.3.6 ADC State Diagram for One-Shot Conversion Mode, Hardware Trigger** 

**Source, Linear and Circular Streaming Access Mode**

ADC\_IDLE

Adr\_ReadGroup, Adc\_GetStreamLastPointer

Adc\_DisableHardwareTrigger

Adc\_ReadGroup, Adc\_GetStreamLastPointer

ADC group configuration: - one-shot conversion - hardware trigger source - streaming access linear and circular

Adc\_EnableHardwareTrigger

ADC\_STREAM\_COMPLETED

conversion of all group channels

completed

Adc\_GetStreamLastPointer, Adc\_ReadGroup

Adc\_StopGroupConversion

43 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Figure 10: State Diagram Continuous, SW Trigger, Single Access**

<span id="page-42-0"></span>**7.3.7 ADC State Diagram for Continuous Conversion Mode, Software Trigger** 

**Source, Single Access Mode**

ADC group configuration: - continuous conversion - software trigger source - single access

Adc\_StartGroupConversion

ADC\_IDLE

Adc\_ReadGroup, Adc\_GetStreamLastPointer

Adc\_StopGroupConversion

ADC\_BUSY

Adc\_ReadGroup, Adc\_GetStreamLastPointer

ADC\_STREAM\_COMPLETED

ADC\_COMPLETED

streaming buffer filled completely

Adc\_StopGroupConversion

44 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Figure 11: State Diagram Conversion, SW Trigger, Streaming Access**

streaming buffer filled completely

Adc\_StartGroupConversion [linear streaming buffer]

conversion of all group channels completed [remaining nr of streaming samples >= 1]

Adc\_ReadGroup, Adc\_GetStreamLastPointer

<span id="page-43-0"></span>**7.3.8 ADC State Diagram for Continuous Conversion Mode, Software Trigger** 

Adc\_ReadGroup, Adc\_GetStreamLastPointer [circular streaming buffer]

Adc\_StopGroupConversion

Adc\_ReadGroup, Adc\_GetStreamLastPointer [linear streaming buffer]

**Source, Linear and Circular Streaming Access Mode**

ADC\_IDLE

Adc\_ReadGroup, Adc\_GetStreamLastPointer

ADC group configuration: - continuous conversion - software trigger source - streaming access linear and circular

Adc\_StartGroupConversion

ADC\_BUSY

Adc\_StopGroupConversion

Adc\_ReadGroup, Adc\_GetStreamLastPointer

45 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

<span id="page-44-0"></span>**7.4 Support and management of HW low power states**

present and set per default at startup.

of control is limited to the ADC HW peripheral.

the requested and the target ADC power states.

achieve the requested power state of the ADC module.

<span id="page-44-1"></span>**7.4.1 Background**

requested.

some longer operations).

supported by the suppliers.

<span id="page-44-2"></span>**7.4.2 Requirements**

set to TRUE.

transitions.

power state transition.

Some ADC HW Module allow to be set in some operation modes which reduce the power consumption, eventually at the cost of a slower reaction time, a lower performance or eventually complete unavailability. Each ADC module could support one or more low power operation modes, considering the Full Power Mode as always

The ADC Driver offers power state control APIs and a background elaboration

It is assumed that all constraints deriving from ECU and SW architecture are

A check on the operation sequence is executed by the ADC Driver in order to avoid requesting a different power state before the previous request is still being processed or activating a power state when no preparation for the same has been

The ADC module shall support power control capabilities as an optional

function. This module neither mandates to use only power control enabled MCUs nor to configure the same. Rather it proposes a way to handle power states if this is

**SWS\_Adc\_00462** The ADCDriver shall support power state changes and its APIs when the corresponding configuration parameter AdcLowPowerStatesSupport is

**SWS\_Adc\_00463** If the parameter AdcLowPowerStatesSupport is enabled then the APIs Adc\_PreparePowerState, Adc\_SetPowerState, Adc\_GetCurrentPowerState, Adc\_GetTargetPowerState shall be generated and shall be used to manage and get informations on power state

**SWS\_Adc\_00464** The APIsAdc\_GetTargetPowerState and Adc\_GetCurrentPowerState shall be respectively used to gather information on

**SWS\_Adc\_00465** The API Adc\_PreparePowerState shall be used to start a

**SWS\_Adc\_00466** After preparation for a power state is achieved by API Adc\_PreparePowertState then the API Adc\_SetPowerState shall be used to

mechanism to handle asynchronous power state change processes (i.e. power state changes which are not immediately complete as the they are requested, but need

already satisfied by the upper layers (Application, Mode Management in the service layer, IoHwAbstraction components dealing with peripheral control), thus the scope

46 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

In order to avoid incoherent power state conditions, some APIs (Adc\_SetPowerState, Adc\_PreparePowerState) have to be called in a given sequence, otherwise an error (if DET tracing is enabled) is stored and the action is

**SWS\_Adc\_00467** ADC Driver shall keep track of the call order of the APIs Adc\_SetPowerState and Adc\_PreparePowerState. In case the first one is called before the second one is called, a DET entry shall be

**SWS\_Adc\_00469** The Adc Module shall keep track of the current and of the target

**SWS\_Adc\_00470** After the Initiliazation the power state of the module shall be

**SWS\_Adc\_00471** The ADC Driver shall support synchronuous and asynchronous power state transitions, depending on the value of the configuration parameter

**SWS\_Adc\_00472** In case the configuration parameter AdcPowerStateAsynchTransitionMode is set to FALSE, the preparation process and the setting process shall be considered concluded as soon as the respective APIs

**SWS\_Adc\_00473** In case the configuration parameter AdcPowerStateAsynchTransitionMode is set to TRUE, the preparation process shall continue in background after the relative API returns and its completion shall be

powerstate if the parameter AdcLowPowerStatesSupport is set to TRUE.

always FULL POWER if the AdcLowPowerStatesSupport is set to TRUE.

interrupted. The ADC Driver keeps track of the call sequence.

stored and the action shall not be executed.

AdcPowerStateAsynchTransitionMode.

notified by means of the configured callback.

return.

47 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

The integration of incompatible files is to be avoided. Minimum implementation is the version check of the header file inside the .c file (version numbers of .c and .h files

<span id="page-46-0"></span>**7.5 Version check**

must be identical).

<span id="page-46-1"></span>**7.5.1 Background & Rationale**

48 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Type of error Relevance Related error code Value [hex]*

Development ADC\_E\_UNINIT 0x0A

Runtime ADC\_E\_BUSY 0x0B

Runtime ADC\_E\_IDLE 0x0C

Development ADC\_E\_PARAM\_POINTER 0x0E

Development ADC\_E\_PARAM\_POINTER 0x14

0x0D

Development ADC\_E\_ALREADY\_INITIAL IZED

Adc\_Init has not been called prior to another function call (see

Adc\_StartGroupConversion was called while another conversion is already running or a HW trigger is already enabled or a request is already stored in the queue (see

**[SWS\\_Adc\\_00346,](#page-67-0) [SWS\\_Adc\\_00348,](#page-67-1)** 

**ADC352**).

**ADC350,SWS\_Adc\_00351,** 

Adc\_EnableHardwareTrigger was called while a conversion is ongoing or a HW trigger is already enabled or the maximum number of HW triggers is already enabled (see **[SWS\\_Adc\\_00321,](#page-73-0) [SWS\\_Adc\\_00349,](#page-73-1) [SWS\\_Adc\\_00353](#page-74-2)**

Adc\_DeInit was called while a conversion is still ongoing (see

Adc\_StopGroupConversion was called while no conversion was running (see **[SWS\\_Adc\\_00241](#page-70-2)**). Adc\_DisableHardwareTrigger was called while group is not enabled

Adc\_Init has been called while ADC

**[SWS\\_Adc\\_00112](#page-65-2)**).

(see **[SWS\\_Adc\\_00304](#page-76-1)**)

is already initialized (see **[SWS\\_Adc\\_00107](#page-62-1)**)

configuration)

Adc\_Init has been called with incorrect configuration parameter (configuration pointer is NULL\_PTR for post-build configuration or configuration pointer is not equal NULL\_PTR for pre-compile

Adc\_SetupResultBuffer or Adc\_GetVersionInfo called with

**[SWS\\_Adc\\_00154](#page-65-1)**, **[SWS\\_Adc\\_00294](#page-68-1)**, **[SWS\\_Adc\\_00295](#page-70-1)**, **SWS\_Adc\_00296**, **[SWS\\_Adc\\_00297](#page-74-1)**, **[SWS\\_Adc\\_00298](#page-76-0)**, **[SWS\\_Adc\\_00299](#page-78-1)**, **[SWS\\_Adc\\_00300](#page-79-1)**, **[SWS\\_Adc\\_00301](#page-82-1)**, **[SWS\\_Adc\\_00302,](#page-84-2) [SWS\\_Adc\\_00486,](#page-86-1) [SWS\\_Adc\\_00491,](#page-87-1) [SWS\\_Adc\\_00493,](#page-88-1) [SWS\\_Adc\\_00496,](#page-89-3)**.

0x18

0x1B

0x1C

0x1D

DEM

Development ADC\_E\_PARAM\_GROUP 0x15

Development ADC\_E\_WRONG\_CONV\_MODE 0x16

Development ADC\_E\_WRONG\_TRIGG\_SRC 0x17

Development ADC\_E\_NOTIF\_CAPABILIT

Development ADC\_E\_BUFFER\_UNINIT 0x19

Runtime ADC\_E\_NOT\_DISENGAGED 0x1A

Development ADC\_E\_POWER\_STATE\_NOT \_SUPPORTED

Runtime ADC\_E\_TRANSITION\_NOT\_ POSSIBLE

Development ADC\_E\_PERIPHERAL\_NOT\_ PREPARED

Y

49 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

-- Production -- Assigned by

invalid data buffer pointer, NULL\_PTR passed **SWS\_Adc\_00269**, **[SWS\\_Adc\\_00458](#page-84-3)**

Invalid group ID requested (see**[SWS\\_Adc\\_00125](#page-66-0)**, **[SWS\\_Adc\\_00126](#page-70-3)**, **SWS\_Adc\_00152**, **[SWS\\_Adc\\_00128](#page-74-3)**, **[SWS\\_Adc\\_00129](#page-76-2)**, **[SWS\\_Adc\\_00130](#page-78-2)**, **[SWS\\_Adc\\_00131](#page-79-2)**, **[SWS\\_Adc\\_00225,](#page-82-2) [SWS\\_Adc\\_00218](#page-84-4)**).

Adc\_EnableHardwareTrigger or Adc\_DisableHardwareTrigger called on a group with conversion mode configured as continuous

Adc\_StartGroupConversion or Adc\_StopGroupConversion called on a group with trigger source configured as hardware (see**[SWS\\_Adc\\_00133](#page-66-1)**, **[SWS\\_Adc\\_00164](#page-70-4)**).

Adc\_EnableHardwareTrigger or Adc\_DisableHardwareTrigger called on a group with trigger source configured as software API

Enable/disable notification function for a group whose configuration set has no notification available (see

Conversion started and result buffer pointer is not initialized (see**[SWS\\_Adc\\_00424](#page-68-2)**, **[SWS\\_Adc\\_00425](#page-74-6)**).

One or more ADC group/channel

Unsupported power state request

Requested power state can not be

ADC not prepared for target power

(see **[SWS\\_Adc\\_00136](#page-74-5)**, **[SWS\\_Adc\\_00137](#page-76-4)**).

**[SWS\\_Adc\\_00165](#page-78-3)**, **[SWS\\_Adc\\_00166](#page-79-3)**).

not in IDLE state **[SWS\\_Adc\\_00486](#page-86-1)**

**[SWS\\_Adc\\_00488,](#page-86-2) [SWS\\_Adc\\_00497](#page-89-4)**

reached directly **[SWS\\_Adc\\_00489,](#page-86-3) [SWS\\_Adc\\_00498,](#page-89-5)** 

**[SWS\\_Adc\\_00490](#page-86-4)**

state

(see**[SWS\\_Adc\\_00281](#page-74-4)**, **[SWS\\_Adc\\_00282](#page-76-3)**).

50 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Table 3: Error classification**

ADC\_E\_ALREADY\_INITIALIZED

ADC\_E\_PARAM\_POINTER

ADC\_E\_PARAM\_GROUP

ADC\_E\_WRONG\_TRIGG\_SRC

ADC\_E\_BUFFER\_UNINIT

ADC\_E\_PARAM\_GROUP

ADC\_E\_WRONG\_TRIGG\_SRC

ADC\_E\_UNINIT

ADC\_E\_UNINIT

ADC\_E\_UNINIT

ADC\_E\_PARAM\_GROUP

ADC\_E\_PARAM\_GROUP

ADC\_E\_UNINIT

ADC\_E\_PARAM\_GROUP

ADC\_E\_WRONG\_TRIGG\_SRC

ADC\_E\_WRONG\_CONV\_MODE

ADC\_E\_BUFFER\_UNINIT

ADC\_E\_UNINIT

ADC\_E\_UNINIT

51 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

Function called while result buffer

pointer is not initialized

<span id="page-50-1"></span><span id="page-50-0"></span>**7.6 Error detection 7.6.1 Development Error**

*Function Criteria of detection Related error code*

ADC initialization API called with incorrect configuration pointer

Function called with non existing

Function called for a group configured for hardware trigger

Function called while result buffer pointer is not initialized

Function called for a group configured for hardware trigger

Function called with non existing

Function called with non existing

Function called with non existing

Function called with non existing

Function called for a group configured for software API trigger source.

Function called for a group configured for Continuous conversion mode.

already initialized.

initialization.

initialization.

group.

source.

initialization.

group.

source.

group.

group.

group.

Adc\_EnableHardwareTrigger Function called prior to initialization.

initialization.

initialization.

Adc\_Init ADC driver and hardware

Adc\_DeInit Function called prior to

Adc\_StartGroupConversion Function called prior to

Adc\_StopGroupConversion Function called prior to

Adc\_GetGroupStatus Function called prior to

Adc\_ReadGroup Function called prior to

ADC\_E\_PARAM\_GROUP

ADC\_E\_WRONG\_TRIGG\_SRC

ADC\_E\_WRONG\_CONV\_MODE

ADC\_E\_NOTIF\_CAPABILIT

ADC\_E\_NOTIF\_CAPABILIT

ADC\_E\_UNINIT

ADC\_E\_UNINIT

ADC\_E\_UNINIT

ADC\_E\_UNINIT

ADC\_E\_UNINIT

ADC\_E\_UNINIT

\_SUPPORTED

PREPARED

ADC\_E\_UNINIT

\_SUPPORTED

Y

Y

ADC\_E\_PARAM\_GROUP

ADC\_E\_PARAM\_GROUP

ADC\_E\_PARAM\_GROUP

ADC\_E\_PARAM\_POINTER

ADC\_E\_PARAM\_GROUP

ADC\_E\_POWER\_STATE\_NOT

ADC\_E\_PERIPHERAL\_NOT\_

ADC\_E\_POWER\_STATE\_NOT

52 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Table 4: Error detection – Development Error**

Adc\_DisableHardwareTrigger Function called prior to initialization.

Adc\_EnableGroupNotification Function called prior to initialization.

Adc\_DisableGroupNotification Function called prior to initialization.

Adc\_SetupResultBuffer Function called prior to initialization.

Adc\_GetStreamLastPointer Function called prior to initialization.

Adc\_SetPowerState Function called prior to initialization.

state

Adc\_PreparePowerState Function called prior to initialization.

group.

NULL\_PTR.

group.dis

group.

group.

group.

Function called with non existing

Function called for a group configured for software API trigger source.

Function called for a group configured for Continuous conversion mode.

Function called with non existing

Function called and notification function pointer is NULL.

Function called with non existing

Function called and notification function pointer is NULL.

Function called with non existing

Function called with non existing

Adc\_GetVersionInfo Function called with NULL pointer. ADC\_E\_PARAM\_POINTER

Unsupported power state request

ADC not prepared for target power

Unsupported power state request

Adc\_GetCurrentPowerState Function called prior to initialization. ADC\_E\_UNINIT

Adc\_GetTargetPowerState Function called prior to initialization. ADC\_E\_UNINIT

Function called and DataBufferPtr is

ADC\_E\_BUSY

ADC\_E\_BUSY

ADC\_E\_BUSY

ADC\_E\_BUSY

ADC\_E\_IDLE

ADC\_E\_IDLE

ADC\_E\_IDLE

ADC\_E\_IDLE

POSSIBLE

POSSIBLE

ADC\_E\_NOT\_DISENGAGED

ADC\_E\_TRANSITION\_NOT\_

ADC\_E\_TRANSITION\_NOT\_

53 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Table 6: Error detection – Transient Faults**

**Table 5: Error detection – Runtime Error**

<span id="page-52-0"></span>**7.6.2 Runtime Error**

Adc\_DeInit Function called while conversion is running.

Adc\_EnableHardwareTrigger in state ADC\_IDLE.

Adc\_StartGroupConversion Function called while any group is not

in state ADC\_IDLE.

Function called while conversion request already stored in queue.

Function called while conversion of same group is already running.

Function called while HW trigger for the group is already enabled.

Function called while maximum number of available hardware triggers

is already enabled.

in state ADC\_IDLE.

Adc\_SetupResultBuffer Function called while any group is not

Adc\_StopGroupConversion Function called while group is in state ADC\_IDLE.

Adc\_ReadGroup Function called while group status is ADC\_IDLE

Adc\_GetStreamLastPointer Function called while group status is ADC\_IDLE

Adc\_SetPowerState One or more ADC group/channel not

Adc\_SetPowerState Requested power state can not be

Adc\_PreparePowerState Requested power state can not be

<span id="page-52-1"></span>**7.6.3 Transient Faults**

in IDLE state

reached directly

reached directly

Adc\_DisableHardwareTrigger Function called for a non enabled group.

54 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

55 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Description:* Type for reading the converted values of a channel group (raw, without further

<span id="page-54-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

StandardTypes.h Std\_VersionInfoType

*Range:* -- Implementation specific configuration data structure. *Description:* Data structure containing the set of configuration parameters required for initializing the ADC Driver and ADC HW Unit(s).

*Range:* -- -- The range of this type is µC specific and has to be

*Range:* -- -- The range of this type is µC specific and has to be

described by the supplier.

described by the supplier.

*Module Header File Imported Type* Std\_Types StandardTypes.h Std\_ReturnType

<span id="page-54-1"></span>**8.1 Imported types**

**[SWS\_Adc\_00364]** ⌈

<span id="page-54-2"></span>**8.2 Type definitions**

*Name:* Adc\_ConfigType *Type:* Structure

*Name:* Adc\_ChannelType

*Name:* Adc\_GroupType

*Description:* Numeric ID of an ADC channel.

*Description:* Numeric ID of an ADC channel group.

*Range:* -- -- Implementation specific.

<span id="page-54-3"></span>**8.2.1 Adc\_ConfigType**

*Available via:* Adc.h

<span id="page-54-4"></span>**8.2.2 Adc\_ChannelType**

*Type:* uint

*Available via:* Adc.h

<span id="page-54-5"></span>**8.2.3 Adc\_GroupType**

**[SWS\_Adc\_00507]** ⌈

*Type:* uint

*Available via:* Adc.h

**[SWS\_Adc\_00508]** ⌈

*Type:* int

<span id="page-54-6"></span>**8.2.4 Adc\_ValueGroupType**

*Name:* Adc\_ValueGroupType

**[SWS\_Adc\_00506]** ⌈

**[SWS\_Adc\_00505]** ⌈

⌋ ()

⌋ ()

⌋ ()

⌋ ()

scaling, alignment according precompile switch ADC\_RESULT\_ALIGNMENT).

The result values shall be stored in an integer buffer, i.e. an array of integers.

 **[SWS\_Adc\_00318]** ⌈In single value access mode the result buffer shall have as many elements as channels belonging to the group. In this way each buffer element corresponds to a channel, in the order the channels are defined in the

 **[SWS\_Adc\_00319]** ⌈In streaming access mode the result buffer shall have m\*n elements, where n is the number of channels belonging to the group, m the number of samples acquired per channel. In this way the first m elements belong to the first channel in the group, the second m elements to the second channel and

 **[SWS\_Adc\_00320]** ⌈The dimension (in number of bits) of each buffer element (of type integer) shall be uniform, tailored on the largest (in number of bits) channel

*Note: The information about number of channels belonging to the group and number of samples acquired per channel can be derived from the group configuration data.*

*Range:* -- -- The range of this type is µC specific and has to be

described by the supplier.

described by the supplier.

*Note: Only if all ADC channels of all ADC groups have 8 bit resolution,* 

*Adc\_ValueGroupType can be configured as 8 bit data type.*

The following rules shall apply to the driver implementation:

*Available via:* Adc.h

group.⌋ (SRS\_Adc\_12819)

so on.⌋ (SRS\_Adc\_12825)

<span id="page-55-0"></span>**8.2.5 Adc\_PrescaleType**

*Name:* Adc\_PrescaleType

<span id="page-55-1"></span>**8.2.6 Adc\_ConversionTimeType**

*Description:* Type of clock prescaler factor.

*Name:* Adc\_ConversionTimeType

(This is not an API type).

**[SWS\_Adc\_00509]** ⌈

*Type:* uint

*Available via:* Adc.h

**[SWS\_Adc\_00510]** ⌈

*Type:* uint

⌋ ()

belonging to any group.⌋ (SRS\_Adc\_12822)

⌋ ()

56 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Description:* Type of conversion time, i.e. the time during which the sampled analogue value is

*Range:* -- -- The range of this type is µC specific and has to be

57 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

converted into digital representation.

*Range:* -- -- The range of this type is µC specific and has to be

*Range:* -- -- The range of this type is µC specific and has to be

*Range:* ADC\_IDLE --- The conversion of the specified group has not been started.

ADC\_STREAM\_COMPLETED --- The result buffer is completely filled

*Description:* Current status of the conversion of the requested ADC Channel group.

*Description:* Type of sampling time, i.e. the time during which the value is sampled, (in clock-

described by the supplier.

described by the supplier.

- No result is available. ADC\_BUSY --- The conversion of the specified group has been started

- So far no result is available. ADC\_COMPLETED --- A conversion round (which is not the final one) of the

specified group has been finished.

samples to be acquired is available

- A result is available for all channels of the group.

- For each channel of the selected group the number of

and is still going on.

(This is not an API type).

(This is not an API type).

*Description:* Type of channel resolution in number of bits. (This is not an API type).

*Available via:* Adc.h

**[SWS\_Adc\_00511]** ⌈

*Type:* uint

*Available via:* Adc.h

**[SWS\_Adc\_00512]** ⌈

*Type:* uint8

*Available via:* Adc.h

<span id="page-56-2"></span>**8.2.9 Adc\_StatusType**

*Name:* Adc\_StatusType *Type:* Enumeration

**[SWS\_Adc\_00513]** ⌈

*Available via:* Adc.h

**[SWS\_Adc\_00514]** ⌈

<span id="page-56-3"></span>**8.2.10 Adc\_TriggerSourceType**

⌋ ()

<span id="page-56-1"></span>**8.2.8 Adc\_ResolutionType**

<span id="page-56-0"></span>**8.2.7 Adc\_SamplingTimeType**

*Name:* Adc\_SamplingTimeType

cycles).

*Name:* Adc\_ResolutionType

⌋ ()

⌋ ()

⌋ ()

ADC channel group is performed after the

In case of 'group trigger source software', a started One-Shot conversion can be stopped by a

In case of 'group trigger source hardware', a started One-Shot conversion can be stopped by disabling the trigger event (if supported by

'Continuous conversion mode' is only available for

A started 'Continuous conversion' can be stopped

ADC channel group are performed.

'group trigger source software'.

by a software API call.

configured trigger event.

software API call.

hardware). ADC\_CONV\_MODE\_CONTINUOUS -- Repeated conversions of each ADC channel in an

58 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Description:* Type for assignment of channels to a channel group (this is not an API type).

*Name:* Adc\_TriggerSourceType

*Range:* ADC\_TRIGG\_SRC\_SW -- Group is triggered by a software API call.

*Description:* Type for configuring the trigger source for an ADC Channel group.

*Description:* Type for configuring the conversion mode of an ADC Channel group.

*Range:* 0..255 -- --

*Description:* Priority level of the channel. Lowest priority is 0.

ADC\_TRIGG\_SRC\_HW -- Group is triggered by a hardware event.

*Range:* ADC\_CONV\_MODE\_ONESHOT --Exactly one conversion of each channel in an

*Type:* Enumeration

<span id="page-57-0"></span>**8.2.11 Adc\_GroupConvModeType**

*Name:* Adc\_GroupConvModeType

*Available via:* Adc.h

**[SWS\_Adc\_00515]** ⌈

*Available via:* Adc.h

**[SWS\_Adc\_00516]** ⌈

*Type:* uint8

*Available via:* Adc.h

**[SWS\_Adc\_00517]** ⌈

*Available via:* Adc.h

<span id="page-57-2"></span>**8.2.13 Adc\_GroupDefType**

*Name:* Adc\_GroupDefType

*Type:* implementation\_specific

<span id="page-57-1"></span>**8.2.12 Adc\_GroupPriorityType**

*Name:* Adc\_GroupPriorityType

⌋ ()

⌋ ()

*Type:* Enumeration

⌋ ()

as the stream buffer is full (number of samples

even if the stream buffer is full (number of samples reached) by wrapping around the

signal (only if supported by the ADC hardware).

signal (only if supported by the ADC hardware).

signal (only if supported by the ADC hardware).

59 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Range:* ADC\_HW\_TRIG\_RISING\_EDGE -- React on the rising edge of the hardware trigger

ADC\_HW\_TRIG\_FALLING\_EDGE -- React on the falling edge of the hardware trigger

ADC\_HW\_TRIG\_BOTH\_EDGES -- React on both edges of the hardware trigger

⌋ ()

⌋ ()

⌋ ()

⌋ ()

<span id="page-58-0"></span>**8.2.14 Adc\_StreamNumSampleType**

<span id="page-58-1"></span>**8.2.15 Adc\_StreamBufferModeType**

<span id="page-58-2"></span>**8.2.16 Adc\_GroupAccessModeType**

*Type:* Enumeration

<span id="page-58-3"></span>**8.2.17 Adc\_HwTriggerSignalType**

*Type:* Enumeration

*Name:* Adc\_GroupAccessModeType

*Name:* Adc\_HwTriggerSignalType

*Name:* Adc\_StreamBufferModeType

*Name:* Adc\_StreamNumSampleType

*Range:* -- -- The range of this type is µC specific and has to be

(in single access mode, parameter is 1).

*Description:* Type for configuring the streaming access mode buffer type.

*Range:* ADC\_ACCESS\_MODE\_SINGLE --Single value access mode.

*Description:* Type for configuring the access mode to group conversion results.

ADC\_ACCESS\_MODE\_STREAMING --Streaming access mode.

*Description:* Type for configuring the number of group conversions in streaming access mode

*Range:* ADC\_STREAM\_BUFFER\_LINEAR --The ADC Driver stops the conversion as soon

reached). ADC\_STREAM\_BUFFER\_CIRCULAR --The ADC Driver continues the conversion

stream buffer itself.

described by the supplier.

**[SWS\_Adc\_00518]** ⌈

*Type:* uint

*Available via:* Adc.h

**[SWS\_Adc\_00519]** ⌈

*Available via:* Adc.h

**[SWS\_Adc\_00528]** ⌈

*Available via:* Adc.h

**[SWS\_Adc\_00520]** ⌈

*Type:* Enumeration

group level, if a group is interrupted by a higher priority group. The complete conversion round of the interrupted group (all group channels)is restarted after the higher priority group conversion is finished. If the group is configured in streaming access mode, only the results of the interrupted conversion round are

group level, if a group is interrupted by a higher priority group. The conversion round of the interrupted group is

completed after the higher priority group conversion is finished. Results of previous conversion rounds which are already written to the result buffer are not

discarded. Results of previous conversion rounds which are already written to the result buffer are not

affected.

ADC\_GROUP\_REPL\_SUSPEND\_RESUME --Suspend/Resume mechanism is used on

60 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Range:* ADC\_GROUP\_REPL\_ABORT\_RESTART --Abort/Restart mechanism is used on

*Description:* Type for configuring on which edge of the hardware trigger signal the driver should

*Range:* -- -- The range of this type is µC specific and has to be

*Description:* Type for the reload value of the ADC module embedded timer (only if supported

*Available via:* Adc.h

**[SWS\_Adc\_00521]** ⌈

*Type:* uint

*Available via:* Adc.h

**[SWS\_Adc\_00522]** ⌈

*Available via:* Adc.h

**[SWS\_Adc\_00523]** ⌈

*Type:* Enumeration

*Type:* Enumeration

<span id="page-59-0"></span>**8.2.18 Adc\_HwTriggerTimerType**

*Name:* Adc\_HwTriggerTimerType

<span id="page-59-1"></span>**8.2.19 Adc\_PriorityImplementationType**

<span id="page-59-2"></span>**8.2.20 Adc\_GroupReplacementType**

*Name:* Adc\_GroupReplacementType

by the ADC hardware).

*Name:* Adc\_PriorityImplementationType

*Description:* Type for configuring the prioritization mechanism.

*Range:* ADC\_PRIORITY\_NONE -- priority mechanism is not available

⌋ ()

⌋ ()

⌋ ()

react, i.e. start the conversion (only if supported by the ADC hardware).

described by the supplier.

ADC\_PRIORITY\_HW -- Hardware priority mechanism is available only

ADC\_PRIORITY\_HW\_SW -- Hardware and software priority mechanism is available

affected.

*Description:* Replacement mechanism, which is used on ADC group level, if a group conversion

*Range:* ADC\_RANGE\_UNDER\_LOW -- Range below low limit - low limit value included

ADC\_RANGE\_OVER\_HIGH -- Range above high limit

ADC\_RANGE\_NOT\_UNDER\_LOW -- Range above low limit

*Description:* In case of active limit checking: defines which conversion values are taken into

*Description:* Type for alignment of ADC raw results in ADC result buffer (left/right alignment).

*Range:* 1..255 -- power modes with decreasing power consumptions.

ADC\_FULL\_POWER 0 Full Power *Description:* Power state currently active or set as target power state.

ADC\_RANGE\_BETWEEN -- Range between low limit and high limit - high limit value included

ADC\_RANGE\_ALWAYS -- Complete range - independent from channel limit

ADC\_RANGE\_NOT\_BETWEEN -- Range above high limit or below low limit - low limit value included ADC\_RANGE\_NOT\_OVER\_HIGH -- Range below high limit - high limit value included

settings

account related to the boardes defineed with AdcChannelLowLimit and

is interrupted by a group which has a higher priority.

*Available via:* Adc.h

**[SWS\_Adc\_00524]** ⌈

*Available via:* Adc.h

**[SWS\_Adc\_00525]** ⌈

*Available via:* Adc.h

**[SWS\_Adc\_00526]** ⌈

*Available via:* Adc.h

**[SWS\_Adc\_00527]** ⌈

<span id="page-60-1"></span>**8.2.22 Adc\_ResultAlignmentType**

*Type:* Enumeration

<span id="page-60-2"></span>**8.2.23 Adc\_PowerStateType**

*Type:* Enumeration

*Name:* Adc\_PowerStateType

<span id="page-60-3"></span>**8.2.24 Adc\_PowerStateRequestResultType**

*Name:* Adc\_ResultAlignmentType

*Type:* Enumeration

<span id="page-60-0"></span>**8.2.21 Adc\_ChannelRangeSelectType**

*Name:* Adc\_ChannelRangeSelectType

AdcChannelHighLimit.

*Range:* ADC\_ALIGN\_LEFT -- left alignment

ADC\_ALIGN\_RIGHT -- right alignment

⌋ ()

⌋ ()

⌋ ()

⌋ ()

61 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

62 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

The following rules regarding initialization of controller registers apply to this driver

**[SWS\_Adc\_00054]** ⌈In case of Variant PB: The function Adc\_Init shall initialize the ADC hardware units and driver according to the configuration set referenced by

ConfigPtr.⌋ (SRS\_BSW\_00405, SRS\_BSW\_00101, SRS\_BSW\_00414,

**[SWS\_Adc\_00056]**⌈The function Adc\_Init shall only initialize the configured resources. Resources that are not contained in the configuration file shall not be

*Name:* Adc\_PowerStateRequestResultType

*Range:* ADC\_SERVICE\_ACCEPTED 0Power state change executed.

*Description:* Result of the requests related to power state transitions.

const Adc\_ConfigType\* ConfigPtr

(Variant PC requires a NULL\_PTR).

*Parameters (in):* ConfigPtr Pointer to configuration set in Variant PB

*Description:* Initializes the ADC hardware units and driver.

ADC\_NOT\_INIT 1ADC Module not initialized. ADC\_SEQUENCE\_ERROR 2Wrong API call sequence.

ADC\_HW\_FAILURE 3 The HW module has a failure which prevents it to

ADC\_POWER\_STATE\_NOT\_SUPP 4ADC Module does not support the requested power state. ADC\_TRANS\_NOT\_POSSIBLE 5ADC Module cannot transition directly from the

enter the required power state.

or the HW peripheral is still busy.

current power state to the requested power state

*Type:* Enumeration

*Available via:* Adc.h

**[SWS\_Adc\_00365]** ⌈ *Service name:* Adc\_Init

*Service ID[hex]:* 0x00

*Parameters (out):* None *Return value:* None

*Available via:* Adc.h

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-61-1"></span>**8.3.1 Adc\_Init**

*Parameters (inout):*

⌋ ()

<span id="page-61-0"></span>**8.3 Function definitions**

*Syntax:* void Adc\_Init(

)

None

SRS\_SPAL\_12057, SRS\_SPAL\_12461)

touched.⌋ (SRS\_SPAL\_12125)

implementation:

⌋ ()

63 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

const Adc\_ValueGroupType\* DataBufferPtr

*Parameters (in):* Group Numeric ID of requested ADC channel group. DataBufferPtr pointer to result data buffer

 **[SWS\_Adc\_00246]** ⌈If the hardware allows for only one usage of the register, the driver module implementing that functionality is responsible for initializing the

**[SWS\_Adc\_00247]** ⌈If the register can affect several hardware modules and if it

**[SWS\_Adc\_00248]** ⌈If the register can affect several hardware modules and if it

**[SWS\_Adc\_00249]** ⌈One-time writable registers that require initialization directly

**[SWS\_Adc\_00250]** ⌈All other registers shall be initialized by the startup code.⌋

after reset shall be initialized by the startup code.⌋ (SRS\_SPAL\_12461)

**[SWS\_Adc\_00077]** ⌈The function Adc\_Init shall disable the notifications and

called when the ADC driver and hardware are already initialized, the function

hardware trigger capability (if statically configured as active).⌋ (SRS\_Adc\_12318)

**[SWS\_Adc\_00307]** ⌈The function Adc\_Init shall set all groups to ADC\_IDLE state.⌋ ()

<span id="page-62-1"></span>**[SWS\_Adc\_00107]**⌈If development error detection for the ADC module is enabled:if

Adc\_Init shall raise development error ADC\_E\_ALREADY\_INITIALIZED and return without any action.⌋ (SRS\_BSW\_00406, SRS\_BSW\_00386, SRS\_SPAL\_12448)

is not an I/O register, it shall be initialized by the MCU driver.⌋

is an I/O register, it shall be initialized by the PORT driver.⌋ (SRS\_SPAL\_12461)

register.⌋ (SRS\_SPAL\_12461)

(SRS\_SPAL\_12461)

(SRS\_SPAL\_12461)

<span id="page-62-0"></span>**8.3.2 Adc\_SetupResultBuffer**

*Service name:* Adc\_SetupResultBuffer (draft)

)

None

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

*Syntax:* Std\_ReturnType Adc\_SetupResultBuffer( Adc\_GroupType Group,

**[SWS\_Adc\_91000]** ⌈

*Service ID[hex]:* 0x0c

*Parameters (out):* None

*Parameters (inout):*

E\_NOT\_OK: operation failed or development error

E\_NOT\_OK: operation failed or development error

Std\_ReturnType E\_OK: result buffer pointer initialized correctly

conversion results will be stored. The application has to ensure that the application buffer, where DataBufferPtr points to, can hold all the conversion results of the specified group. The initialization with Adc\_SetupResultBuffer is required after

occured *Description:* Initializes ADC driver with the group specific result buffer start address where the

const Adc\_ValueGroupType\* DataBufferPtr

Std\_ReturnType E\_OK: result buffer pointer initialized correctly

conversion results will be stored. The application has to ensure that the application buffer, where DataBufferPtr points to, can hold all the conversion results of the specified group. The initialization with Adc\_SetupResultBuffer is required after

occured *Description:* Initializes ADC driver with the group specific result buffer start address where the

The synchronized API was set to obsolete with the concept MCAL Multicore

**[SWS\_Adc\_00420]** ⌈The function Adc\_SetupResultBuffer shall initialize the result buffer pointer of the selected group with the address value passed as parameter.⌋ ()

**[SWS\_Adc\_00421]** ⌈The ADC module's environment shall ensure that no group conversions are started without prior initialization of the according result buffer

**[SWS\_Adc\_00422]** ⌈The ADC module's environment shall ensure that the

*Parameters (in):* Group Numeric ID of requested ADC channel group. DataBufferPtr pointer to result data buffer

reset, before a group conversion can be started.

reset, before a group conversion can be started.

64 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

application buffer, which address is passed as parameter in Adc\_SetupResultBuffer,

*Return value:*

⌋ ()

**Tags:**

*Available via:* Adc.h

**[SWS\_Adc\_00419]** ⌈

*Service ID[hex]:* 0x0c

*Parameters (out):* None

*Available via:* Adc.h

*Parameters (inout):*

*Return value:*

⌋ ()

Distribution.

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

atp.Status=draft

*Service name:* Adc\_SetupResultBuffer (obsolete)

)

None

**Tags:**

pointer to point to a valid result buffer.⌋ ()

atp.Status=obsolete

*Syntax:* Std\_ReturnType Adc\_SetupResultBuffer( Adc\_GroupType Group,

65 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Description:* Returns all ADC HW Units to a state comparable to their power on reset state.

**[SWS\_Adc\_00110]** ⌈The function Adc\_DeInit shall return all ADC HW Units to a state comparable to their power on reset state. Values of registers which are not writeable are excluded. It's the responsibility of the hardware design that this state

**[SWS\_Adc\_00111]** ⌈The function Adc\_DeInit shall disable all used interrupts and

does not lead to undefined activities in the µC.⌋ (SRS\_SPAL\_12163)

notifications.⌋ (SRS\_BSW\_00336, SRS\_SPAL\_12163)

has the according size to hold all group channel conversion results and if streaming access is selected, hold these results multiple times as specified with streaming

**[SWS\_Adc\_00423]**⌈If development error detection for the ADC module is enabled: if the channel group ID is non-existing, the function Adc\_SetupResultBuffer shall raise

**[SWS\_Adc\_00434]** ⌈If development error detection for the ADC module is enabled: when called prior to initializing the driver, the function Adc\_SetupResultBuffer shall

**[SWS\_Adc\_00457]**⌈If development error detection for the ADC module is enabled: when called with a NULL\_PTR as DataBufferPtr, the function Adc\_SetupResultBuffer

development error ADC\_E\_PARAM\_GROUP and return without any action.⌋ ()

**[SWS\_Adc\_00433]** ⌈If called while group is not in state ADC\_IDLE, function

Adc\_SetupResultBuffer shall report a runtime error ADC\_E\_BUSY.⌋ ()

shall raise development error ADC\_E\_PARAM\_POINTER.⌋ ()

sample parameter (see ADC292).⌋ ()

raise development error ADC\_E\_UNINIT.⌋ ()

<span id="page-64-0"></span>**8.3.3 Adc\_DeInit**

**[SWS\_Adc\_00366]** ⌈

*Service ID[hex]:* 0x01

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Available via:* Adc.h

*Parameters (inout):*

⌋ ()

*Service name:* Adc\_DeInit

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void Adc\_DeInit(

)

None

void

66 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**[SWS\_Adc\_00358]** ⌈The ADC module's environment shall not call the function

On/Off by the configuration parameter: AdcDeInitApi.⌋ (SRS\_BSW\_00171)

development error ADC\_E\_UNINIT and return without any action.⌋

(SRS\_BSW\_00406, SRS\_BSW\_00386, SRS\_SPAL\_12448)

<span id="page-65-0"></span>**8.3.4 Adc\_StartGroupConversion**

*Service name:* Adc\_StartGroupConversion

)

None

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

*Syntax:* void Adc\_StartGroupConversion(

Adc\_GroupType Group

*Parameters (in):* Group Numeric ID of requested ADC Channel group.

*Description:* Starts the conversion of all channels of the requested ADC Channel group.

**[SWS\_Adc\_00367]** ⌈

*Service ID[hex]:* 0x02

*Parameters (out):* None *Return value:* None

*Available via:* Adc.h

*Parameters (inout):*

**[SWS\_Adc\_00228]** ⌈The function Adc\_DeInit shall be pre compile time configurable

<span id="page-65-2"></span>**[SWS\_Adc\_00112]** ⌈If calledwhile not all groups are either in state ADC\_IDLE or state ADC\_STREAM\_COMPLETED, while no conversion is ongoing (ADC groups which are implicitly stopped), the function Adc\_DeInit shall report a runtime error.⌋

<span id="page-65-1"></span>**[SWS\_Adc\_00154]** ⌈If development error detection for the ADC module is enabled: if called before the module has been initialized, the function Adc\_DeInit shall raise

Adc\_DeInit while any group is not in state ADC\_IDLE.⌋ ()

67 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**[SWS\_Adc\_00061**] ⌈The function Adc\_StartGroupConversion shall start the

result buffer pointer, that conversion result storage always starts, after calling

**[SWS\_Adc\_00156]** ⌈The function Adc\_StartGroupConversion shall NOT

by a separate API call).⌋ (SRS\_Adc\_12317, SRS\_Adc\_12318)

time configurable On/Off by the configuration parameter

Adc\_StartGroupConversion shall raise development error

<span id="page-66-0"></span>AdcEnableStartStopGroupApi.⌋ (SRS\_BSW\_00171)

**[SWS\_Adc\_00146]** ⌈The ADC module's environment shall only call

group configuration, one-shot or continuous conversion is started.⌋

conversion of all channels of the requested ADC Channel group. Depending on the

**[SWS\_Adc\_00431]**⌈The function Adc\_StartGroupConversion shall reset the internal

Adc\_StartGroupConversion, at the result buffer base address which was configured

automatically enable the notification mechanism for that group (this has to be done

Adc\_StartGroupConversion for groups configured with software trigger source.⌋

**[SWS\_Adc\_00259]**⌈The function Adc\_StartGroupConversion shall be pre-compile

Adc\_StartGroupConversion shall raise development error ADC\_E\_PARAM\_GROUP

[SWS\_Adc\_00133] ⌈If development error detection for the ADC module is enabled:

ADC\_E\_WRONG\_TRIGG\_SRC and return without any action.⌋ (SRS\_BSW\_00386,

when called on a group with trigger source configured as hardware, function

[SWS\_Adc\_00125] ⌈If development error detection for the ADC module is

enabled:when called with a non-existing channel group ID, function

<span id="page-66-1"></span>and return without any action.⌋ (SRS\_BSW\_00323, SRS\_BSW\_00386,

⌋ ()

(SRS\_Adc\_12364)

SRS\_SPAL\_12448)

SRS\_SPAL\_12448)

with Adc\_SetupResultBuffer.⌋ ()

(SRS\_Adc\_12817, SRS\_Adc\_12364)

68 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

<span id="page-67-0"></span>**[SWS\_Adc\_00346]** ⌈If the priority mechanism is disabled and the queuing is

not in state ADC\_IDLE, the function Adc\_StartGroupConversion shall report a

**[SWS\_Adc\_00426]** ⌈If the priority mechanism is disabled and the queuing is

*Software triggered groups configured in one-shot, single-access mode*

*Software triggered groups configured in continuous, linear streaming access* 

*Hardware triggered groups configured in one-shot, linear streaming access* 

<span id="page-67-1"></span>**[SWS\_Adc\_00348]** ⌈If the priority mechanism is enabled: when called while agroup,

*Note: The condition that the group is not in state ADC\_IDLE means in this context:*

*A conversion request for the same group is already stored one time in the* 

**[SWS\_Adc\_00427]** ⌈If the priority mechanism is enabled: when called while a group,

ADC\_STREAM\_COMPLETED, the function Adc\_StartGroupConversion shall report

which can be implicitly stopped, is not in state ADC\_IDLE and not in state

**[SWS\_Adc\_00351]** ⌈If the priority mechanism is disabled and the queuing is enabled: when called while a group, which can not be implicitly stopped, is not in state ADC\_IDLE, the function Adc\_StartGroupConversion shall report a runtime error

Adc\_StartGroupConversion shall report a runtime error ADC\_E\_BUSY.⌋ ()

which can not be implicitly stopped, is not in state ADC\_IDLE, the function Adc\_StartGroupConversion shall report a runtime error ADC\_E\_BUSY.⌋ ()

*The conversion of the same group is currently ongoing*

disabled: when called while any of the groups, which can be implicitly stopped, is not in state ADC\_IDLE and not in state ADC\_STREAM\_COMPLETED, the function

runtime error ADC\_E\_BUSY.⌋ ()

*or*

*mode*

*mode* 

*or*

*queue*

ADC\_E\_BUSY.⌋ ()

a runtime error ADC\_E\_BUSY.⌋ ()

*Any conversion is ongoing*

*Any HW trigger is enabled*

*Note: Groups which can be implicitly stopped are:*

disabled : when called while any of the groups, which can not be implicitly stopped, is

*Note: The condition that any group is not in state ADC\_IDLE means in this context:*

69 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**[SWS\_Adc\_00428]** ⌈If the priority mechanism is disabled and the queuing is

ADC\_IDLE and not in state ADC\_STREAM\_COMPLETED, the function Adc\_StartGroupConversion shall report a runtime error ADC\_E\_BUSY.⌋ ()

<span id="page-68-1"></span>**[SWS\_Adc\_00294]** ⌈If development error detection for the ADC module is

Adc\_StartGroupConversion shall raise development error ADC\_E\_UNINIT.⌋

Adc\_SetupResultBuffer, the function Adc\_StartGroupConversion shall raise

<span id="page-68-2"></span>**[SWS\_Adc\_00424]** ⌈If development error detection for the ADC module is enabled:

enabled:when called prior to initializing the driver, the function

when called prior to initializing the result buffer pointer with function

development error ADC\_E\_BUFFER\_UNINIT.⌋ ()

*Syntax:* void Adc\_StopGroupConversion(

Adc\_GroupType Group

*Parameters (in):* Group Numeric ID of requested ADC Channel group.

*Description:* Stops the conversion of the requested ADC Channel group.

<span id="page-68-0"></span>**8.3.5 Adc\_StopGroupConversion**

*Service name:* Adc\_StopGroupConversion

)

None

(SRS\_BSW\_00406)

**[SWS\_Adc\_00368]** ⌈

*Service ID[hex]:* 0x03

*Parameters (out):* None *Return value:* None

*Available via:* Adc.h

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

enabled: when called while a group, which can be implicitly stopped, is not in state

70 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**[SWS\_Adc\_00385]** ⌈When the ADC Channel Group is in one-shot and softwaretrigger mode, the function Adc\_StopGroupConversion shall stop an ongoing

**[SWS\_Adc\_00437]** ⌈When the ADC Channel Group is in one-shot and softwaretrigger mode, the function Adc\_StopGroupConversion shall remove a start/restart request of the group from the queue, if queuing is enabled and a start/restart request

**[SWS\_Adc\_00386]** ⌈When the ADC Channel Group is in continuous-conversion and software-trigger mode, the function Adc\_StopGroupConversion shall stop an ongoing

**[SWS\_Adc\_00438]** ⌈When the ADC Channel Group is in continuous-conversion and

software-trigger mode, the function Adc\_StopGroupConversion shall remove a start/restart request of the group from the queue, if queuing is enabled and a

**[SWS\_Adc\_00155]**⌈The function Adc\_StopGroupConversion shall automatically

*Groups which are implicitly stopped shall not disable the group notification until* 

**[SWS\_Adc\_00360]** ⌈The function Adc\_StopGroupConversion shall set the group

**[SWS\_Adc\_00283]**⌈The ADC module's environment shall only call the function Adc\_StopGroupConversion for groups configured with trigger source software.⌋

**[SWS\_Adc\_00260]**⌈The function Adc\_StopGroupConversion shall be pre compile

time configurable On/Off by the configuration parameter

AdcEnableStartStopGroupApi.⌋ (SRS\_BSW\_00171)

disable group notification for the requested group.⌋ (SRS\_Adc\_12317)

conversion of the group.⌋ (SRS\_Adc\_12364)

conversion of the group.⌋ (SRS\_Adc\_12364)

start/restart request is stored in the queue.⌋ ()

*Adc\_StopGroupConversion is called.*

status to state ADC\_IDLE.⌋ ()

(SRS\_Adc\_12817)

is stored in the queue.⌋ ()

⌋ ()

*Note:*

71 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

Adc\_ValueGroupType\* DataBufferPtr

*Parameters (in):* Group Numeric ID of requested ADC channel group.

<span id="page-70-3"></span>**[SWS\_Adc\_00126]** ⌈If development error detection for the ADC module is enabled:if the group ID is non-existing, the function Adc\_StopGroupConversion shall raise

<span id="page-70-4"></span>**[SWS\_Adc\_00164]**⌈If development error detection for the ADC module is enabled:if

ADC\_E\_WRONG\_TRIGG\_SRC and return without any action.⌋ (SRS\_BSW\_00386,

<span id="page-70-2"></span>**[SWS\_Adc\_00241]** ⌈When called while the group is in state ADC\_IDLE, the function Adc\_StopGroupConversion shall report a runtime error

*Note: For groups which are implicitly stopped (groups with conversion mode one-shot or groups with linear streaming buffer mode), state is ADC\_STREAM\_COMPLETED until results are accessed with Adc\_ReadGroup or Adc\_GetStreamLastPointer API functions or until group is explicitly stopped by Adc\_StopGroupConversion API.*

<span id="page-70-1"></span>**[SWS\_Adc\_00295]**⌈If development error detection for the ADC module is enabled: if called prior to initializing the module, function Adc\_StopGroupConversion shall raise

*All groups which are started with Adc\_StartGroupConversion should also be stopped with Adc\_StopGroupConversion, before they are started again to reset the group status to ADC\_IDLE. Exceptions to this rule are groups which are implicitly stopped because of the selected conversion mode (linear buffer with streaming access mode or one-shot conversion mode with single access).These groups can also be restarted* 

ADC\_E\_IDLE.⌋(SRS\_BSW\_00323, SRS\_BSW\_00386, SRS\_SPAL\_12448)

development error ADC\_E\_UNINIT and return without any action.⌋

*while the group is in state ADC\_STREAM\_COMPLETED.*

*Syntax:* Std\_ReturnType Adc\_ReadGroup(

Adc\_GroupType Group,

development error ADC\_E\_PARAM\_GROUP and return without any action.⌋

(SRS\_BSW\_00323, SRS\_BSW\_00386, SRS\_SPAL\_12448)

Adc\_StopGroupConversion shall raise development error

SRS\_SPAL\_12448)

(SRS\_BSW\_00406)

<span id="page-70-0"></span>**8.3.6 Adc\_ReadGroup**

**[SWS\_Adc\_00369]** ⌈

*Service ID[hex]:* 0x04

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* Adc\_ReadGroup

)

*Note:*

the group has a trigger source configured as hardware, function

72 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**[SWS\_Adc\_00359]** ⌈The function Adc\_ReadGroup shall be pre-compile configurable

*Parameters (inout):*

*Return value:*

⌋ ()

*Available via:* Adc.h

None

configured).

conversion results of the requested group.⌋ ()

access mode.⌋ (SRS\_Adc\_12291)

(SRS\_Adc\_12291)

streaming access mode.⌋ (SRS\_Adc\_12291)

*Parameters (out):* DataBufferPtr ADC results of all channels of the selected group are stored

*Description:* Reads the group conversion result of the last completed conversion round of the

occured

**[SWS\_Adc\_00075]**⌈The function Adc\_ReadGroup shall read the latest available

**[SWS\_Adc\_00113]**⌈The function Adc\_ReadGroup shall read the raw converted values without further scaling. The read values shall be aligned according the

**[SWS\_Adc\_00122]**⌈If applicable, the function Adc\_ReadGroup shall mask out all information or diagnostic bits provided by the conversion but not belonging to the

(SRS\_SPAL\_12063, SRS\_Adc\_12819, SRS\_Adc\_12292, SRS\_Adc\_12824)

**[SWS\_Adc\_00329]** ⌈Calling function Adc\_ReadGroup while group status is ADC\_STREAM\_COMPLETED shall trigger a state transition to ADC\_BUSY for continuous conversion modes (single access mode or circular streaming buffer mode) and hardware triggered groups in single access mode or circular streaming

**[SWS\_Adc\_00330]** ⌈Calling function Adc\_ReadGroup while group status is ADC\_STREAM\_COMPLETED shall trigger a state transition to ADC\_IDLE for software triggered conversion modes which automatically stop the conversion (streaming buffer with linear access mode or one-shot conversion mode with single access) and for the hardware triggered conversion mode in combination with linear

**[SWS\_Adc\_00331]** ⌈Calling function Adc\_ReadGroup while group status is

ADC\_COMPLETED shall trigger a state transition to ADC\_BUSY.⌋

On/Off by the configuration parameter AdcReadGroupApi.⌋ ()

configuration parameter setting of ADC\_RESULT\_ALIGNMENT.⌋

conversion results themselves.⌋ (SRS\_Adc\_12283, SRS\_Adc\_12819)

in the data buffer addressed with the pointer.

E\_NOT\_OK: no results are available or development error

Std\_ReturnType E\_OK: results are available and written to the data buffer

requested group and stores the channel values starting at the DataBufferPtr address. The group channel values are stored in ascending channel number order

( in contrast to the storage layout of the result buffer if streaming access is

73 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Description:* Enables the hardware trigger for the requested ADC Channel group.

**[SWS\_Adc\_00388]**⌈When called while the group status is ADC\_IDLE and the group conversion was not started (no results are available from previous conversions), the

**[SWS\_Adc\_00152]**⌈If development error detection for the ADC module is enabled: if the group ID is non-existing, the function Adc\_ReadGroup shall raise development

**[SWS\_Adc\_00296]**⌈If development error detection for the ADC module is enabled: when called prior to initializing the driver, the function Adc\_ReadGroup shall raise

error ADC\_E\_PARAM\_GROUP and return E\_NOT\_OK.⌋ (SRS\_BSW\_00323,

function Adc\_ReadGroup shall report a runtime error ADC\_E\_IDLE.⌋ ()

development error ADC\_E\_UNINIT and return E\_NOT\_OK.⌋ ()

Adc\_GroupType Group

*Parameters (in):* Group Numeric ID of requested ADC Channel group.

*Description:* Enables the hardware trigger for the requested ADC Channel group.

SRS\_BSW\_00386, SRS\_SPAL\_12448)

<span id="page-72-0"></span>**8.3.7 Adc\_EnableHardwareTrigger**

)

None

**Tags:**

)

None

**Tags:**

atp.Status=obsolete

atp.Status=draft

*Service name:* Adc\_EnableHardwareTrigger (obsolete) *Syntax:* void Adc\_EnableHardwareTrigger(

Adc\_GroupType Group

*Parameters (in):* Group Numeric ID of requested ADC Channel group.

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

*Service name:* Adc\_EnableHardwareTrigger (draft) *Syntax:* void Adc\_EnableHardwareTrigger(

**[SWS\_Adc\_91001]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None *Return value:* None

*Available via:* Adc.h

**[SWS\_Adc\_00370]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

⌋ ()

74 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

The synchronized API was set to obsolete with concept MCAL Multicore Distribution.

*Note: Adc\_EnableHardwareTrigger can only be used for ADC internal trigger sources* 

**[SWS\_Adc\_00114]**⌈The function Adc\_EnableHardwareTrigger shall enable the

hardware trigger for the requested ADC Channel group.⌋ (SRS\_Adc\_12823)

**[SWS\_Adc\_00144]** ⌈A group with trigger source hardware, whose trigger was enabled with Adc\_EnableHardwareTrigger, shall execute the group channel

**[SWS\_Adc\_00432]** ⌈The function Adc\_EnableHardwareTrigger shall reset the

**[SWS\_Adc\_00273]** ⌈The ADC module's environment shall guarantee that no concurrent conversions take place on the same HW Unit (happening of different

internal group result buffer pointer, that conversion result storage always starts, after calling Adc\_EnableHardwareTrigger, at the result buffer base address which was

*Note: The reason for SWS\_Adc\_00273 is that the ADC module can only handle one group conversion request per HW Unit at the same time. In case of concurrent HW conversion requests, the HW prioritization mechanism controls the conversion order.* 

**[SWS\_Adc\_00120]** ⌈The ADC module's environment shall only call the function Adc\_EnableHardwareTrigger for groups configured in hardware trigger mode (see

**[SWS\_Adc\_00265]** ⌈The function Adc\_EnableHardwareTrigger shall be pre-compile

<span id="page-73-0"></span>**[SWS\_Adc\_00321]** ⌈If the priority mechanism is disabled and queuing disabled: when called while any group with trigger source SW is not in state ADC\_IDLE, the function Adc\_EnableHardwareTrigger shall report a runtime error ADC\_E\_BUSY.⌋ ()

<span id="page-73-1"></span>**[SWS\_Adc\_00349]** ⌈If the HW trigger for the group is already enabled, the function

time configurable On/Off by the configuration parameter AdcHwTriggerApi.⌋

Adc\_EnableHardwareTrigger shall report a runtime error ADC\_E\_BUSY.⌋ ()

conversions, whenever a trigger event occurs.⌋ (SRS\_Adc\_12823)

*Available via:* Adc.h

*controlled from the ADC hardware.*

configured with Adc\_SetupResultBuffer.⌋ ()

AdcGroupTriggSrc).⌋ (SRS\_BSW\_00171)

(SRS\_BSW\_00171)

hardware triggers at the same time).⌋ (SRS\_Adc\_12823)

⌋ ()

75 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

<span id="page-74-2"></span>**[SWS\_Adc\_00353]** ⌈If the maximum number of available hardware triggers is

<span id="page-74-3"></span>**[SWS\_Adc\_00128]** ⌈If development error detection for the ADC module is enabled: if the channel group ID is invalid, the function Adc\_EnableHardwareTrigger shall raise

<span id="page-74-5"></span>**[SWS\_Adc\_00136]** ⌈If development error detection for the ADC module is enabled: if

ADC\_E\_WRONG\_TRIGG\_SRC and return without any action.⌋ (SRS\_BSW\_00386,

<span id="page-74-4"></span>**[SWS\_Adc\_00281]** ⌈If development error detection for the ADC module is enabled: if a HW group is erroneously configured for continuous conversion mode, the function

ADC\_E\_WRONG\_CONV\_MODE and return without any action.⌋ (SRS\_Adc\_12823)

*Note: SW groups configured in continuous conversion mode shall raise development* 

<span id="page-74-1"></span>**[SWS\_Adc\_00297]** ⌈If development error detection for the ADC module is enabled: if called prior to initializing the driver, the function Adc\_EnableHardwareTrigger shall

<span id="page-74-6"></span>**[SWS\_Adc\_00425]** ⌈If development error detection for the ADC module is enabled:

Adc\_SetupResultBuffer, the function Adc\_EnableHardwareTrigger shall raise

raise development error ADC\_E\_UNINIT and return without any action.⌋

when called prior to initializing the result buffer pointer with function

Adc\_EnableHardwareTrigger shall report a runtime error ADC\_E\_BUSY.⌋ ()

development error ADC\_E\_PARAM\_GROUP and return without any action.⌋

already enabled (device and implementation specific), the function

(SRS\_BSW\_00323, SRS\_BSW\_00386, SRS\_SPAL\_12448)

Adc\_EnableHardwareTrigger shall raise development error

Adc\_EnableHardwareTrigger shall raise development error

*error ADC\_E\_WRONG\_TRIGG\_SRC instead.*

development error ADC\_E\_BUFFER\_UNINIT.⌋ ()

*Service name:* Adc\_DisableHardwareTrigger (draft)

*Syntax:* void Adc\_DisableHardwareTrigger(

Adc\_GroupType Group

*Parameters (in):* Group Numeric ID of requested ADC Channel group.

<span id="page-74-0"></span>**8.3.8 Adc\_DisableHardwareTrigger**

)

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

SRS\_SPAL\_12448)

(SRS\_BSW\_00406)

**[SWS\_Adc\_91002]** ⌈

*Service ID[hex]:* 0x06

*Parameters* None

the group is configured for software API trigger mode, the function

76 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*(inout):*

⌋ ()

*Parameters (out):* None *Return value:* None

*Available via:* Adc.h

**[SWS\_Adc\_00371]** ⌈

*Service ID[hex]:* 0x06

*Parameters (out):* None *Return value:* None

*Available via:* Adc.h

*Parameters (inout):*

⌋ ()

enabled.⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**Tags:**

)

None

**Tags:**

SRS\_Adc\_12318, SRS\_Adc\_12364)

status to state ADC\_IDLE.⌋ ()

atp.Status=obsolete

atp.Status=draft

*Service name:* Adc\_DisableHardwareTrigger (obsolete) *Syntax:* void Adc\_DisableHardwareTrigger(

Adc\_GroupType Group

*Parameters (in):* Group Numeric ID of requested ADC Channel group.

*Description:* Disables the hardware trigger for the requested ADC Channel group.

The synchronized API was set to obsolete with concept MCAL Multicore Distribution.

**[SWS\_Adc\_00116]** ⌈The function Adc\_DisableHardwareTrigger shall disable the

**[SWS\_Adc\_00429]** ⌈The function Adc\_DisableHardwareTrigger shall remove any queued start/restart request for the requested ADC Channel group if queuing is

**[SWS\_Adc\_00145]** ⌈The function Adc\_DisableHardwareTrigger shall abort an

**[SWS\_Adc\_00157]** ⌈If enabled, the function Adc\_DisableHardwareTrigger shall disable the notification mechanism for the requested group.⌋ (SRS\_Adc\_12317,

ongoing conversion, if applicable (supported by the hardware).⌋ (SRS\_Adc\_12364)

**[SWS\_Adc\_00361]** ⌈The function Adc\_DisableHardwareTrigger shall set the group

hardware trigger for the requested ADC Channel group.⌋ (SRS\_Adc\_12823)

*Description:* Disables the hardware trigger for the requested ADC Channel group.

77 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**[SWS\_Adc\_00121]** ⌈The ADC module's environment shall only call the function Adc\_DisableHardwareTrigger for groups configured in hardware trigger mode (see

**[SWS\_Adc\_00266]**⌈The function Adc\_DisableHardwareTrigger shall be pre-compile

<span id="page-76-2"></span>**[SWS\_Adc\_00129]** ⌈If development error detection for the ADC module is enabled: if the channel group ID is non-existing, the function Adc\_DisableHardwareTrigger shall raise development error ADC\_E\_PARAM\_GROUP and return without any action.⌋

<span id="page-76-4"></span>**[SWS\_Adc\_00137]** ⌈If development error detection for the ADC module is enabled: if

ADC\_E\_WRONG\_TRIGG\_SRC and return without any action.⌋ (SRS\_BSW\_00386,

<span id="page-76-3"></span>**[SWS\_Adc\_00282]** ⌈If development error detection for the ADC module is enabled:if a HW group is erroneously configured for continuous conversion mode, the function

ADC\_E\_WRONG\_CONV\_MODE and return without any action.⌋ (SRS\_Adc\_12823)

*Note: SW groups configured in continuous conversion mode shall raise development* 

Adc\_EnableHardwareTrigger), the function Adc\_DisableHardwareTrigger shall report

<span id="page-76-0"></span>**[SWS\_Adc\_00298]** ⌈If development error detection for the ADC module is enabled: if called prior to initializing the ADC module, Adc\_DisableHardwareTrigger shall raise

*All groups which are enabled with Adc\_EnableHardwareTrigger should also be disabled with Adc\_DisableHardwareTrigger, before they are enabled again, even if they are implicitly stopped because of the selected conversion mode (streaming* 

<span id="page-76-1"></span>**[SWS\_Adc\_00304]** ⌈If the group is not enabled (with a previous call of

development error ADC\_E\_UNINIT and return without any action.⌋

time configurable On/Off by the configuration parameter AdcHwTriggerApi.⌋

(SRS\_BSW\_00323, SRS\_BSW\_00386, SRS\_SPAL\_12448)

Adc\_DisableHardwareTrigger shall raise development error

Adc\_DisableHardwareTrigger shall raise development error

*error ADC\_E\_WRONG\_TRIGG\_SRC instead.*

a runtime error ADC\_E\_IDLE.⌋ ()

*buffer with linear access mode).*

(SRS\_BSW\_00406)

*Note:*

the group is configured for software API trigger mode, the function

AdcGroupTriggSrc).⌋ (SRS\_BSW\_00171)

(SRS\_BSW\_00171)

SRS\_SPAL\_12448)

78 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

<span id="page-77-0"></span>**8.3.9 Adc\_EnableGroupNotification**

)

None

**Tags:**

)

None

**Tags:**

atp.Status=obsolete

atp.Status=draft

*Service name:* Adc\_EnableGroupNotification (obsolete) *Syntax:* void Adc\_EnableGroupNotification( Adc\_GroupType Group

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

*Service name:* Adc\_EnableGroupNotification (draft)

*Syntax:* void Adc\_EnableGroupNotification( Adc\_GroupType Group

*Parameters (in):* Group Numeric ID of requested ADC Channel group.

*Parameters (in):* Group Numeric ID of requested ADC Channel group.

*Description:* Enables the notification mechanism for the requested ADC Channel group.

*Description:* Enables the notification mechanism for the requested ADC Channel group.

The synchronized API was set to obsolete with concept MCAL Multicore Distribution.

notification mechanism for the requested ADC Channel group.⌋ (SRS\_SPAL\_00157,

**[SWS\_Adc\_00100]** ⌈The function Adc\_EnableGroupNotification shall be pre-compile

time configurable On/Off by the configuration parameter AdcGrpNotifCapability.⌋

**[SWS\_Adc\_00057]** ⌈The function Adc\_EnableGroupNotification shall enable the

**[SWS\_Adc\_91003]** ⌈

*Service ID[hex]:* 0x07

*Parameters (out):* None *Return value:* None

*Available via:* Adc.h

**[SWS\_Adc\_00372]** ⌈

*Service ID[hex]:* 0x07

*Parameters (out):* None *Return value:* None

*Available via:* Adc.h

SRS\_Adc\_12318)

(SRS\_Adc\_12447)

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

⌋ ()

79 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Description:* Disables the notification mechanism for the requested ADC Channel group.

<span id="page-78-2"></span>**[SWS\_Adc\_00130]** ⌈If development error detection for the ADC module is enabled: if the channel group ID is non-existing, the function Adc\_EnableGroupNotification shall raise development error ADC\_E\_PARAM\_GROUP and return without any action.⌋

<span id="page-78-3"></span>**[SWS\_Adc\_00165]** ⌈If development error detection for the ADC module is enabled: if

<span id="page-78-1"></span>**[SWS\_Adc\_00299]** ⌈If development error detection for the ADC module is enabled: if called prior to initializing the ADC module, Adc\_EnableGroupNotification shall raise

ADC\_E\_NOTIF\_CAPABILITY and return without any action.⌋ (SRS\_BSW\_00386,

(SRS\_BSW\_00323, SRS\_BSW\_00386, SRS\_SPAL\_12448, )

the group notification function pointer is NULL, the function Adc\_EnableGroupNotification shall raise development error

development error ADC\_E\_UNINIT and return without any action.⌋

SRS\_SPAL\_12448)

(SRS\_BSW\_00406)

**[SWS\_Adc\_91004]** ⌈

*Service ID[hex]:* 0x08

*Parameters (out):* None *Return value:* None

*Available via:* Adc.h

**[SWS\_Adc\_00373]** ⌈

*Service ID[hex]:* 0x08

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

⌋ ()

<span id="page-78-0"></span>**8.3.10 Adc\_DisableGroupNotification**

)

None

**Tags:**

)

atp.Status=draft

*Service name:* Adc\_DisableGroupNotification (obsolete) *Syntax:* void Adc\_DisableGroupNotification( Adc\_GroupType Group

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

*Service name:* Adc\_DisableGroupNotification (draft)

*Syntax:* void Adc\_DisableGroupNotification( Adc\_GroupType Group

*Parameters (in):* Group Numeric ID of requested ADC Channel group.

*Parameters (in):* Group Numeric ID of requested ADC Channel group.

80 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Parameters (inout):*

⌋ ()

*Parameters (out):* None *Return value:* None

*Available via:* Adc.h

SRS\_Adc\_12318)

SRS\_SPAL\_12448)

(SRS\_BSW\_00406)

**[SWS\_Adc\_00374]** ⌈

*Service ID[hex]:* 0x09

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-79-0"></span>**8.3.11 Adc\_GetGroupStatus**

*Service name:* Adc\_GetGroupStatus

)

None

**Tags:**

AdcGrpNotifCapability⌋(SRS\_Adc\_12447)

atp.Status=obsolete

*Description:* Disables the notification mechanism for the requested ADC Channel group.

The synchronized API was set to obsolete with concept MCAL Multicore Distribution.

**[SWS\_Adc\_00058]** ⌈The function Adc\_DisableGroupNotification shall disable the

**[SWS\_Adc\_00101]** ⌈The function Adc\_DisableGroupNotification shall be pre-

compile time configurable On/Off by the configuration parameter

(SRS\_BSW\_00323, SRS\_BSW\_00386,SRS\_SPAL\_12448)

the group notification function pointer is NULL, the function Adc\_DisableGroupNotification shall raise development error

development error ADC\_E\_UNINIT and return without any action.⌋

*Syntax:* Adc\_StatusType Adc\_GetGroupStatus( Adc\_GroupType Group

notification mechanism for the requested ADC Channel group.⌋ (SRS\_SPAL\_00157,

<span id="page-79-2"></span>**[SWS\_Adc\_00131]** ⌈If development error detection for the ADC module is enabled: if the channel group ID is non-existing, the function Adc\_DisableGroupNotification shall

<span id="page-79-3"></span>**[SWS\_Adc\_00166]** ⌈If development error detection for the ADC module is enabled: if

<span id="page-79-1"></span>**[SWS\_Adc\_00300]** ⌈If development error detection for the ADC module is enabled: if called prior to initializing the ADC module, Adc\_DisableGroupNotification shall raise

raise development error ADC\_E\_PARAM\_GROUP and return without any action.⌋

ADC\_E\_NOTIF\_CAPABILITY and return without any action.⌋ (SRS\_BSW\_00386,

81 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Parameters (in):* Group Numeric ID of requested ADC Channel group.

*Return value:* Adc\_StatusType Conversion status for the requested group. *Description:* Returns the conversion status of the requested ADC Channel group.

status of the requested ADC Channel group.⌋ (SRS\_Adc\_12291)

conversion was stopped with Adc\_StopGroupConversion

was in state ADC\_STREAM\_COMPLETED while calling

was in state ADC\_STREAM\_COMPLETED while calling

ADC\_STREAM\_COMPLETED while calling Adc\_ReadGroup). ⌋

ADC\_STREAM\_COMPLETED while calling Adc\_ReadGroup).

[**SWS\_Adc\_00220]**⌈The function Adc\_GetGroupStatus shall return the conversion

For groups with trigger source software: If Adc\_GetGroupStatus is called after the

Adc\_GetGroupStatus is called after calling Adc\_GetStreamLastPointer (group

Adc\_GetGroupStatus is called after calling Adc\_ReadGroup (group was in state

**[SWS\_Adc\_00221]** ⌈The function Adc\_GetGroupStatus shall return ADC\_IDLE: If Adc\_GetGroupStatus is called before the conversion of the requested group

In continuous group conversion mode with linear streaming access mode: If

In continuous group conversion mode with linear streaming access mode: If

In one-shot SW conversion mode: If Adc\_GetGroupStatus is called after calling

In one-shot SW conversion mode: If Adc\_GetGroupStatus is called after calling

For groups with trigger source hardware: If Adc\_GetGroupStatus is called after

 For groups with trigger source hardware and linear streaming access mode: If Adc\_GetGroupStatus is called after calling Adc\_GetStreamLastPointer (group

For groups with trigger source hardware and linear streaming access mode: If

Adc\_GetGroupStatus is called after calling Adc\_ReadGroup (group was in state

*Parameters (inout):*

⌋ ()

*Parameters (out):* None

*Available via:* Adc.h

has been started

Adc\_GetStreamLastPointer).

Adc\_GetStreamLastPointer.

Adc\_GetStreamLastPointer).

calling Adc\_DisableHardwareTrigger

(SRS\_BSW\_00335, SRS\_Adc\_12291)

Adc\_ReadGroup.

None

82 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

If it is called after a conversion round (not the final one) of the requested group

 If it is called in single access mode after one conversion round is completed. If it is called in streaming access mode after the number of conversion rounds of the requested group have been finished, to fill the streaming buffer completely.

**[SWS\_Adc\_00222]**⌈The function Adc\_GetGroupStatus shall return ADC\_BUSY: If it is called while the first conversion round of the requested group is still ongoing

Once Adc\_StartGroupConversion is called for group with SW trigger source.

 In continuous group conversion mode with circular streaming access mode: If Adc\_GetGroupStatus is called after calling Adc\_GetStreamLastPointer In continuous group conversion mode with circular streaming access mode If

In continuous group conversion mode with linear streaming access mode: If

Adc\_GetGroupStatus is called after calling Adc\_GetStreamLastPointer.

If Adc\_GetGroupStatus is called after calling Adc\_GetStreamLastPointer.

If Adc\_GetGroupStatus is called after calling Adc\_GetStreamLastPointer

In one-shot HW conversion mode and circular streaming access mode:

In one-shot HW conversion mode and circular streaming access mode:

In one-shot HW conversion mode and linear streaming access mode:

In one-shot HW conversion mode and linear streaming access mode:

 If Adc\_GetGroupStatus is called after calling Adc\_ReadGroup (group was in state ADC\_COMPLETED while calling Adc\_ReadGroup).⌋

**[SWS\_Adc\_00224]** ⌈The function Adc\_GetGroupStatus shall return

has been finished.⌋ (SRS\_BSW\_00335, SRS\_Adc\_12291)

**[SWS\_Adc\_00325]** ⌈The function Adc\_GetGroupStatus shall return

Adc\_GetGroupStatus is called after calling Adc\_GetStreamLastPointer (group was in state ADC\_COMPLETED while calling Adc\_GetStreamLastPointer). In continuous group conversion mode with linear streaming access mode: If

Adc\_GetGroupStatus is called after calling Adc\_ReadGroup (group was in state

Adc\_GetGroupStatus is called after calling Adc\_GetStreamLastPointer

Once trigger is enabled for group with HW trigger source.

In continuous group conversion mode with single access mode: If

 In continuous group conversion mode with single access mode: If Adc\_GetGroupStatus is called after calling Adc\_ReadGroup.

Adc\_GetGroupStatus is called after calling Adc\_ReadGroup.

ADC\_COMPLETED while calling Adc\_ReadGroup).

In one-shot HW conversion mode and single access mode: If

 In one-shot HW conversion mode and single access mode: If Adc\_GetGroupStatus is called after calling Adc\_ReadGroup.

If Adc\_GetGroupStatus is called after calling Adc\_ReadGroup.

(group was in state ADC\_COMPLETED while calling

Adc\_GetStreamLastPointer).

ADC\_COMPLETED:

ADC\_STREAM\_COMPLETED:

(SRS\_BSW\_00335, SRS\_Adc\_12291)

(continuous conversion mode).

83 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**[SWS\_Adc\_00226]** ⌈The function Adc\_GetGroupStatus shall provide atomic access

**[SWS\_Adc\_00305]** ⌈To guarantee consistent returned values, it is assumed that

<span id="page-82-2"></span>**[SWS\_Adc\_00225]** ⌈If development error detection for the ADC module is enabled: if the channel group ID is non-existing, the function Adc\_GetGroupStatus shall raise development error ADC\_E\_PARAM\_GROUP and return ADC\_IDLE without any

<span id="page-82-1"></span>**[SWS\_Adc\_00301]** ⌈If development error detection for the ADC module is enabled: if called prior to initializing the ADC module, Adc\_GetGroupStatus shall raise development error ADC\_E\_UNINIT and return ADC\_IDLE without any action.⌋

**[SWS\_Adc\_00436]** ⌈In case of an aborted/suspended group, the state of the queued

group remains the same as it was before the group was aborted/suspended.⌋ ()

*Syntax:* Adc\_StreamNumSampleType Adc\_GetStreamLastPointer(

Adc\_ValueGroupType\*\* PtrToSamplePtr

*Parameters (out):* PtrToSamplePtr Pointer to result buffer pointer.

*Parameters (in):* Group Numeric ID of requested ADC Channel

*Return value:* Adc\_StreamNumSampleType Number of valid samples per channel. *Description:* Returns the number of valid samples per channel, stored in the result buffer.

group.

Reads a pointer, pointing to a position in the group result buffer. With the pointer position, the results of all group channels of the last completed conversion round

With the pointer and the return value, all valid group conversion results can be accessed (the user has to take the layout of the result buffer into account).

Adc\_GroupType Group,

to the status data by the use of atomic instructions.⌋ (SRS\_Adc\_12291)

ADC group conversion is always started (or enabled in case of HW group)

action.⌋ (SRS\_BSW\_00323, SRS\_BSW\_00386, SRS\_SPAL\_12448)

successfully by SW before status polling begins.⌋ ()

⌋ (SRS\_Adc\_12291)

(SRS\_BSW\_00406)

**[SWS\_Adc\_00375]** ⌈

*Service ID[hex]:* 0x0b

*Available via:* Adc.h

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-82-0"></span>**8.3.12 Adc\_GetStreamLastPointer**

*Service name:* Adc\_GetStreamLastPointer

)

None

can be accessed.

.

84 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**[SWS\_Adc\_00328]** ⌈Calling function Adc\_GetStreamLastPointer while group status

is ADC\_COMPLETED shall trigger a state transition to ADC\_BUSY.⌋

**[SWS\_Adc\_00214]** ⌈The function Adc\_GetStreamLastPointer shall set the pointer, passed as parameter (PtrToSamplePtr) to point in the ADC result buffer to the latest

**[SWS\_Adc\_00418]**⌈All values which the ADC driver stores in the ADC result buffer,

**[SWS\_Adc\_00387]**⌈The function Adc\_GetStreamLastPointer shall return the number

*Note: The return value is 1 for groups with single access mode configuration, if valid* 

conversion of the group is in progress), the function Adc\_GetStreamLastPointer shall

**[SWS\_Adc\_00326]** ⌈Calling function Adc\_GetStreamLastPointer while group status is ADC\_STREAM\_COMPLETED shall trigger a state transition to ADC\_BUSY for continuous conversion modes (single access mode or circular streaming buffer mode) and hardware triggered groups in single access mode or circular streaming

**[SWS\_Adc\_00327]** ⌈Calling function Adc\_GetStreamLastPointer while group status is ADC\_STREAM\_COMPLETED shall trigger a state transition to ADC\_IDLE for software conversion modes which automatically stop the conversion (streaming buffer with linear access mode or one-shot conversion mode with single access) and for the hardware triggered conversion mode in combination with linear streaming

are left without further scaling and shall be aligned according the configuration

*Note: Valid samples are in the ADC result buffer when the group is in state ADC\_COMPLETED or ADC\_STREAM\_COMPLETED. In state ADC\_BUSY or* 

**[SWS\_Adc\_00216]** ⌈When called while the group status is ADC\_BUSY (a

**[SWS\_Adc\_00219]** ⌈The ADC module's environment shall guarantee the consistency of the data that has been read by checking the return value of

Adc\_GetGroupStatus.⌋ (SRS\_Adc\_12291, SRS\_Adc\_12802)

set the pointer, passed as parameter (PtrToSamplePtr), to NULL and return 0.⌋

result of the first group channel of the last completed conversion round.⌋

(SRS\_Adc\_12292, SRS\_Adc\_12802)

*ADC\_IDLE the value 0 is returned.* 

*Note: See also SWS\_Adc\_00140.*

access mode.⌋ (SRS\_Adc\_12291)

access mode.⌋ (SRS\_Adc\_12291)

(SRS\_Adc\_12291)

(SRS\_Adc\_12802)

*samples are stored in the ADC result buffer.* 

parameter setting of ADC\_RESULT\_ALIGNMENT.⌋ ()

of valid samples per channel, stored in the ADC result buffer.⌋ ()

85 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**[SWS\_Adc\_00215]** ⌈When called while the group status is ADC\_IDLE and the group conversion was not started (no results are available from previous conversions) , the

<span id="page-84-4"></span>**[SWS\_Adc\_00218]** ⌈If development error detection for the ADC moduleis enabled: if

<span id="page-84-2"></span>**[SWS\_Adc\_00302]** ⌈If development error detection for the ADC moduleis enabled:if called prior to initializing the driver, the function Adc\_GetStreamLastPointer shall raise development error ADC\_E\_UNINIT, set the pointer, passed as parameter

function Adc\_GetStreamLastPointer shall report a runtime error ADC\_E\_IDLE.⌋

the group ID is non-existent, the function Adc\_GetStreamLastPointer shall raise development error ADC\_E\_PARAM\_GROUP, set the pointer, passed as parameter

(PtrToSamplePtr), to NULL and return 0 without any further action.⌋

(PtrToSamplePtr), to NULL and return 0 without any further action.⌋

Std\_VersionInfoType\* versioninfo

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

<span id="page-84-3"></span>**[SWS\_Adc\_00458]**⌈If development error detection for the ADC module is enabled:

function Adc\_GetVersionInfo shall check the parameter versioninfo for not being NULL and shall raise the development error ADC\_E\_PARAM\_POINTER if the check

(SRS\_BSW\_00386)

(SRS\_BSW\_00406)

**[SWS\_Adc\_00376]** ⌈

*Service ID[hex]:* 0x0a

*Return value:* None

*Available via:* Adc.h

<span id="page-84-1"></span>**8.3.14 Adc\_SetPowerState**

*Service name:* Adc\_SetPowerState

**[SWS\_Adc\_00475]** ⌈

*Parameters (inout):*

⌋ ()

The

fails.⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

<span id="page-84-0"></span>**8.3.13 Adc\_GetVersionInfo**

*Service name:* Adc\_GetVersionInfo

)

None

*Description:* Returns the version information of this module.

*Syntax:* void Adc\_GetVersionInfo(

ADC\_SERVICE\_ACCEPTED: Power state change executed.

ADC\_SEQUENCE\_ERROR: wrong API call sequence. ADC\_HW\_FAILURE: the HW module has a failure which

86 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Syntax:* Std\_ReturnType Adc\_SetPowerState(

*Return value:* Std\_ReturnType E\_OK: Power Mode changed

)

None

the responsible SWCs (e.g. IoHwAbs).

*Service ID[hex]:* 0x10

*Parameters (in):* None

*Available via:* Adc.h

**[SWS\_Adc\_00481]** 

**[SWS\_Adc\_00482]**

**[SWS\_Adc\_00483]** 

**[SWS\_Adc\_00484]**

⌋ ()

⌋ ()

⌋ ()

*Parameters (inout):*

*Parameters (out):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

Adc\_PowerStateRequestResultType\* Result

If the API returns E\_NOT\_OK:

E\_NOT\_OK: request rejected *Description:* This API configures the Adc module so that it enters the already prepared power state, chosen between a predefined set of configured ones.

⌈ The API configures the HW in order to enter the previously prepared Power State. All preliminary actions to enable this transition (e.g. setting all channels in IDLE status, de-registering of all notifications and so on) must already have been taken by

The API shall not execute preliminary, implicit power state changes (i.e. if a requested power state is not reachable starting from the current one, no intermediate

⌈ In case the target power state is the same as the current one, no action is

⌈ In case the normal Power State is requested, the API shall refer to the necessary

No separate container or hard coded data shall be used for the normal (i.e. full) power mode, in order to avoid misalignments between initialization parameters used

⌈ For the other power states, only power state transition specific reconfigurations shall be executed in the context of this API (i.e. the API cannot be used to apply a completely new configuration to the Adc module). Any other re-configuration not

power state change shall be executed and the request shall be rejected)

executed and the API returns immediately with an E\_OK result.

parameters contained in the same containers used by Adc\_Init.

strictly related to the power state transition shall not take place.⌋ ()

during the init phase and during a power state change.

ADC\_NOT\_INIT: ADC Module not initialized.

prevents it to enter the required power state.

Result If the API returns E\_OK:

87 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

 Adc\_PowerStateType\* CurrentPowerState, Adc\_PowerStateRequestResultType\* Result

⌈ The API shall refer to the configuration container related to the required Power State in order to derive some specific features of the state (e.g support of Power

The API shall report the DET error **ADC\_E\_UNINIT** in case this API is called before

⌈ The API shall report a runtime error **ADC\_E\_NOT\_DISENGAGED** in case this API is called when one or more HW channels (where applicable) are in a state different then IDLE (or similar non-operational states) and/or there are still notification

The API shall report the DET error **ADC\_E\_POWER\_STATE\_NOT\_SUPPORTED** in case this API is called with an unsupported power state or the peripheral does not

⌈ The API shall report a runtime error **ADC\_E\_TRANSITION\_NOT\_POSSIBLE** in case the requested power state cannot be directly reached from the current power

The API shall report the DET error **ADC\_E\_PERIPHERAL\_NOT\_PREPARED** in case the HW unit has not been previously prepared for the target power state by use

**[SWS\_Adc\_00485]**

<span id="page-86-1"></span>**[SWS\_Adc\_00486]**

**[SWS\_Adc\_00487]**

<span id="page-86-2"></span>**[SWS\_Adc\_00488]** 

<span id="page-86-3"></span>**[SWS\_Adc\_00489]** 

<span id="page-86-4"></span>**[SWS\_Adc\_00490]** 

**[SWS\_Adc\_00476]** ⌈

*Service ID[hex]:* 0x11

*Parameters (in):* None *Parameters* None

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

having initialized the HW unit.

support low power states at all.

registered for the HW module channels.

⌈ In case development error reporting is activated:

⌈ In case development error reporting is activated:

⌈ In case development error reporting is activated:

of the API Adc\_PreparePowerState().

<span id="page-86-0"></span>**8.3.15 Adc\_GetCurrentPowerState**

)

*Service name:* Adc\_GetCurrentPowerState

*Syntax:* Std\_ReturnType Adc\_GetCurrentPowerState(

States).⌋ ()

⌋ ()

⌋ ()

⌋ ()

state. ⌋ ()

⌋ ()

CurrentPowerState The current power mode of the ADC HW Unit is returned in

ADC\_NOT\_INIT: ADC Module not initialized.

If the API returns E\_NOT\_OK:

E\_NOT\_OK: Service is rejected

The API shall report the DET error **ADC\_E\_UNINIT** in case this API is called before

 Adc\_PowerStateType\* TargetPowerState, Adc\_PowerStateRequestResultType\* Result

parameter Result If the API returns E\_OK:

*Description:* This API returns the Target power state of the ADC HW unit.

TargetPowerState The Target power mode of the ADC HW Unit is returned in this

ADC\_NOT\_INIT: ADC Module not initialized.

If the API returns E\_NOT\_OK:

E\_NOT\_OK: Service is rejected

ADC\_SERVICE\_ACCEPTED:Target power mode was returned.

ADC\_SERVICE\_ACCEPTED: Current power mode was

this parameter

Result If the API returns E\_OK:

*Description:* This API returns the current power state of the ADC HW unit.

*Return value:* Std\_ReturnType E\_OK: Mode could be read

⌈ In case development error reporting is activated:

returned.

88 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*(inout):*

⌋ ()

⌋ ()

*Parameters (out):*

*Available via:* Adc.h

having initialized the HW unit.

<span id="page-87-0"></span>**8.3.16 Adc\_GetTargetPowerState**

*Service name:* Adc\_GetTargetPowerState

)

None

*Syntax:* Std\_ReturnType Adc\_GetTargetPowerState(

*Return value:* Std\_ReturnType E\_OK: Mode could be read

<span id="page-87-1"></span>[**SWS\_Adc\_00491]**

**[SWS\_Adc\_00477]** ⌈

*Service ID[hex]:* 0x12

*Parameters (in):* None

*Available via:* Adc.h

**[SWS\_Adc\_00492**]

*Parameters (inout):*

⌋ ()

*Parameters (out):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

89 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

⌈ This API initiates all actions needed to enable a HW module to enter the target

⌈ The API returns the requested power state of the HW unit. This shall coincide with

The API shall report the DET error **ADC\_E\_UNINIT** in case this API is called before

The API is considered to always succeed except in case of HW failures.

the current power state if no transition is ongoing.

⌈ In case development error reporting is activated:

*Syntax:* Std\_ReturnType Adc\_PreparePowerState(

Adc\_PowerStateType PowerState,

*Parameters (in):* PowerState The target power state intended to be attained

Result If the API returns E\_OK:

*Return value:* Std\_ReturnType E\_OK: Preparation process started

requested power state.

Adc\_PowerStateRequestResultType\* Result

preparation was started.

If the API returns E\_NOT\_OK:

Power State = Target Power State).

support the requested power state.

or the HW peripheral is still busy.

E\_NOT\_OK: Service is rejected

*Description:* This API starts the needed process to allow the ADC HW module to enter the

ADC\_NOT\_INIT: ADC Module not initialized.

ADC\_SERVICE\_ACCEPTED: ADC Module power state

ADC\_SEQUENCE\_ERROR: wrong API call sequence (Current

ADC\_TRANS\_NOT\_POSSIBLE: ADC Module cannot transition directly from the current power state to the requested power state

ADC\_POWER\_STATE\_NOT\_SUPP: ADC Module does not

⌋ ()

⌋ ()

<span id="page-88-1"></span>**[SWS\_Adc\_00493]**

**[SWS\_Adc\_00478]** ⌈

*Service ID[hex]:* 0x13

*Parameters (inout):*

*Parameters (out):*

*Available via:* Adc.h

**[SWS\_Adc\_00494**]

power state.

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

having initialized the HW unit.

<span id="page-88-0"></span>**8.3.17 Adc\_PreparePowerState**

*Service name:* Adc\_PreparePowerState

)

None

90 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

The possibility to operate the periphery depends on the power state and the HW features. These properties should be known to the integrator and the decision

⌈ In case the target power state is the same as the current one, no action is

The API shall report the DET error **ADC\_E\_UNINIT** in case this API is called before

The API shall report the DET error **ADC\_E\_POWER\_STATE\_NOT\_SUPPORTED** in case this API is called with an unsupported power state is requested or the peripheral

⌈ The API shall report a runtime error **ADC\_E\_TRANSITION\_NOT\_POSSIBLE** in case the requested power state cannot be directly reached from the current power

All asynchronous operation, needed to reach the target power state, can be executed

Since the ADC Driver is a module on the lowest architectural layer it doesn't provide

in background in the context of Adc\_Main\_PowerTransitionManager.

whether to use the periphery or not is in his responsibility.

executed and the API returns immediately with an E\_OK result.

The responsibility of the preconditions is left to the environment.

⌈ In case development error reporting is activated:

⌈ In case development error reporting is activated:

does not support low power states at all.

<span id="page-89-0"></span>**8.4 Call-back Notifications**

<span id="page-89-1"></span>**8.5 Scheduled functions**

**[SWS\_Adc\_00479]** ⌈

any call-back functions for lower layer modules.

<span id="page-89-2"></span>**8.5.1 Adc\_Main\_PowerTransitionManager**

*Service name:* Adc\_Main\_PowerTransitionManager

*Syntax:* void Adc\_Main\_PowerTransitionManager(

⌋ ()

⌋ ()

⌋ ()

⌋ ()

state.

⌋ ()

**[SWS\_Adc\_00495**]

<span id="page-89-3"></span>**[SWS\_Adc\_00496]**

<span id="page-89-4"></span>**[SWS\_Adc\_00497]** 

<span id="page-89-5"></span>**[SWS\_Adc\_00498]**

having initialized the HW unit.

91 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

void

transition requested by Adc\_PreparePowerState().

*Description:* This API is cyclically called and supervises the power state transitions, checking for the readiness of the module and issuing the callbacks IoHwAb\_Adc\_NotifyReadyForPowerState<Mode> (see AdcPowerStateReadyCbkRef configuration parameter).

⌈ This API executes any non-immediate action needed to finalize a power state

⌈ The rate of scheduling shall be defined by Adc MainSchedulePeriod and shall be variable, as the function only needs to be called if a transition has been requested

⌈ This API shall also issue callback notifications to the eventually registered users

⌈ In case the ADC module is not initialized, this function shall simply return without any further elaboration. This is needed to avoid to elaborate uninitialized variables. No DET error shall be entered, because this condition can easily be verified during

Rationale: during the startup phase it can happen that the OS already schedules tasks, which call main functions, while some modules are not initialised yet. This is

Although the transition state monitoring functionality is mandatory, the implementation of this API is optional, meaning that if the HW allows for other ways to deliver notification and watch the transition state the implementation of this

no real error condition, although need handling, i.e. returning without execution.

(IoHwAbs) as configured, only in case the asynch mode is chosen.⌋ ()

the startup phase (tasks started before the initialization is complete).

)

*Service ID[hex]:* 0x14

**[SWS\_Adc\_00499]**

**[SWS\_Adc\_00500]**

**[SWS\_Adc\_00501]**

**[SWS\_Adc\_00502]**

function can be skipped.

⌋ ()

⌋ ()

⌋ **()**

⌋ ()

*Available via:* SchM\_Adc.h

92 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

<span id="page-91-0"></span>**8.6 Expected Interfaces**

<span id="page-91-1"></span>**8.6.1 Mandatory Interfaces**

*API function Header* 

the module.

⌋ (

⌋ ()

[**SWS\_Adc\_00530**]⌈

<span id="page-91-2"></span>**8.6.2 Optional Interfaces**

of the module.

**[SWS\_Adc\_00377]** ⌈

**[SWS\_Adc\_00078]**

**[SWS\_Adc\_00082]** ⌈

*ADC402).*

<span id="page-91-3"></span>**8.6.3 Configurable interfaces**

In this chapter all interfaces required from other modules are listed.

*File*

*API function Header File Description*

interfaces are not fixed because they are configurable.

associated notification function.⌋ (SRS\_SPAL\_12129)

**8.6.3.1 IoHwAb\_Adc\_Notification<#groupID>**

This chapter defines all interfaces which are required to fulfill a core functionality of

*Description*

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has been

This chapter defines all interfaces which are required to fulfill an optional functionality

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The names of this kind of

⌈The ADC module's ISR´s, providing the "conversion completed events", shall be responsible for resetting the interrupt flags (if needed by hardware) and calling the

*Note: The notification functions IoHwAb\_Adc\_Notification\_<GroupID>run in interrupt* 

*reasonably short. The names of the group notification functions are configurable (see* 

*context. It's the responsibility of the user to keep the code of these functions* 

Det\_ReportError Det.h Service to report development errors.

configured then this callout shall be called.

93 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Service name:* IoHwAb\_AdcNotification<#groupID>

void

)

None

<#groupID>.

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* IoHwAb\_Adc.h

notification.⌋ (SRS\_SPAL\_00157)

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

**[SWS\_Adc\_00104]**

**[SWS\_Adc\_00083]**

**[SWS\_Adc\_00416]** 

**[SWS\_Adc\_00084]**

**[SWS\_Adc\_00080]**

**[SWS\_Adc\_00085]**

⌋ (SRS\_SPAL\_12056)

**[SWS\_Adc\_00480]** ⌈

executed.⌋ (SRS\_SPAL\_12056)

*Parameters (inout):*

*Syntax:* void IoHwAb\_AdcNotification<#groupID>(

⌋ (SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_SPAL\_00157)

for events that occurred while notifications have been disabled.⌋ ()

a function pointer or a NULL pointer.⌋ (SRS\_SPAL\_12056)

*Description:* Will be called by the ADC Driver when a group conversion is completed for group

⌈The ADC Driver shall support an individual notification per ADC Channel group (if capability is configured) that is called whenever the conversion for all channels of that

group is completed.⌋ (SRS\_SPAL\_00157, SRS\_Adc\_12447, SRS\_Adc\_12317)

⌈When the notification mechanism is disabled, the ADC module shall send no

⌈When the notifications are re-enabled, the ADC module shall not send notifications

⌈For every group, a particular notification call-back has to be configured. This can be

⌈If for a notification call-back the NULL pointer is configured, no call-back shall be

⌈The call-back notifications shall be configurable as pointers to user defined functions within the configuration structure.For all available channel groups, call-back

functions have to be declared during the configuration phase of the module.

*Syntax:* void IoHwAb\_Adc\_NotifyReadyForPowerState<#Mode>(

**8.6.3.2 IoHwAb\_Adc\_NotifyReadyForPowerState<#Mode>**

*Service name:* IoHwAb\_Adc\_NotifyReadyForPowerState<#Mode>

94 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Description:* The API shall be invoked by the ADC Driver when the requested power state

This interface provided by CDD or IoHwAbs controlling the peripheral is needed if at

There shall be one such a callback for each power mode in which the ADC has to change power state. It is possible to have the same power state for different power

preparation for mode <#Mode> is completed.

least one MCAL driver is configured for providing power mode control APIs.

modes, but only one power state for a given power mode.

void

)

None

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* IoHwAb\_Adc.h

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

**Figure 12: Initialization of the ADC** 

**Figure 13: De-Initialization of** 

95 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

«module» Adc

**Driver**

**the ADC Driver**

<span id="page-94-3"></span>**9.3 Software triggered One-Shot conversion without notification**

«module» Adc

<span id="page-94-0"></span>**9 Sequence diagrams**

«module» EcuM

> «module» EcuM

<span id="page-94-1"></span>**9.1 Initialization of the ADC Driver**

Adc\_Init(const Adc\_ConfigType\*)

> Adc\_Init ()

<span id="page-94-2"></span>**9.2 De-Initialization of the ADC Driver**

Adc\_DeInit()

Adc\_DeInit ()

start conversion(Group1)

conversion completed(Group1)

«Peripheral» ADC Conversion Unit

«module» Adc

Adc User

loop Adc\_GetGroupStatus [Adc\_GetGroupStatus = ADC\_BUSY]

Description: Software triggered One-Shot Conversion without Notification

Adc\_GetGroupStatus(Adc\_StatusType, Adc\_GroupType): Adc\_StatusType

Adc\_GetGroupStatus(Adc\_StatusType, Adc\_GroupType): Adc\_StatusType

Adc\_StartGroupConversion (Adc\_GroupType)

Adc\_GetGroupStatus = ADC\_BUSY()

Adc\_ReadGroup

Adc\_GetGroupStatus = ADC\_STREAM\_COMPLETED()

()

Adc\_StartGroupConversion()

Configuration: - Group 1: Channel 1, Channel 2 - One Shot Conversion Mode - Single Access Mode

Adc\_ReadGroup(Std\_ReturnType , Adc\_GroupType, Adc\_ValueGroupType \*):

Std\_ReturnType

96 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Figure 14: Software triggered one-shot conversion without notification**

> «Peripheral» ADC Conversion Unit

> > conversion Group1 ongoing

> > > conversion Group1 ongoing

conversion completed(Group1)

conversion completed(Group1)

conversion completed(Group1)

start conversion(Group1)

stop conversion(Group1)

conversion Group1 ongoing

97 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Figure 15: Software triggered continuous conversion with notification**

<span id="page-96-0"></span>**9.4 Software triggered continuous conversion with notification**

Adc

Adc User «module»

Adc\_EnableGroupNotification(Group1)

Adc\_EnableGroupNotification()

Adc\_Notification\_Group\_1()

Adc\_StartGroupConversion()

Adc\_StartGroupConversion (Adc\_GroupType)

Adc\_ReadGroup(Adc\_GroupType\*, Adc\_GroupType,Adc\_ValueGroupType \*):

Std\_ReturnType

Adc\_Notification\_Group\_1()

Adc\_StopGroupConversion()

Adc\_Notification\_Group\_1()

Adc\_ReadGroup

Adc\_Notification\_Group\_1()

Adc\_Notification\_Group\_1()

Adc\_Notification\_Group\_1()

Adc\_ReadGroup

()

()

Adc\_ReadGroup(Adc\_GroupType, Adc\_ValueGroupType\*): Std\_ReturnType

> Adc\_StopGroupConversion (Adc\_GroupType)

Description: Software triggered continuous conversion with notification

> start conversion ()

start conversion ()

«Peripheral» ADC Conversion Unit

enable hardware trigger(Group1)

disable hardware trigger source(Group1)

conversion completed()

conversion completed()

«Peripheral» HW Trigger Source

98 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Figure 16: Hardware triggered one-shot conversion with notification**

Description: Hardware triggered One-Shot Conversion with Notification enabled/disabled

Adc\_DisableHardwareTrigger (Adc\_GroupType)

Adc\_DisableGroupNotification (Adc\_GroupType)

()

<span id="page-97-0"></span>**9.5 Hardware triggered One-Shot conversion with notification**

Adc\_EnableGroupNotification()

Adc\_EnableHardwareTrigger()

Adc\_EnableHardwareTrigger (Adc\_GroupType)

Adc\_EnableGroupNotification (Adc\_GroupType)

Adc\_DisableGroupNotification()

Adc\_Notification\_Group\_1()

Adc\_ReadGroup

Adc\_Notification\_Group\_1()

Adc\_DisableHardwareTrigger()

Adc User

loop HW Trigger Event - Notification Enabled

Adc\_ReadGroup(Std\_ReturnType, Adc\_GroupType,Adc\_ValueGroupType \*):

Std\_ReturnType

loop HW Trigger Event - Notification Disabled

«module» Adc

trigger(Group1)

trigger(Group1)

«Peripheral» HW Trigger Source

«Peripheral» ADC Conversion Unit

enable hardware trigger(Group1)

99 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Figure 17: Hardware triggered one-shot conversion – linear streaming**

<span id="page-98-0"></span>**9.6 HW Trigger- One-Shot conversion - Linear Streaming**

Adc

conversion completed()

conversion completed

()

disable hardware trigger(Group1)

Adc User «module»

Adc\_EnableHardwareTrigger()

Adc\_EnableGroupNotification()

Adc\_EnableHardwareTrigger (Adc\_GroupType)

Adc\_EnableGroupNotification (Adc\_GroupType)

> streaming buffer filled with results of first conversion round

streaming buffer filled completely; HW trigger disabled automatically; notifications are still enabled

Adc\_Notification\_Group\_1()

Adc\_DisableGroupNotification()

Adc\_GetGroupStatus=ADC\_STREAM\_COMPLETED()

Adc\_Notification\_Group\_1()

Adc\_Notification\_Group\_1()

Adc\_GetGroupStatus(Group1)

Adc\_Notification\_Group\_1()

Adc\_GetGroupStatus = ADC\_COMPLETED()

Configuration: HW trigger, one-shot, linear streaming Linear streaming buffer : m=2 (2 group results stored in buffer)

Adc\_DisableGroupNotification (Adc\_GroupType)

Adc\_GetGroupStatus (Adc\_GroupType)

«Peripheral» ADC Conversion Unit

> conversio n Group1 ongoing

HW Trigger Source

100 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Figure 18: No priority mechanism – no queuing**

<span id="page-99-0"></span>**9.7 No Priority Mechanism – No Queuing**

«module» Adc

> enable group notification for Group 1,2,3,4

Description: Runtime error for ADC\_StartGroupConversion, priority mechanism NONE, queueing OFF

Configuration: - priority mechanism : NONE - queuing : OFF - SW conversion requests - HW enable requests

Adc\_StartGroupConversion()

Adc\_Notification\_Group\_1()

Adc\_Notification\_Group\_1()

Adc\_EnableHardwareTrigger()

Adc\_StartGroupConversion()

Adc\_EnableHardwareTrigger (Adc\_GroupType)

Adc\_StartGroupConversion (Adc\_GroupType)

Adc\_StartGroupConversion (Adc\_GroupType)

Adc\_EnableHardwareTrigger (Adc\_GroupType)

Adc\_StartGroupConversion (Adc\_GroupType)

Adc\_EnableHardwareTrigger (Adc\_GroupType)

Adc\_EnableGroupNotification()

Adc\_EnableGroupNotification(Group\_x)

Adc\_StartGroupConversion()

Adc\_EnableHardwareTrigger()

Adc\_EnableHardwareTrigger()

Adc User «Peripheral»

Det\_ReportRuntimeError(ADC\_E\_BUSY)

Det\_ReportRuntimeError(ADC\_E\_BUSY)

Det\_ReportRuntimeError(ADC\_E\_BUSY)

Det\_ReportRuntimeError(ADC\_E\_BUSY)

«module» Det

start conversion(Group1)

conversion completed(Group1)

enable hardware trigger(Group3)

ADC Conversion Unit

conversion Group1 ongoing

conversio n Group2 ongoing

conversion Group1 ongoing

101 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Figure 20: No priority mechanism – software queuing**

<span id="page-100-0"></span>**9.8 No Priority Mechanism – SW Queuing**

Adc\_EnableGroupNotification(Group\_x)

Adc\_EnableGroupNotification()

Description: SW queue, priority mechanism NONE, queuing ON

Adc\_Notification\_Group\_2()

Adc\_Notification\_Group\_2()

Adc\_Notification\_Group\_1()

Adc\_Notification\_Group\_1()

Adc\_StartGroupConversion()

Adc\_StartGroupConversion(Group1)

Adc\_Notification\_Group\_1()

Adc\_Notification\_Group\_1()

Adc\_StartGroupConversion()

Adc\_StartGroupConversion(Group2)

Adc\_StartGroupConversion()

Adc\_StartGroupConversion(Group1)

Configuration: - priority mechanism : NONE - queuing : ON - SW conversion requests - queuing in SW queue

Adc User «Peripheral»

«module» Adc

> enable group notification for Group 1, 2

store conversion request(Group2)

store conversion request(Group1)

start conversion(Group1)

conversion completed (Group2)

conversion completed (Group1)

start conversion (Group1)

conversion completed (Group1)

start conversion(Group2)

ADC Conversion Unit

conversion Group1 ongoing

conversion Group2 ongoing

> converstion Group1 ongoing

conversion Group2 ongoing

102 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Figure 19: Hardware/software priority mechanism – SW queuing**

Description: SW queue, priority mechanism HW\_SW Configuration: - priority mechanism : HW\_SW - SW conversion requests - priorities: Group1 > Group2 - queuing in SW queue - one-shot conversion mode

Adc\_Notification\_Group\_1()

Adc\_StartGroupConversion(Group1)

Adc\_Notification\_Group\_1()

Adc\_Notification\_Group\_1()

Adc\_StartGroupConversion()

Adc\_Notification\_Group\_1()

Adc\_Notification\_Group\_2()

Adc\_Notification\_Group\_2()

Adc\_StartGroupConversion(Group2)

Adc\_StartGroupConversion()

Adc\_StartGroupConversion (Adc\_GroupType)

Adc\_StartGroupConversion()

Adc\_EnableGroupNotification(Group1)

Adc\_EnableGroupNotification()

Adc\_EnableGroupNotification()

Adc\_EnableGroupNotification(Group2)

<span id="page-101-0"></span>**9.9 HW\_SW Priority Mechanism – SW Queuing**

Adc User «Peripheral»

store conversion request(Group2)

store conversion request(Group2)

start conversion(Group2)

conversion completed(Group1)

start conversion(Group1)

abort/suspend(Group2)

conversion completed(Group1)

restart/resume conversion(Group2)

conversion completed(Group2)

start conversion(Group1)

«module» Adc

HW Trigger Source

103 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

<span id="page-102-0"></span>**9.10HW Priority Mechanism – HW Queuing**

Description: HW queuing of aborted SW conversion Configuration: - priority mechanism : HW

Adc\_Notification\_Group\_2()

Adc\_Notification\_Group\_2()

Adc\_Notification\_Group\_1()

Adc\_Notification\_Group\_1()

Adc\_EnableHardwareTrigger(Adc\_GroupType)

Adc\_EnableHardwareTrigger()

Adc\_StartGroupConversion()

Adc\_StartGroupConversion(Adc\_GroupType)

Adc\_EnableGroupNotification()

Adc\_EnableGroupNotification(Group1)

Adc\_EnableGroupNotification(Group2)

Adc\_EnableGroupNotification()

- priorities: Group1 > Group2 - queuing in HW queue

- SW Group2 conversion aborted / suspended from HW Group1 conversion - SW Group2 conversion restarted / resumed after HW Group1 conversion completed

«module» Adc

Adc User «Peripheral»

conversion completed(Group1)

start conversion(Group2)

conversion completed(Group2)

**Figure 22: Hardware priority mechanism – HW queuing**

«Peripheral» ADC Conversion Unit

> conversion Group2 ongoing

enable HW trigger(Group1)

start conversion(Group1)

restart/resume conversion (Group2)

abort/supend (Group2)

trigger(Group1)

104 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

<span id="page-103-0"></span>**9.11HW\_SW Priority Mechanism – HW/SW Queuing**

HW Trigger Source

105 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

Group1 and Group2 are prioritized via HW; Group3 and Group4 are prioritized via SW

conversion completed(Group1)

start conversion(Group3)

conversion completed(Group4)

conversion completed(Group3)

start conversion((Group4))

conversion completed(Group2)

store conversion request(Group4)

escription: HW/SW queuing, HW\_SW priority mechanism Configuration: - priority mechanism : HW\_SW - queuing: HW/SW

Adc\_Notification\_Group\_3()

Adc\_Notification\_Group\_3()

Adc\_Notification\_Group\_4()

Adc\_Notification\_Group\_4()

Adc\_Notification\_Group\_2()

Adc\_Notification\_Group\_2()

Adc\_Notification\_Group\_1()

Adc\_StartGroupConversion()

Adc\_Notification\_Group\_1()

- queuing in HW and SW queue

- priorities : Group1 (high) , Group2, Group4, Group3 (low)

Adc User «Peripheral»

start conversion(Group2)

store conversion request(Group3)

«module» Adc

Adc\_EnableGroupNotification(Group\_x)

Adc\_EnableGroupNotification()

Adc\_StartGroupConversion()

Adc\_StartGroupConversion()

Adc\_StartGroupConversion (Adc\_GroupType)

Adc\_StartGroupConversion (Adc\_GroupType)

Adc\_StartGroupConversion (Adc\_GroupType)

Adc\_EnableHardwareTrigger (Adc\_GroupType)

enable group notification for Group 1,2,3,4

Adc\_EnableHardwareTrigger() enable HW trigger(Group1)

«Peripheral» ADC Conversion Unit

> conversion Group2 ongoing

> > start conversion(Group1)

abort/suspend(Group2)

restart/resume(Group2)

trigger(Group1)

106 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

**Figure 23: Hardware/software priority mechanism – hardware/software queuing**

107 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

AdcConfigSet 1 This container contains the configuration parameters and sub

AdcGeneral 1 General configuration (parameters) of the ADC Driver software

containers of the AUTOSAR Adc module.

since they are published information.

Additional published parameters not covered by "Common" Published Information. Note that these parameters have "PUBLISHED-INFORMATION" configuration class setting,

<span id="page-106-0"></span>**10 Configuration specification**

<span id="page-106-1"></span>**10.1How to read this chapter**

*SWS Item* **ECUC\_Adc\_00462 :** 

*Module Name Adc*

*Post-Build Variant Support* true

AdcPublishedInformation 1

*Included Containers* 

comprehension.

*SWS\_BSWGeneral.*

<span id="page-106-3"></span>**10.2.1 Adc**

ADC Driver.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter 10.1 describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter [10.2](#page-106-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification"in

The following chapters summarize all configuration parameters. The detailed

**[SWS\_Adc\_00531]** DRAFT ⌈ The ADC module shall reject configurations with

Chapter 10.2.3 specifies published information of the module ADC Driver.

<span id="page-106-2"></span>**10.2Configuration and configuration parameters**

meanings of the parameters describe Chapter [7](#page-23-0) and Chapte[r8.](#page-54-0)

partition mappings which are not supported by the implementation.⌋ ()

*Module Description* Configuration of the Adc (Analog Digital Conversion) module.

module.

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

108 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

<span id="page-107-0"></span>**10.2.2 AdcGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* AdcGeneral

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Adc\_00027 :** 

*SWS Item* **ECUC\_Adc\_00404 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Adc\_00405 :**  *Name* AdcDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Adc\_00452 :**  *Name* AdcEnableLimitCheck

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Adc\_00391 :** 

*Description* General configuration (parameters) of the ADC Driver software module.

*Description* Adds / removes the service Adc\_DeInit() from the code. true: Adc\_DeInit() can be used. false: Adc\_DeInit() can not be used.

> *Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Enables or disables limit checking feature in the ADC driver.

*Link time* -- *Post-build time* --

*Container Name* AdcGeneral

*Name* AdcDeInitApi *Parent Container* AdcGeneral

*Scope / Dependency* scope: local

*Parent Container* AdcGeneral

109 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Description* Determines, if the group notification mechanism (the functions to enable

and disable the notifications) is available at runtime.

*Name* AdcEnableQueuing

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Adc\_00406 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Adc\_00105 :**  *Name* AdcGrpNotifCapability

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Adc\_00408 :**  *Name* AdcHwTriggerApi *Parent Container* AdcGeneral

*Name* AdcEnableStartStopGroupApi

be used.

not be used.

*Value Configuration Class Pre-compile time* X All Variants

true: Enabled. false: Disabled.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Determines, if the queuing mechanism is active in case of priority

*Link time* -- *Post-build time* --

*Description* Adds / removes the services Adc\_StartGroupConversion() and

*Link time* -- *Post-build time* --

priority implementation ADC\_PRIORITY\_NONE.

Adc\_StopGroupConversion() from the code.

Note: If priority mechanism is enabled, queuing mechanism is always active and the parameter ADC\_ENABLE\_QUEUING is not evaluated.

dependency: AdcPriorityImplementation: parameter is only evaluated for

true: Adc\_StartGroupConversion() and Adc\_StopGroupConversion() can

false: Adc\_StartGroupConversion() and Adc\_StopGroupConversion() can

mechanism disabled.

true: Enabled. false: Disabled.

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* AdcGeneral

*Scope / Dependency* scope: local

*Parent Container* AdcGeneral

*Scope / Dependency* scope: local

*Parent Container* AdcGeneral

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

110 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

dependency: This parameter shall only be configured if the parameter

*Description* Adds / removes the services Adc\_EnableHardwareTrigger() and

*Link time* -- *Post-build time* --

*Description* Adds / removes all power state management related APIs

power state management.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* AdcPowerStateAsynchTransitionMode

state transition.

*Value Configuration Class Pre-compile time* X All Variants

(ADC\_SetPowerState, ADC\_GetCurrentPowerState, ADC\_GetTargetPowerState, ADC\_PreparePowerState,

*Pre-compile time* X All Variants

*Description* Enables / disables support of the ADCDriver to the asynchronous power

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

ADC\_Main\_PowerTransitionManager), indicating if the HW offers low

can be used.

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* AdcGeneral

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* AdcGeneral

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*SWS Item* **ECUC\_Adc\_00458 :** 

*Type* EcucBooleanParamDef

*Class* 

*Class* 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Adc\_00457 :** 

*Type* EcucBooleanParamDef

*Name* AdcLowPowerStatesSupport

can not be used.

*Value Configuration Class Pre-compile time* X All Variants

Adc\_DisableHardwareTrigger() from the code.

true: Adc\_EnableHardwareTrigger() and Adc\_DisableHardwareTrigger()

false: Adc\_EnableHardwareTrigger() and Adc\_DisableHardwareTrigger()

111 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

AdcLowPowerStatesSupport is set to true.

*Description* Determines whether a priority mechanism is available for prioritization of the

ImplementationType: Adc\_PriorityImplementationType

*Range* ADC\_PRIORITY\_HW Hardware priority mechanism is

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Adds / removes the service Adc\_ReadGroup() and from the code. true: Adc\_ReadGroup() can be used. false: Adc\_ReadGroup() can not be used.

> *Link time* -- *Post-build time* --

*Description* Alignment of ADC raw results in ADC result buffer (left/right alignment). Implementation Type: Adc\_ResultAlignmentType

conversion requests and if available, the type of prioritization mechanism. The selection applies for groups with trigger source software and trigger source

types of prioritization mechanism can be selected. The hardware prioritization mechanism (AdcPriorityHw) uses the ADC hardware features for prioritization of the software conversion requests and hardware trigger signals for groups with trigger source hardware. The mixed hardware and software prioritization mechanism (AdcPriorityHwSw) uses the ADC hardware features for prioritization of ADC hardware trigger for groups with trigger source hardware and a software

implemented prioritization mechanism for groups with trigger source software. The group priorities for software triggered groups are typically configured with lower

ADC\_PRIORITY\_HW\_SW Hardware and software priority

ADC\_PRIORITY\_NONE priority mechanism is not available

available only

mechanism is available

priority levels than the group priorities for hardware triggered groups.

*SWS Item* **ECUC\_Adc\_00393 :**  *Name* AdcPriorityImplementation

hardware. Two

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Adc\_00394 :**  *Name* AdcReadGroupApi *Parent Container* AdcGeneral

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* AdcGeneral

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Adc\_00444 :**  *Name* AdcResultAlignment

*Parent Container* AdcGeneral

*Multiplicity* 1

*Configuration* 

*Value* 

*Class* 

112 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Description* Maps the ADC kernel to zero or one ECUC partitions to assign the driver

ECUC partitions where the ADC driver is mapped to.

kernel to a certain core. The ECUC partition referenced is a subset of the

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Adc\_00409 :**  *Name* AdcVersionInfoApi *Parent Container* AdcGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Adc\_00463 :**  *Name* AdcEcucPartitionRef

**Tags:**

*Type* Reference to [ EcucPartition ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant Value* false

*Scope /* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* AdcGeneral

*Scope / Dependency* scope: ECU

*Parent Container* AdcGeneral

*Multiplicity* 0..1

*SWS Item* **ECUC\_Adc\_00464 :**  *Name* AdcKernelEcucPartitionRef

**Tags:**

atp.Status=draft

*Multiplicity* 0..\*

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Configuration* 

*Dependency* 

*Value* 

*Class* 

*Range* ADC\_ALIGN\_LEFT left alignment

*Value Configuration Class Pre-compile time* X All Variants

ADC\_ALIGN\_RIGHT right alignment

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Adds / removes the service Adc\_GetVersionInfo() from the code. true: Adc\_GetVersionInfo() can be used. false: Adc\_GetVersionInfor() can not be used.

> *Link time* -- *Post-build time* --

*Description* Maps the ADC driver to zero or multiple ECUC partitions to make the driver API available in the according partition.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

113 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

AdcLowPowerStatesSupport is set to true.

*Type* Reference to [ EcucPartition ]

*Pre-compile time* X All Variants

AdcPowerStateConfig 0..\* Each instance of this parameter defines a power state and the

**[SWS\_Adc\_CONSTR\_00001]** DRAFT ⌈ The ECUC partitions referenced by AdcKernelEcucPartitionRef shall be a subset of the ECUC partitions referenced by

*Description* Each instance of this parameter defines a power state and the callback to be called when this power state is reached.

the ADC HW module in the referenced power state.

*Description* Each instance of this parameter describes a different power state

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

18446744073709551615

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

callback to be called when this power state is reached.

supported by the ADC HW. It should be defined by the HW supplier and used by the ADCDriver to reference specific HW configurations which set

At least the power mode corresponding to full power state shall be always

dependency: This parameter shall only be configured if the parameter

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Included Containers* 

AdcEcucPartitionRef.⌋ ()

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Adc\_00460 :** 

*Default value* -- *Post-Build Variant Value* false

<span id="page-112-0"></span>**10.2.3 AdcPowerStateConfig**

*SWS Item* **ECUC\_Adc\_00459 :**  *Container Name* AdcPowerStateConfig

*SWS Item* **ECUC\_Adc\_00461 :**  *Name* AdcPowerState *Parent Container* AdcPowerStateConfig

configured.

*Scope / Dependency* scope: ECU

*Class* 

114 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Name* AdcPowerStateReadyCbkRef

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

AdcLowPowerStatesSupport is set to true.

*Description* This container contains the configuration parameters and sub containers of

depending on grouping of channels

the AUTOSAR Adc module.

on the hardware capability.

subcontainer of AdcHwUnit.

up to the configuration.

*Description* Each instance of this parameter contains a reference to a power mode

callback defined in a CDD or IoHwAbs component.

dependency: This parameter shall only be configured if the parameter

This container contains the Driver configuration (parameters)

This container could contain HW specific parameters which are not defined in the Standardized Module Definition. They must be added in the Vendor Specific Module Definition.

This container contains the channel configuration (parameters) depending

The organization of this data structure could contain dependencies to the microcontroller so this is left up to the implementer and its location is left

Note: Since a AdcChannel can be part of several AdcGroups, this container is not realized as a subcontainer of AdcGroup but instead as a

*Parent Container* AdcPowerStateConfig

*Type* EcucFunctionNameDef

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

<span id="page-113-0"></span>**10.2.4 AdcConfigSet**

*Configuration Parameters* 

AdcHwUnit 1..\*

*Included Containers* 

<span id="page-113-1"></span>**10.2.5 AdcChannel**

*Configuration Parameters* 

*Description* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Adc\_00390 :**  *Container Name* AdcConfigSet

*SWS Item* **ECUC\_Adc\_00268 :** 

*SWS Item* **ECUC\_Adc\_00011 :** 

*Container Name* AdcChannel

*Container Name Multiplicity Scope / Dependency* 

115 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

ImplementationType: Adc\_ChannelType

*Description* This parameter defines the assignment of the channel to the physical ADC

*Name* AdcChannelConvTime

*Type* EcucIntegerParamDef

*Description* Configuration of conversion time, i.e. the time during which the analogue

ImplementationType: Adc\_ConversionTimeType

channel, if supported by hardware.

18446744073709551615

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

18446744073709551615

*Value Configuration Class Pre-compile time* X All Variants

globally enabled.

AdcChannelLowLimit.

hardware channel.

enabled.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

AdcChannelLowLimit: has to be greater or equal than

dependency: AdcEnableLimitCheck: not available if limit checking is not

AdcChannelLimitCheck: not available if channel specific limit check is not

value is converted into digital representation, (in clock cycles) for each

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Parent Container* AdcChannel

*Scope / Dependency* scope: local

*Parent Container* AdcChannel

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Adc\_00392 :** 

*Type* EcucIntegerParamDef

*Name* AdcChannelId *Parent Container* AdcChannel

*Multiplicity* 1

*Multiplicity* 0..1

*Range* 0 ..

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*SWS Item* **ECUC\_Adc\_00455 :**  *Name* AdcChannelHighLimit

*Type* EcucIntegerParamDef

*Description* High limit - used for limit checking.

*Multiplicity* 0..1

*Range* 0 ..

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Class* 

116 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Range* 0 .. 1024

*Scope / Dependency* scope: local

*Parent Container* AdcChannel

*Scope / Dependency* scope: local

*Parent Container* AdcChannel

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Range* 0 ..

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*SWS Item* **ECUC\_Adc\_00454 :**  *Name* AdcChannelLowLimit

*Type* EcucIntegerParamDef

*Description* Low limit - used for limit checking.

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Adc\_00453 :**  *Name* AdcChannelLimitCheck

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Enables or disables limit checking for an ADC channel.

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X All Variants

dependency: AdcEnableLimitCheck: not available if limit checking is not

AdcGroupDefinition: ADC channels with limit checking feature enabled have to be assigned to ADC groups which consist exactly of one limit

dependency: AdcEnableLimitCheck: not available if limit checking is not

AdcChannelLimitCheck: not available if channel specific limit check is not

AdcChannelHighLimit: has to be less or equal than AdcChannelHighLimit.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

checking enabled ADC channel.

18446744073709551615

*Value Configuration Class Pre-compile time* X All Variants

globally enabled.

enabled.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

globaly enabled.

*Default value* -- *Post-Build Variant Value* true

from channel limit settings.

value included.

included.

limit - high limit value included.

low limit - low limit value included.

117 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*SWS Item* **ECUC\_Adc\_00456 :**  *Name* AdcChannelRangeSelect

*Type* EcucEnumerationParamDef

scope: local

enabled.

*SWS Item* **ECUC\_Adc\_00089 :**  *Name* AdcChannelRefVoltsrcHigh

*Type* EcucEnumerationParamDef

*Parent Container* AdcChannel

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Adc\_00023 :** 

*Multiplicity* 0..1

*Range* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

AdcChannelHighLimit.

*Description* In case of active limit checking: defines which conversion values are taken into

*Range* ADC\_RANGE\_ALWAYS Complete range - independent

Implementation Type: Adc\_ChannelRangeSelectType

account related to the boarders defined with AdcChannelLowLimit and

ADC\_RANGE\_BETWEEN Range between low limit and high

ADC\_RANGE\_NOT\_BETWEEN Range above high limit or below

ADC\_RANGE\_NOT\_OVER\_HIGH Range below high limit - high limit

ADC\_RANGE\_UNDER\_LOW Range below limit - low limit value

dependency: AdcEnableLimitCheck: not available if limit checking is not globally

AdcChannelLimitCheck: not available if channel specific limit check is not enabled.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

ADC\_RANGE\_NOT\_UNDER\_LOW Range above low limit. ADC\_RANGE\_OVER\_HIGH Range above high limit.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

Enumeration literals are defined vendor specific.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Upper reference voltage source for each channel.

*Parent Container* AdcChannel

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Scope / Dependency* 

*Class* 

*Value* 

*Class* 

*Class* 

118 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Name* AdcChannelRefVoltsrcLow

*Type* EcucEnumerationParamDef

*Description* Lower reference voltage source for each channel.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

ImplementationType: Adc\_ResolutionType

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

less or equal than the maximum resolution.

*Description* Configuration of sampling time, i.e. the time during which the value is

18446744073709551615

*Multiplicity Configuration Pre-compile time* X VARIANT-PRE-COMPILE

ImplementationType: Adc\_SamplingTimeType

Enumeration literals are defined vendor specific.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

dependency: AdcMaxChannelResolution: The actual resolution has to be

sampled, (in clock cycles) for each channel, if supported by hardware.

*Parent Container* AdcChannel

*Scope / Dependency* scope: local

*Parent Container* AdcChannel

*Multiplicity* 0..1

*Range* 1 .. 63 *Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* AdcChannel

*Multiplicity* 0..1

*Range* 0 ..

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*SWS Item* **ECUC\_Adc\_00290 :**  *Name* AdcChannelSampTime

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Adc\_00019 :**  *Name* AdcChannelResolution

*Description* Channel resolution in bits.

*Type* EcucIntegerParamDef

*Multiplicity* 0..1

*Range* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Class* 

group are performed continuously after a software API call (start). The conversions itself are running automatically (no additional software or hardware trigger

channel group is performed once

needed).

after a trigger.

119 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Link time* --

*Range* ADC\_CONV\_MODE\_CONTINUOUS Conversions of an ADC channel

ADC\_CONV\_MODE\_ONESHOT The conversion of an ADC

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Class Link time* --

*Scope / Dependency* scope: local

*Container Name* AdcGroup

*SWS Item* **ECUC\_Adc\_00317 :**  *Name* AdcGroupAccessMode

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Adc\_00397 :**  *Name* AdcGroupConversionMode

*Type* EcucEnumerationParamDef

*Parent Container* AdcGroup

*SWS Item* **ECUC\_Adc\_00028 :** 

*Description* Type of access mode to group conversion results.

*Description* Type of conversion mode supported by the driver.

*No Included Containers* 

*Configuration Parameters* 

*Parent Container* AdcGroup

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope / Dependency* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Configuration* 

*Value* 

*Class* 

<span id="page-118-0"></span>**10.2.6 AdcGroup**

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This container contains the Group configuration (parameters).

ImplementationType: Adc\_GroupAccessModeType

*Range* ADC\_ACCESS\_MODE\_SINGLE Single value access mode

*Link time* --

ImplementationType: Adc\_GroupConvModeType

ADC\_ACCESS\_MODE\_STREAMING Streaming access mode

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

not available for one-shot conversion mode with software trigger source.

dependency: AdcGroupTriggSrc / AdcGroupConvMode: streaming access mode is

> used on group level, if a group is interrupted by a higher priority group. The complete conversion round of the interrupted group

dependency: AdcGroupTriggSrc: Continuous conversion mode only available for

on the API. This symbolic name allows accessing Channel Group data. This value will be assigned to the symbolic name derived of the AdcGroup

*Description* Numeric ID of the group. This parameter is the symbolic name to be used

ImplementationType: Adc\_GroupType

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

ImplementationType: Adc\_GroupPriorityType

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

dependency: ADC\_PRIORITY\_IMPLEMENTATION

*Description* Replacement mechanism, which is used on ADC group level, if a group conversion is

*Link time* -- *Post-build time* --

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

> interrupted by a group which has a higher priority. ImplementationType: Adc\_GroupReplacementType

120 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Range* ADC\_GROUP\_REPL\_ABORT\_RESTART Abort/Restart mechanism is

*Scope / Dependency* 

scope: local

*SWS Item* **ECUC\_Adc\_00398 :** 

*Name* AdcGroupId *Parent Container* AdcGroup

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 1023

*Scope / Dependency* scope: local

*Parent Container* AdcGroup

*Multiplicity* 0..1

*Class* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Adc\_00435 :**  *Name* AdcGroupReplacement

*Type* EcucEnumerationParamDef

*Parent Container* AdcGroup

*Multiplicity* 0..1

*SWS Item* **ECUC\_Adc\_00287 :**  *Name* AdcGroupPriority

*Type* EcucIntegerParamDef

*Description* Priority level of the AdcGroup.

software triggered groups.

container shortName.

*Value Configuration Class Pre-compile time* X All Variants

> (all group channels) is restarted after the higher priority group conversion is finished. If the group is configured in streaming access mode, only the results of the interrupted conversion round

> used on group level, if a group is interrupted by a higher priority

are discarded. Results of previous conversion rounds which are already written to the result buffer are not affected.

The converions round (conversion of all group channels) of the interrupted group is completed after the higher priority group conversion

If the group is configured in streaming access mode, only the

conversion round are discarded. Results of previous conversion rounds which are already written to the result buffer are not

results of the interrupted

group.

is finished.

affected.

ADC\_GROUP\_REPL\_SUSPEND\_RESUME Suspend/Resume mechanism is

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

event.

call.

ADC\_TRIGG\_SRC\_SW Group is triggered by a software API

*Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* --

*Link time* --

ImplementationType: Adc\_TriggerSourceType

*Link time* --

*Description* Type of source event that starts a group conversion.

121 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Range* ADC\_TRIGG\_SRC\_HW Group is triggered by a hardware

*Post-Build Variant Multiplicity*

*Post-Build* 

*Multiplicity Configuration* 

*Configuration* 

*Scope / Dependency* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Value* 

*Class* 

*Variant Value* true

true

scope: local

*Type* EcucEnumerationParamDef

*SWS Item* **ECUC\_Adc\_00399 :**  *Name* AdcGroupTriggSrc

*Parent Container* AdcGroup

hardware trigger signal (only if supported by the ADC hardware).

hardware trigger signal (only if supported by the ADC hardware).

hardware trigger signal (only if supported by the ADC hardware).

122 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Class Post-build time* X VARIANT-POST-BUILD

ImplementationType: Adc\_HwTriggerSignalType

*Range* ADC\_HW\_TRIG\_BOTH\_EDGES React on both edges of the

*Link time* --

*Link time* --

*Description* Reload value of the ADC module embedded timer (only if supported by

ImplementationType: Adc\_HwTriggerTimerType

*Description* Configures on which edge of the hardware trigger signal the driver should react, i.e. start the conversion (only if supported by the ADC hardware).

dependency: AdcGroupConvMode: Trigger source HW is not available for

ADC\_HW\_TRIG\_FALLING\_EDGE React on the falling edge of the

ADC\_HW\_TRIG\_RISING\_EDGE React on the rising edge of the

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

dependency: AdcTriggSrcHw: Valid only if the group is configured to be triggered by

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Scope /* 

scope: local

*SWS Item* **ECUC\_Adc\_00400 :**  *Name* AdcHwTrigSignal

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Adc\_00401 :**  *Name* AdcHwTrigTimer *Parent Container* AdcGroup

*Type* EcucIntegerParamDef

a hardware event.

ADC hardware).

18446744073709551615

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Parent Container* AdcGroup

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Multiplicity Configuration* 

*Configuration* 

*Scope / Dependency* 

*Multiplicity* 0..1

*Range* 0 ..

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

continuous conversion mode.

*Dependency* 

> conversion even if the stream buffer is full (number of samples reached) by wrapping around the

conversion as soon as sthe stream buffer is full (number of

stream buffer itself.

samples reached).

dependency: AdcTriggSrcHw: Valid only if the group is configured to be

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

conversion as soon as the stream buffer is full) or as "ring buffer" (wraps around if

ADC\_STREAM\_BUFFER\_LINEAR The ADC Driver stops the

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

dependency: AdcGroupAccessMode: Valid only for streaming access mode.

configured available by AdcGrpNotifCapability

dependency: This parameter is only available, if notification capability is

triggered by a hardware event.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Configure streaming buffer as "linear buffer" (i.e. the ADC Driver stops the

*Range* ADC\_STREAM\_BUFFER\_CIRCULAR The ADC Driver continues the

ImplementationType: Adc\_StreamBufferModeType

the end of the stream buffer is reached).

123 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Link time* --

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Adc\_00316 :**  *Name* AdcStreamingBufferMode

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Adc\_00292 :**  *Name* AdcStreamingNumSamples

*Parent Container* AdcGroup

*Parent Container* AdcGroup

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope / Dependency* 

*Configuration* 

*Value* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Adc\_00402 :**  *Name* AdcNotification *Parent Container* AdcGroup

*Type* EcucFunctionNameDef

*Description* Callback function for each group

124 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Maps an ADC channel group to zero or multiple ECUC partitions to limit

*Description* Number of ADC values to be acquired per channel in streaming access

ImplementationType: Adc\_StreamNumSampleType

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

the access to this channel group. The ECUC partitions referenced are a subset of the ECUC partitions where the ADC driver is mapped to.

dependency: AdcGroupAccessMode: Valid only for streaming access mode. In single access mode this parameter assumes value 1, since only

one sample per channel is processed.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

one sample per channel is processed.

ImplementationType: Adc\_GroupDefType

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

Note: in single access mode this parameter assumes value 1, since only

mode.

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Adc\_00014 :**  *Name* AdcGroupDefinition

*Type* Reference to [ AdcChannel ]

*Description* Assignment of AdcChannels to a AdcGroups.

*Multiplicity* 1

*Range* 1 .. 255 *Default value* 1 *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* AdcGroup

*Scope / Dependency* scope: local

*Parent Container* AdcGroup

*Multiplicity* 0..\*

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*SWS Item* **ECUC\_Adc\_00465 :**  *Name* AdcGroupEcucPartitionRef

**Tags:**

*Type* Reference to [ EcucPartition ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1..\*

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Class* 

125 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

*Description* Description: Numeric ID of the HW Unit. This symbolic name allows

**[SWS\_Adc\_CONSTR\_00002]** DRAFT ⌈ The ECUC partitions referenced by AdcGroupEcucPartitionRef shall be a subset of the ECUC partitions referenced by

**[SWS\_Adc\_00098]**⌈**(refers to ADC396):** All channels of a group share the same group configuration (channel can have different channel specific configurations).⌋

on grouping of channels

Specific Module Definition.

*Description* The ADC module specific clock input for the conversion unit can

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

This container contains the Driver configuration (parameters) depending

statically be configured to select different clock sources if provided by

hardware. Enumeration literals are defined vendor specific.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

accessing Hw Unit data. Enumeration literals are defined vendor specific.

This container could contain HW specific parameters which are not defined in the Standardized Module Definition. They must be added in the Vendor

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Adc\_00242 :** 

*SWS Item* **ECUC\_Adc\_00087 :**  *Name* AdcClockSource *Parent Container* AdcHwUnit

*Type* EcucEnumerationParamDef

*Container Name* AdcHwUnit

*No Included Containers* 

AdcEcucPartitionRef.⌋ ()

(SRS\_Adc\_12447)

<span id="page-124-0"></span>**10.2.7 AdcHwUnit**

*Configuration Parameters* 

*Multiplicity* 0..1

*Range* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Name* AdcHwUnitId *Parent Container* AdcHwUnit

*Multiplicity* 1

*Range* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_Adc\_00389 :** 

*Type* EcucEnumerationParamDef

*Description* 

*Class* 

126 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

For details refer to the chapter 10.3 "Published Information"in *SWS\_BSWGeneral.*

AdcGroup 1..\* This container contains the Group configuration (parameters).

**[SWS\_Adc\_00138]**⌈**(refers to ADC242):** The ADC Driver shall support one or several ADC HW Units of the same type. The selection of ADC HW Unit shall be

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Optional ADC module specific clock prescale factor, if supported by

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

ImplementationType: Adc\_PrescaleType

*Scope / Dependency* scope: local

*Name* AdcPrescale *Parent Container* AdcHwUnit

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Range* 0 .. 65535

*Scope / Dependency* scope: local

AdcChannel 1..\*

<span id="page-125-0"></span>**10.3Published information**

<span id="page-125-1"></span>**10.3.1 AdcPublishedInformation**

*SWS Item* **ECUC\_Adc\_00030 :**  *Container Name* AdcPublishedInformation

*Included Containers* 

*SWS Item* **ECUC\_Adc\_00088 :** 

*Type* EcucIntegerParamDef

hardware.

*Container Name Multiplicity Scope / Dependency* 

done by the configuration container AdcHwUnit.⌋ ()

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

depending on the hardware capability.

but instead as a subcontainer of AdcHwUnit.

This container contains the channel configuration (parameters)

The organization of this data structure could contain dependencies to the microcontroller so this is left up to the implementer and its location is left up to the configuration. Note: Since a AdcChannel can be part of several AdcGroups, this container is not realized as a subcontainer of AdcGroup

Additional published parameters not covered by "Common" Published

INFORMATION" configuration class setting, since they are published

(true) or not (false). If the result shall be interpreted as signed value it shall

configured (false) or is fixed (true) to a value determined by the ADC HW

Information. Note that these parameters have "PUBLISHED-

*Description* Information whether the result value of the ADC driver has sign information

*Description* Information whether the first channel of an ADC Channel group can be

*Description* Maximum Channel resolution in bits (does not specify accuracy).

apply to C-language rules.

*Value Configuration Class Published Information* X All Variants

*Value Configuration Class Published Information* X All Variants

*Value Configuration Class Published Information* X All Variants

information.

*SWS Item* **ECUC\_Adc\_00410 :**  *Name* AdcChannelValueSigned *Parent Container* AdcPublishedInformation

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Adc\_00411 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Adc\_00412 :**  *Name* AdcMaxChannelResolution *Parent Container* AdcPublishedInformation

*Type* EcucIntegerParamDef

<span id="page-126-0"></span>**10.4Configuration of symbolic names**

*Name* AdcGroupFirstChannelFixed *Parent Container* AdcPublishedInformation

Unit.

127 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

in the modules configuration header file.⌋ (SRS\_Adc\_12307, SRS\_Adc\_12447)

**[SWS\_Adc\_00099]**⌈The symbolic names of ADC channels and ADC channel groups for use by the upper layer shall be defined by the configurator.They are to be defined

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Range* 1 .. 63 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

128 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

129 of 129 Document ID 010: AUTOSAR\_SWS\_ADCDriver - AUTOSAR confidential -

<span id="page-128-0"></span>**11 Not applicable requirements**

SRS\_SPAL\_12078, SRS\_SPAL\_12092, SRS\_SPAL\_12265)

**[SWS\_Adc\_00460]** ⌈ These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00344, SRS\_BSW\_00167, SRS\_BSW\_00170, SRS\_BSW\_00398, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00373, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00357, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00371, SRS\_BSW\_00330, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_SPAL\_12267, SRS\_SPAL\_12463, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_12169, SRS\_SPAL\_12064, SRS\_SPAL\_12067, SRS\_SPAL\_12077,