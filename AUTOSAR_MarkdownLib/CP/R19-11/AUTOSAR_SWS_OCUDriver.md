Error OCU\_E\_BUSY classifed as

OcuHWSpecificSettings in OcuChannel. Multiplicity of

Introduced MCAL Multicore

Changed Document Status from

Updated Header File Structure

SWS\_Ocu\_CONSTR\_00001, SWS\_Ocu\_CONSTR\_00002)

 Renamed "default error detection" to "development error detection"

OcuHWSpecificSettings changed.

Runtime Error. Added reference to

Distribution

Final to published

 OcuGroup removed (ECUC\_Ocu\_00161, ECUC\_Ocu\_00162, ECUC\_Ocu\_00163)

Multicore feature

(SWS\_Ocu\_00170,

 OcuGroup set to obsolete (ECUC\_Ocu\_00161, ECUC\_Ocu\_00162 and ECUC\_Ocu\_00163)

1 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of OCU Driver

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 615

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

Removed SWS\_Ocu\_00134 and

Renamed "SRS\_BSW\_000386" to

Removed SRS\_BSW\_00157,

Removed SRS\_BSW\_0431

"SRS\_SPAL\_12448"

 DET has been renamed. SWS\_Ocu\_00041 and

removed. Added

OCU\_E\_INIT\_FAILED

removed.

and also

structure

Editorial changes

documentation

Initial Release

Changed "SRS\_SPAL12448" to

OCU\_E\_PARAM\_CONFIG is

 Invalid requirement IDs: Updated SWS\_Ocu\_156, SWS\_Ocu\_169

 Set the postBuildVariantValue and postBuildVariantMultiplicity to false

 set the valueConfigClass and the multiplicityConfigClass for all

 Removal of automatically supported BSW requirement. Reference to SWS\_BSW\_00380 is removed.

variants to preCompile.

Minor update of the document

Removed chapter(s) on change

SWS\_Ocu\_00042 requirements are

SWS\_Ocu\_00135

"SRS\_BSW\_00386"

SRS\_BSW\_00326, SRS\_BSW\_00329, SRS\_BSW\_00338, SRS\_BSW\_00355, SRS\_BSW\_00370, SRS\_BSW\_00376, SRS\_BSW\_00434

2 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Administration

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

3 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

4 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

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

7 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

**Figure 1: Abstract view of an OCU channel**

**OUTPUT**

<span id="page-6-0"></span>**1 Introduction and functional overview**

Starting and stopping a comparison process

Enabling and disabling notification mechanisms

Setting comparison threshold

typical representation of an OCU channel.

Free running counter

Comparison threshold

 Getting counter values Changing output pin states

AUTOSAR Basic Software module OCU driver.

This specification specifies the functionality, API and the configuration of the

Each OCU software channel is linked to a hardware OCU peripheral which belongs to the microcontroller. An output pin can be optionally attached to this channel.

internal OCU functionality (Output Compare Unit). The OCU driver allows comparing

The tick duration of a channel counter depends on the channel specific settings (part

controlled by the MCU module. The tick duration is not limited by this specification.

Some microcontrollers don't have a dedicated OCU hardware cell, but instead a generic timer module that can be configured to provide the OCU functionality and other timer functionalities as well. This specification does not assume the hardware

implemented on any suitable hardware architecture*.* The picture below shows a

The driver provides functions for initialization and control of the microcontroller

threshold.The OCU driver provides services and configuration parameters for:

and acting automatically when the value of a counter matches a defined

Triggering some hardware resources (ADC, DMA) if available.

of OCU driver) as well as on the system clock and settings of the clock tree

architecture. Instead; it defines parameters and APIs so that they can be

The 'output' is the action that is actually done upon compare match.

8 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*Description*

SPAL Standard Peripheral Abstraction Layer

minimum) value.

MCAL Microcontroller Abstraction Layer

DEM Diagnostic Event Manager. DET Default Error Tracer.

OCU Output Compare Unit DMA Direct Memory Access

MCU Microcontroller Unit

MCU Microcontroller Unit. ISR Interrupt Service Routine.

*Term definition: Description:*

*Acronym/Abbrevia*

*tion*

Acronyms and abbreviations that have a local scope appear in the glossary below.

OCU channel Represents a logical entity composed of a free running counter a comparison

Compare threshold. Target value that is compared with the content of the counter each time the

Free running counter A counter that runs from a minimum (respectively a maxium) to a maximum

Reference Interval Interval (in ticks) given by the caller of the *Ocu\_SetAbsolutThreshold* API, and used as base to compute the return information.

counter is increased by one unit.

threshold and the action that is done as a result of the comparison process*.*

(respectively a minimum) value and restarts automatically from the minimum (respectively a maximum) after reaching the maximum (respectively the

Those that have a global scope are contained in the AUTOSAR glossary.

9 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

<span id="page-8-0"></span>**3 Related documentation**

**[1]** Layered Software Architecture

**[2]** General Requirements on SPAL

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

**[4]** Specification of Default Error Tracer

AUTOSAR\_SWS\_MCUDriver.pdf

**[6]** Specification of ECU Configuration,

<span id="page-8-3"></span>**[8]** List of Basic Software Modules

**[5]** Specification of MCU Driver

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_TR\_BSWModuleList.pdf

**[7]** Basic Software Module Description Template,

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-8-2"></span>**[3]** General Requirements on Basic Software Modules

<span id="page-8-1"></span>**3.1 Input documents** 

10 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

**Figure 3: Abstraction model of the comparison process expected in driver.**

**Or**

<span id="page-9-0"></span>**4 Constraints and assumptions**

the system clock settings will impact this module. The module does not run in the sleep mode.

The driver does not support dynamic changes of the clock.

counter abstraction model (example for an eight-bit counter).

**Free running counter … <sup>34</sup> <sup>35</sup> <sup>36</sup> <sup>37</sup> <sup>38</sup> <sup>39</sup> …**

**Free running counter … <sup>34</sup> <sup>35</sup> <sup>36</sup> <sup>37</sup> <sup>38</sup> <sup>39</sup> …**

Since the system clock is fully managed by the MCU module, any dynamic change in

e.g: usage of the API [Ocu\\_SetPinState](#page-34-1). This API cannot be called to change the state of a pin for a channel that is in the RUNNING state, otherwise there might be a conflict between the state set automatically by the hardware upon compre match and

Our assumption is that the hardware that will operate this driver has the following

**Figure 2: Abstraction model of the free running counter for this driver**

**0 1 2 3 … 253 254 255**

The counter is reloaded with 0 when it exceeds the maximum value. That means it

Due to the quantization of counting, two different cases are possible when comparing

the content of the counter with the threshold. The comparaison can occur when entering a state of the counter or while exiting from a state, as shown in the picture

The allocation of resources is made exclusively by SW or HW to avoid shared

<span id="page-9-1"></span>**4.1 Assumptions**

<span id="page-9-2"></span>**4.1.1 Clock** 

<span id="page-9-3"></span>**4.1.2 Resources**

resource issues.

the one set by the API.

Minimum value is 0 Maximum value is 255

**Free running up counter** 

has 256 count steps.

**Compare threshold 35**

**Compare threshold 35**

below

<span id="page-9-4"></span>**4.1.3 Counting and comparing** 

11 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

The expected behavior of this driver is to have the comparison done **on entering** the

state represented by the threshold.

<span id="page-10-1"></span>**4.3 Applicability to car domains**

<span id="page-10-0"></span>**4.2 Limitations**

No limitations.

No restrictions.

12 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

<span id="page-11-0"></span>**5 Dependencies to other modules**

PLL off) also affect the clock settings of the OCU hardware.

OCU driver only configures local (OCU peripheral specific) resources. Document [6] AUTOSAR\_TPS\_ECUConfiguration contains a chapter '4.8 -

If development error detection is enabled for the OCU driver, then the driver shall raise errors to the Default Error Tracer (DET) whenever a development error is

The OCU driver shall report production errors to the Diagnostic Event Manager

The Microcontroller Unit Driver (MCU Driver) is primarily responsible for initializing and controlling the chip internal clock sources and clock prescalers. The OCU depends on the system clock. Thus, changes of the system clock (e.g. PLL on

The MCU driver will set global prescalers, and the OCU clock.The OCU driver will not take care of setting the registers that configure the global clock, global prescalers and PLL in its initialization function. This has to be done by the MCU module. The

*Clock Tree Configuration'*, which details the mechanism to deliver reference clock

The configuration of port pins used for the OCU as outputs is done by the PORT driver. Hence the PORT driver has to be initialized prior to the use of OCU functions.

**[SWS\_Ocu\_00001]** ⌈The code file structure shall not be defined completely within this specification. At this point it shall be pointed out that the code-file structure shall

These files shall contain all link time and post-build time configurable parameters.⌋ (SRS\_BSW\_00419, SRS\_BSW\_00346, SRS\_BSW\_00158, SRS\_BSW\_00314)

- Ocu\_Lcfg.c – for link time configurable parameters and - Ocu\_PBcfg.c – for post build time configurable parameters.

**[SWS\_Ocu\_00006]** ⌈Ocu.c shall include Ocu.h and Det.h.⌋ ()

**Module DET** 

**Module DEM** 

**Module MCU Driver** 

signals to peripherals.

<span id="page-11-1"></span>**5.1 File structure**

<span id="page-11-2"></span>**5.1.1 Code file structure**

include the following files

<span id="page-11-3"></span>**5.1.2 Header file structure**

**Module PORT** 

(DEM).

encountered by this module.

13 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

<span id="page-12-0"></span>**6 Requirements traceability**

SRS\_BSW\_00003 All software modules shall

SRS\_BSW\_00004 All Basic SW Modules shall

SRS\_BSW\_00006 The source code of software

SRS\_BSW\_00007 All Basic SW Modules written

Standard.

SRS\_BSW\_00009 All Basic SW Modules shall

SRS\_BSW\_00010 The memory consumption of

platforms.

SRS\_BSW\_00101 The Basic Software Module

SRS\_BSW\_00159 All modules of the AUTOSAR

SRS\_BSW\_00160 Configuration files of

SRS\_BSW\_00161 The AUTOSAR Basic

SRS\_BSW\_00162 The AUTOSAR Basic

beings

SRS\_BSW\_00005 Modules of the µC

provide version and identification information

perform a pre-processor check of the versions of all imported include files

Abstraction Layer (MCAL) may not have hard coded horizontal interfaces

modules above the µC Abstraction Layer (MCAL) shall not be processor and compiler dependent.

in C language shall conform to the MISRA C 2012

be documented according to

all Basic SW Modules shall be documented for a defined configuration for all supported

shall be able to initialize variables and hardware in a separate initialization function

SRS\_BSW\_00158 - SWS\_Ocu\_00001

Basic Software shall support a tool based configuration

AUTOSAR Basic SW module shall be readable for human

Software shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

Software shall provide a

a common standard.

**Requirement Description Satisfied by**

SWS\_Ocu\_00156

SWS\_Ocu\_00012

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00036

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

14 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

hardware abstraction layer

Modules shall provide configuration rules and constraints to enable plausibility checks

interrupt service routines shall be done by the Operating System, complex drivers or

tested by a function defined in a common API in the Basis-

Components shall provide information about their dependency from faults, signal qualities, driver

Basic-SW component that is not required in the ECU shall be configurable at pre-

is built inside the Basic Software Modules shall be compatible with the strategy

Modules shall be identified by an unambiguous name

Modules shall only import the

necessary information

Modules shall use the following data types instead of native C data types

Modules shall be compiler and platform independent

Modules shall only export information needed by other

used in the system

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00049, SWS\_Ocu\_00070, SWS\_Ocu\_00079, SWS\_Ocu\_00088, SWS\_Ocu\_00094, SWS\_Ocu\_00103, SWS\_Ocu\_00111, SWS\_Ocu\_00118

SRS\_BSW\_00164 The Implementation of

modules

SRS\_BSW\_00167 All AUTOSAR Basic Software

SRS\_BSW\_00168 SW components shall be

SW

demands

compile-time

SRS\_BSW\_00172 The scheduling strategy that

SRS\_BSW\_00300 All AUTOSAR Basic Software

SRS\_BSW\_00301 All AUTOSAR Basic Software

SRS\_BSW\_00302 All AUTOSAR Basic Software

modules

SRS\_BSW\_00304 All AUTOSAR Basic Software

convention

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00307 Global variables naming convention

SRS\_BSW\_00305 Data types naming

SRS\_BSW\_00171 Optional functionality of a

SRS\_BSW\_00170 The AUTOSAR SW

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00001

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00046

SWS\_Ocu\_00017

SWS\_Ocu\_00016, SWS\_Ocu\_00056, SWS\_Ocu\_00064, SWS\_Ocu\_00071, SWS\_Ocu\_00072, SWS\_Ocu\_00073, SWS\_Ocu\_00075, SWS\_Ocu\_00080, SWS\_Ocu\_00081, SWS\_Ocu\_00082, SWS\_Ocu\_00089, SWS\_Ocu\_00096, SWS\_Ocu\_00105, SWS\_Ocu\_00113, SWS\_Ocu\_00120, SWS\_Ocu\_00126

SWS\_Ocu\_00016, SWS\_Ocu\_00156

SWS\_Ocu\_00016, SWS\_Ocu\_00156

SWS\_Ocu\_00015, SWS\_Ocu\_00016,

15 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

SRS\_BSW\_00308 AUTOSAR Basic Software

SRS\_BSW\_00309 All AUTOSAR Basic Software

SRS\_BSW\_00312 Shared code shall be

reentrant

service routine

SRS\_BSW\_00323 All AUTOSAR Basic Software

SRS\_BSW\_00325 The runtime of interrupt

SRS\_BSW\_00327 Error values naming

convention

SRS\_BSW\_00328 All AUTOSAR Basic Software

SRS\_BSW\_00330 It shall be allowed to use

SRS\_BSW\_00331 All Basic Software Modules

SRS\_BSW\_00333 For each callback function it

SRS\_BSW\_00334 All Basic Software Modules

convention

SRS\_BSW\_00337 Classification of development errors

able to shutdown

SRS\_BSW\_00336 Basic SW module shall be

SRS\_BSW\_00335 Status values naming

SRS\_BSW\_00314 All internal driver modules

Modules shall not define global data in their header files, but in the C file

Modules shall indicate all global data with read-only purposes by explicitly assigning the const keyword

SRS\_BSW\_00310 API naming convention SWS\_Ocu\_00156

shall separate the interrupt frame definition from the

Modules shall check passed API parameters for validity

service routines and functions that are running in interrupt context shall be kept short

Modules shall avoid the duplication of code

macros instead of functions where source code is used and runtime is critical

shall strictly separate error and status information

shall be specified if it is called from interrupt context or not

shall provide an XML file that contains the meta data

SWS\_Ocu\_00017, SWS\_Ocu\_00019, SWS\_Ocu\_00020, SWS\_Ocu\_00021

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00013

SWS\_Ocu\_00036

SWS\_Ocu\_00001

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00128, SWS\_Ocu\_00156

SWS\_Ocu\_00128, SWS\_Ocu\_00156

16 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

SRS\_BSW\_00339 Reporting of production

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00342 It shall be possible to create

SRS\_BSW\_00343 The unit of time for

informations

relevant error status

contains all needed

specification and

physical time unit

link-time configuration

Modules shall provide at least a basic set of module files

different instances of BSW drivers shall be in place

and constants shall be placed and organized in a standard

Modules shall allow the enabling/disabling of detection and reporting of development errors.

target and compiler specific scope shall be placed and organized in a single type

call a standard return type

functions implemented by AUTOSAR Basic Software Modules shall be void

Modules callback functions shall avoid return types other

Modules callback functions

than void if possible

are allowed to have

SRS\_BSW\_00344 BSW Modules shall support

SRS\_BSW\_00346 All AUTOSAR Basic Software

SRS\_BSW\_00348 All AUTOSAR standard types

SRS\_BSW\_00350 All AUTOSAR Basic Software

SRS\_BSW\_00353 All integer type definitions of

header

SRS\_BSW\_00358 The return type of init()

SRS\_BSW\_00357 For success/failure of an API

SRS\_BSW\_00359 All AUTOSAR Basic Software

SRS\_BSW\_00360 AUTOSAR Basic Software

parameters

shall be defined

type header file

SRS\_BSW\_00347 A Naming seperation of

an AUTOSAR ECU out of modules provided as source code and modules provided as object code, even mixed

configuration of Basic SW modules shall be preferably in

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00036

SWS\_Ocu\_00016, SWS\_Ocu\_00017

SWS\_Ocu\_00016, SWS\_Ocu\_00017, SWS\_Ocu\_00018, SWS\_Ocu\_00019, SWS\_Ocu\_00043, SWS\_Ocu\_00050, SWS\_Ocu\_00056, SWS\_Ocu\_00057, SWS\_Ocu\_00064, SWS\_Ocu\_00065, SWS\_Ocu\_00071, SWS\_Ocu\_00072, SWS\_Ocu\_00073, SWS\_Ocu\_00074, SWS\_Ocu\_00075, SWS\_Ocu\_00080, SWS\_Ocu\_00081, SWS\_Ocu\_00082, SWS\_Ocu\_00083, SWS\_Ocu\_00089, SWS\_Ocu\_00090, SWS\_Ocu\_00095, SWS\_Ocu\_00096, SWS\_Ocu\_00104, SWS\_Ocu\_00105, SWS\_Ocu\_00112, SWS\_Ocu\_00113, SWS\_Ocu\_00119, SWS\_Ocu\_00120, SWS\_Ocu\_00126

SWS\_Ocu\_00018, SWS\_Ocu\_00019

17 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

SRS\_BSW\_00361 All mappings of not

standardized keywords of compiler specific scope shall be placed and organized in a compiler specific type and

Modules shall not return specific development error

pointers as API parameter is forbidden for all AUTOSAR Basic Software Modules

of each AUTOSAR Basic Software Module shall be named according the defined

report wake-up reasons

return a module specific types

specifications shall specify which other configuration files from other modules they use at least in the description

configuration for detecting an

instances of configuration parameters shall be available

post-build configuration

SRS\_BSW\_00405 BSW Modules shall support SWS\_Ocu\_00033

keyword header

codes via the API

SRS\_BSW\_00369 All AUTOSAR Basic Software

SRS\_BSW\_00373 The main processing function

convention

SRS\_BSW\_00375 Basic Software Modules shall

SRS\_BSW\_00377 A Basic Software Module can

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type

SRS\_BSW\_00383 The Basic Software Module

notifications

SRS\_BSW\_00386 The BSW shall specify the

error

SRS\_BSW\_00401 Documentation of multiple

SRS\_BSW\_00404 BSW Modules shall support

SRS\_BSW\_00385 List possible error

SRS\_BSW\_00371 The passing of function

SWS\_Ocu\_00043, SWS\_Ocu\_00050, SWS\_Ocu\_00055, SWS\_Ocu\_00057, SWS\_Ocu\_00065, SWS\_Ocu\_00074, SWS\_Ocu\_00083, SWS\_Ocu\_00090, SWS\_Ocu\_00095, SWS\_Ocu\_00104, SWS\_Ocu\_00112, SWS\_Ocu\_00119

SWS\_Ocu\_00123, SWS\_Ocu\_00124

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00124

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00001

SWS\_Ocu\_00156

SWS\_Ocu\_00156

18 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

multiple configuration sets

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

provide a function to read out the version information of a

Modules shall apply a naming rule for enabling/disabling the

existence of the API

the instances of BSW modules shall be done

pointer to a configuration structure as single parameter

exclusively for one module shall be separated into a dedicated header file

the SW-C shall report error events only after the DEM is

configuration parameter is implemented as "const" it should be placed into a

AUTOSAR interfaces shall be describable with the means of

processing functions shall not be allowed to enter a wait

be initialized shall be

dedicated module implementation

Modules configuration parameters shall be named according to a specific

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00408 All AUTOSAR Basic Software

naming rule

SRS\_BSW\_00410 Compiler switches shall have defined values

SRS\_BSW\_00411 All AUTOSAR Basic Software

SRS\_BSW\_00413 An index-based accessing of

SRS\_BSW\_00414 Init functions shall have a

SRS\_BSW\_00415 Interfaces which are provided

SRS\_BSW\_00416 The sequence of modules to

SRS\_BSW\_00417 Software which is not part of

SRS\_BSW\_00419 If a pre-compile time

SRS\_BSW\_00423 BSW modules with

SRS\_BSW\_00424 BSW module main

state

configurable

fully operational.

separate c-file

the SW-C Template

19 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

SRS\_BSW\_00425 The BSW module description

objects

SRS\_BSW\_00426 BSW Modules shall ensure

BSW modules

its main processing function(s) has to be

SRS\_BSW\_00427 ISR functions shall be defined

SRS\_BSW\_00428 A BSW module shall state if

sequence

SRS\_BSW\_00433 Main processing functions are

SRS\_BSW\_00438 Configuration data shall be

SRS\_Ocu\_00002 The OCU driver shall support

SRS\_Ocu\_00005 The OCU Driver shall provide

OCU driver

enabling /disabling notifications for an OCU channel during runtime

services for starting and stopping a channel

a synchronous service for reading the value of the

services to modify the value of the threshold of a channel

a synchronous service to set the state of the output pin attached to a channel

SRS\_Ocu\_00007 The OCU driver shall allow

SRS\_Ocu\_00008 The OCU driver shall provide

SRS\_Ocu\_00009 The OCU driver shall provide

counter

SRS\_Ocu\_00010 The OCU driver shall provide

SRS\_Ocu\_00011 The OCU driver shall provide

BSW Scheduler

defined in a structure

the following basic static configurations per channel

the functionality to de-initialize

SRS\_BSW\_00432 Modules should have

template shall provide means to model the defined trigger conditions of schedulable

data consistency of data which is shared between

and documented in the BSW module description template

executed in a specific order or

SRS\_BSW\_00429 Access to OS is restricted SWS\_Ocu\_00156

separate main processing functions for read/receive and write/transmit data path

only allowed to be called from task bodies provided by the

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00033

SWS\_Ocu\_00045

SWS\_Ocu\_00100

SWS\_Ocu\_00033, SWS\_Ocu\_00034

SWS\_Ocu\_00108, SWS\_Ocu\_00109, SWS\_Ocu\_00115, SWS\_Ocu\_00116

SWS\_Ocu\_00051, SWS\_Ocu\_00052, SWS\_Ocu\_00058, SWS\_Ocu\_00059

SWS\_Ocu\_00085, SWS\_Ocu\_00086

SWS\_Ocu\_00091, SWS\_Ocu\_00092,

SWS\_Ocu\_00066, SWS\_Ocu\_00067

SWS\_Ocu\_00076, SWS\_Ocu\_00077

SWS\_Ocu\_00128, SWS\_Ocu\_00129

SWS\_Ocu\_00131, SWS\_Ocu\_00132

SWS\_Ocu\_00036, SWS\_Ocu\_00037, SWS\_Ocu\_00039, SWS\_Ocu\_00040

SWS\_Ocu\_00029

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00130

SWS\_Ocu\_00010, SWS\_Ocu\_00011, SWS\_Ocu\_00037, SWS\_Ocu\_00136

20 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

SRS\_Ocu\_00012 The OCU driver shall provide

SRS\_SPAL\_00157 All drivers and handlers of the

handlers

SRS\_SPAL\_12056 All driver modules shall allow

initialization

SRS\_SPAL\_12063 All driver modules shall only

SRS\_SPAL\_12064 All driver modules shall raise

operations

operation mode

wake-up reason

SRS\_SPAL\_12067 All driver modules shall set

SRS\_SPAL\_12068 The modules of the MCAL

sequence

SRS\_SPAL\_12077 All drivers shall provide a non

SRS\_SPAL\_12078 The drivers shall be coded in

resources

manager

SRS\_SPAL\_12125 All driver modules shall only

resources

SRS\_SPAL\_12129 The ISRs shall be responsible

SRS\_SPAL\_12092 The driver's API shall be

SRS\_SPAL\_12069 All drivers of the SPAL that

SRS\_SPAL\_12075 All drivers with random

SRS\_SPAL\_12057 All driver modules shall

comparison match

a service to set the action that will be performed by the pin attached to a channel upon

AUTOSAR Basic Software shall implement notification mechanisms of drivers and

the static configuration of notification mechanism

implement an interface for

support raw value mode

an error if the change of the operation mode leads to degradation of running

their wake-up conditions depending on the selected

wake up from a wake-up interrupt shall report the

streaming capabilities shall use application buffers

blocking implementation

a way that is most efficient in terms of memory and runtime

accessed by its handler or

initialize the configured

for resetting the interrupt flags and calling the according

shall be initialized in a defined

SWS\_Ocu\_00046, SWS\_Ocu\_00047

SWS\_Ocu\_00043, SWS\_Ocu\_00050, SWS\_Ocu\_00055, SWS\_Ocu\_00056, SWS\_Ocu\_00057, SWS\_Ocu\_00064, SWS\_Ocu\_00065, SWS\_Ocu\_00071, SWS\_Ocu\_00072, SWS\_Ocu\_00073, SWS\_Ocu\_00074, SWS\_Ocu\_00075, SWS\_Ocu\_00080, SWS\_Ocu\_00081, SWS\_Ocu\_00082, SWS\_Ocu\_00083, SWS\_Ocu\_00089, SWS\_Ocu\_00090, SWS\_Ocu\_00095, SWS\_Ocu\_00096, SWS\_Ocu\_00104, SWS\_Ocu\_00105, SWS\_Ocu\_00112, SWS\_Ocu\_00113, SWS\_Ocu\_00119, SWS\_Ocu\_00120,

SWS\_Ocu\_00034, SWS\_Ocu\_00038,

SWS\_Ocu\_00156

SWS\_Ocu\_00033

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00126

SWS\_Ocu\_00156

SWS\_Ocu\_00156

SWS\_Ocu\_00156

21 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

notification function

for mode selection

implement an interface for de-

provide different operation modes shall provide a service

driver modules shall allow the configuration of specific module parameter types at

initialized by MCAL drivers and/or the MCU driver

a specific behavior after a development error detection

initialization of controller registers shall apply to all driver implementations

settings shall be published

settings shall be combined

SRS\_SPAL\_12163 All driver modules shall

SRS\_SPAL\_12169 All driver modules that

SRS\_SPAL\_12263 The implementation of all

link time

SRS\_SPAL\_12265 Configuration data shall be kept constant

SRS\_SPAL\_12267 Wakeup sources shall be

SRS\_SPAL\_12448 All driver modules shall have

SRS\_SPAL\_12461 Specific rules regarding

SRS\_SPAL\_12462 The register initialization

SRS\_SPAL\_12463 The register initialization

and forwarded

initialization

22 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

**Figure 5: State diagram of an OCU channel**

**Running**

**Stopped**

**Uninitialized**

**Reset** 

**Ocu\_Stopchannel()**

The OCU channel is composed of two main elements: a free running counter and a compare threshold. These elements act together to generate actions required by the user*.*The free running counter can be provided by hardaware or software whereas the threshold is a value set by the user. It is then compared with the current content

**Figure 4: General behavior of the driver**

The driver compares both values each time the counter is increased by one unit. In case

-report the information to the upper layer through a notification function.

The states and the state transitions of an output compare channel are shown in the

**Ocu\_Init()**

**Ocu\_Startchannel()**

The OCU driver provides the following services for managing a channel:

Enabling and disabling a notification function for a channel

of the counter each time the counter is increased by one unit.

**Free running counter Min … <sup>10</sup> <sup>11</sup> <sup>12</sup> <sup>13</sup> <sup>14</sup> … Max**

<span id="page-21-0"></span>**7 Functional specification**

<span id="page-21-1"></span>**7.1 General behavior**

 Starting a channel Stopping a channel

 Getting counter values Changing output pin states

**States of an OCU channel**

figure below.

Setting the comparison threshold value

of equality, two different types of action can be done:

-act on a configured output pin

**Compare threshold 11**

23 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

An Ocu channel has a simple state diagram with the states shown above. All the channels of the driver are initialized at once with the API Ocu\_Init(). There's no API

Depending on the hardware architecture, the hardware tied to an Ocu channel may be managed by the OCU cell or any other timer module in the microcontroller.

The integration of incompatible files is to be avoided. Minimum implementation is the version check of the header file inside the .c file (version numbers of .c and .h files

**[SWS\_Ocu\_00012]** ⌈The OCU driver shall perform Inter Module Checks to avoid integration of incompatible files.The imported included files shall be checked by

Where <MODULENAME> is the module short name of the other (external) modules,

If the values are not identical to the expected values, an error shall be reported.⌋

To get times out of register values it is necessary to know the oscillator frequency, prescalers and some other settings of the whole system clock. Since these settings are made in MCU and/or in other modules it is not possible to calculate such times. Hence the conversions between time and ticks shall be part of an upper layer.

**[SWS\_Ocu\_00013]** ⌈All time units used within the API services of the OCU driver

to inialize individually each channel.

<span id="page-22-1"></span>**7.2.1 Background & Rationale**

<span id="page-22-0"></span>**7.2 Version check**

must be identical).

preprocessing directives.

(SRS\_BSW\_00004)

<span id="page-22-2"></span>**7.3 Time Unit Ticks**

<span id="page-22-4"></span>**7.3.2 Requirements**

<span id="page-22-3"></span>**7.3.1 Background & Rationale**

The following version numbers shall be verified:

shall be of the unit ticks.⌋ (SRS\_BSW\_00343)

- <MODULENAME>\_AR\_RELEASE\_MAJOR\_VERSION - <MODULENAME>\_AR\_RELEASE\_MINOR\_VERSION

which provide header files included by the OCU driver.

*[hex]*

OCU\_E\_UNINIT 0x02 [#SWS\\_Ocu\\_00050](#page-32-1)

OCU\_E\_PARAM\_INVALID\_CHANNEL 0x03 [SWS\\_Ocu\\_00056](#page-33-2)

OCU\_E\_PARAM\_INVALID\_STATE 0x04 [SWS\\_Ocu\\_00073](#page-35-1)

OCU\_E\_PARAM\_INVALID\_ACTION 0x05 [SWS\\_Ocu\\_00082](#page-37-3)

OCU\_E\_NO\_VALID\_NOTIF 0x06 [SWS\\_Ocu\\_00114](#page-45-2)

OCU\_E\_ALREADY\_INITIALIZED 0x07 [SWS\\_Ocu\\_00043](#page-30-0)

OCU\_E\_PARAM\_POINTER 0x08 [SWS\\_Ocu\\_00126](#page-47-1)

OCU\_E\_PARAM\_NO\_PIN 0x0A [SWS\\_Ocu\\_00072](#page-35-2)

*Requirement*

[SWS\\_Ocu\\_00057](#page-33-1) [SWS\\_Ocu\\_00065](#page-34-2) [SWS\\_Ocu\\_00074](#page-36-1) [SWS\\_Ocu\\_00083](#page-37-1) [SWS\\_Ocu\\_00090](#page-38-1) [SWS\\_Ocu\\_00095](#page-39-0) [SWS\\_Ocu\\_00104](#page-44-1) [SWS\\_Ocu\\_00112](#page-45-1) [SWS\\_Ocu\\_00119](#page-46-1)

[SWS\\_Ocu\\_00064](#page-34-3) [SWS\\_Ocu\\_00071](#page-35-0) [#SWS\\_Ocu\\_00080](#page-37-2) [SWS\\_Ocu\\_00089](#page-38-2) [SWS\\_Ocu\\_00096](#page-40-0) [SWS\\_Ocu\\_001052](#page-44-2)

[SWS\\_Ocu\\_00075](#page-36-2) [SWS\\_Ocu\\_00137](#page-32-2)

[SWS\\_Ocu\\_00121](#page-46-2)

[SWS\\_Ocu\\_00081](#page-37-4)

24 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

OCU\_E\_INIT\_FAILED 0x0B

<span id="page-23-0"></span>**7.4 Error classification**

**7.4.1 Development Errors**

API service used with an invalid

API **Ocu\_SetPinState()** called with an invalid pin state or when the channel is in the RUNNING state..

API **Ocu\_SetPinAction()** called with

Usage of **Ocu\_DisableNotification()** or **Ocu\_EnableNotification()** on a channel where a NULL pointer is configured as the notification

API **Ocu\_Init()** called while the OCU driver has already been

**Ocu\_SetPinAction()** called for a channel that doesn't have an

OCU initialization has been failed, e.g. selected configuration set

with a NULL parameter.

**Ocu\_SetPinState()** or

associated output pin.

doesn't exist.

API **Ocu\_GetVersionInfo()** is called

API services other than **Ocu\_GetVersionInfo()** and **Ocu\_init()** used without module

initialization

channel Identifier.

an invalid pin action.

function.

initialized

<span id="page-23-1"></span>SRS\_BSW\_00385, SRS\_BSW\_00386)

(SRS\_BSW\_00337)

**[SWS\_Ocu\_00015]** ⌈Development error values are of type uint8. ⌋

depending on its build version (development / production mode).⌋

*Type of error Related error code Value* 

**[SWS\_Ocu\_00016]** ⌈The following errors shall be detectable by the OCU driver

(SRS\_BSW\_00337, SRS\_BSW\_00323, SRS\_BSW\_00327, SRS\_BSW\_00331,

> ned exter nally

*[hex]*

OCU\_E\_BUSY 0x09 [SWS\\_Ocu\\_00055](#page-33-3)

*Requirement*

25 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

[**SWS\_Ocu\_00020]** ⌈The detection of production errors cannot be switched off.⌋

**[SWS\_Ocu\_00018]** ⌈The detection of development errors is configurable (*ON* / *OFF*)

**[SWS\_Ocu\_00019]** ⌈If the switch OcuDevErrorDetectApi is enabled, then API parameter checking is enabled. The detailed description of the detected errors can

at pre-compile time. The switch OcuDevErrorDetectApi shall activate or

deactivate the detection of all development errors.⌋ (SRS\_BSW\_00369,

be found in chapter [Error classification](#page-23-0) and chapter [API specification.](#page-25-2)⌋

(SRS\_BSW\_00386, SRS\_BSW\_00369, SRS\_BSW\_00339)

-- -- Assig

<span id="page-24-0"></span>SRS\_BSW\_00385, SRS\_BSW\_00386)

**7.4.2 Runtime Errors**

a channel that is in state

<span id="page-24-1"></span>**7.4.3 Transient Faults**

<span id="page-24-2"></span>There are no transient faults.

**7.4.4 Production Errors**

<span id="page-24-3"></span>**7.5 Error Detection**

SRS\_BSW\_00386)

(SRS\_BSW\_00339)

This module does not specify any production errors.

RUNNING

API **Ocu\_StartChannel()** called on

**Table 1: Development Errors**

device specific implementation specification. The classification and enumeration shall

**Table 2: Runtime Errors**

be compatible to the errors listed above.⌋ (SRS\_BSW\_00337, SRS\_BSW\_00339,

[**SWS\_Ocu\_00017]** ⌈Additional errors that are detected because of specific implementation and/or specific hardware properties shall be added in the OCU

*Type of error Related error code Value* 

26 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

[**SWS\_Ocu\_00021**] ⌈Detected development errors shall be reported with the service *Det\_ReportError* of the Default Error Tracer (DET) if the pre-processor switch

**[SWS\_Ocu\_00024]** ⌈All type definitions of variables which shall be debugged shall

**[SWS\_Ocu\_00025]** ⌈The declaration of variables in the header file shall be such that

**[SWS\_Ocu\_00026]** ⌈Variables available for debugging shall be described in the

**[SWS\_Ocu\_00023]** ⌈Each variable that shall be accessible by AUTOSAR

it is possible to calculate the size of the variables by C-"sizeof".⌋ ()

*OcuDevErrorDetectApi* is set.⌋ (SRS\_BSW\_00339)

Debugging, shall be defined as global variable. ⌋ ()

be accessible by the header file Ocu.h. ⌋ ()

<span id="page-25-2"></span>respective OCU driver Description. ⌋ ()

<span id="page-25-0"></span>**7.6 Error Notification**

<span id="page-25-1"></span>**7.7 Debug Support**

27 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

*Description* Type for reading the counter and writing the threshold values (in number of ticks).

implementation on a specific microcontroller platform.

<span id="page-26-0"></span>**8 API specification**

This chapter lists all types included from other modules.

*Module Header File Imported Type*

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

This is implementation specific but not all values may be valid within the type. This type shall be chosen in order to have the most efficient

This is implementation specific but not all values may be valid within the type. This type shall be chosen in order to have the most efficient

implementation on a specific microcontroller platform.

<span id="page-26-1"></span>**8.1 Imported types**

**[SWS\_Ocu\_00027]**⌈

<span id="page-26-2"></span>**8.2 Type definitions**

<span id="page-26-3"></span>**8.2.1 Ocu\_ChannelType**

*Name* Ocu\_ChannelType

32 bits --

*Description* Numeric identifier of an OCU channel.

**[SWS\_Ocu\_00028]**⌈

*Kind* Type

*from* uint

*Range* 8 / 16 /

*via* Ocu.h

<span id="page-26-4"></span>**8.2.2 Ocu\_ValueType**

*Name* Ocu\_ValueType

32 bits --

**[SWS\_Ocu\_00029]**⌈

*Kind* Type

*from* uint

*Range* 8 / 16 /

*Derived* 

*Derived* 

*Available* 

⌋()

Std

⌋()

28 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

OCU\_HIGH -- The pin associated to an OCU channel is in high state.

OCU\_LOW -- The pin associated to an OCU channel is in low state.

HIGH -- The channel pin will be set HIGH upon compare match.

LOW -- The channel pin will be set LOW upon compare match.

HIGH upon compare match.

*Description* Automatic action (by hardware) to be performed on a pin attached to an OCU

match.

The channel pin will be set to the opposite of its current level

The channel pin will remain at its current level upon compare

*Available* 

*Range*

⌋()

*Range*

*Available* 

⌋()

*via* Ocu.h

<span id="page-27-2"></span>**8.2.5 Ocu\_ConfigType**

*Name* Ocu\_ConfigType

**[SWS\_Ocu\_00033]**⌈

*via* Ocu.h

⌋(SRS\_SPAL\_12063)

**[SWS\_Ocu\_00031]**⌈

*Available via* Ocu.h

**[SWS\_Ocu\_00032]**⌈

*Kind* Enumeration

<span id="page-27-1"></span>**8.2.4 Ocu\_PinActionType**

*Name* Ocu\_PinActionType

OCU\_SET\_

OCU\_SET\_

TOGGLE --

DISABLE --

OCU\_

OCU\_

channel.

<span id="page-27-0"></span>**8.2.3 Ocu\_PinStateType**

*Kind* Enumeration

*Name* Ocu\_PinStateType

*Description* Output state of the pin linked to an OCU channel.

29 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

Reference Interval.

Reference Interval.

*Kind* Structure

Hardware dependent

*Comment* The contents of the initialization data structure are hardware specific.

*Description* This is the type of the data structure containing the initialization data for the OCU

⌋(SRS\_Ocu\_00002, SRS\_SPAL\_12263, SRS\_BSW\_00405, SRS\_BSW\_00438)

**[SWS\_Ocu\_00034]** ⌈Ocu\_ConfigType is a type of data structure containing the

Microcontroller OCU-specific HW properties (optional prescaler, clock settings

The compare match will occur inside the current

The compare match will not occur inside the current

if supported by hardware).⌋ (SRS\_Ocu\_00002, SRS\_SPAL\_12461)

*Type* --

driver.

initialization data for the OCU driver.

 maximum value of the counter Time resolution in number of ticks

 Default value of the threshold Minimum value of the counter

Symbolic name for channel / channel ID

Optional parameters (if supported by hardware):

Hardware triggered events (ADC or DMA).

Ouput pin (levels, and possible automatic actions).

*Elements*

*Available* 

*via* Ocu.h

Mandatory parameters:

Notification function

count direction

<span id="page-28-0"></span>**8.2.6 Ocu\_ReturnType**

*Kind* Enumeration

*Name* Ocu\_ReturnType

OCU\_CM\_IN\_REF\_

OCU\_CM\_OUT\_REF\_ INTERVAL --

INTERVAL --

*Description* Return information after setting a new threshold value.

**[SWS\_Ocu\_00138]**⌈

*Range*

*Available* 

*via* Ocu.h

30 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

**[SWS\_Ocu\_00011]** ⌈The API Ocu\_Init shall start all free-running counters, which are

**[SWS\_Ocu\_00036]** ⌈The function Ocu\_Init shall initialize all internals variables and the used Ocu structure of the microcontroller according to a configuration set

Note: All the channels are initialized at once by the API Ocu\_Init. There's no API to

**[SWS\_Ocu\_00010]** ⌈If a free-running counter of the OCU cell can be used by another timer module then the Ocu driver must not start nor stop the free-running

referenced by *ConfigPtr*.⌋ (SRS\_BSW\_00344, SRS\_BSW\_00404,

⌋()

<span id="page-29-0"></span>**8.3 Function definitions**

*Service Name* Ocu\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Ocu.h

SRS\_BSW\_00101, SRS\_SPAL\_12057)

individually initialize each channel.

counter.⌋ (SRS\_SPAL\_12125)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

void Ocu\_Init (

*Parameters (in)* ConfigPtr Pointer to the configuration set

)

*Description* Service for OCU initialization.

exclusively used by this driver.⌋(SRS\_SPAL\_12125)

const Ocu\_ConfigType\* ConfigPtr

<span id="page-29-1"></span>**8.3.1 Ocu\_Init**

*Syntax*

⌋()

**[SWS\_Ocu\_00035]**⌈

31 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

**[SWS\_Ocu\_00037]** ⌈the function Ocu\_Init shall only initialize the configured resources and shall not touch resources that are not configured in the configuration

The following rules regarding initialization of controller registers shall apply to this

**[SWS\_Ocu\_00038]** ⌈If the hardware allows for only one usage of the register

**Note1:** If the register can affect several hardware modules and if it is not an I/O

**Note2:** One-time writable registers that require initialization directly after reset

**Note4:** If a register can affect several hardware modules and if it is an I/O register

register it shall be initialized by the MCU driver. (SRS\_SPAL\_12461)

shall be initialized by the start-up code. (SRS\_SPAL\_12461)

**Note3:** All other registers shall be initialized by the startup code.

it shall be initialized by the PORT driver. (SRS\_SPAL\_12461)

**[SWS\_Ocu\_00039]** ⌈The function Ocu\_Init shall stop all channels*.*⌋

**[SWS\_Ocu\_00040]** ⌈The function Ocu\_Init shall disable all notifications.⌋

The reason is that the users of these notifications may not be ready. They can call

<span id="page-30-0"></span>**[SWS\_Ocu\_00043]** ⌈If development error detection is enabled for the OCU driver and the function Ocu\_Init is called when the OCU driver and hardware are already

**[SWS\_Ocu\_00044]** ⌈A re-initialization of the OCU driver by executing the function

(register dedicated only to the OCU resource), then the OCU driver is responsible

file.⌋ (SRS\_SPAL\_12057, SRS\_SPAL\_12125)

for initializing the register.⌋ (SRS\_SPAL\_12461)

Ocu\_EnableNotification() to start getting notifications.

initialized, the function Ocu\_Init shall raise development error OCU\_E\_ALREADY\_INITIALIZED and return without any action.⌋

Ocu\_Init requires a de-initialization before by executing the function

(SRS\_BSW\_00406, SRS\_BSW\_00386, SRS\_SPAL\_12448)

driver implementation:

(SRS\_SPAL\_12461).

(SRS\_SPAL\_12057).

(SRS\_SPAL\_12057)

Ocu\_DeInit.⌋ ()

32 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

<span id="page-31-0"></span>**8.3.2 Ocu\_DeInit**

**[SWS\_Ocu\_00045]**⌈

*Syntax*

*Service Name* Ocu\_DeInit

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Ocu.h

(SRS\_BSW\_00336, SRS\_SPAL\_12163)

undefined activities in the μC.

notifications.⌋ (SRS\_SPAL\_12163)

passed by the previous call of Ocu\_Init().⌋ ()

API Ocu\_DeInit. Hence the requirement below.

are exclusively used by this driver.⌋ (SRS\_SPAL\_12125)

⌋(SRS\_Ocu\_00005)

void Ocu\_DeInit (

void

*Description* This function de-initializes the OCU module.

**[SWS\_Ocu\_00046]** ⌈The function Ocu\_DeInit shall deinitialize the OCU variables and registers that were initialized by Ocu\_Init to a state comparable to their power

Note: It's the responsibility of the hardware design that the state does not lead to

**[SWS\_Ocu\_00047]** ⌈The function Ocu\_DeInit shall disable all used interrupts and

**[SWS\_Ocu\_00048]** ⌈The function Ocu\_DeInit shall influence only the peripherals

**[SWS\_Ocu\_00136]** ⌈The API Ocu\_DeInit shall stop all free-running counters, which

Note: To prevent undefined behaviour during de-initialization, the user must stop all RUNNING channels (by calling the function Ocu\_StopChannel) before calling the

which are allocated by static configuration and/or the runtime configuration set

on reset state. Values of registers which are not writeable are excluded.⌋

)

33 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

**[SWS\_Ocu\_00052]** ⌈The function Ocu\_StartChannel shall start an OCU channel by allowing all compare match configured actions to be performed.⌋ (SRS\_Ocu\_00008)

**[SWS\_Ocu\_00053]** ⌈The function Ocu\_StartChannel shall be reentrant if it is called

<span id="page-32-2"></span>**[SWS\_Ocu\_00137]** ⌈If development error detection is enabled for the OCU driver: if a channel is still in the RUNNING state when the function Ocu\_DeInit is called,

<span id="page-32-1"></span>**[SWS\_Ocu\_00050]** ⌈If development error detection is enabled for the OCU driver: If

then the function shall raise the development error

{OCU\_DE\_INIT\_API}.⌋ (SRS\_BSW\_00171).

*Service Name* Ocu\_StartChannel

)

*Description* Service to start an OCU channel.

*Reentrancy* Reentrant for different channel numbers

<span id="page-32-0"></span>**8.3.3 Ocu\_StartChannel**

*Service ID [hex]* 0x02

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Ocu.h

⌋(SRS\_Ocu\_00008)

for different channels.⌋ ()

*Sync/Async* Synchronous

**[SWS\_Ocu\_00051]**⌈

*Syntax*

'OCU\_E\_PARAM\_INVALID\_STATE' and return without any action.⌋ ()

configurable On/Off by the configuration parameter: OcuDeInitApi

**[SWS\_Ocu\_00049]** ⌈The function Ocu\_DeInit shall be pre compile time

the driver is not initialized, the function Ocu\_DeInit shall raise the error

OCU\_E\_UNINIT.⌋ (SRS\_BSW\_00406, SRS\_BSW\_00386, SRS\_SPAL\_12448)

void Ocu\_StartChannel (

*Parameters (in)* ChannelNumber Numeric identifier of the OCU

Ocu\_ChannelType ChannelNumber

34 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

**[SWS\_Ocu\_00059]** ⌈The function Ocu\_StopChannel shall stop an OCU channel by

halting compare match configured actions for this channel.⌋ (SRS\_Ocu\_00008)

**[SWS\_Ocu\_00054]** ⌈The state of the selected channel shall be set to "RUNNING" If

<span id="page-33-3"></span>**[SWS\_Ocu\_00055]** ⌈ If the function Ocu\_StartChannel is called on a channel in the state "RUNNING", then the function shall raise the error OCU\_E\_BUSY and return

<span id="page-33-2"></span>**[SWS\_Ocu\_00056]** ⌈If development error detection is enabled for the OCU driver: If the parameter ChannelNumber is invalid (not within the range specified by the

<span id="page-33-1"></span>**[SWS\_Ocu\_00057]** ⌈If development error detection is enabled for the OCU driver: If

the driver is not initialized, the function Ocu\_StartChannel shall raise the error

void Ocu\_StopChannel (

*Parameters (in)* ChannelNumber Numeric identifier of the OCU

Ocu\_ChannelType ChannelNumber

OCU\_E\_UNINIT and return without any action.⌋ (SRS\_BSW\_00406,

the function Ocu\_StartChannel has been successfully performed.⌋ ()

without any action.⌋ (SRS\_BSW\_00406, SRS\_SPAL\_12448).

configuration), the function Ocu\_StartChannel shall raise the error OCU\_E\_PARAM\_INVALID\_CHANNEL and return without any action.⌋

(SRS\_BSW\_00323, SRS\_BSW\_00386, SRS\_SPAL\_12448).

SRS\_BSW\_00386, SRS\_SPAL\_12448).

*Service Name* Ocu\_StopChannel

)

*Description* Service to stop an OCU channel.

*Reentrancy* Reentrant for different channel numbers

<span id="page-33-0"></span>**8.3.4 Ocu\_StopChannel**

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Ocu.h

⌋(SRS\_Ocu\_00008)

*Sync/Async* Synchronous

**[SWS\_Ocu\_00058]**⌈

*Syntax*

35 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

**[SWS\_Ocu\_00060]** ⌈The function Ocu\_StopChannel shall not stop the free-running

Note: This is due to the fact that a free-running counter can be associated with more than one Ocu channel. Therefore, stopping that counter will harm the operation of the

**[SWS\_Ocu\_00061]** ⌈The function Ocu\_StopChannel shall be reentrant if it is called

**[SWS\_Ocu\_00062]** ⌈The state of the selected channel shall be set to "STOPPED"if

**[SWS\_Ocu\_00063]** ⌈ If the function Ocu\_StopChannel is called on a channel in the state "STOPPED", then the function shall leave without any action (no change of the

<span id="page-34-3"></span>**[SWS\_Ocu\_00064]** ⌈If development error detection is enabled for the OCU driver: If the parameter ChannelNumber is invalid (not within the range specified by the

<span id="page-34-2"></span>**[SWS\_Ocu\_00065]** ⌈If development error detection is enabled for the OCU driver: If

the driver is not initialized, the function Ocu\_StopChannel shall raise the error

Ocu\_ChannelType ChannelNumber, Ocu\_PinStateType PinState

OCU\_E\_UNINIT and return without any action.⌋ (SRS\_BSW\_00406,

void Ocu\_SetPinState (

*Parameters (in)* ChannelNumber Numeric identifier of the OCU

*Reentrancy* Reentrant for different channel numbers

the function Ocu\_StopChannel is successfully performed.⌋ ()

channel state), and shall **not** raise a development error.⌋ ()

configuration), the function Ocu\_StopChannel shall raise the error OCU\_E\_PARAM\_INVALID\_CHANNEL and return without any action.⌋

(SRS\_BSW\_00323, SRS\_BSW\_00386, SRS\_SPAL\_12448).

SRS\_BSW\_00386, SRS\_SPAL\_12448).

*Service Name* Ocu\_SetPinState

)

<span id="page-34-0"></span>**8.3.5 Ocu\_SetPinState**

*Service ID [hex]* 0x04

*Sync/Async* Synchronous

<span id="page-34-1"></span>**[SWS\_Ocu\_00066]**⌈

*Syntax*

counter associated with a channel.⌋ ()

other channel(s).

for different channels.⌋ ()

36 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

PinState OCU\_LOW, OCU\_HIGH

*Description* Service to set immediately the level of the pin associated to an OCU channel.

**[SWS\_Ocu\_00067]** ⌈The function Ocu\_SetPinState shall set the pin associated with

**[SWS\_Ocu\_00068]** ⌈The fuction Ocu\_SetPinState shall be reentrant if it is called for

**[SWS\_Ocu\_00069]** ⌈The function Ocu\_SetPinState shall be used only if the channel

Note: The previous requirerment also means that it shall be possible to alter the

**[SWS\_Ocu\_00070]** ⌈The function Ocu\_SetPinState shall be pre compile time

<span id="page-35-0"></span>**[SWS\_Ocu\_00071]** ⌈If development error detection is enabled for the OCU driver: If the parameter ChannelNumber is invalid (not within the range specified by the

<span id="page-35-2"></span>**[SWS\_Ocu\_00072]** ⌈If development error detection is enabled for the OCU driver: If

channel), the function Ocu\_SetPinState shall raise the error OCU\_E\_PARAM\_NO\_PIN

<span id="page-35-1"></span>**[SWS\_Ocu\_00073]** ⌈If development error detection is enabled for the OCU driver: If

a pin is not associated with the channel (not defined in the configuration of the

and return without any action.⌋ (SRS\_BSW\_00323, SRS\_BSW\_00386,

the parameter PinState is invalid (not within the range specified by the

configuration), the function Ocu\_SetPinState shall raise the error OCU\_E\_PARAM\_INVALID\_STATE and return without any action.⌋

(SRS\_BSW\_00323, SRS\_BSW\_00386, SRS\_SPAL\_12448)

configurable On/Off by the configuration parameter: OcuSetPinStateApi

configuration), the function Ocu\_SetPinState shall raise the error

(SRS\_BSW\_00323, SRS\_BSW\_00386, SRS\_SPAL\_12448)

OCU\_E\_PARAM\_INVALID\_CHANNEL and return without any action.⌋

the channel to the level indicated by "PinState".⌋ (SRS\_Ocu\_00011)

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Ocu.h

⌋(SRS\_Ocu\_00011)

different channels.⌋ ()

SRS\_SPAL\_12448)

is not in the RUNNING state.⌋ ()

state of a STOPPED channel by this API.

{OCU\_SET\_PIN\_STATE\_API}.⌋ (SRS\_BSW\_00171)

37 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

*Description* Service to indicate the driver what shall be done automatically by hardware (if

**[SWS\_Ocu\_00077]** ⌈The function Ocu\_SetPinAction shall set the action to be

performed by hardware automatically, at the next compare match in the

supported) upon compare match.

corresponding OCU channel. ⌋ (SRS\_Ocu\_00012)

<span id="page-36-1"></span>**[SWS\_Ocu\_00074]** ⌈If development error detection is enabled for the OCU driver: If

<span id="page-36-2"></span>**[SWS\_Ocu\_00075]** ⌈If development error detection is enabled for the OCU driver: If the channel is in the RUNNING state, the function Ocu\_SetPinState shall raise the

the driver is not initialized, the function Ocu\_SetPinState shall raise the error

OCU\_E\_UNINIT and return without any action.⌋ (SRS\_BSW\_00406,

error OCU\_E\_PARAM\_INVALID\_STATE and return without any action.⌋

Ocu\_ChannelType ChannelNumber, Ocu\_PinActionType PinAction

ChannelNumber Numeric identifier of the OCU

DISABLE

PinAction OCU\_SET\_LOW, OCU\_SET\_HIGH, OCU\_TOGGLE, OCU\_

(SRS\_BSW\_00323, SRS\_BSW\_00386, SRS\_SPAL\_12448).

void Ocu\_SetPinAction (

*Reentrancy* Reentrant for different channel numbers

SRS\_BSW\_00386, SRS\_SPAL\_12448).

<span id="page-36-0"></span>**8.3.6 Ocu\_SetPinAction**

*Service Name* Ocu\_SetPinAction

)

**[SWS\_Ocu\_00076]**⌈

*Service ID [hex]* 0x05

*(inout)* None

*(out)* None

*Return value* None

*Available via* Ocu.h

⌋(SRS\_Ocu\_00012)

*Parameters (in)*

*Parameters* 

*Parameters* 

*Sync/Async* Synchronous

*Syntax*

38 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

Ocu\_ValueType Ocu\_GetCounter ( Ocu\_ChannelType ChannelNumber

**[SWS\_Ocu\_00078]** ⌈The fuction OCU Ocu\_SetPinAction shall be reentrant if it is

[SWS\_Ocu\_00079] ⌈The function Ocu\_SetPinAction shall be pre compile time

<span id="page-37-2"></span>**[SWS\_Ocu\_00080]** ⌈If development error detection is enabled for the OCU driver: If the parameter ChannelNumber is invalid (not within the range specified by the

<span id="page-37-4"></span>**[SWS\_Ocu\_00081]** ⌈If development error detection is enabled for the OCU driver: If

<span id="page-37-3"></span>**[SWS\_Ocu\_00082]** ⌈If development error detection is enabled for the OCU driver: If the parameter PinAction is invalid (not within the range specified by the type), the function Ocu\_SetPinAction shall raise the error OCU\_E\_PARAM\_INVALID\_ACTION

<span id="page-37-1"></span>**[SWS\_Ocu\_00083]** ⌈If development error detection is enabled for the OCU driver: If

**[SWS\_Ocu\_00084]** ⌈If a pin is associated with a channel; the relevant action with

the driver is not initialized, the function Ocu\_SetPinAction shall raise the error

a pin is not associated with the channel (not defined in the configuration of the

OCU\_E\_PARAM\_NO\_PIN and return without any action.⌋ (SRS\_BSW\_00323,

and return without any action.⌋ (SRS\_BSW\_00323, SRS\_BSW\_00386,

OCU\_E\_UNINIT and return without any action.⌋ (SRS\_BSW\_00406,

configurable by the configuration parameter: OcuSetPinActionApi

configuration), the function Ocu\_SetPinAction shall raise the error OCU\_E\_PARAM\_INVALID\_CHANNEL and return without any action.⌋

(SRS\_BSW\_00323, SRS\_BSW\_00386, SRS\_SPAL\_12448)

channel), the function Ocu\_SetPinAction shall raise the error

SRS\_BSW\_00386, SRS\_SPAL\_12448)

SRS\_BSW\_00386, SRS\_SPAL\_12448)

*Service Name* Ocu\_GetCounter

this pin shall be performed upon compare match.⌋ ()

)

SRS\_SPAL\_12448)

<span id="page-37-0"></span>**8.3.7 Ocu\_GetCounter**

*Service ID [hex]* 0x06

**[SWS\_Ocu\_00085]**⌈

*Syntax*

{OCU\_SET\_PIN\_ACTION\_API}.⌋ (SRS\_BSW\_00171)

called for different channels.⌋ ()

39 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

*Sync/Async* Synchronous

*Parameters (in)* ChannelNumber Numeric identifier of the OCU channel

**[SWS\_Ocu\_00086]** ⌈The function Ocu\_GetCounter shall read and return the value

of the counter of the channel indicated by ChannelNumber.⌋ (SRS\_Ocu\_00009)

**[SWS\_Ocu\_00087]** ⌈The function Ocu\_GetCounter shall be re-entrant.⌋ ()

configurable by the configuration parameter: OcuGetCounterApi

configuration), the function Ocu\_GetCounter shall raise the error

(SRS\_BSW\_00323, SRS\_BSW\_00386, SRS\_SPAL\_12448).

OCU\_E\_PARAM\_INVALID\_CHANNEL and shall return the value **"0".**⌋

{OCU\_GET\_COUNTER\_API}.⌋ (SRS\_BSW\_00171)

SRS\_BSW\_00386, SRS\_SPAL\_12448).

<span id="page-38-0"></span>**8.3.8 Ocu\_SetAbsoluteThreshold**

*Service Name* Ocu\_SetAbsoluteThreshold

)

**[SWS\_Ocu\_00091]**⌈

*Syntax*

**[SWS\_Ocu\_00088]** ⌈The function Ocu\_GetCounter shall be pre compile time

<span id="page-38-2"></span>**[SWS\_Ocu\_00089]** ⌈If development error detection is enabled for the OCU driver: If the parameter ChannelNumber is invalid (not within the range specified by the

<span id="page-38-1"></span>**[SWS\_Ocu\_00090]** ⌈If development error detection is enabled for the OCU driver: if the driver is not initialized, then the function Ocu\_GetCounterValue shall raise the

error OCU\_E\_UNINIT and shall return the value **"0".**⌋ (SRS\_BSW\_00406,

Ocu\_ReturnType Ocu\_SetAbsoluteThreshold (

Ocu\_ChannelType ChannelNumber, Ocu\_ValueType ReferenceValue, Ocu\_ValueType AbsoluteValue

*Return value* Ocu\_ValueType Content of the counter in ticks

*Description* Service to read the current value of the counter.

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Ocu.h

⌋(SRS\_Ocu\_00009)

40 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* Ocu.h

⌋(SRS\_Ocu\_00010)

(SRS\_Ocu\_00010)

(SRS\_BSW\_00171)

*Return value* Ocu\_Return-

Type

if it is called for different channels.⌋ ()

SRS\_BSW\_00386, SRS\_SPAL\_12448).

time configurable On/Off by the configuration parameter:

*(in)*

*[hex]* 0x07

*Sync/Async* Synchronous

*Reentrancy* Reentrant for different channel numbers

ticks.

Number Numeric identifier of the OCU channel

setting the new threshold value.

*Description* Service to set the value of the channel threshold using an absolute input data.

**[SWS\_Ocu\_00092]** ⌈The function Ocu\_SetAbsoluteThreshold shall set the channel threshold (the compare value) to the value given by AbsoluteValue.⌋

**[SWS\_Ocu\_00093]** ⌈The fuction Ocu\_SetAbsoluteThreshold shall be reentrant

**[SWS\_Ocu\_00094]** ⌈The function Ocu\_SetAbsoluteThreshold shall be pre compile

<span id="page-39-0"></span>**[SWS\_Ocu\_00095]** ⌈If development error detection is enabled for the OCU driver: If the driver is not initialized, the function Ocu\_SetAbsoluteThreshold shall raise

OcuSetAbsoluteThresholdApi {OCU\_SET\_ABSOLUTE\_THRESHOLD\_API}.⌋

the error OCU\_E\_UNINIT and return without any action.⌋ (SRS\_BSW\_00406,

Value given by the upper layer and used as a base to determine whether to call the notification before the function exits or not.

Value to compare with the content of the counter. This value is in

Tells the caller whether the compare match will occur (or has already occured) during the current Refence Interval, as a result of

Channel

Reference Value

Absolute Value

41 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

**35**

**The equality will NOT occur during this cycle as the used counter value will already be greater than the** 

**Figure 6: threshold actually written before the target compare match occurs**

<span id="page-40-2"></span>**Case 2**: the threshold is written after the targeted compare match has occurred

**The equality will occur after the threshold has been written. The interrupt will be triggered and the notification** 

**Next value used for the compare process, when the** 

**Free running counter <sup>29</sup> <sup>30</sup> 31 32 <sup>33</sup> <sup>34</sup> <sup>35</sup> <sup>36</sup> <sup>37</sup> <sup>38</sup> <sup>39</sup> …**

**threshold is actually written.**

<span id="page-40-0"></span>**[SWS\_Ocu\_00096]** ⌈If development error detection is enabled for the OCU driver: If the parameter ChannelNumber is invalid (not within the range specified by the configuration), the function Ocu\_SetAbsoluteThreshold shall raise the error

Note: ReferenceValue is information from the upper layer. With the combination of the ReferenceValue and the AbsoluteValue an interval (defined as 'Reference Interval', green area in the pictures below) is provided to take into account the fact that the counter is running continuously and there might be a delay between the request from a caller to update the compare threshold and the actual modification of

- before the actual compare is made, this might even be within the same clock cycle

- after the actual compare is made, this might even be within the same clock cycle.

<span id="page-40-1"></span>**Case 1**: the threshold is actually written before the target compare match occurs.

**Free running counter <sup>29</sup> <sup>30</sup> 31 32 <sup>33</sup> <sup>34</sup> <sup>35</sup> <sup>36</sup> <sup>37</sup> <sup>38</sup> <sup>39</sup> …**

**35**

As shown with the following example *Ocu\_SetAbsoluteThreshold(1,30,35)*; in

**Current value of the counter when the threshold is actually written**

To simplify the description here, we postulate that due to internal MCU and peripheral timings the write action to a HW compare register is always done:

OCU\_E\_PARAM\_INVALID\_CHANNEL and return without any action.⌋

(SRS\_BSW\_00323, SRS\_BSW\_00386, SRS\_SPAL\_12448).

this threshold.

(**case1**).

(**case2**).

the pictures below.

**Compare threshold (Absolute value)** 

**threshold.** 

**Compare threshold** 

**Reference Value 30**

**function shall be called by the driver.** 

**Reference Value 30**

42 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

Ocu\_SetAbsoluteThreshold**,** the expected behaviour of the driver is as follows:

Ocu\_SetAbsoluteThreshold shall return a status to inform the caller whether the compare match will occur (or has already occured) during the current Reference

**Figure 7: threshold actually written after the target compare match has occured**

**Figure 8: definition of a Reference Interval**

**… 19 20**

As a result of the cases explained above, the expected behaviour of the driver is as

 Notification to the upper layer is done only upon Compare Match (hardware): therefore there shall be a unique (at most, see further below about how to manage written threshold values) notification for each written value of the

The API 'Ocu\_SetAbsoluteThreshold' shall return a status to inform the

o the writing was done inside the current Reference Interval (before actual compare match, it is even possible that the Compare Match might have already happened before the API returns)( **[Case 1\)](#page-40-1)**

o or the writing was done outside the current Reference Interval. (**[Case2\)](#page-40-2)**

The Reference Interval takes into account the possible rollover of the counter as

**Free running counter <sup>69</sup> <sup>70</sup> 71 … <sup>255</sup> <sup>0</sup> <sup>21</sup> <sup>22</sup> …**

shown in the figure below.

**Reference Value 70**

follows.

Ocu\_SetAbsoluteThreshold(1,70,20);

**Compare threshold 20**

caller whether:

Example for a counter that runs from 0 to 255.

threshold during each Reference Interval.

This status will help the caller (application) decide on how to proceed.

**[SWS\_Ocu\_00098]** ⌈After setting a new threshold value, the API

For the threshold value written during the previous call of the API

The previously written threshold value is erased by the current call.

Interval, as a result of setting the new threshold value. ⌋ ()

43 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

threshold value is computed and written according to the following formula:

On entry, the API reads the counter value (*ReadValue*). Then the new

NewThresholdValue = *ReadValue +* RelativeValue.

*Description* Service to set the value of the channel threshold relative to the current value of the

Note: due to real time behaviour, the previously written threshold value might still produce a compare match; after the API has been called but the threshold value is

**[SWS\_Ocu\_00097]** ⌈Upon actual setting of a new threshold value, the previous threshold value (written during the last call of this API) shall no longer produce a

Ocu\_ReturnType Ocu\_SetRelativeThreshold (

Number Numeric identifier of the OCU channel

new threshold value.

Value Value to use for computing the new threshold.

Tells the caller whether the compare match will occur (or has already occured) during the current Refence Interval, as a result of setting the

Ocu\_ChannelType ChannelNumber, Ocu\_ValueType RelativeValue

not yet actually changed.

<span id="page-42-0"></span>**8.3.9 Ocu\_SetRelativeThreshold**

*Service Name* Ocu\_SetRelativeThreshold

Channel

Relative

ReturnType

counter.

The behaviour of this API is as follows.

*Reentrancy* Reentrant for different channel numbers

)

compare match. ⌋ ()

**[SWS\_Ocu\_00100]**⌈

*[hex]* 0x08

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Ocu\_-

*Available via* Ocu.h

⌋(SRS\_Ocu\_00010)

*(in)*

44 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

**Figure 9: Taking into account the roll over of the counter**

'Valid range'

RelativeValue to the value of the counter on entering the function to compute the new

Ocu\_SetRelativeThreshold shall return a status to inform the caller whether the compare match will occur (or has already occured) during the current Reference

As a result, this API behaves like Ocu\_SetAbsoluteThreshold , hence the

**[SWS\_Ocu\_00101]** ⌈The function Ocu\_SetRelativeThreshold shall add

**[SWS\_Ocu\_00106]** ⌈After setting a new threshold value, the API

Interval, as a result of setting the new threshold value.⌋ ()

The rest of the behaviour is then the same as for the API

**Value read on entering the API** 

**threshold** 

**New (programmed)** 

requirements below.

threshold relative to the counter.⌋ ()

Minimum value of the counter

Maximum value of the counter

**253**

**17**

threshold (NewThresholdValue) as shown in the picture below. Exemple with Ocu\_SetRelativeThreshold(1,5);

**Free running counter … 40 41 42 43 44 45 46 …**

**40**

Ocu\_SetAbsoluteThreshold where the reference value is now ReadValue*,* and the Reference Interval is between Readvalue and the new programmed

Note: As for the API Ocu\_SetAbsoluteThreshold, the possible rollover of the counter

**45**

Exemple with Ocu\_SetRelativeThreshold(1,20), with ReadValue equals to 253.

is also included in the Reference Interval as shown in the figure below.

45 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

**[SWS\_Ocu\_00107]** ⌈Upon actual setting of a new threshold value (absolute or

if it is called for different channels.⌋ ()

SRS\_BSW\_00386, SRS\_SPAL\_12448).

<span id="page-44-0"></span>**8.3.10 Ocu\_DisableNotification**

*Service Name* Ocu\_DisableNotification

)

*Reentrancy* Reentrant for different channel numbers

**[SWS\_Ocu\_00108]**⌈

*Service ID [hex]* 0x0a

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Ocu.h

*Sync/Async* Synchronous

*Syntax*

(SRS\_BSW\_00171)

time configurable On/Off by the configuration parameter:

relative), the previous threshold value shall no longer produce a compare match.⌋ ()

**[SWS\_Ocu\_00102]** ⌈The fuction OCU Ocu\_SetAbsoluteThreshold shall be reentrant

**[SWS\_Ocu\_00103]** ⌈The function Ocu\_SetRelativeThreshold shall be pre compile

<span id="page-44-1"></span>**[SWS\_Ocu\_00104]** ⌈If development error detection is enabled for the OCU driver: If the driver is not initialized, the function Ocu\_SetRelativeThreshold shall raise the

<span id="page-44-2"></span>**[SWS\_Ocu\_00105]** ⌈If development error detection is enabled for the OCU driver: if the parameter ChannelNumber is invalid (not within the range specified by the

OcuSetRelativeThresholdApi {**OCU\_SET\_RELATIVE\_THRESHOLD\_API**}.⌋

error OCU\_E\_UNINIT and return without any action.⌋ (SRS\_BSW\_00406,

configuration), the function Ocu\_SetRelativeThreshold shall raise the error

void Ocu\_DisableNotification ( Ocu\_ChannelType ChannelNumber

*Parameters (in)* ChannelNumber Numeric identifier of the OCU channel

*Description* This service is used to disable notifications from an OCU channel.

OCU\_E\_PARAM\_INVALID\_CHANNEL and return without any action.⌋

(SRS\_BSW\_00323, SRS\_BSW\_00386, SRS\_SPAL\_12448).

46 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

**[SWS\_Ocu\_00109]** ⌈The function Ocu\_DisableNotification shall disable the OCU

**[SWS\_Ocu\_00110]** ⌈The fuction OCU Ocu\_DisableNotification shall be reentrant if it

**[SWS\_Ocu\_00111]** ⌈The function Ocu\_DisableNotification shall be pre compile time

<span id="page-45-1"></span>**[SWS\_Ocu\_00112]** ⌈If development error detection is enabled for the OCU driver: If the driver is not initialized, the function Ocu\_DisableNotification shall raise

**[SWS\_Ocu\_00113]** ⌈If development error detection is enabled for the OCU driver: If the parameter Channel is invalid (not within the range specified by configuration),

<span id="page-45-2"></span>**[SWS\_Ocu\_00114]** ⌈If development error detection is enabled for the OCU driver: If

Ocu\_DisableNotification shall raise the error OCU\_E\_NO\_VALID\_NOTIF and

configurable On/Off by the configuration parameter: OcuNotificationSupported

the error OCU\_E\_UNINIT and return without any action.⌋ (SRS\_BSW\_00406,

{OCU\_NOTIFICATION\_SUPPORTED}.⌋ (SRS\_BSW\_00171)

the function Ocu\_DisableNotification shall raise the error

(SRS\_BSW\_00323, SRS\_BSW\_00386, SRS\_SPAL\_12448)

the notification function is the NULL pointer, the function

OCU\_E\_PARAM\_INVALID\_CHANNEL and return without any action.⌋

return without any action.⌋ () (SRS\_BSW\_00323, SRS\_BSW\_00386,

void Ocu\_EnableNotification ( Ocu\_ChannelType ChannelNumber

*Parameters (in)* ChannelNumber Numeric identifier of the OCU channel

⌋(SRS\_Ocu\_00007)

SRS\_SPAL\_12448).

**[SWS\_Ocu\_00115]**⌈

*Service ID [hex]* 0x0b

*Sync/Async* Synchronous

*Syntax*

<span id="page-45-0"></span>**8.3.11 Ocu\_EnableNotification**

*Service Name* Ocu\_EnableNotification

)

*Reentrancy* Reentrant for different channel numbers

compare match notification.⌋ (SRS\_Ocu\_00007)

is called for different channels.⌋ ()

SRS\_BSW\_00386, SRS\_SPAL\_12448).

47 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

Std\_VersionInfoType\* versioninfo

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Ocu.h

called for different channels.⌋ ()

SRS\_BSW\_00386, SRS\_SPAL\_12448).

⌋(SRS\_Ocu\_00007)

SRS\_SPAL\_12448).

**[SWS\_Ocu\_00122]**⌈

<span id="page-46-0"></span>**8.3.12 Ocu\_GetVersionInfo**

*Service Name* Ocu\_GetVersionInfo

*Syntax* void Ocu\_GetVersionInfo (

*Description* This service is used to enable notifications from an OCU channel.

**[SWS\_Ocu\_00116]** ⌈The function Ocu\_EnableNotification shall enable the OCU

**[SWS\_Ocu\_00117]** ⌈The function Ocu\_EnableNotification shall be reentrant if it is

**[SWS\_Ocu\_00118]** ⌈The function Ocu\_EnableNotification shall be pre compile time

<span id="page-46-1"></span>**[SWS\_Ocu\_00119]** ⌈If development error detection is enabled for the OCU driver: If the driver is not initialized, the function Ocu\_EnableNotification shall raise the

**[SWS\_Ocu\_00120]** ⌈If development error detection is enabled for the OCU driver: If the parameter Channel is invalid (not within the range specified by configuration),

<span id="page-46-2"></span>**[SWS\_Ocu\_00121]** ⌈If development error detection is enabled for the OCU driver: If

Ocu\_EnableNotification shall raise the error OCU\_E\_NO\_VALID\_NOTIF and

configurable On/Off by the configuration parameter: OcuNotificationSupported

error OCU\_E\_UNINIT and return without any action.⌋ (SRS\_BSW\_00406,

then the function Ocu\_EnableNotification shall raise the error OCU\_E\_PARAM\_INVALID\_CHANNEL and return without any action.⌋

return without any action.⌋ () (SRS\_BSW\_00323, SRS\_BSW\_00386,

(SRS\_BSW\_00323, SRS\_BSW\_00386, SRS\_SPAL\_12448)

the notification function is the NULL pointer, the function

{OCU\_NOTIFICATION\_SUPPORTED}.⌋ (SRS\_BSW\_00171)

compare match notification of the indexed channel.⌋ (SRS\_Ocu\_00007)

48 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

Since the OCU Driver is a module on the lowest architectural layer it doesn't provide

*Parameters (out)* versioninfo Pointer to where to store the version information of this module

**[SWS\_Ocu\_00123]** ⌈The function Ocu\_GetVersionInfo shall return the version

**[SWS\_Ocu\_00124]** ⌈The function Ocu\_GetVersionInfo shall be pre compile time

**[SWS\_Ocu\_00125]** ⌈If source code for caller and callee of Ocu\_GetVersionInfo is available; the OCU driver should realize Ocu\_GetVersionInfo as a macro, defined in

<span id="page-47-1"></span>**[SWS\_Ocu\_00126]** ⌈If development error detection is enabled for the OCU driver,

OCU\_E\_PARAM\_POINTER if parameter versioninfo is a null pointer, and return without any action⌋ (SRS\_BSW\_00323, SRS\_BSW\_00386, SRS\_SPAL\_12448).

*Description* This service returns the version information of this module.

information of this module. The version information includes:

- Vendor specific version numbers.⌋ (SRS\_BSW\_00407)

configurable On/Off by the configuration parameter: OcuVersionInfoApi {OCU\_VERSION\_INFO\_API}.⌋ (SRS\_BSW\_00407, SRS\_BSW\_00411)

the function Ocu\_GetVersionInfo shall raise development error

)

*Service ID [hex]* 0x09

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* Ocu.h

- Module Id - Vendor Id

the module's header file.⌋ ()

<span id="page-47-0"></span>**8.4 Callback notifications**

any call-back functions for lower layer modules.

⌋()

*Sync/Async* Synchronous

*Reentrancy* Reentrant

49 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

<span id="page-48-0"></span>**8.5 Scheduled functions**

<span id="page-48-1"></span>**8.6 Expected Interfaces**

<span id="page-48-2"></span>**8.6.1 Mandatory Interfaces**

<span id="page-48-3"></span>**8.6.2 Optional Interfaces**

<span id="page-48-4"></span>**8.6.3 Configurable interfaces**

of the module.

⌋()

**[SWS\_Ocu\_00127]**⌈

**[SWS\_Ocu\_00128]**⌈

*Syntax*

*Parameters* 

scheduled functions.

The OCU driver offers only synchronous services and therefore doesn't need any

This chapter defines all interfaces which are required to fulfill an optional functionality

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. *The names* of these kinds of

Det\_ReportError Det.h Service to report development errors.

void Ocu\_Notification\_<Channel> (

*Reentrancy* Reentrancy of this API call depends on the user code

In this chapter all interfaces required from other modules are listed.

This module does not require any mandatory interfaces.

*API Function Header File Description*

interfaces are not fixed because they *are configurable*.

*Service Name* Ocu\_Notification\_<Channel>

void

)

*Sync/Async* Synchronous

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

50 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

*Description* This notification function is called when a compare match occurs on the

The notification prototype Ocu\_Notification\_<channel#> is for the notification callback function provided by the upper layer and shall be implemented by the user.

Ocu\_EnableNotification/Ocu\_DisableNotification for channel <Channel#>, if there's a

**[SWS\_Ocu\_00131]** ⌈The Ocu notification functions shall be configurable as function

**[SWS\_Ocu\_00132]** ⌈⌈If the NULL pointer is configured for a notification call-back,

**[SWS\_Ocu\_00133]** ⌈When the notification mechanism is disabled, the OCU driver

associated channel.

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_SPAL\_00157)

**[SWS\_Ocu\_00129]** ⌈The OCU driver shall call the function Ocu\_Notification\_<Channel#> according to the last call of

**[SWS\_Ocu\_00130]** ⌈The OCU driver shall reset the interrupt flag

pointers within the initialization data structure (Ocu\_ConfigType).⌋

compare match on that channel.⌋ (SRS\_SPAL\_00157)

(if needed by hardware) associated with the notification Ocu\_Notification\_<Channel#>⌋ (SRS\_SPAL\_12129)

then no call-back shall be executed.⌋ (SRS\_SPAL\_12056)

*Return value* None

*Available via* <none>

(SRS\_SPAL\_12056)

shall send no notification.⌋ ()

«module» Ocu

51 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

<span id="page-50-0"></span>**9 Sequence and Timing diagrams**

«module» EcuM

Ocu driver initialization.

All notifications are disabled. All used interrupts are disabled.

structure.

Used HW is configured according to referenced configuration

**Figure 10: Ocu initialization**

Ocu\_Init(const Ocu\_ConfigType\*)

<span id="page-50-1"></span>**9.1 Initialization**

«module» Ocu

52 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

<span id="page-51-0"></span>**9.2 De-initialization**

«module» EcuM

> Ocu driver de-initialization. All notifications are disabled. All used interrupts are disabled.

It is the responsibility of the hardware design that this state does not lead to undefined activities in the microcontroller.

**Figure 11: Ocu de-initialization**

Ocu\_DeInit()

Compare match

interrupt()

interrupt()

StartChannel()

Compare match

53 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

**Figure 12: Enable/Disable Notifications**

<span id="page-52-0"></span>**9.3 Using the Ocu Notifications**

Ocu\_EnableNotification(ChannelNumber)

Ocu\_StartChannel(ChannelNumber)

The upper layer will not be notified about this compare match.

Ocu\_DisableNotification(ChannelNumber)

Ocu\_Notification\_<Channel>()

OcuUser «module» Ocu Hardware Ocu

Pin level changed immediately

«peripheral» Ocu pin

54 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

<span id="page-53-0"></span>**9.4 Ocu\_SetPinState**

OcuUser «module»

Ocu\_SetPinState(ChannelNumber, PinState)

Ocu

**Figure 13: Ocu driver sets the pin state**

> « **Peripheral** » **Ocu pin**

Pin level changed only upon compare match

by HW

55 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

**Figure 14: Change the pin state upon compare match**

Set Pin Action

« **module** » **Ocu ∞**

Refer to the chapters [Ocu\\_SetAbsoluteThreshold](#page-38-0) and [Ocu\\_SetRelativeThreshold.](#page-42-0)

<span id="page-54-0"></span>**9.5 Ocu\_SetPinAction**

Ocu\_SetPinAction (Ocu\_ChannelType

ChannelNumber, Ocu\_PinActionType )

Ocu\_SetPinAction ( )

**Ocu user∞**

<span id="page-54-1"></span>**9.6 Setting a new compare threshold**

56 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

- (sub-) containers can reference (sub-) containers. It is possible to assign a multiplicity to these references. The multiplicity then defines the possible

<span id="page-55-0"></span>**10 Configuration specification**

<span id="page-55-1"></span>**10.1How to read this chapter**

Configuration Specification document.

system and/or ECU configuration.

<span id="page-55-3"></span>**10.1.2 Containers**

refer to a specific configuration point in time.

comprehension.

OCU Driver.

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

containers. In order to support the specification Chapter 10.1 describes

Chapter 10.3 specifies published information of the module OCU Driver.

In addition to this section, it is highly recommended to read the documents:

The following is only a short survey of the topic and it will not replace the ECU

Configuration parameters define the variability of the generic part(s) of an

implementation of a module. This means that only generic or configurable module implementation can be adapted to the environment (software/hardware) in use during

The configuration of parameters can be achieved at different times during the software process: before compile time, before link time or after build time. In the following, the term "configuration class" (of a parameter) shall be used in order to

Containers structure the set of configuration parameters. This means:

- *all* configuration parameters are kept in containers.

number of instances of the contained parameters.

this document describes the AUTOSAR configuration methodology and the

- AUTOSAR Layered Software Architecture [1] - AUTOSAR ECU Configuration Specification [6]

AUTOSAR configuration metamodel in detail.

<span id="page-55-2"></span>**10.1.1 Configuration and configuration parameters**

57 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

<span id="page-56-0"></span>**10.1.3 Specification template for configuration parameters**

Pre-compile time - specifies whether the configuration parameter shall be

Link time - specifies whether the configuration parameter shall be

Post Build - specifies whether the configuration parameter shall be

x The configuration parameter shall be of configuration class *Pre-compile time*. -- The configuration parameter shall never be of configuration class *Pre-compile time*.

x The configuration parameter shall be of configuration class *Link time*. -- The configuration parameter shall never be of configuration class *Link time*.

only one configuration parameter set resides in the ECU.

-- The configuration parameter shall never be of configuration class *Post Build*.

The following chapters summarize all configuration parameters. The detailed

[SWS\_Ocu\_00170] ⌈ The OCU module shall reject configurations with partition

meanings of the parameters describe the chapters: [Functional specification](#page-21-0) and [API](#page-25-2) 

of configuration class *Pre-compile time* or not

of configuration class *Link time* or not

of configuration class *Post Build* or not

The configuration parameter shall be of configuration class *Post Build* and no specific

*Loadable* - the configuration parameter shall be of configuration class *Post Build* and

*Multiple* - the configuration parameter shall be of configuration class *Post Build* and is selected out of a set of multiple parameters by passing a dedicated pointer to the init

The following tables consist of three sections:

- the configuration parameter section

implementation is required.

function of the module.

*SWS Item* **ECUC\_Ocu\_00136 :** 

*Module Name Ocu*

*Post-Build Variant Support* true

*Included Containers* 

<span id="page-56-1"></span>**10.2Containers and configuration parameters**

mappings which are not supported by the implementation.⌋ ()

*Module Description* Configuration of Ocu (Output Compare Unit) module.

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

- the section of included/referenced containers

- the general section

*Label Description*

*Label Description*

*Label Description*

x

L

M

[specification.](#page-25-2)

<span id="page-56-2"></span>**10.2.1 Ocu**

> OCU\_UPCOUNTING: EcucEnumerationLiteralDef

> OCU\_DOWNCOUNTING: EcucEnumerationLiteralDef

+literal

+parameter

+parameter

+literal

OcuClockSource: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

OcuPrescale: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

This container is the base of a Configuration Set, which contains the configured OCU channels. This way, different configuration sets can be defined for post-build process.

1 Configuration of optional APIs.

OcuChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

OcuCountdirection: EcucEnumerationParamDef defaultValue = OCU\_UPCOUNTING

OcuHWSpecificSettings: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = 1

parameters of the OCU Driver.

OcuGeneral 1 This container contains the module-wide configuration

OcuGeneral: EcucParamConfContainerDef

OcuConfigurationOfOptionalApis: EcucParamConfContainerDef

+subContainer

+parameter

+subContainer

58 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

*Container Name Multiplicity Scope / Dependency* 

+container

+container

OcuConfigSet 1

OcuConfigurationOfOptionalApi

OcuConfigSet: EcucParamConfContainerDef

Ocu: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

s

59 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

*Link time* --

*Pre-compile time* X All Variants

*Description* Maps the OCU kernel to zero or one ECUC partitions to assign the driver

ECUC partitions where the OCU driver is mapped to.

kernel to a certain core. The ECUC partition referenced is a subset of the

<span id="page-58-0"></span>**10.2.2 OcuGeneral**

*SWS Item* **ECUC\_Ocu\_00137 :** 

*SWS Item* **ECUC\_Ocu\_00138 :**  *Name* OcuDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Ocu\_00167 :**  *Name* OcuEcucPartitionRef

*Type* Reference to [ EcucPartition ]

OCU Driver.

*Value Configuration Class Pre-compile time* X All Variants

*Description* This container contains the module-wide configuration parameters of the

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

*Description* Maps the OCU driver to zero or multiple ECUC partitions to make the driver API available in the according partition.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

true: detection and notification is enabled.

false: detection and notification is disabled.

*Container Name* OcuGeneral

*Parent Container* OcuGeneral

*Parent Container* Ocu

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* OcuGeneral

*Scope / Dependency* scope: ECU

*Parent Container* OcuGeneral

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Ocu\_00168 :**  *Name* OcuKernelEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

> EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

60 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

*Post-build time* --

*Link time* -- *Post-build time* --

OcuKernelEcucPartitionRef shall be a subset of the ECUC partitions referenced by

OcuDevErrorDetect: EcucBooleanParamDef defaultValue = false

OcuEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference +destination

OcuKernelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination

[SWS\_Ocu\_CONSTR\_00004]⌈ If OcuEcucPartitionRef references one or more ECUC partitions, OcuKernelEcucPartitionRef shall have a multiplicity of one and

*Value Configuration Class Pre-compile time* X All Variants

[SWS\_Ocu\_CONSTR\_00001] ⌈ The ECUC partitions referenced by

+parameter

+reference

*Scope / Dependency* scope: ECU

reference one of these ECUC partitions as well⌋ ()

*No Included Containers* 

OcuEcucPartitionRef.⌋ ()

OcuGeneral: EcucParamConfContainerDef

61 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

*Description* Adds / removes the service Ocu\_SetAbsoluteThreshold() from the code.

<span id="page-60-0"></span>**10.2.3 OcuConfigurationOfOptionalApis** *SWS Item* **ECUC\_Ocu\_00139 :** 

*SWS Item* **ECUC\_Ocu\_00140 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Ocu\_00141 :**  *Name* OcuGetCounterApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Ocu\_00142 :**  *Name* OcuNotificationSupported *Parent Container* OcuConfigurationOfOptionalApis

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Ocu\_00143 :** 

*Type* EcucBooleanParamDef

*Name* OcuSetAbsoluteThresholdApi *Parent Container* OcuConfigurationOfOptionalApis

*Parent Container* OcuConfigurationOfOptionalApis

*Name* OcuDeInitApi

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* Ocu

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Container Name* OcuConfigurationOfOptionalApis

*Description* Configuration of optional APIs.

*Parent Container* OcuConfigurationOfOptionalApis

*Description* Adds / removes the service Ocu\_DeInit() from the code.

*Link time* -- *Post-build time* --

*Description* Adds / removes the service Ocu\_GetCounter() from the code.

*Link time* -- *Post-build time* --

*Description* Adds / removes the services Ocu\_EnableNotification() and

*Link time* -- *Post-build time* --

Ocu\_DisableNotification() from the code.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

62 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_Ocu\_00144 :**  *Name* OcuSetPinActionApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Ocu\_00145 :**  *Name* OcuSetPinStateApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Ocu\_00146 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Ocu\_00147 :**  *Name* OcuVersionInfoApi

*Type* EcucBooleanParamDef

*Parent Container* OcuConfigurationOfOptionalApis

*Name* OcuSetRelativeThresholdApi *Parent Container* OcuConfigurationOfOptionalApis

*Parent Container* OcuConfigurationOfOptionalApis

*Parent Container* OcuConfigurationOfOptionalApis

*Link time* -- *Post-build time* --

*Description* Adds / removes the service Ocu\_SetPinAction() from the code.

*Link time* -- *Post-build time* --

*Description* Adds / removes the service Ocu\_SetPinState() from the code.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Switch to indicate that the Ocu\_GetVersionInfo() is supported.

*Link time* -- *Post-build time* --

*Description* Adds / removes the service Ocu\_SetRelativeThreshold() from the code.

OcuGetCounterApi: EcucBooleanParamDef

OcuSetAbsoluteThresholdApi: EcucBooleanParamDef

OcuSetRelativeThresholdApi: EcucBooleanParamDef

OcuNotificationSupported: EcucBooleanParamDef

OcuVersionInfoApi: EcucBooleanParamDef defaultValue = false

OcuDeInitApi: EcucBooleanParamDef

OcuSetPinActionApi: EcucBooleanParamDef

OcuSetPinStateApi: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

63 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

*Scope / Dependency* scope: local

OcuConfigurationOfOptionalApis: EcucParamConfContainerDef

*No Included Containers* 

maximum to the minimum value.

minimum to the maximum value.

This container is the base of a Configuration Set, which contains the configured OCU channels. This way, different configuration sets can be

OCU\_UPCOUNTING The OCU counter will reckon from the

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

Implementation is defined vendor specific.

This container contains Ocu-specific parameters for selecting the clock source and setting optional prescalers if supported

*Pre-compile time* X VARIANT-PRE-COMPILE

defined for post-build process.

*Description* This parameter indicates the count direction for the whole OCU driver.

*Link time* --

*Link time* --

OcuChannel 1..\* Configuration of an individual OCU channel.

by hardware.

*Range* OCU\_DOWNCOUNTING The OCU counter will reckon from the

64 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

<span id="page-63-0"></span>**10.2.4 OcuConfigSet**

*Description* 

*Parent Container* Ocu

*SWS Item* **ECUC\_Ocu\_00149 :**  *Name* OcuCountdirection *Parent Container* OcuConfigSet

*Default value* OCU\_UPCOUNTING

*Type* EcucEnumerationParamDef

scope: local

*Container Name Multiplicity Scope / Dependency* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Multiplicity Configuration* 

*Configuration* 

*Included Containers* 

OcuHWSpecificSettings 0..\*

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Ocu\_00148 :**  *Container Name* OcuConfigSet

> OCU\_UPCOUNTING: EcucEnumerationLiteralDef

+literal

+literal

OCU\_DOWNCOUNTING: EcucEnumerationLiteralDef

65 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

OcuChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

OcuHWSpecificSettings: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

+subContainer

OcuCountdirection: EcucEnumerationParamDef defaultValue = OCU\_UPCOUNTING

OcuConfigSet: EcucParamConfContainerDef

66 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

<span id="page-65-0"></span>**10.2.5 OcuChannel**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Parent Container* OcuChannel

*Range* 1 .. 32768

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Ocu\_00153 :**  *Name* OcuChannelTickDuration

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Ocu\_00154 :**  *Name* OcuDefaultThreshold

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* OcuChannelId *Parent Container* OcuChannel

*SWS Item* **ECUC\_Ocu\_00150 :** 

*SWS Item* **ECUC\_Ocu\_00151 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Ocu\_00152 :** 

channel.

*Value Configuration Class Pre-compile time* X All Variants

*Name* OcuAssignedHardwareChannel

*Description* Configuration of an individual OCU channel.

*Description* The physical hardware channel that is assigned to this logical channel.

*Post-build time* X VARIANT-POST-BUILD

symbolic name derived from the OcuChannel container short name. It defines the assignment of the channel to the physical OCU hardware

to increase the channel counter by one (i.e. one counter tick). The value

range depends on the used HW, not all values may be relevant

*Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Channel Id of the OCU channel. This value will be assigned to the

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Specifies the number of input clock edges (rising or falling edges) required

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Container Name* OcuChannel *Parent Container* OcuConfigSet

*Parent Container* OcuChannel

67 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Parent Container* OcuChannel

*Scope / Dependency* scope: local

*Parent Container* OcuChannel

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* 0 .. 255 *Default value* 0

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* OcuChannel

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Ocu\_00157 :**  *Name* OcuMaxCounterValue

*Post-Build Variant* 

*Class* 

*Range* 0 .. 255 *Default value* 0

*SWS Item* **ECUC\_Ocu\_00156 :**  *Name* OcuHardwareTriggeredDMA

*Type* EcucIntegerParamDef

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Ocu\_00155 :**  *Name* OcuHardwareTriggeredAdc

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Description* Value of comparison threshold used for Initialization.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter is used to allow the OCU channel to trigger an ADC

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Post-build time* X VARIANT-POST-BUILD

channel upon compare match, if this is supported by hardware. The value

of the parameter represents the ADC physical channel to trigger.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

parameter represents the DMA physical channel to trigger.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

upon compare match, if this is supported by hardware. The value of the

*Description* This parameter is used to allow the OCU channel to trigger a DMA channel

68 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

*Parent Container* OcuChannel

*Scope / Dependency* scope: local

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*SWS Item* **ECUC\_Ocu\_00158 :**  *Name* OcuNotification *Parent Container* OcuChannel

*Type* EcucFunctionNameDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Ocu\_00160 :**  *Name* OcuOutputPinDefaultState

*Type* EcucEnumerationParamDef

*Parent Container* OcuChannel

*Multiplicity* 0..1

*SWS Item* **ECUC\_Ocu\_00159 :**  *Name* OcuOuptutPinUsed *Parent Container* OcuChannel

*Type* EcucBooleanParamDef

*Post-Build Variant* 

*Class* 

*Description* Maximum value in ticks, the counter of the OCU channel is able to count.

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Definition of a function pointer to a Callback function.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Information about the usage of an output pin on this channel. True: the channel uses an output pin.

> *Link time* -- *Post-build time* --

*Description* The parameter OcuOutputPinDefaultState represents the state that a pin associated with a channel shall be set to after initialisation.

*Value Configuration Class Pre-compile time* X All Variants

False: the channel does not use an output pin.

to high (3 or 5 V) when requested.

to low (0V) when requested.

69 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

*Range* OCU\_HIGH The OCU channel output pin will be set

*Link time* --

*Link time* --

*Description* Maps an OCU channel to zero or multiple ECUC partitions to limit the

scope: local

*Name* OcuChannelEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*SWS Item* **ECUC\_Ocu\_00169 :** 

*Parent Container* OcuChannel

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Parent Container* OcuChannel

*Scope / Dependency* scope: local

*No Included Containers* 

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Ocu\_00170 :**  *Name* OcuHWSpecificSettingsRef

*Post-Build Variant* 

*Post-Build Variant Multiplicity* true

*Post-Build Variant Value* true

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency*  OCU\_LOW The OCU channel output pin will be set

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

ECUC partitions where the OCU driver is mapped to.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to the OcuHWSpecificSettings used by the OcuChannel.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ OcuHWSpecificSettings ]

*Value Configuration Class Pre-compile time* X All Variants

access to this channel. The ECUC partitions referenced are a subset of the

*Pre-compile time* X VARIANT-PRE-COMPILE

EcucIntegerParamDef

OcuNotification: EcucFunctionNameDef lowerMultiplicity = 0

EcucIntegerParamDef

OcuHardwareTriggeredDMA: EcucIntegerParamDef

OCU\_HIGH: EcucEnumerationLiteralDef

OCU\_LOW: EcucEnumerationLiteralDef

min = 1 max = 32768

min = 1 max = 4294967295

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 0

OcuHWSpecificSettings: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

70 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

[SWS\_Ocu\_CONSTR\_00002] ⌈ The ECUC partitions referenced by

min = 0 max = 65535

+parameter

+parameter

+parameter

min = 0

min = 0 max = 255

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

OcuEcucPartitionRef.⌋ ()

OcuChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

one of these ECUC partitions as well⌋ ()

OcuChannelEcucPartitionRef shall be a subset of the ECUC partitions referenced by

[SWS\_Ocu\_CONSTR\_00005]⌈ If OcuEcucPartitionRef references one or more ECUC partitions, OcuKernelEcucPartitionRef shall have a multiplicity of one and reference

symbolicNameValue = true OcuChannelTickDuration:

+parameter

+parameter

upperMultiplicity = 1 OcuDefaultThreshold:

max = 4294967295 OcuMaxCounterValue:

+parameter

upperMultiplicity = 1 OcuOuptutPinUsed:

+parameter

+literal

+literal

+destination

+destination

OcuChannelId: EcucIntegerParamDef

EcucIntegerParamDef

OcuAssignedHardwareChannel: EcucIntegerParamDef

OcuHardwareTriggeredAdc: EcucIntegerParamDef

EcucBooleanParamDef

OcuOutputPinDefaultState: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

OcuHWSpecificSettingsRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

OcuChannelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference

+reference

+parameter

+parameter

+parameter

This container contains Ocu-specific parameters for selecting the clock source and setting optional prescalers if supported by hardware.

to select different clock sources if provided by hardware. Enumeration

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

hardware. Implementation is defined vendor specific.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

Implementation is defined vendor specific.

*Description* The OCU driver specific clock input for the unit can statically be configured

literals are defined vendor specific.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Optional OCU driver specific clock prescale factor, if supported by

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

71 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

<span id="page-70-0"></span>**10.2.6 OcuHWSpecificSettings**

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Range* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Name* OcuPrescale

*Multiplicity* 0..1

*Range* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Ocu\_00166 :** 

*Parent Container* OcuHWSpecificSettings

*Type* EcucEnumerationParamDef

*Post-Build Variant* 

*Class* 

*Parent Container* OcuConfigSet

*SWS Item* **ECUC\_Ocu\_00164 :**  *Container Name* OcuHWSpecificSettings

*SWS Item* **ECUC\_Ocu\_00165 :**  *Name* OcuClockSource *Parent Container* OcuHWSpecificSettings

*Type* EcucEnumerationParamDef

OcuClockSource: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

OcuPrescale: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

72 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

OcuHWSpecificSettings: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

73 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

**[SWS\_Ocu\_00169]** ⌈The standardized common published parameters as required by SRS\_BSW\_00402 in the General Requirements on Basic Software Modules [\[3\]](#page-8-2) shall be published within the header file of this module and need to be provided in the BSW Module Description. The according module abbreviation can be found in the

Additional module-specific published parameters are listed below if applicable.

<span id="page-72-0"></span>**10.3Published Information**

List of Basic Software Modules [\[8\].](#page-8-3)⌋ ()

74 of 74 Document ID 615: AUTOSAR\_SWS\_OCUDriver - AUTOSAR confidential -

<span id="page-73-0"></span>**11 Not applicable requirements**

SRS\_SPAL\_12092, SRS\_SPAL\_12265)

**[SWS\_Ocu\_00156]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00170, SRS\_BSW\_00383, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00300, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00305, SRS\_BSW\_00307, SRS\_BSW\_00310, SRS\_BSW\_00373, SRS\_BSW\_00327, SRS\_BSW\_00335, SRS\_BSW\_00350, SRS\_BSW\_00408, SRS\_BSW\_00410, SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00357, SRS\_BSW\_00377, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00371, SRS\_BSW\_00358, SRS\_BSW\_00414, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00003, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_SPAL\_12267, SRS\_SPAL\_12461, SRS\_SPAL\_12462, SRS\_SPAL\_12463, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_12169, SRS\_SPAL\_12075, SRS\_SPAL\_12064, SRS\_SPAL\_12067, SRS\_SPAL\_12077, SRS\_SPAL\_12078,