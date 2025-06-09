MCAL Multicore Distribution

Final to published

DEM

Replace

Changed Document Status from

MCAL Multicore Distribution (Draft)

minor corrections / clarifications /

Removed remaining references to

Removed section "Variants"

SWS\_Port\_00087, SWS\_Port\_00087, SWS\_Port\_00223

Rephrased SWS\_Port\_00077,

Editorial changes on Chapter 7

PORT\_E\_PARAM\_CONFIG by

Removed chapter(s) on change

Remove SWS\_Port\_0105

PORT\_E\_INIT\_FAILED

Editorial changes

Editorial changes

documentation

editorial changes; For details please refer to the ChangeDocumentation

1 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

**Document Title** Specification of Port Driver

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 40

PORT\_E\_UNINIT removed from

 Header file structure: MemMap.h changed to Port\_MemMap.h and

Changed scope of configuration

 Removal of specification items covered by the new SWS BSW

Removed Port132 and updated

Rephrased SWS\_Port\_00114 and

 A lot of requirements are changed to make them atomic or /and more clear. No technical content changes. Look Chapter 14 for the complete

parameter to enable or disable the mode of the port pins at run time. Checking of Port\_GetVersionInfo.

 Debugging Concept Inserted. Insertion of the new configuration

Legal disclaimer revised

generated content

Legal disclaimer revised

Table formatting corrected

macros and updated links to

parameters from "module" to "local"

Port\_GetVersionInfo API

EcuM.h removed

General Formal rework

Figure 1

list.

SWS\_Port\_00075 Removed Port210 Added Chapter 12

2 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

2009-02-04 3.1.2 AUTOSAR CM Updated document to new SWS

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2009-07-24 3.1.3 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

Update to Chapter 10 configuration.

 Removal of redundant function: Dem\_ReportErrorEvent()

Development errors and error codes

Rewording of requirements (as part

(PORT\_PIN\_DIRECTION\_CHANG

PORT\_SEP\_PIN\_DIRECTION\_API)

wording improvements, alignment of

Technical Office Improvements:

Document meta information

Small layout adaptations made

of the SWS Improvements) Renaming of configuration

 Inclusion of Port Container Inclusion of new SRS general

requirements

added

parameter

ES\_ALLOWED ->

API description.

extended

3 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

2008-02-01 3.0.2 AUTOSAR

4 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

**Document Change History**

 New API introduced: Port\_SetPinMode()

Port\_PinModeType

New Module type definition:

 Updated to section 5.1.2: Inclusion of new file structure information Inclusion of new pre-processor switch PortSetPinModeApi New configurable parameter

introduced: PortPinInitialMode

Removal of redundant requirements

PORT119 and PORT026 in

 Document structure adapted to common Release 2.0 SWS

 Major changes in chapter 10 Structure of document changed

Other changes see chapter 11

 Rewording of requirement SWS\_Port\_00105.

requirements matrix.

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

Template.

Initial Release

partly

**Date Release Changed by Change Description**

Administration

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

5 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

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

8 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

<span id="page-7-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module PORT Driver.

General purpose I/O

e.g.

 ADC SPI SCI PWM CAN LIN etc

dependent.

This specification specifies the functionality, API and the configuration of the

This module shall provide the service for initializing the whole PORT structure of the microcontroller. Many ports and port pins can be assigned to various functionalities,

For this reason, there shall be an overall configuration and initialization of this port structure. The configuration and mode of these port pins is microcontroller and ECU

This PORT driver module shall complete the overall configuration and initialisation of the port structure which is used in the DIO driver module. Therefore, the DIO driver

The PORT driver shall be initialised prior to use of the DIO functions. Otherwise DIO

The diagram below identifies the PORT driver functions, and the structure of the

*Name for Subset of Adjacent pins on one port*

*Name for a whole port*

Port initialisation data shall be written to each port as efficiently as possible.

works on pins and ports which are configured by the PORT driver.

PORT driver and DIO driver within the MCAL software layer.

*a Port Pin*

**DIO Driver** Channel Channel Group Port **PORT Driver** Port pin -- Port

functions will exhibit undefined behaviour.

*Driver Name for* 

This driver specification is applicable for on-chip ports and port pins.

9 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

Port Function

PORT\_Init

**MCAL Software**

**IO HW Abstraction**

**On-Chip Registers**

**On-Chip Hardware** PORT\_Config

**PORT Driver DIO Driver**

I/O HW Abstraction Driver Functions

**Software** Inside this dotted line is PORT

Other PORT Driver Functions

Port Direction

PORT PIN0 PIN1 PIN2 PIN3 PIN... PINn

Port Data Read

Processor Specific

DIO\_WriteChannel

Driver specific

DIO\_ReadPort

DIO\_WriteGroup

Other DIO Driver Functions

Port Data Write

Processor Specific

10 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

<span id="page-9-0"></span>**2 Acronyms and abbreviations**

*Description:*

DEM Diagnostic Event Manager

DET Default Error Tracer MCU MicroController Unit

<span id="page-9-2"></span><span id="page-9-1"></span>**3 Related documentation**

[1] List of Basic Software Modules,

[2] Layered Software Architecture,

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

[4] Specification of Default Error Tracer,

[5] Specification of ECU Configuration,

[7] Specification of ECU State Manager,

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_SRS\_PORTDriver.pdf

[8] General Requirements on SPAL,

[9] Requirements on PORT driver,

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

[6] Specification of Diagnostic Event Manager,

AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_SWS\_DiagnosticEventManager.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules,

**3.1 Input documents** 

*Abbreviation / Acronym:*

Physical Level

Physical Level

(Input)

(Output)

The following table summarizes the expressions used within the PORT driver.

Port Pin Represents a single configurable input or output pin on an MCU device.

Port Represents a whole configurable port on an MCU device.

Two states are possible: LOW/HIGH

Two states are possible: LOW/HIGH

11 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

Other driver modules may be dependent on the PORT driver depending on the available functionality of individual port pins on an MCU. For example, an MCU pin may be configurable as a DIO or SPI pin. Therefore, the DIO and/or the SPI driver modules may be dependent on the PORT module to configure the pin for the desired

AUTOSAR provides a General Specification on Basic Software modules [\[12\]](#page-10-6) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

 It is the user's responsibility to ensure that the same Port/Port pin is not being accessed in parallel by different entities in the same system, e.g. by two tasks configuring the same port or two tasks configuring the same pin, or two tasks

[10] Specification of Standard Types, AUTOSAR\_SWS\_StandardTypes.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-10-0"></span>**3.2 Related standards and norms**

**3.3 Related specification**

<span id="page-10-2"></span>required specification for Port Driver.

**4.1 Limitations**

<span id="page-10-5"></span>No restrictions

functionality.

[11] Basic Software Module Description Template,

<span id="page-10-6"></span>[12] General Specification of Basic Software Modules

<span id="page-10-1"></span>[13] EC 7498-1 The Basic Model, IEC Norm, 1994

BSW General), which is also valid for Port Driver.

<span id="page-10-3"></span>**4 Constraints and assumptions**

Limitations for the PORT driver are specified as followed:

configuring different pins on the same port.

<span id="page-10-4"></span>**4.2 Applicability to car domains**

**5 Dependencies to other modules**

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00001, SWS\_Port\_00002, SWS\_Port\_00041, SWS\_Port\_00042

SWS\_Port\_00004

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

12 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

For details refer to the chapter 5.1.6 "Code file structure" in *SWS\_BSWGeneral.*

This chapter refers to the input requirements specified in the SRS documents (Software Requirements Specifications) that are applicable for this software module.

The table below lists the specification items of the PORT driver SWS document that

satisfy the input requirements. Only functional requirements are referenced.

**Requirement Description Satisfied by**

(MCAL) may not have hard coded horizontal

the µC Abstraction Layer (MCAL) shall not be processor and compiler dependent.

Modules shall be documented for a defined configuration for all supported platforms.

shall conform to the MISRA C 2012

initialize variables and hardware in a separate initialization function

Software shall support a tool based

module shall be readable for human beings

a microcontroller abstraction layer which provides a standardized interface to higher

routines shall be done by the Operating System, complex drivers or modules

provide configuration rules and constraints

<span id="page-11-0"></span>**5.1 File structure**

<span id="page-11-1"></span>**5.1.1 Code file structure**

<span id="page-11-2"></span>**6 Requirements traceability**

SRS\_BSW\_00005 Modules of the µC Abstraction Layer

SRS\_BSW\_00006 The source code of software modules above

SRS\_BSW\_00007 All Basic SW Modules written in C language

SRS\_BSW\_00010 The memory consumption of all Basic SW

SRS\_BSW\_00101 The Basic Software Module shall be able to

SRS\_BSW\_00160 Configuration files of AUTOSAR Basic SW

SRS\_BSW\_00161 The AUTOSAR Basic Software shall provide

SRS\_BSW\_00162 The AUTOSAR Basic Software shall provide a hardware abstraction layer

SRS\_BSW\_00167 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00164 The Implementation of interrupt service

SRS\_BSW\_00159 All modules of the AUTOSAR Basic

configuration

software layers

interfaces

Standard.

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00087

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

13 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

to enable plausibility checks

function defined in a common API in the

provide information about their dependency from faults, signal qualities, driver demands

SRS\_BSW\_00307 Global variables naming convention SWS\_Port\_00227

not define global data in their header files,

indicate all global data with read-only purposes by explicitly assigning the const

Software Modules shall be enumerated

check passed API parameters for validity

functions that are running in interrupt context

SRS\_BSW\_00327 Error values naming convention SWS\_Port\_00051

functions where source code is used and

specified if it is called from interrupt context

SRS\_BSW\_00335 Status values naming convention SWS\_Port\_00227 SRS\_BSW\_00336 Basic SW module shall be able to shutdown SWS\_Port\_00227 SRS\_BSW\_00337 Classification of development errors SWS\_Port\_00051

> ECU out of modules provided as source code and modules provided as object code,

separate error and status information

XML file that contains the meta data

the Basic Software Modules shall be compatible with the strategy used in the

SRS\_BSW\_00168 SW components shall be tested by a

SRS\_BSW\_00170 The AUTOSAR SW Components shall

SRS\_BSW\_00172 The scheduling strategy that is built inside

SRS\_BSW\_00308 AUTOSAR Basic Software Modules shall

SRS\_BSW\_00309 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00321 The version numbers of AUTOSAR Basic

according specific rules

SRS\_BSW\_00323 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00325 The runtime of interrupt service routines and

SRS\_BSW\_00328 All AUTOSAR Basic Software Modules shall avoid the duplication of code

SRS\_BSW\_00330 It shall be allowed to use macros instead of

runtime is critical

SRS\_BSW\_00333 For each callback function it shall be

or not

SRS\_BSW\_00331 All Basic Software Modules shall strictly

SRS\_BSW\_00334 All Basic Software Modules shall provide an

SRS\_BSW\_00341 Module documentation shall contains all needed informations

even mixed

SRS\_BSW\_00342 It shall be possible to create an AUTOSAR

shall be kept short

but in the C file

Basis-SW

system

keyword

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00140

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00041

SWS\_Port\_00051, SWS\_Port\_00087

SWS\_Port\_00227

SWS\_Port\_00121

SWS\_Port\_00227

SWS\_Port\_00227

14 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

SRS\_BSW\_00343 The unit of time for specification and

SRS\_BSW\_00344 BSW Modules shall support link-time configuration

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00347 A Naming seperation of different instances

SRS\_BSW\_00357 For success/failure of an API call a standard return type shall be defined

Modules shall be void

other than void if possible

SRS\_BSW\_00360 AUTOSAR Basic Software Modules callback

Basic Software Modules

SRS\_BSW\_00375 Basic Software Modules shall report wake-

SRS\_BSW\_00395 The Basic Software Module specifications

SRS\_BSW\_00398 The link-time configuration is achieved on

SRS\_BSW\_00404 BSW Modules shall support post-build configuration

is called

SRS\_BSW\_00406 A static status variable denoting if a BSW

SRS\_BSW\_00413 An index-based accessing of the instances

SRS\_BSW\_00416 The sequence of modules to be initialized shall be configurable

SRS\_BSW\_00417 Software which is not part of the SW-C shall

SRS\_BSW\_00414 Init functions shall have a pointer to a

of BSW modules shall be done

compiling and before linking

dependencies

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules

SRS\_BSW\_00371 The passing of function pointers as API

SRS\_BSW\_00373 The main processing function of each

SRS\_BSW\_00377 A Basic Software Module can return a module specific types

up reasons

configuration of Basic SW modules shall be

implemented by AUTOSAR Basic Software

callback functions shall avoid return types

functions are allowed to have parameters

parameter is forbidden for all AUTOSAR

AUTOSAR Basic Software Module shall be named according the defined convention

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_Port\_00227 SRS\_BSW\_00385 List possible error notifications SWS\_Port\_00051

shall list all configuration parameter

object code basis in the stage after

module is initialized shall be initialized with value 0 before any APIs of the BSW module

configuration structure as single parameter

report error events only after the DEM is

preferably in physical time unit

of BSW drivers shall be in place

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00004, SWS\_Port\_00072, SWS\_Port\_00079

SWS\_Port\_00005

SWS\_Port\_00006

SWS\_Port\_00063, SWS\_Port\_00086, SWS\_Port\_00138

SWS\_Port\_00060, SWS\_Port\_00061

SWS\_Port\_00227

15 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

fully operational. SRS\_BSW\_00419 If a pre-compile time configuration

SRS\_BSW\_00423 BSW modules with AUTOSAR interfaces

SRS\_BSW\_00424 BSW module main processing functions

SRS\_BSW\_00425 The BSW module description template shall

SRS\_BSW\_00426 BSW Modules shall ensure data consistency

a specific order or sequence

SW-C Template

modules

template

SRS\_BSW\_00427 ISR functions shall be defined and

SRS\_BSW\_00428 A BSW module shall state if its main

SRS\_BSW\_00432 Modules should have separate main

write/transmit data path

SRS\_BSW\_00433 Main processing functions are only allowed

SRS\_BSW\_00440 The callback function invocation by the BSW

the BSW Scheduler

SRS\_BSW\_00437 Memory mapping shall provide the

SRS\_Port\_12001 The Port driver shall allow the static

SRS\_Port\_12302 The port driver shall allow the static

SRS\_Port\_12300 Ports and port pins that are not used shall be set to a defined state

SRS\_Port\_12405 The Port driver shall provide a service for

SRS\_Port\_12406 The Port driver shall provide a service to

SRS\_SPAL\_00157 All drivers and handlers of the AUTOSAR

each port

runtime

parameter is implemented as "const" it should be placed into a separate c-file

shall be describable with the means of the

shall not be allowed to enter a wait state

of data which is shared between BSW

conditions of schedulable objects

provide means to model the defined trigger

documented in the BSW module description

processing function(s) has to be executed in

SRS\_BSW\_00429 Access to OS is restricted SWS\_Port\_00227

processing functions for read/receive and

to be called from task bodies provided by

possibility to define RAM segments which are not to be initialized during startup

SRS\_BSW\_00439 Enable BSW modules to handle interrupts SWS\_Port\_00227

module shall follow the signature provided by RTE to invoke servers via Rte\_Call API

configuration of the following options for

configuration of the port pin names

setting the direction of port pins during

refresh the direction of all configured ports

Basic Software shall implement notification mechanisms of drivers and handlers

SWS\_Port\_00227

SWS\_Port\_00041, SWS\_Port\_00042, SWS\_Port\_00043

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00227

SWS\_Port\_00041, SWS\_Port\_00042

SWS\_Port\_00227

SWS\_Port\_00003

SWS\_Port\_00227

SWS\_Port\_00041

SWS\_Port\_00227

SWS\_Port\_00077

SWS\_Port\_00113, SWS\_Port\_00214, SWS\_Port\_00215, SWS\_Port\_00217, SWS\_Port\_00218

16 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

SRS\_SPAL\_12056 All driver modules shall allow the static

SRS\_SPAL\_12057 All driver modules shall implement an interface for initialization

SRS\_SPAL\_12063 All driver modules shall only support raw

SRS\_SPAL\_12064 All driver modules shall raise an error if the

SRS\_SPAL\_12067 All driver modules shall set their wake-up

SRS\_SPAL\_12068 The modules of the MCAL shall be initialized in a defined sequence

SRS\_SPAL\_12069 All drivers of the SPAL that wake up from a

operation mode

reason

SRS\_SPAL\_12075 All drivers with random streaming

SRS\_SPAL\_12077 All drivers shall provide a non blocking implementation

runtime resources

SRS\_SPAL\_12092 The driver's API shall be accessed by its handler or manager

SRS\_SPAL\_12125 All driver modules shall only initialize the configured resources

SRS\_SPAL\_12129 The ISRs shall be responsible for resetting

interface for de-initialization

notification function

SRS\_SPAL\_12169 All driver modules that provide different

SRS\_SPAL\_12263 The implementation of all driver modules

SRS\_SPAL\_12267 Wakeup sources shall be initialized by

SRS\_SPAL\_12448 All driver modules shall have a specific

SRS\_SPAL\_12461 Specific rules regarding initialization of

implementations

mode selection

SRS\_SPAL\_12163 All driver modules shall implement an

SRS\_SPAL\_12078 The drivers shall be coded in a way that is

value mode

configuration of notification mechanism

change of the operation mode leads to degradation of running operations

conditions depending on the selected

wake-up interrupt shall report the wake-up

capabilities shall use application buffers

most efficient in terms of memory and

the interrupt flags and calling the according

operation modes shall provide a service for

SRS\_SPAL\_12265 Configuration data shall be kept constant SWS\_Port\_00227

behavior after a development error detection

controller registers shall apply to all driver

shall allow the configuration of specific module parameter types at link time

MCAL drivers and/or the MCU driver

SWS\_Port\_00227

SWS\_Port\_00227

17 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

SRS\_SPAL\_12462 The register initialization settings shall be

SRS\_SPAL\_12463 The register initialization settings shall be combined and forwarded

published

18 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

**[SWS\_Port\_00082]** ⌈The PORT Driver module shall not provide the facility to

configure pin level inversion. The default value shall be set (i.e. not inverted). ⌋ ( )

<span id="page-17-1"></span><span id="page-17-0"></span>**7 Functional specification**

<span id="page-17-2"></span>**7.1 General Behaviour** 

**7.1.1 Background & Rationale**

(SRS\_BSW\_00159, SRS\_Port\_12001)

Pin level initial value

Slew rate control

Input Thresholds

configurations for the MCU port/port pins: Pin direction (input/output)

Activation of internal pull-ups

Pin driven mode (push-pull / open drain).

Pin direction changeable during runtime (yes/no).

Port mode changeable during runtime. ⌋ (SRS\_Port\_12001)

configurations for the MCU ports and port pins (if supported by hardware):

Type of Readback support (pin level, output register value). ⌋ ( )

<span id="page-17-3"></span>the configuration tool.

**7.1.2 Requirements**

dependent.

**[SWS\_Port\_00001]** ⌈The PORT Driver module shall initialize the whole port

Note: Defining the order in which the ports and port pins are configured is the task of

**[SWS\_Port\_00004]** ⌈The PORT Driver module shall allow the configuration of different functionality for each port and port pin, e.g. ADC, SPI, DIO etc. ⌋

The configuration of the port (i.e. whole port or single port pin) is microcontroller

**[SWS\_Port\_00079]** ⌈The PORT Driver module shall provide additional

**[SWS\_Port\_00081]** ⌈The PORT Driver module shall provide a number of optional

structure of the microcontroller. ⌋ (SRS\_BSW\_00101)

**7.1.2.1 Configuration of Port Pin Properties**

19 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

(interrupt disabling for example) provided by the basic software scheduler module.

An atomic access is a non interruptible access to Microcontroller registers by

the use of either atomic instructions or the usage of an exclusive area

Note: The IO Hardware Abstraction layer shall carry out level inversion.

**[SWS\_Port\_00137]** ⌈For the port pins configured as changeable using the configuration tool, the PORT driver shall allow the user to change the direction of port

**[SWS\_Port\_00138]** ⌈If the MCU port control hardware provides an output latch for setting the output level on a port pin, switching the port pin direction shall not alter the

**[SWS\_Port\_00066]** ⌈For refreshing of the port on the microcontroller, the PORT driver shall allow the user to refresh the direction of those port pins whose direction is

**[SWS\_Port\_00005]** ⌈The PORT Driver module shall configure all ports and port pins that are not used (neither as GPIO nor special purpose IO) to be set to a defined

**[SWS\_Port\_00006]** ⌈The user of the PORT Driver module shall configure the

**[SWS\_Port\_00207]** ⌈These symbolic names for the individual port pins (e.g.

**[SWS\_Port\_00208]** ⌈The PORT Driver module's implementer shall publish the

**[SWS\_Port\_00075]** ⌈The PORT Driver module shall provide atomic access to all

**7.1.2.2 Switch port pin direction**

level set in this output latch. ⌋ (SRS\_Port\_12405)

**7.1.2.5 Configuration of symbolic names**

symbolic names through the file Port.h⌋ ( )

**7.1.2.6 Atomicity of port access**

ports and port pins. ⌋ ()

Note:

set by configuration and cannot be changed dynamically. ⌋ ( )

state by the PORT Driver module configuration. ⌋ (SRS\_Port\_12300)

symbolic names of the port pins of the MCU. ⌋ (SRS\_Port\_12302)

PORT\_A\_PIN\_0) shall be defined in the configuration tool. ⌋ ( )

**7.1.2.4 Configuration of unused Ports and Port Pins**

pins during runtime. ⌋ ( )

**7.1.2.3 Refresh port direction**

20 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

The integration of incompatible files shall be avoided. Minimum implementation is the version check of the header file inside the .c file (version numbers of .c and .h files

**[SWS\_Port\_00051]** ⌈The following errors and exceptions shall be detectable by the

PORT\_E\_DIRECTION\_UNCHANGEABLE 0x0B

PORT\_E\_INIT\_FAILED 0x0C

PORT\_E\_PARAM\_INVALID\_MODE 0x0D PORT\_E\_MODE\_UNCHANGEABLE 0x0E

PORT\_E\_UNINIT 0x0F

<span id="page-19-3"></span>⌋ (SRS\_BSW\_00327, SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00406)

The Port module shall avoid the integration of incompatible files by the

PORT driver depending on its build version (development/production).

Invalid Port Pin ID requested PORT\_E\_PARAM\_PIN 0x0A

APIs called with a Null Pointer PORT\_E\_PARAM\_POINTER 0x10

*Type of error Related error code Value [hex]*

<span id="page-19-1"></span>For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

<span id="page-19-0"></span>**7.1.3 Version Check**

shall be identical).

**7.1.3.2 Requirements**

following pre-processor checks:

**7.2 Error classification**

<span id="page-19-2"></span>**7.2.1 Development Errors**

Port Pin not configured as

API Port\_Init service called with wrong parameter.

API service called without module initialization

**7.2.2 Runtime Errors**

**7.2.3 Transient Faults**

<span id="page-19-4"></span>There are no runtime errors.

There are no transcient faults.

called when mode is unchangeable.

API Port\_SetPinMode service

changeable

**7.1.3.1 Background and Rationale**

21 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

<span id="page-20-0"></span>**7.2.4 Production Errors**

**7.3 Error detection**

<span id="page-20-2"></span>**7.4 Error notification**

port pin. ⌋ (SRS\_SPAL\_12448)

*Function Error* 

Port\_SetPinDirection Incorrect Port Pin

Port\_Init Port\_Init service

Port\_SetPinMode Incorrect Port Pin

SRS\_BSW\_00406)

**7.5 API Parameter checking**

and skip further parameter checking if one check fails.

<span id="page-20-1"></span>There are no production errors.

For details refer to the chapter 7.3 "Error Detection" in *SWS\_BSWGeneral.*

<span id="page-20-3"></span>For details refer to the chapter 7.4 "Error notification" in *SWS\_BSWGeneral.*

**[SWS\_Port\_00077]** ⌈If development error detection is enabled the Port Driver module shall check the function parameters in the order in which they are passed

Example: For the function Port\_SetPinDirection, the first parameter to be passed is the pin ID. This parameter shall identify the relevant port pin of the MCU's port. The second parameter passed corresponds to the direction to change on the

**[SWS\_Port\_00087]** ⌈If development error detection is enabled and the Port Driver module has detected an error, the desired functionality shall be skipped and the requested service shall return without any action. ⌋ (SRS\_BSW\_00323,

*Related error value*

PORT\_E\_PARAM\_PIN

PORT\_E\_INIT\_FAILED

PORT\_E\_PARAM\_PIN

PORT\_E\_DIRECTION\_UNCHANGEABLE

PORT\_E\_PARAM\_INVALID\_MODE

See table below for a list of the Det errors reported by each function.

*Condition*

ID passed

ID passed

Port Pin Mode passed not valid

Port Pin not configured as changeable

called with wrong parameter.

PORT\_E\_MODE\_UNCHANGEABLE

PORT\_E\_UNINIT

PORT\_E\_PARAM\_POINTER

22 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

*Description* Type of the external data structure containing the initialization data for this module.

*Comment* The contents of the initialization data structure are specific to the

Port\_SetPinMode service called when the mode is unchangeable

API service called prior to module initialization

NULL Pointer Parameter

In this chapter, all types included from the following modules are listed:

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

*Module Header File Imported Type*

Hardware Dependent Structure

microcontroller.

Port\_SetPinDirection,

Port\_RefreshPortDirection

<span id="page-21-1"></span><span id="page-21-0"></span>**8 API specification**

**8.1 Imported types** 

**8.2 Type definitions**

<span id="page-21-3"></span>**8.2.1 Port\_ConfigType**

*Name* Port\_ConfigType

*Type* --

**[SWS\_Port\_00228]**⌈

*Kind* Structure

*Elements*

*Available* 

⌋()

*via* Port.h

**[SWS\_Port\_00129]**⌈

Std

<span id="page-21-2"></span>⌋()

Port\_GetVersionInfo Api called with a

Port\_SetPinMode

23 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

**[SWS\_Port\_00013]** ⌈The type Port\_PinType shall be used for the symbolic

Shall cover all available port pins. The type should be chosen

for the specific MCU platform (best performance).

**[SWS\_Port\_00073]** ⌈The type Port\_ConfigType is a type for the external data

Note: The configuration of each port pin is MCU specific. Therefore, it is not possible

Pin mode (e.g. DIO, ADC, SPI …) – this port pin configuration is mandatory

Pin level init value (see [SWS\\_Port\\_00055\)](#page-26-1) – this port pin configuration is

Pin direction changeable during runtime (STD\_ON/STD\_OFF) – this port pin

Pin mode changeable during runtime (STD\_ON/STD\_OFF) – configuration is

Pin direction (input, output) – this port pin configuration is mandatory when the

Note: The user shall use the symbolic names defined in the configuration tool.

structure containing the initialization data for the PORT Driver. ⌋ ( )

to include a complete list of different configurations in this specification.

Port\_ConfigType is given below:

MCU dependent.

Slew rate control.

**8.2.2 Port\_PinType**

**[SWS\_Port\_00229]**⌈

*Kind* Type

*from* uint

*via* Port.h

name of a Port Pin. ⌋ ( )

*Derived* 

*Available* 

⌋()

*Name* Port\_PinType

*Range* 0 - <number of

port pins:> --

*Description* Data type for the symbolic name of a port pin.

Activation of internal pull-ups.

port pin is to be used for DIO.

configuration is MCU dependent.

Optional parameters (if supported by hardware)

unless the port pin is configured for DIO.

mandatory when the port pin is used for DIO.

**[SWS\_Port\_00072]** ⌈A list of possible port configurations for the structure

<span id="page-22-0"></span>Microcontroller specific port pin properties. ⌋ (SRS\_Port\_12001)

24 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

**[SWS\_Port\_00124]** ⌈A port pin shall be configurable with a number of port pin

As several port pin modes shall be configurable on one pin, the range shall be determined by the implementation.

**[SWS\_Port\_00219]** ⌈The type Port\_PinType shall be uint8, uint16 or uint32

<span id="page-23-0"></span>Note: The user shall use the symbolic names provided by the configuration tool.

PORT\_PIN\_IN -- Sets port pin as input.

PORT\_PIN\_OUT -- Sets port pin as output.

**[SWS\_Port\_00046]** ⌈The type Port\_PinDirectionType is a type for defining

**[SWS\_Port\_00220]** ⌈The type Port\_PinDirectionType shall be of enumeration

<span id="page-23-1"></span>type having range as PORT\_PIN\_IN and PORT\_PIN\_OUT. ⌋ ( )

based on the specific MCU platform. ⌋ ( )

*Name* Port\_PinDirectionType

*Description* Possible directions of a port pin.

**8.2.3 Port\_PinDirectionType**

*Kind* Enumeration

*Available via* Port.h

the direction of a Port Pin. ⌋ ( )

**8.2.4 Port\_PinModeType**

*Name* Port\_PinModeType

*Range* Implementation

*Description* Different port pin modes.

modes (type Port\_PinModeType). ⌋ ( )

specific --

**[SWS\_Port\_00231]**⌈

*Kind* Type

*from* uint

*via* Port.h

*Derived* 

*Available* 

⌋()

**[SWS\_Port\_00230]**⌈

*Range*

⌋()

25 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

**[SWS\_Port\_00213]** ⌈If Port\_Init function is not called first, then no operation can

⌋(SRS\_BSW\_00358) **[SWS\_Port\_00041]** ⌈The function Port\_Init shall initialize

ConfigPtr. ⌋ (SRS\_BSW\_00101, SRS\_BSW\_00404, SRS\_SPAL\_12263, SRS\_SPAL\_12057,

**[SWS\_Port\_00078]** ⌈The Port Driver module's environment shall call the function

ALL ports and port pins with the configuration set pointed to by the parameter

**[SWS\_Port\_00212]** ⌈The type Port\_PinModeType shall be used with the function

**[SWS\_Port\_00221]** ⌈The type Port\_PinModeType shall be uint8, uint16 or uint32.

call Port\_SetPinMode (see Section [8.3.5\)](#page-28-2). ⌋ ( )

<span id="page-24-1"></span>This is a list of functions provided for upper layer modules.

)

*Description* Initializes the Port Driver module.

Port\_Init first in order to initialize the port for use. ⌋ ( )

occur on the MCU ports and port pins. ⌋ ( )

void Port\_Init (

*Parameters (in)* ConfigPtr Pointer to configuration set.

const Port\_ConfigType\* ConfigPtr

⌋ ( )

**8.3.1 Port\_Init**

*Syntax*

**[SWS\_Port\_00140]**⌈

<span id="page-24-0"></span>**8.3 Function definitions**

*Service Name* Port\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Port.h

SRS\_SPAL\_12125)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

26 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

Note: In some cases, MCU port control hardware provides an output latch for setting

**[SWS\_Port\_00042]** ⌈The function Port\_Init shall initialize all configured

The function Port\_Init shall apply the following rules regarding initialisation of

**[SWS\_Port\_00113]** ⌈If the hardware allows for only one usage of the

register, the driver module implementing that functionality is responsible for

 **[SWS\_Port\_00214]** ⌈If the register can affect several hardware modules and if it is an I/O register it shall be initialised by this PORT driver. ⌋

 **[SWS\_Port\_00215]** ⌈If the register can affect several hardware modules and if it is not an I/O register, it shall be initialised by the MCU driver. ⌋

 **[SWS\_Port\_00217]** ⌈One-time writable registers that require initialisation directly after reset shall be initialised by the startup code. ⌋

**[SWS\_Port\_00218]** ⌈All the other registers not mentioned before, shall be

**[SWS\_Port\_00043]** ⌈The function Port\_Init shall avoid glitches and spikes on

**[SWS\_Port\_00071]** ⌈The Port Driver module's environment shall call the function Port\_Init after a reset in order to reconfigure the ports and port pins of the MCU.

**[SWS\_Port\_00002]** ⌈The function Port\_Init shall initialize all variables used by

**[SWS\_Port\_00003]** ⌈The Port Driver module's environment may also uses the

function Port\_Init to initialize the driver software and reinitialize the ports and port pins to another configured state depending on the configuration set passed to this

initialised by the start-up code. ⌋ (SRS\_SPAL\_12461)

the PORT driver module to an initial state. ⌋ (SRS\_BSW\_00101)

the output level on a port pin that may be used as a DIO port pin.

resources. ⌋ (SRS\_BSW\_00101, SRS\_SPAL\_12057, SRS\_SPAL\_12125)

initializing the register. ⌋ (SRS\_SPAL\_12461)

controller registers.

(SRS\_SPAL\_12461)

(SRS\_SPAL\_12461)

(SRS\_SPAL\_12461)

the affected port pins. ⌋ (SRS\_SPAL\_12057)

function. ⌋ (SRS\_SPAL\_12163)

⌋ ( )

27 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

<span id="page-26-1"></span>**[SWS\_Port\_00055]** ⌈The function Port\_Init shall set the port pin output latch to a

default level (defined during configuration) before setting the port pin direction to

Requirement SWS\_Port\_00055 ensures that the default level is immediately output

Example: On some MCU's, after a power-on-reset, a DIO configurable port pin will be configured as an input pin. If the required configuration of the port pin is an output pin, then the function Port\_Init shall ensure that the default level is set before

**[SWS\_Port\_00121]** ⌈The function Port\_Init shall always have a pointer as a parameter, even though for the configuration variant VARIANT-PRE-COMPILE, no configuration set shall be given. In this case, the Port Driver module's environment

The Port Driver module's environment shall not call the function Port\_Init during a running operation. This shall only apply if there is more than one caller of the PORT

Configuration of Port\_Init: All port pins and their functions, and alternate functions

void Port\_SetPinDirection (

Port\_PinDirectionType Direction

Pin Port Pin ID number

Direction Port Pin Direction

Port\_PinType Pin,

shall pass a NULL pointer to the function Port\_Init. ⌋ (SRS\_BSW\_00414)

on the port pin when it is set to an output port pin.

<span id="page-26-0"></span>shall be configured by the configuration tool.

*Service Name* Port\_SetPinDirection

)

**8.3.2 Port\_SetPinDirection**

*Service ID [hex]* 0x01

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Description* Sets the port pin direction

**[SWS\_Port\_00141]**⌈

switching the functionality of the port pin from input to output.

output. ⌋ ( )

module.

*Syntax*

*Parameters (in)*

28 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

⌋() **[SWS\_Port\_00060]** ⌈The function Port\_RefreshPortDirection shall refresh

⌋() **[SWS\_Port\_00063]** ⌈The function Port\_SetPinDirection shall set the port

**[SWS\_Port\_00054]** ⌈The function Port\_SetPinDirection shall be re-entrant if

available to the user if the pre-compile parameter PortSetPinDirectionApi is

void Port\_RefreshPortDirection (

**[SWS\_Port\_00086]** ⌈The function Port\_SetPinDirection shall only be

set to TRUE. If set to FALSE, the function Port\_SetPinDirection is not

Configuration of Port\_SetPinDirection: All ports and port pins shall be

*Available via* Port.h

pin direction during runtime. ⌋ (SRS\_Port\_12405)

accessing different pins independent of a port. ⌋ ( )

available. (see also section [8.3.2.](#page-26-0) ⌋ (SRS\_Port\_12405)

<span id="page-27-0"></span>configured by the configuration tool. See PORT117.

*Service Name* Port\_RefreshPortDirection

void

)

**8.3.3 Port\_RefreshPortDirection**

*Service ID [hex]* 0x02

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Port.h

(PortPinDirection). ⌋ (SRS\_Port\_12406)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Description* Refreshes port direction.

the direction of all configured ports to the configured direction

**[SWS\_Port\_00142]**⌈

*Syntax*

29 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

**[SWS\_Port\_00061]** ⌈The function Port\_RefreshPortDirection shall exclude those port pins from refreshing that are configured as 'pin direction changeable

<span id="page-28-0"></span>The configuration tool shall provide names for each configured port pin.

void Port\_GetVersionInfo (

*Description* Returns the version information of this module.

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_Port\_00225]** ⌈if Det is enabled, the parameter versioninfo shall be

void Port\_SetPinMode ( Port\_PinType Pin, Port\_PinModeType Mode

checked for being NULL. The error PORT\_E\_PARAM\_POINTER shall be reported in

during runtime'.⌋ (SRS\_Port\_12406)

*Service Name* Port\_GetVersionInfo

)

**8.3.4 Port\_GetVersionInfo**

<span id="page-28-2"></span>**[SWS\_Port\_00143]**⌈

*Service ID [hex]* 0x03

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* Port.h

<span id="page-28-1"></span>**8.3.5 Port\_SetPinMode**

*Service ID [hex]* 0x04

*Sync/Async* Synchronous

**[SWS\_Port\_00145]**⌈

*Syntax*

case the value is a NULL pointer. ⌋ ( )

*Service Name* Port\_SetPinMode

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

⌋()

30 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Port.h

*Description* Sets the port pin mode.

of the referenced pin during runtime. ⌋ ( )

<span id="page-29-0"></span>the configuration tool. See PORT117.

**8.4 Call-back notifications**

**8.5 Scheduled functions**

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

None

accessing different pins, independent of a port. ⌋ ( )

parameter PortPinModeChangeable is set to FALSE. ⌋ ( )

<span id="page-29-2"></span>There are no scheduled functions within the PORT Driver.

<span id="page-29-3"></span>In this chapter, all interfaces required from other modules are listed.

Pin Port Pin ID number

**[SWS\_Port\_00125]** ⌈The function Port\_SetPinMode shall set the port pin mode

**[SWS\_Port\_00223]** ⌈If Det is enabled, the function Port\_SetPinMode shall report PORT\_E\_MODE\_UNCHANGEABLE error and return without any other action, if the

Configuration of Port\_SetPinMode: All ports and port pins shall be configured by

There are no callback notifications from the PORT driver. The callback notifications

<span id="page-29-1"></span>are implemented in another module (ICU Driver and/or complex drivers).

**[SWS\_Port\_00128]** ⌈The function Port\_SetPinMode shall be re-entrant if

Mode New Port Pin mode to be set on port pin.

*Parameters (in)*

⌋()

31 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

This chapter defines all interfaces which are required to fulfill an optional functionality

User «module»

Port\_Init()

Port\_Init(const Port\_ConfigType\*) Port

All ports are initialized

Det\_ReportError Det.h Service to report development errors.

<span id="page-30-0"></span>**8.6.2 Optional Interfaces**

**8.6.3 Configurable Interfaces**

<span id="page-30-3"></span>**9 Sequence diagrams**

**9.1 Overall Configuration of Ports**

*API Function Header File Description*

of the module.

<span id="page-30-1"></span>⌋()

<span id="page-30-2"></span>None

**[SWS\_Port\_00146]**⌈

32 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

<span id="page-31-0"></span>**9.2 Set the direction of a Port Pin**

User «module»

Port\_SetPinDirection()

User «module»

Port\_RefreshPortDirection()

Port\_RefreshPortDirection()

Port\_SetPinDirection(Port\_PinType,

Port\_PinDirectionType)

<span id="page-31-1"></span>**9.3 Refresh the direction of all Port Pins**

<span id="page-31-2"></span>**9.4 Change the mode of a Port Pin**

Port

Port

The port pin direction is set

The Port pin direction is refreshed.

Port::Port

The port pin mode

is set

33 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

Generic Elements::User

Port\_SetPinMode(Pin,Mode)

Port\_SetPinMode

**sd Port\_SetPinMode()**

Description:

Comments:

Set the mode of a port pin

34 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

Port module.

driver.

PortGeneral 1 Module wide configuration parameters of the PORT

This container contains the configuration

parameters and sub containers of the AUTOSAR

<span id="page-33-0"></span>**10 Configuration specification**

**10.1 How to read this chapter**

comprehension.

*SWS\_BSWGeneral.*

[SWS\_Port\_00232]

**10.2.1 Port**

<span id="page-33-3"></span>supported by the implementation.

*Module Name Port*

*Post-Build Variant Support* true

PortConfigSet 1

*Included Containers* 

*SWS Item* **ECUC\_Port\_00135 :** 

*Module Description* Configuration of the Port module.

*Container Name Multiplicity Scope / Dependency* 

PORT

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-33-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter [10.1](#page-33-1) in the specification to guarantee

Chapter [10.2](#page-33-4) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

The PORT module shall reject configurations with partition mappings which are not

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

<span id="page-33-1"></span>Chapter [10.3](#page-43-0) specifies published information of the module PORT.

<span id="page-33-4"></span><span id="page-33-2"></span>**10.2 Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-17-0) and Chapter [8.](#page-21-0)

PortGeneral: EcucParamConfContainerDef

upperMultiplicity = 1 lowerMultiplicity = 1

+container

+container PortConfigSet: EcucParamConfContainerDef

**Figure 1 Port Configuration Overview**

*Description* The number of specified PortPins in this PortContainer.

*Link time* -- *Post-build time* --

PortPin 1..\* Configuration of the individual port pins.

35 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

Port: EcucModuleDef

upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-34-0"></span>**10.2.2 PortContainer**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

*SWS Item* **ECUC\_Port\_00122 :** 

*SWS Item* **ECUC\_Port\_00124 :**  *Name* PortNumberOfPortPins

*Type* EcucIntegerParamDef

*Description* Container collecting the PortPins.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Container Name* PortContainer *Parent Container* PortConfigSet

*Parent Container* PortContainer

*Range* 1 .. 65535

*Scope / Dependency* scope: local

> PORT\_PIN\_MODE\_DIO: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_DIO\_GPT: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

**Figure 2 PortContainer Parameters Overview**

+literal

+literal

+literal

PORT\_PIN\_MODE\_DIO\_WDG: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_ADC: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_MEM: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_PWM: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_SPI: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_ICU: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_CAN: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_LIN: EcucEnumerationLiteralDef

PORT\_PIN\_MODE\_FLEXRAY: EcucEnumerationLiteralDef

36 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

*Description* Switches the development error detection and notification on

true: detection and notification is enabled.

*Description* Module wide configuration parameters of the PORT driver.

PortPinMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = \*

More HW specific literals may be added by module

*SWS Item* **ECUC\_Port\_00117 :** 

*SWS Item* **ECUC\_Port\_00123 :**  *Name* PortDevErrorDetect

or off.

*Container Name* PortGeneral

*Parent Container* PortGeneral

*Parent Container* Port

*Configuration Parameters* 

+parameter

implementor. E.g. SPI may be further broken down into SpiCsHw, SpiCsSw, etc. if necessary.

PortPin: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

<span id="page-35-0"></span>**10.2.3 PortGeneral**

+subContainer

+subContainer

+container

PortContainer: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

Port: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

PortConfigSet: EcucParamConfContainerDef

false: detection and notification is disabled.

TRUE: Enabled - Function Port\_SetPinDirection() is available. FALSE: Disabled - Function Port\_SetPinDirection() is not

true: Enabled - Function Port\_SetPinMode() is available. false: Disabled - Function Port\_SetPinMode() is not available.

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* PortGeneral

*Scope / Dependency* scope: local

*Parent Container* PortGeneral

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Port\_00131 :**  *Name* PortSetPinDirectionApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Port\_00132 :**  *Name* PortSetPinModeApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Port\_00133 :** 

*Name* PortVersionInfoApi *Parent Container* PortGeneral

*Value Configuration Class Pre-compile time* X All Variants

available.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Pre-processor switch to enable / disable the use of the function Port\_SetPinMode().

*Link time* -- *Post-build time* --

*Description* Pre-processor switch to enable / disable the use of the function Port\_SetPinDirection().

37 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

*Description* Pre-processor switch to enable / disable the API to read out the modules version information. true: Version info API enabled.

PortDevErrorDetect: EcucBooleanParamDef

PortSetPinDirectionApi: EcucBooleanParamDef

PortVersionInfoApi: EcucBooleanParamDef

PortSetPinModeApi: EcucBooleanParamDef

defaultValue = false

+destination

+parameter

+parameter

+parameter

+parameter

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

defaultValue = false

38 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

PortEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference

false: Version info API disabled.

*Link time* -- *Post-build time* --

*Description* Maps the Port driver to zero a multiple ECUC partitions to

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

> PortGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

*Value Configuration Class Pre-compile time* X All Variants

make the modules API available in this partition.

*Pre-compile time* X All Variants

The top level Port Driver container holds parameters that apply to the PORT

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* PortGeneral

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*Multiplicity Configuration* 

*No Included Containers* 

Port: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

configuration.

*Post-Build Variant* 

*Class* 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Port\_00136 :**  *Name* PortEcucPartitionRef

*Type* Reference to [ EcucPartition ]

+container

**Figure 3 PortGeneral Parameters Overview**

<span id="page-38-0"></span>**10.2.4 PortPin**

*SWS Item* **ECUC\_Port\_00118 :** 

*Description* Configuration of the individual port pins.

*Description* The initial direction of the pin (IN or OUT). If the direction is not changeable, the value configured here is fixed.

Implementation Type: Port\_PinDirectionType

*Range* PORT\_PIN\_IN Port Pin direction set as input

must be configured to be an in port.

*Link time* --

pin during runtime.

The direction must match the pin mode. E.g. a pin used for an ADC

PORT\_PIN\_OUT Port Pin direction set as output

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Container Name* PortPin *Parent Container* PortContainer

*Name* PortPinDirection

*SWS Item* **ECUC\_Port\_00125 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Port\_00126 :**  *Name* PortPinDirectionChangeable

*Type* EcucBooleanParamDef

*Parent Container* PortPin

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Configuration Parameters* 

*Parent Container* PortPin

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

39 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Parameter to indicate if the direction is changeable on a port

true: Port Pin direction changeable enabled. false: Port Pin direction changeable disabled.

*Post-build time* X VARIANT-POST-BUILD

shall be used under control of

shall be used under control of the general purpose timer

shall be used under control of

memory under control of a

the watchdog driver.

memory driver.

the DIO driver.

driver.

40 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

*Link time* --

*SWS Item* **ECUC\_Port\_00127 :** 

name.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Pin Id of the port pin. This value will be assigned to the

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* Port pin mode from mode list for use with Port\_Init() function.

*Range* PORT\_PIN\_MODE\_ADC Port Pin used by ADC

PORT\_PIN\_MODE\_CAN Port Pin used for CAN

PORT\_PIN\_MODE\_DIO Port Pin configured for DIO. It

PORT\_PIN\_MODE\_DIO\_GPT Port Pin configured for DIO. It

PORT\_PIN\_MODE\_DIO\_WDG Port Pin configured for DIO. It

PORT\_PIN\_MODE\_FLEXRAY Port Pin used for FlexRay PORT\_PIN\_MODE\_ICU Port Pin used by ICU PORT\_PIN\_MODE\_LIN Port Pin used for LIN

PORT\_PIN\_MODE\_MEM Port Pin used for external

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

PORT\_PIN\_MODE\_PWM Port Pin used by PWM PORT\_PIN\_MODE\_SPI Port Pin used by SPI

symbolic name derived from the port pin container short

*Name* PortPinId *Parent Container* PortPin

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*Name* PortPinInitialMode

*Parent Container* PortPin

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Port\_00128 :** 

*Type* EcucEnumerationParamDef

scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

shall be used under control of

shall be used under control of the general purpose timer

shall be used under control of

memory under control of a

the watchdog driver.

memory driver.

the DIO driver.

driver.

41 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

*Link time* --

*SWS Item* **ECUC\_Port\_00129 :** 

*Type* EcucEnumerationParamDef

scope: local

*Description* Port pin mode from mode list.

*SWS Item* **ECUC\_Port\_00130 :** 

*Type* EcucEnumerationParamDef

*Name* PortPinMode *Parent Container* PortPin

*Multiplicity* 1..\*

*Post-Build Variant Multiplicity* true

*Post-Build Variant Value* true

*Multiplicity Configuration* 

*Description* Port Pin Level value from Port pin list.

*Range* PORT\_PIN\_LEVEL\_HIGH Port Pin level is High

*Link time* --

*Range* PORT\_PIN\_MODE\_ADC Port Pin used by ADC

PORT\_PIN\_LEVEL\_LOW Port Pin level is LOW

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

Note that more than one mode is allowed by default. That way it is e.g. possible to combine DIO with another mode such as ICU.

PORT\_PIN\_MODE\_CAN Port Pin used for CAN

PORT\_PIN\_MODE\_DIO Port Pin configured for DIO. It

PORT\_PIN\_MODE\_DIO\_GPT Port Pin configured for DIO. It

PORT\_PIN\_MODE\_DIO\_WDG Port Pin configured for DIO. It

PORT\_PIN\_MODE\_FLEXRAY Port Pin used for FlexRay PORT\_PIN\_MODE\_ICU Port Pin used by ICU PORT\_PIN\_MODE\_LIN Port Pin used for LIN

PORT\_PIN\_MODE\_MEM Port Pin used for external

*Pre-compile time* X VARIANT-PRE-COMPILE

PORT\_PIN\_MODE\_PWM Port Pin used by PWM PORT\_PIN\_MODE\_SPI Port Pin used by SPI

*Name* PortPinLevelValue

*Parent Container* PortPin

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

42 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

*Class Post-build time* X VARIANT-POST-BUILD

*Description* Parameter to indicate if the mode is changeable on a port pin

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Maps the Port pin to zero a multiple ECUC partitions. The

*Link time* --

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

during runtime. True: Port Pin mode changeable allowed.

*Post-build time* X VARIANT-POST-BUILD

ECUC partitions referenced are a subset of the ECUC

partitions where the Port driver is mapped to.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

False: Port Pin mode changeable not permitted.

*Value* 

*Class* 

*Scope / Dependency* 

*Configuration* 

scope: local

*SWS Item* **ECUC\_Port\_00134 :**  *Name* PortPinModeChangeable

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Port\_00137 :**  *Name* PortPinEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*Parent Container* PortPin

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* PortPin

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

> PORT\_PIN\_IN: EcucEnumerationLiteralDef

+literal

+literal

+destination

+literal

+literal

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

PORT\_PIN\_OUT: EcucEnumerationLiteralDef

PORT\_PIN\_LEVEL\_LOW: EcucEnumerationLiteralDef

PORT\_PIN\_LEVEL\_HIGH: EcucEnumerationLiteralDef

43 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

[SWS\_Port\_CONSTR\_00234] If PortEcucPartitionRef references one or more ECUC partitions, PortPinEcucPartitionRef shall have a multiplicity of greater than zero and

PortPinMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = \*

PortPinInitialMode: EcucEnumerationParamDef

PortPinModeChangeable: EcucBooleanParamDef

PortPinEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference

**Figure 4 PortPin Parameters Overview**

[SWS\_Port\_CONSTR\_00233] The ECUC partitions referenced by

reference one or several of these ECUC partitions as well.

PortPinEcucPartitionRef shall be a subset of the ECUC partitions referenced by

+parameter

+parameter

+parameter

+parameter

+parameter

PortPinDirection: EcucEnumerationParamDef

PortPinLevelValue: EcucEnumerationParamDef

PortPinDirectionChangeable: EcucBooleanParamDef

PortPinId: EcucIntegerParamDef

PortNumberOfPortPins: EcucIntegerParamDef

symbolicNameValue = true max = 65535

min = 1

min = 1 max = 65535

+parameter

+parameter

+parameter

PortPin: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

PortContainer: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

+subContainer

+container

PortConfigSet: EcucParamConfContainerDef

Port: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-42-0"></span>**10.3 Constraints**

PortEcucPartitionRef.

44 of 44 Document ID 40: AUTOSAR\_SWS\_PortDriver - AUTOSAR confidential -

<span id="page-43-0"></span>**10.4Published Information**

SRS\_BSW\_00373, SRS\_BSW\_00371)

<span id="page-43-1"></span>**11 Not applicable requirements**

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

**[SWS\_Port\_00227]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00010, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00172, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00336, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00344, SRS\_BSW\_00347, SRS\_BSW\_00357, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_SPAL\_12463, SRS\_SPAL\_12462, SRS\_SPAL\_12265, SRS\_SPAL\_12092, SRS\_SPAL\_12078, SRS\_SPAL\_12077, SRS\_SPAL\_12067, SRS\_SPAL\_12064, SRS\_SPAL\_12129, SRS\_SPAL\_12075, SRS\_SPAL\_12063, SRS\_SPAL\_12169, SRS\_SPAL\_00157, SRS\_SPAL\_12069, SRS\_SPAL\_12068, SRS\_SPAL\_12267, SRS\_SPAL\_12056, SRS\_BSW\_00440, SRS\_BSW\_00439, SRS\_BSW\_00437, SRS\_BSW\_00433, SRS\_BSW\_00432, SRS\_BSW\_00429, SRS\_BSW\_00428, SRS\_BSW\_00427, SRS\_BSW\_00426, SRS\_BSW\_00425, SRS\_BSW\_00424, SRS\_BSW\_00423, SRS\_BSW\_00419, SRS\_BSW\_00417, SRS\_BSW\_00416, SRS\_BSW\_00413, SRS\_BSW\_00398, SRS\_BSW\_00395, SRS\_BSW\_00378, SRS\_BSW\_00377, SRS\_BSW\_00375,