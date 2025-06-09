Reworked BswM interface through

EcuM\_GoDownHaltPoll Removed EcuM fixed version

Removed Default error

 Adapt API Can\_CheckWakeup Removed ConfigPtr parameter

Removed unused DIO driver

on service partition only

 Partial Network Cluster Support Initialization BSW scheduler slipt Added a driver initialization list Removed EcuM\_StateType

EcuM AUTOSAR service configure

Reworked slave core poll sequence

Definition of the name pattern of c-

Reviewed multicore shutdown

synchronization

Editorial changes

Reclassified error types

 Added switch configuration Defined initialization order for InitListZero/InitListOne

init-data struct corrected

 Type conflicts solved Editorial changes

references

1 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Document Title** Specification of ECU State

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 078

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

Manager

**Document Change History**

Inconsistencies between API's and

 General clean-up of requirements (reviewed different interfaces, operations, descriptions and

 Specified reset mode to use in case of pending wakeup events during

Extended specification of parameter

"EcuM\_GetMostRecentShutdown" Improved configuration description

asynchronous Trcv handling for

 Adaption of EcuM Flex to support BSW modules distributed over

Reclassified which Production

no errors where defined

Errors are Extended Production

 Added possible error to operations of Client/Server-Interfaces, where

Enhancement of configuration to

initialize BSW modules by the EcuM

Added callout for Reset Loop

Added new APIs to enable

EcuM errors reworked

Interfaces resolved Type conflicts solved Editorial changes

interfaces

figures).

shutdown

Detection

"time" of function

CAN/FR Wakeup

multiple partitions

Errors

Flex

Editorial changes

Added API table for service

Fixed traceability topics

2 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

 Fixed interoperability problems between EcuM and BswM

 Terminology of ECU State Manager Flexible more consistently described

 Modification of sleep sequences to minimize misses of wakeup

Update startup procedure for multi

accommodate mode-dependent

 Updated pseudo code for AUTOSAR Services

Removed state machine to

 Added Multi-Core support Added Alarm Clock feature

Legal disclaimer revised

 Fixed Wakeup mechanisms Included optional triggering of

Shutdown, and Sleep

model

Model

extended

Watchdog Manager during Startup,

 Extended startup sequence to have more flexibility and to directly initialize all other BSW modules Generated APIs from BSW UML

Generated configuration from Meta

Document meta information

Small layout adaptations made

interrupts

core systems

scheduling

Revised disclaimer

3 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

Corrected startup flow and wakeup

Added specification for AUTOSAR

 Modified configuration for compliance with variant

Added new API services.

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

management.

Initial Release

concept.

ports.

4 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

5 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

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

8.2.2 EcuM\_RunStatusType [........................................................................](#page-96-0) 97 8.2.3 EcuM\_UserType [.................................................................................](#page-96-1) 97 8.2.4 [EcuM\\_WakeupSourceType.................................................................](#page-97-0) 98 8.2.5 [EcuM\\_WakeupStatusType..................................................................](#page-97-1) 98 8.2.6 EcuM\_BootTargetType [.......................................................................](#page-98-0) 99 8.2.7 [EcuM\\_ResetType................................................................................](#page-98-1) 99 8.2.8 [EcuM\\_ShutdownCauseType.............................................................](#page-99-0) 100 8.2.9 EcuM\_ShutdownModeType [..............................................................](#page-99-1) 100 8.2.10 [EcuM\\_TimeType...............................................................................](#page-100-0) 101 8.2.11 [EcuM\\_ShutdownTargetType.............................................................](#page-100-1) 101 8.3 [Function Definitions..................................................................................](#page-101-0) 102 8.3.1 General [.............................................................................................](#page-101-1) 102 8.3.2 [Initialization and Shutdown Sequences.............................................](#page-101-2) 102 8.3.3 [State Management............................................................................](#page-103-0) 104 8.3.4 Shutdown Management [....................................................................](#page-106-0) 107 8.3.5 [Wakeup Handling..............................................................................](#page-110-0) 111 8.3.6 [Alarm Clock.......................................................................................](#page-112-0) 113 8.3.7 Miscellaneous [...................................................................................](#page-116-0) 117 8.4 [Scheduled Functions................................................................................](#page-117-0) 118 8.4.1 EcuM\_MainFunction [.........................................................................](#page-117-1) 118 8.5 [Callback Definitions..................................................................................](#page-117-2) 118 8.5.1 Callbacks from Wakeup Sources [......................................................](#page-118-0) 119 8.6 Callout Definitions [....................................................................................](#page-120-0) 121 8.6.1 [Generic Callouts................................................................................](#page-120-1) 121 8.6.2 [Callouts from the STARTUP Phase](#page-121-0) .................................................. 122 8.6.3 [Callouts from the SHUTDOWN Phase..............................................](#page-123-0) 124 8.6.4 Callouts from the SLEEP Phase [.......................................................](#page-125-0) 126 8.6.5 [Callouts from the UP Phase..............................................................](#page-132-0) 133 8.7 [Expected Interfaces..................................................................................](#page-133-0) 134 8.7.1 Optional Interfaces [............................................................................](#page-134-0) 135 8.7.2 Configurable interfaces [.....................................................................](#page-135-0) 136 8.8 [Specification of the Port Interfaces...........................................................](#page-136-0) 137 8.8.1 [Ports and Port Interface for EcuM\\_ShutdownTarget Interface..........](#page-136-1) 137 8.8.2 [Port Interface for EcuM\\_BootTarget Interface...................................](#page-139-0) 140 8.8.3 [Port Interface for EcuM\\_AlarmClock Interface](#page-140-0) .................................. 141 8.8.4 [Port Interface for EcuM\\_Time Interface](#page-142-0) ............................................ 143 8.8.5 [Port Interface for EcuM\\_StateRequest Interface...............................](#page-144-0) 145 8.8.6 [Port Interface for EcuM\\_CurrentMode Interface................................](#page-145-0) 146 8.9 [API Parameter Checking..........................................................................](#page-149-0) 150

8 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

10 [Configuration specification...........................................................................](#page-173-0) 174

9 [Sequence Charts.............................................................................................](#page-151-0) 152

9.1 [State Sequences......................................................................................](#page-151-1) 152 9.2 Wakeup Sequences [.................................................................................](#page-151-2) 152 9.2.1 [GPT Wakeup Sequences..................................................................](#page-151-3) 152 9.2.2 [ICU Wakeup Sequences...................................................................](#page-156-0) 157 9.2.3 CAN Wakeup Sequences [.................................................................](#page-159-0) 160 9.2.4 LIN Wakeup Sequences [...................................................................](#page-166-0) 167 9.2.5 [FlexRay Wakeup Sequences............................................................](#page-170-0) 171

10.1 [Common Containers and configuration parameters.................................](#page-173-1) 174 10.1.1 [EcuM.................................................................................................](#page-173-2) 174 10.1.2 EcuMGeneral [....................................................................................](#page-173-3) 174 10.1.3 [EcuMConfiguration............................................................................](#page-175-0) 176 10.1.4 EcuMCommonConfiguration [.............................................................](#page-175-1) 176 10.1.5 EcuMDefaultShutdownTarget [...........................................................](#page-177-0) 178 10.1.6 EcuMDriverInitListOne [......................................................................](#page-178-0) 179 10.1.7 [EcuMDriverInitListZero......................................................................](#page-179-0) 180 10.1.8 EcuMDriverRestartList [......................................................................](#page-179-1) 180 10.1.9 [EcuMDriverInitItem............................................................................](#page-180-0) 181 10.1.10 EcuMSleepMode [...........................................................................](#page-181-0) 182 10.1.11 [EcuMWakeupSource.....................................................................](#page-183-0) 184 10.2 [EcuM-Flex Containers and configuration parameters](#page-185-0) .............................. 186 10.2.1 EcuMFlexGeneral [.............................................................................](#page-185-1) 186 10.2.2 [EcuMFlexConfiguration.....................................................................](#page-187-0) 188 10.2.3 [EcuMAlarmClock...............................................................................](#page-189-0) 190 10.2.4 EcuMDriverInitListBswM [...................................................................](#page-190-0) 191 10.2.5 EcuMFlexUserConfig [........................................................................](#page-190-1) 191 10.2.6 EcuMGoDownAllowedUsers [.............................................................](#page-191-0) 192 10.2.7 [EcuMResetMode...............................................................................](#page-191-1) 192 10.2.8 [EcuMSetClockAllowedUsers.............................................................](#page-192-0) 193 10.2.9 [EcuMShutdownCause.......................................................................](#page-193-0) 194 10.3 [Published Information...............................................................................](#page-193-1) 194

11 Not applicable requirements [........................................................................](#page-194-0) 195

9 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

10 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

The ECU Manager module interfaces must be specified as reentrant in the

**Known Limitations**

Multi-Core context.

11 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<span id="page-10-0"></span>**1 Introduction and Functional Overview**

basic software driver modules.

'real' wakeup events from 'erratic' ones.

manages all wakeup events on the ECU

coordinated on all cores of the ECU.

provided by the following modules:

 Early STARTUP phases, Late SHUTDOWN phases,

modes.

their mode-switching facilities.

implement the necessary actions to do so.

Manager module:

Furthermore:

halted).

The ECU Manager module (as specified in this document) is a basic software module

Initializes and de-initializes the OS, the SchM and the BswM as well as some

(see [\[1\]\)](#page-13-4) that manages common aspects of ECU states. Specifically, the ECU

configures the ECU for SLEEP and SHUTDOWN when requested.

The ECU Manager module provides the wakeup validation protocol to distinguish

 Partial or fast startup where he ECU starts up with limited capabilities and later, as determined by the application, continues startup step by step. Interleaved startup where the ECU starts minimally and then starts the RTE to execute functionality in SW-Cs as soon as possible. It then continues to start further BSW and SW-Cs, thus interleaving BSW and application functionality..

Multiple operational states where the ECU has more than one RUN state.

Multi-Core ECUs: STARTUP, SHUTDOWN, SLEEP and WAKEUP are

Flexible ECU management employs the generic mode management facilities

This, among other things, refines the notion of a spectrum of SLEEP states to RUN states. There can now be a continuum of operational states spanning from the classic RUN (fully operational) to the deepest SLEEP (processor

 RTE and BSW Scheduler module [\[15\]](#page-14-0) are now amalgamated into one module: This module supports freely configurable BSW and application modes and

 BSW Mode Manager module [\[22\]:](#page-14-1) This module implements configurable rules and action lists to evaluate the conditions for switching ECU modes and to

Thus with Flexible ECU Management, most ECU states are no longer implemented in the ECU Manager module itself. In general, the ECU Manager module takes over

control when the generic mode management facilities are unavailable in:

SLEEP phases where the facilities are locked out by the scheduler.

During the UP Phase of the ECU Manager module the BSW Mode Manager is responsible for further actions. Whereas, the ECU Manager module arbitrates RUN and POST\_RUN Requests from SW-Cs and notifies BswM about the status of the

12 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<span id="page-11-0"></span>**1.1 Backwards Compatibility to Previous ECU Manager Module** 

Flexible ECU management is backward compatible to previous ECU Manager

For more information about a configuration in respect to compatibility see the ["Guide](#page-14-2) 

**Versions**

[to Mode Management" \[23\].](#page-14-2)

versions if it is configured accordingly.

13 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<span id="page-12-0"></span>**2 Definitions and Acronyms**

the acronyms of related modules.

Callback Refer to the Glossary [\[7\]](#page-13-5)

Integration Code Refer to the Glossary [\[7\]](#page-13-5)

or sensor activity.

can be wakeup events.

wakeup event.

wakeup source.

wakeup.

BswM Basic Software Mode Manager DEM Diagnostic Event Manager DET Default Error Tracer EcuM ECU Manager

NVRAM Non-volatile random access memory

GPT General Purpose Timer ICU Input Capture Unit ISR Interrupt Service Routine MCU Microcontroller Unit

OS Operating System RTE Runtime Environment VFB Virtual Function Bus

*Acronym Description*

*Term Description*

This section defines terms that are of special significance to the ECU Manager and

Callout 'Callouts' are function stubs that the system designer can replace with code,

Mode A Mode is a certain set of states of the various state machines (not only of the

Passive Wakeup A wakeup caused from an attached bus rather than an internal event like a timer

Phase A logical or temporal assembly of ECU Manager's actions and events, e.g.

Shutdown Target The ECU must be shut down before it is put to sleep, before it is powered off or

Wakeup Event A physical event which causes a wakeup. A CAN message or a toggling IO line

Wakeup Reason The wakeup reason is the wakeup event that is the actual cause of the last

Wakeup Source The peripheral or ECU component which deals with wakeup events is called a

other class provides optional functionality.

entity, an application or the whole vehicle

STARTUP, UP, SHUTDOWN, SLEEP, …

usually at configuration time, to add functionality to the ECU Manager module. Callouts are separated into two classes. One class provides mandatory ECU Manager module functionality and serves as a hardware abstraction layer. The

ECU Manager) that are running in the vehicle and are relevant to a particular

Phases can consist of Sub-Phases which are often called Sequences if they

before it is reset. SLEEP, OFF, and RESET are therefore valid shutdown targets. By selecting a shutdown target, an application can communicate its wishes for the

application. So they are only used by the BSW's internal state machine. The States inside the ECU Manager build the phases and therefore handle the modes.

Similarly, the internal SW representation, e.g. an interrupt, may also be called a

above all exist to group sequences of executed actions into logical units.

Phases in this context are not the phases of the AUTOSAR Methodology.

ECU behavior after the next shutdown to the ECU Manager module. State States are internal to their respective BSW component and thus not visible to the

14 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<span id="page-13-0"></span>**3 Related documentation**

[1] List of Basic Software Modules

[2] Layered Software Architecture

<span id="page-13-4"></span>AUTOSAR\_TR\_BSWModuleList.pdf

[3] General Requirements on Basic Software Modules AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-13-6"></span>[4] General Requirements on Basic Software Modules

AUTOSAR\_SRS\_ModeManagement.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

<span id="page-13-3"></span>**3.3 Related AUTOSAR Software Specifications**

AUTOSAR\_SRS\_BSWGeneral.pdf

[5] Requirements on Mode Management

[6] Specification of ECU Configuration

<span id="page-13-2"></span>**3.2 Related standards and norms**

AUTOSAR\_TR\_Glossary.pdf

[8] Specification of Communication Manager

[9] Specification of Watchdog Manager

<span id="page-13-7"></span>[10] Specification of MCU Driver

AUTOSAR\_SWS\_COMManager.pdf

AUTOSAR\_SWS\_MCUDriver.pdf

[11] Specification of SPI Handler/Driver

AUTOSAR\_SWS\_WatchdogManager.pdf

None

<span id="page-13-5"></span>[7] Glossary

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-13-1"></span>**3.1 Input documents**

15 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[4\]](#page-13-6) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

AUTOSAR\_SWS\_SPIHandlerDriver.pdf

AUTOSAR\_SWS\_EEPROMDriver.pdf

AUTOSAR\_SWS\_FlashDriver.pdf

[12] Specification of EEPROM Interface

[13] Specification of Flash Interface

<span id="page-14-0"></span>[15] Specification of RTE

[14] Specification of Operating System AUTOSAR\_SWS\_OS.pdf

AUTOSAR\_SWS\_RTE.pdf

AUTOSAR\_EXP\_VFB.pdf

<span id="page-14-4"></span>[18] Specification of Default Error Tracer

<span id="page-14-5"></span>[19] Specification of CAN Transceiver Driver

[20] Specification of C Implementation Rules

<span id="page-14-1"></span>[22] Specification of BSW Mode Manager

required specification for ECU State Manager.

<span id="page-14-2"></span>[23] Guide to Mode Management

<span id="page-14-3"></span>[16] Specification of the Virtual Function Bus

[17] Specification of Diagnostic Event Manager

AUTOSAR\_SWS\_DiagnosticEventManager.pdf

AUTOSAR\_SWS\_ DefaultErrorTracer.pdf

AUTOSAR\_SWS\_CANTransceiverDriver.pdf

AUTOSAR\_TR\_CImplementationRules.pdf

AUTOSAR\_SWS\_BSWModeManager.pdf

AUTOSAR\_Guide\_ModeManagement.pdf

BSW General), which is also valid for ECU State Manager.

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

[21] Basic Software Module Description Template

16 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<span id="page-15-0"></span>**4 Constraints and Assumptions**

ECUs cannot always be switched off (i.e. zero power consumption).

*Rationale:* The shutdown target OFF can only be reached using ECU special hardware (e.g. a power hold circuit). If this hardware is not available, this specification proposes to issue a reset instead. Other default behaviors are

In this section, the term "EcuM RAM" refers to a block of RAM reserved for use by

The EcuM RAM shall keep contents of vital data while the ECU clock is switched off.

*Rationale*: This requirement is needed to implement sleep states as required in

The EcuM RAM shall provide a no-init area that keeps contents over a reset cycle.

The system designer is responsible for establishing an initialization strategy for the

The no-init area of the EcuM RAM (see EcuM2869) shall only be initialized on a

<span id="page-15-1"></span>**4.1 Limitations**

<span id="page-15-2"></span>permissible, however.

the ECU Manager module.

power on event (clamp 30).

<span id="page-15-3"></span>no init area of the ECU RAM.

**4.3 Applicability to car domains**

The ECU Manager module is applicable to all car domains.

Section [7.5](#page-45-0) [SLEEP .](#page-45-0)

**4.2 Hardware Requirements**

17 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<span id="page-16-0"></span>**5 Dependencies to other modules**

<span id="page-16-1"></span>location in the shared part of the memory space.

with the ECU Manager module.

**5.1 SPAL Modules**

<span id="page-16-2"></span>**5.1.1 MCU Driver**

initialized.

The following sections outline the important relationships to other modules. They also contain some requirements that these modules must fulfill to collaborate correctly

If data pointers are passed to a BSW module, the address needs to point to a

The MCU Driver is the first basic software module initialized by the ECU Manager module. When MCU\_Init returns (see SWS\_EcuM\_02858), the MCU module and the MCU Driver module are not necessarily fully initialized, however. Additional MCU module specific steps may be needed to complete the initialization. The ECU Manager module provides two callout where this additional code can be placed.

BSW drivers may depend on each other. A typical example is the watchdog driver, which needs the SPI driver to access an external watchdog. This means on the one hand, that drivers may be stacked (not relevant to the ECU Manager module) and on the other hand that the called module must be initialized before the calling module is

The system designer is responsible for defining the initialization order at configuration

Refer to section [7.3.2](#page-33-1) [Activities in StartPreOS Sequence](#page-33-1) for details.

time in EcuMDriverInitListZero (see [ECUC\\_EcuM\\_00114\)](#page-179-2),

EcuMDriverRestartList (see [ECUC\\_EcuM\\_00115\)](#page-179-3)and in

EcuMDriverInitListOne (see [ECUC\\_EcuM\\_00111](#page-178-1)),

EcuMDriverInitListBswM (see [ECUC\\_EcuM\\_00226\)](#page-190-2).

Wakeup sources must be handled and encapsulated by drivers.

<span id="page-16-4"></span>**5.2 Peripherals with Wakeup Capability**

<span id="page-16-3"></span>**5.1.2 Driver Dependencies and Initialization Order**

then either

These drivers must follow the protocols and requirements presented in this document to ensure a seamless integration into the AUTOSAR BSW. Basically, the protocol is

The driver must invoke [EcuM\\_SetWakeupEvent](#page-118-1) (see SWS\_EcuM\_02826) to notify the ECU Manager module that a pending wakeup event has been detected. The driver must not only invoke [EcuM\\_SetWakeupEvent](#page-118-1) while the ECU is waiting for a wakeup event during a sleep phase but also during the driver initialization phase and

The driver must provide an explicit function to put the wakeup source to sleep. This function shall put the wakeup source into an energy saving and inert operation mode

must either provide a validation callout for the wakeup event or call the ECU Manager module's validation function. If validation is not necessary, then this

The ECU Manager module starts the AUTOSAR OS and also shuts it down. The ECU Manager module defines the protocol how control is handled before the OS is

The ECU Manager module initializes the BSW Scheduler and the ECU Manager module also contains [EcuM\\_MainFunction](#page-117-1) (see SWS\_EcuM\_02837) which is scheduled to periodically evaluate wakeup requests and update the Alarm Clock.

during normal operation when [EcuM\\_MainFunction](#page-117-1) is running.

If the wakeup source is capable of generating spurious events<sup>1</sup>

requirement is not applicable for the corresponding wakeup source.

<span id="page-17-1"></span>started and how control is handled after the OS has been shut down.

and rearm the wakeup notification mechanism.

another appropriate BSW module

the software stack consuming the driver or

as follows:

the driver or

<span id="page-17-0"></span>**5.3 Operating System**

**5.4 BSW Scheduler**

<span id="page-17-2"></span>**5.5 BSW Mode Manager**

 1

18 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

ECU states are generally implemented as AUTOSAR modes and the BSW Mode Manager is responsible for monitoring changes in the ECU and affecting the

Spurious wakeup events may result from EMV spikes, bouncing effects on wakeup lines etc.

19 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

corresponding changes to the ECU state machine as appropriate. Refer to the [Specification of the Virtual Function Bus](#page-14-3) [\[16\]](#page-14-3) for a discussion of AUTOSAR mode management and to the [Guide to Mode Management](#page-14-2) [\[23\]](#page-14-2) for ECU state machine implementation details and for guidelines about how to configure the BSW Mode

The BSW Mode Manager can only manage the ECU state machine after mode

management is operational – that is, after the SchM has been initialized and until the SchM is de-initialised or halted. The ECU Manager module takes control of the ECU

The ECU Manager module therefore takes control immediately after the ECU has booted and relegates control to the BSW Mode Manager after initializing the SchM

The BswM passes control of the ECU back to the ECU Manager module to lock the

The BswM also passes control back to the ECU Manager immediately before the OS

When wakeup sources are being validated, the ECU Manager module indicates

This specification assumes that SW-Cs set these properties (through AUTOSAR ports), typically by some ECU specific part of the SW-C. The ECU Manager does not prevent a SW-C from overrighting settings made by SW-Cs. The policy must be

The SW-C Template may contain a field to indicate whether the SW-C sets

The generation tool may only allow configurations that have one SW-C

wakeup source state changes to the BswM through mode switch requests.

The ECU Manager module handles the following ECU-wide properties:

The following measures might help to resolve this issue.

Manager to implement the ECU state machine

when the BSW Mode manager is not operational.

operating system and handle wakeup events.

and the BswM.

is stopped on shutdown.

<span id="page-18-0"></span>**5.6 Software Components**

Shutdown targets.

defined at a higher level.

<span id="page-18-1"></span>**5.7 File Structure**

the shutdown target.

accessing the shutdown target.

20 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<span id="page-19-0"></span>**5.7.1 Code file structure**

<span id="page-19-1"></span>**5.7.2 Header file structure**

This specification does not define the code file structure completely.

callouts that could possibly be implemented)⌋()

other generated files depends on the implementation.

**[SWS\_EcuM\_02990]** ⌈The ECU Manager module implementation shall provide a single EcuM\_Callout\_Stubs.c file which contains the stubs of the callouts realized in this implementation (see section [8.6](#page-120-0) [Callout Definitions](#page-120-0) for a list of the

Whether EcuM\_Callout\_Stubs.c can be edited manually or is composed only of

Also refer to chapter *[8.7](#page-133-0)* [Expected Interfaces](#page-133-0) for dependencies to other modules.

SWS\_EcuM\_NA\_0

SWS\_EcuM\_NA\_0

SWS\_EcuM\_02811

SWS\_EcuM\_NA\_0

SWS\_EcuM\_NA\_0

SWS\_EcuM\_NA\_0

SWS\_EcuM\_NA\_0

SWS\_EcuM\_NA\_0

SWS\_EcuM\_NA\_0

SWS\_EcuM\_NA\_0

SWS\_EcuM\_02836

21 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<span id="page-20-0"></span>**6 Requirements traceability**

SRS\_BSW\_00005 Modules of the µC

SRS\_BSW\_00010 The memory consumption of

SRS\_BSW\_00101 The Basic Software Module

SRS\_BSW\_00159 All modules of the AUTOSAR

beings

SRS\_BSW\_00160 Configuration files of

SRS\_BSW\_00161 The AUTOSAR Basic

SRS\_BSW\_00162 The AUTOSAR Basic

SRS\_BSW\_00164 The Implementation of

SRS\_BSW\_00167 All AUTOSAR Basic Software

SRS\_BSW\_00168 SW components shall be

Basis-SW

SRS\_BSW\_00172 The scheduling strategy that

platforms.

**Requirement Description Satisfied by**

Abstraction Layer (MCAL) may not have hard coded horizontal interfaces

all Basic SW Modules shall be documented for a defined configuration for all supported

shall be able to initialize variables and hardware in a separate initialization function

Basic Software shall support a tool based configuration

AUTOSAR Basic SW module shall be readable for human

Software shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

Software shall provide a hardware abstraction layer

interrupt service routines shall be done by the

drivers or modules

Modules shall provide configuration rules and constraints to enable plausibility checks

Operating System, complex

tested by a function defined in a common API in the

is built inside the Basic Software Modules shall be compatible with the strategy

used in the system

SWS\_EcuM\_02810

SWS\_EcuM\_NA\_0

SWS\_EcuM\_NA\_0

SWS\_EcuM\_NA\_0

SWS\_EcuM\_NA\_0

SWS\_EcuM\_03009

SWS\_EcuM\_NA\_0

SWS\_EcuM\_04032

SWS\_EcuM\_NA\_0

SWS\_EcuM\_NA\_0

SWS\_EcuM\_04032

SWS\_EcuM\_02987

SWS\_EcuM\_NA\_0

SWS\_EcuM\_NA\_0

SWS\_EcuM\_NA\_0

SWS\_EcuM\_02171, SWS\_EcuM\_02345

22 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

SRS\_BSW\_00301 All AUTOSAR Basic Software

convention

SRS\_BSW\_00307 Global variables naming

SRS\_BSW\_00308 AUTOSAR Basic Software

SRS\_BSW\_00309 All AUTOSAR Basic Software

SRS\_BSW\_00314 All internal driver modules

SRS\_BSW\_00323 All AUTOSAR Basic Software

short

convention

SRS\_BSW\_00325 The runtime of interrupt

SRS\_BSW\_00327 Error values naming

SRS\_BSW\_00330 It shall be allowed to use

SRS\_BSW\_00333 For each callback function it

SRS\_BSW\_00334 All Basic Software Modules

SRS\_BSW\_00337 Classification of development errors

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00348 All AUTOSAR standard types

SRS\_BSW\_00339 Reporting of production

SRS\_BSW\_00347 A Naming seperation of

Modules shall only import the

necessary information

Modules shall not define global data in their header files, but in the C file

Modules shall indicate all global data with read-only purposes by explicitly assigning the const keyword

shall separate the interrupt frame definition from the

Modules shall check passed API parameters for validity

functions that are running in interrupt context shall be kept

macros instead of functions where source code is used and runtime is critical

shall be specified if it is called from interrupt context or not

shall provide an XML file that contains the meta data

relevant error status

contains all needed

different instances of BSW drivers shall be in place

and constants shall be placed and organized in a standard

informations

type header file

service routines and

service routine

SWS\_EcuM\_04032

SWS\_EcuM\_NA\_0

SWS\_EcuM\_02811

SWS\_EcuM\_NA\_0

SWS\_EcuM\_02837

SWS\_EcuM\_04032

SWS\_EcuM\_NA\_0

SWS\_EcuM\_02813

SWS\_EcuM\_NA\_0

SWS\_EcuM\_02813

SWS\_EcuM\_NA\_0

SWS\_EcuM\_02826, SWS\_EcuM\_02829

SWS\_EcuM\_02826, SWS\_EcuM\_02829

23 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

SRS\_BSW\_00350 All AUTOSAR Basic Software

SRS\_BSW\_00353 All integer type definitions of

header

SRS\_BSW\_00359 All AUTOSAR Basic Software

SRS\_BSW\_00360 AUTOSAR Basic Software

SRS\_BSW\_00361 All mappings of not

SRS\_BSW\_00385 List possible error

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00410 Compiler switches shall have

SRS\_BSW\_00411 All AUTOSAR Basic Software

SRS\_BSW\_00413 An index-based accessing of

SRS\_BSW\_00358 The return type of init()

Modules shall allow the enabling/disabling of detection and reporting of development errors.

target and compiler specific scope shall be placed and organized in a single type

functions implemented by AUTOSAR Basic Software Modules shall be void

Modules callback functions shall avoid return types other

Modules callback functions

standardized keywords of compiler specific scope shall be placed and organized in a compiler specific type and

of each AUTOSAR Basic Software Module shall be named according the defined

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

provide a function to read out the version information of a

Modules shall apply a naming rule for enabling/disabling the

dedicated module implementation

existence of the API

the instances of BSW

defined values

than void if possible

are allowed to have

parameters

keyword header

SRS\_BSW\_00373 The main processing function

convention

notifications

SWS\_EcuM\_02811

SWS\_EcuM\_NA\_0

SWS\_EcuM\_02559

SWS\_EcuM\_NA\_0

SWS\_EcuM\_NA\_0

SWS\_EcuM\_02837

SWS\_EcuM\_NA\_0

SWS\_EcuM\_NA\_0

SWS\_EcuM\_NA\_0

SWS\_EcuM\_NA\_0

SWS\_EcuM\_NA\_0

SWS\_EcuM\_NA\_0

SWS\_EcuM\_02826, SWS\_EcuM\_02829

24 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

modules shall be done

pointer to a configuration structure as single parameter

exclusively for one module shall be separated into a dedicated header file

the SW-C shall report error events only after the DEM is

status information is done

template shall provide means to model the defined trigger conditions of schedulable

data consistency of data which is shared between

defined and documented in the BSW module description

separate main processing functions for read/receive and write/transmit data path

provide the possibility to define RAM segments which are not to be initialized during

be initialized shall be

configurable

fully operational.

within the DEM

BSW modules

template

startup

handle interrupts

invocation by the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call

Autosar Application Software

SRS\_BSW\_00414 Init functions shall have a

SRS\_BSW\_00415 Interfaces which are provided

SRS\_BSW\_00416 The sequence of modules to

SRS\_BSW\_00417 Software which is not part of

SRS\_BSW\_00422 Pre-de-bouncing of error

SRS\_BSW\_00425 The BSW module description

objects

SRS\_BSW\_00426 BSW Modules shall ensure

SRS\_BSW\_00427 ISR functions shall be

SRS\_BSW\_00432 Modules should have

SRS\_BSW\_00437 Memory mapping shall

SRS\_BSW\_00439 Enable BSW modules to

API

SRS\_BSW\_00449 BSW Service APIs used by

shall return a Std\_ReturnType

SRS\_BSW\_00440 The callback function

SWS\_EcuM\_NA\_0

SWS\_EcuM\_NA\_0

SWS\_EcuM\_03022

SWS\_EcuM\_02826

SWS\_EcuM\_02389

SWS\_EcuM\_02932

SWS\_EcuM\_02822

SWS\_EcuM\_04132

SWS\_EcuM\_00487

SWS\_EcuM\_03021

SWS\_EcuM\_02825

SWS\_EcuM\_04091

SWS\_EcuM\_04060

SWS\_EcuM\_04009

SWS\_EcuM\_04010

SWS\_EcuM\_02952, SWS\_EcuM\_02953

SWS\_EcuM\_00624, SWS\_EcuM\_02185, SWS\_EcuM\_02585, SWS\_EcuM\_02812,

SWS\_EcuM\_04115, SWS\_EcuM\_04116, SWS\_EcuM\_04117, SWS\_EcuM\_04118, SWS\_EcuM\_04119, SWS\_EcuM\_04120, SWS\_EcuM\_04121, SWS\_EcuM\_04123, SWS\_EcuM\_04125, SWS\_EcuM\_04126, SWS\_EcuM\_04127, SWS\_EcuM\_04128, SWS\_EcuM\_04129, SWS\_EcuM\_04130,

SWS\_EcuM\_02827, SWS\_EcuM\_02828, SWS\_EcuM\_02830, SWS\_EcuM\_02831

SWS\_EcuM\_02822, SWS\_EcuM\_02824,

SWS\_EcuM\_04054, SWS\_EcuM\_04055, SWS\_EcuM\_04056, SWS\_EcuM\_04057, SWS\_EcuM\_04058, SWS\_EcuM\_04059,

25 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

SRS\_BSW\_00450 A Main function of a un-

SRS\_BSW\_00453 BSW Modules shall be

SRS\_ModeMgm\_09072 ECU shutdown shall be

immediately

harmonized

shall be available

shall be configurable

take over control after OS

Software modules shall be

shutdown process shall be

RUN state shall be provided

ECU State Manager

wake-up reason shall be

shall de-initialize Basic Software modules where appropriate during the shutdown process

shall be supported

wake-up events

shall be the receiver of all

while the ECU is powered

alarm clock shall be canceled

alarm clock shall be canceled

forced

SRS\_ModeMgm\_09098 Storing the wake-up reasons

SRS\_ModeMgm\_09100 Selection of wake-up sources

shutdown

done

provided

SRS\_ModeMgm\_09116 Requesting and releasing the

SRS\_ModeMgm\_09122 Configuration of users of the

provided

SRS\_ModeMgm\_09126 An API for querying the

SRS\_ModeMgm\_09127 The ECU State Manager

SRS\_ModeMgm\_09128 Several shutdown targets

SRS\_ModeMgm\_09136 The ECU State Manager

SRS\_ModeMgm\_09186 Alarm Clock shall be active

SRS\_ModeMgm\_09187 In Case of wakeup, all the

SRS\_ModeMgm\_09188 In Case of startup, all the

SRS\_ModeMgm\_09104 ECU State Manager shall

SRS\_ModeMgm\_09113 Initialization of Basic

SRS\_ModeMgm\_09114 Starting/invoking the

initialized module shall return

SWS\_EcuM\_02559, SWS\_EcuM\_02730,

SWS\_EcuM\_00624, SWS\_EcuM\_02156, SWS\_EcuM\_02822, SWS\_EcuM\_02824,

SWS\_EcuM\_04054

SWS\_EcuM\_04064

SWS\_EcuM\_04057

SWS\_EcuM\_02947

SWS\_EcuM\_02825

SWS\_EcuM\_04024

26 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

SRS\_ModeMgm\_09190 The alarm clock service shall

SRS\_ModeMgm\_09194 The alarm clock service shall

SRS\_ModeMgm\_09199 The alarm clock service shall

SRS\_ModeMgm\_09234 The EcuM shall handle the

SRS\_ModeMgm\_09235 The ECU State Manager

SRS\_ModeMgm\_09239 To shutdown,

allow setting an alarm relative to the current time using a time resolution of seconds

allow setting the clock

allow setting an alarm absolute by using an absolute time with a resolution of seconds

initialization of Basic Software modules

shall offer two targets for shutting down the ECU

ShutdownAllCores shall be called on the master core after synchronizing all cores

27 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

Startup1, for example, contained all BSW initialization before the OS was started and

<span id="page-26-0"></span>**7 Functional Specification**

needed and also configure them.

Mode Manager module [\[22\].](#page-14-1)

setting an EcuM Mode by BswM actions.

Chapter 1 introduced the new, more flexible approach to ECU state management.

However, this flexibility comes at the price of responsibility. There are no standard ECU modes, or states. The integrator of an ECU must decide which states are

When ECU Mode Handling is used, the standard states RUN and POST\_RUN are arbitrated by the RUN Request Protocol and propagated to the BswM. The system designer has to make sure that pre-conditions of respective states are met when

Note that neither the BSW nor SW-Cs will be able to rely on certain ECU modes or states, although previous versions of the BSW have largely not relied on them..

This document only specifies the functionality that remains in the ECU Manager

module. For a complete picture of ECU State Management, refer to the specifications of the other relevant modules, i.e., RTE and BSW Scheduler module [\[15\]](#page-14-0) and BSW

Refer to the [Guide to Mode Management](#page-14-2) [\[23\]](#page-14-2) for some example use cases for ECU

The ECU Manager module manages the state of wakeup sources in the same way as it has in the past. The APIs to set/clear/validate wakeup events remain the same –

It was always intended that wakeup source handling take place not only during wakeup but continuously, in parallel to all other EcuM activities. This functionality is

Previous versions of the ECU Manager Module specification have differentiated

ECU modes were longer-lasting periods of operational ECU activities that were visible to applications and provided orientation to them, i.e. starting up, shutting

The ECU Manager states were generally continuous sequences of ECU Manager Module operations terminated by waiting until external conditions were fulfilled.

terminated when the OS returned control to the ECU Manager module.

<span id="page-26-1"></span>now fully decoupled from the rest of ECU management via mode requests.

states and the interaction between the involved BSW modules.

with the notable difference that these APIs are Callbacks.

**7.1 Phases of the ECU Manager Module**

between ECU states and ECU modes.

down, going to sleep and waking up.

28 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

For the current Flexible ECU Manager there exist *States*, *Modes* and *Phases* which

Here the ECU state machine is implemented as general modes under the control of the BSW Mode Manager module. This creates a terminology problem as the old ECU *States* now become *Modes* that are visible through the RTE\_Mode port interface and

Because *Modes* as defined by the VFB and used in the RTE are only available in the

UP phase (where the ECU Manager is passive) the change of terminology from

Figure 2 shows an overview over the phases of the Flexible ECU Manager module. The STARTUP phase lasts until the mode management facilities are running. Basically the STARTUP phase consists of the minimal activities needed to start mode management: initializing low-level drivers, starting the OS and initializing the BSW Scheduler and the BSW Mode Manager modules. Similarly the SHUTDOWN phase is the reverse of the STARTUP phase is where mode management is de-

The UP phase consists of all states that are not highlighted. During that phase, the ECU goes from *State* to *State* and from *Mode* to *Mode*, as dictated by the Integrator-

The UP phase contains default Modes in case ECU Mode Handling is used. The transition between these Modes is done by cooperation between the ECU State

Note that the UP phase contains some former sleep states. The mode management facilities do not operate from the point where the OS Scheduler has been locked to prevent other tasks from running in sleep to the point where the MCU mode that puts the ECU to sleep has been exited. The ECU Manager module provides wakeup

Manager module and the BSW Mode Manager module.

are defined in [Definitions and Acronyms.](#page-12-0)

the old ECU *Modes* become *Phases*.

*Modes* to *Phases* got necessary.

initialized.

defined state machine.

handling support at this time.

SLEEP

WakeUpSources will be enabled

WakeUpSources will be disabled

GoSleep

Poll Halt

WakeUpRestart

29 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 1 – Phases of the ECU Manager**

SHUTDOWN

OffPreOs

OffPostOs

Reset if Shutdown Target is RESET

SchM and BswM deinitialized; OS will be shutdown

OFF

STARTUP

StartPreOs

StartPostOs

OS started

UP

BswM, Os and SchM initialized

> After Sleep the WakeupValidation is started if needed

30 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

The purpose of the STARTUP phase is to initialize the basic software modules to the point where Generic Mode Management facilities are operational. For more details

Essentially, the UP phase starts when the BSW Scheduler has started and

actions as well as triggering and disabling corresponding runnables.

BswM\_Init has been called. At that point, memory management is not initialized, there are no communication stacks, no SW-C support (RTE) and the SW-Cs have not started. Processing starts in a certain mode (the next one configured after Startup) with corresponding runnables, i.e. the BSW MainFunctions, and continues as an arbitrary combination of mode changes which cause the BswM to execute

From the ECU Manager Module perspective, the ECU is "up", however. The BSW Mode Manager Module then starts mode arbitration and all further BSW initialization,

starting the RTE and (implicitly) starting SW-Cs becomes code executed in the BswM's action lists or driven by mode-dependent scheduling, effectively under the

Initializing the NvM and calling NvM\_Readall therefore also becomes integration code. This means that the integrator is responsible for triggering the initialization of Com, DEM and FIM at the end of NvM\_ReadAll. The NvM will notify the BswM when

Note that the RTE can be started after NvM and COM have been initialized. Note also that the communication stack need not be fully initialized before COM can be

These changes initialize BSW modules as well as starting SW-Cs in arbitrary order until the ECU reaches full capacity and the changes continue to determine the ECU

Ultimately mode switches stop SW-Cs and de-initialize the BSW so that the Up

So, as far as the ECU Manager module is concerned, the BSW and SW-Cs run until

Refer to the [Guide to Mode Management](#page-14-2) [\[23\]](#page-14-2) for guidance on how to design modedriven ECU management and for configuring the BSW Mode Manager accordingly.

phase ends when the ECU reaches a state where it can be powered off.

they are ready for the ECU to be shut down or put to sleep.

<span id="page-29-0"></span>**7.1.1 STARTUP Phase**

**7.1.2 UP Phase**

control of the integrator.

NvM\_ReadAll has finished.

capabilities thereafter as well.

initialized.

<span id="page-29-1"></span>about the initialization see chapter *[7.3](#page-32-2)*.

31 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

Some ECU designs actually do require code execution to implement a SLEEP state (and the wakeup

capability). For these ECUs, the clock speed is typically dramatically reduced. These could be

**[SWS\_EcuM\_03022]**⌈The SHUTDOWN phase handles the controlled shutdown of basic software modules and finally results in the selected shutdown target OFF or

The ECU saves energy in the SLEEP phase. Typically, no code is executed but power is still supplied, and if configured accordingly, the ECU is wakeable in this

. The ECU Manager module provides a configurable set of (hardware) sleep modes which typically are a trade off between power consumption and time to restart

The ECU Manager module wakes the ECU up in response to intended or unintended

specifies a cooperative process between the driver which handles the wakeup source

The ECU enters the OFF state when it is powered down. The ECU may be wakeable in this state but only for wakeup sources with integrated power control. In any case

wakeup events. Since unintended wakeup events should be ignored, the ECU Manager module provides a protocol to validate wakeup events. The protocol

and the ECU Manager (see section [7.6.4](#page-56-1) [Activities in the WakeupValidation](#page-56-1) 

<span id="page-30-0"></span>**7.1.3 SHUTDOWN Phase**

<span id="page-30-1"></span>**7.1.4 SLEEP Phase**

state<sup>2</sup>

the ECU.

[Sequence\)](#page-56-1).

 2

<span id="page-30-2"></span>**7.1.5 OFF Phase**

the ECU must be startable (e.g. by reset events).

implemented with a small loop inside the SLEEP state.

RESET.⌋(SRS\_ModeMgm\_09072)

Can\_Init

Det\_Init

EthTrcv\_Init

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

Fr\_Init

GetCoreID

Icu\_Init

LinTrcv\_Init

Port\_Init

Wdg\_Init

Ocu\_Init

«mandatory»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

WdgM\_PerformReset

EthSwt\_Init

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

StartCore

GetEvent

32 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 2 – ECU Manager Module Relationships**

BswM\_EcuM\_CurrentWakeup BswM\_Init

<span id="page-31-0"></span>**7.2 Structural Description of the ECU Manager**

«realize»

«realize»

«realize»

«realize»

«realize»

«mandatory»

«mandatory»

«mandatory»

BswM\_Deinit

EcuM\_GetLastShutdownTarget

EcuM\_SelectShutdownTarget

«configurable»

«mandatory»

«mandatory»

«configurable»

«realize»

«realize»

«realize»

EcuM\_GetShutdownTarget

EcuM\_Types\_both

EcuM\_AL\_DriverInitBswM\_<x>

SchM\_Deinit

Dem\_PreInit

ComM\_EcuM\_WakeUpIndication

CanSM\_EcuMWakeUpValidation

GetResource

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

DisableAllInterrupts

«mandatory»

«mandatory»

«mandatory»

ComM\_EcuM\_PNCWakeUpIndication

StartOS

Mcu\_SetMode

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

Mcu\_GetResetReason

Dem\_Shutdown

SchM\_Init

EcuM\_flex\_Types

EcuM\_GoDownHaltPoll

EcuM\_SetState

EcuM\_StartCheckWakeup

EcuM\_EndCheckWakeup

Dem\_Init

Mcu\_Init

ReleaseResource

EnableAllInterrupts

ShutdownOS

Mcu\_PerformReset

«module» EcuM\_flex AUTOSAR CP Release 4.4.0

Adc\_Init

CanTrcv\_Init

Det\_ReportError

Eth\_Init

Fls\_Init

FrTrcv\_Init

Gpt\_Init

IoHwAb\_Init

Lin\_Init

Pwm\_Init

Spi\_Init

ShutdownAllCores

SetEvent

EthSwt\_SwitchInit

BswM\_EcuM\_RequestedState

33 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

Figure 2 illustrates the ECU Manager module's relationship to the interfaces of other BSW modules. In most cases, the ECU Manager module is simply responsible for

Some Basic Software driver modules are initialized, shut down and re-initialized upon

After the OS initialization, additional initialization steps are undertaken by the ECU Manager module before passing control to the BswM. The BswM hands execution control back to the ECU Manager module immediately before OS shutdown. Details

<span id="page-32-0"></span>with the ECU Manager module, which is explained in the following paragraphs.

**7.2.1 Standardized AUTOSAR Software Modules**

The OS is initialized and shut down by the ECU Manager.

are provided in the chapters *[7.3](#page-32-2)* [STARTUP a](#page-32-2)nd *[7.4](#page-42-1)* [SHUTDOWN .](#page-42-1)

SW-Components contain the AUTOSAR ECU's application code.

A SW-C interacts with the ECU Manager module using AUTOSAR ports.

See Chapter *[7.1.1](#page-29-0)* for an overview description of the STARTUP phase.

To be precise, "initialization" could also mean de-initialization.

wakeup by the ECU Manager module.

<span id="page-32-1"></span>**7.2.2 Software Components**

<span id="page-32-2"></span>**7.3 STARTUP Phase**

 3 . There are however some modules that have a functional relationship

initialization<sup>3</sup>

ref

EcuM\_StartupTwo()

ref

StartPostOS Sequence

StartPreOS Sequence

34 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**[SWS\_EcuM\_02411]**⌈[Table 1](#page-34-0) shows the activities in StartPreOS Sequence and the

order in which they shall be executed in [EcuM\\_Init](#page-102-0) (see SWS\_EcuM\_02811).

SWS\_EcuM\_02811) is called a minimal initialization of the MCU has taken place, so that a stack is set up and code can be executed, also that C initialization of variables

«module» Os

Boot Menu

Jump()

calls [EcuM\\_StartupTwo](#page-102-1) as its first action.

**7.3.2 Activities in StartPreOS Sequence**

<span id="page-33-0"></span>**7.3.1 Activities before [EcuM\\_Init](#page-102-0)**

<span id="page-33-1"></span>has been performed.

Set up stack()

Reset

Reset Vector() C Init Code «module»

ActivateTask()

StartupHook()

**Figure 3 – STARTUP Phase**

<span id="page-33-2"></span>[Figure 3](#page-33-2) shows the startup behavior of the ECU. When invoked through [EcuM\\_Init](#page-102-0), the ECU Manager module takes control of the ECU startup procedure. With the call to StartOS, the ECU Manager module temporarily relinquishes control. To regain control, the Integrator has to implement an OS task that is automatically started and

The ECU Manager module assumes that before [EcuM\\_Init](#page-102-0) (see

EcuM\_Init()

StartOS()

BSW Task (OS task or cyclic call)

AUTOSAR CP Release 4.4.0

EcuM

Initialization Activity Comment Opt.*<sup>4</sup>*

See [7.3.5](#page-40-0) [Driver Initialization](#page-40-0)

See [7.3.5](#page-40-0) [Driver Initialization](#page-40-0)

consistency check.

SWS\_EcuM\_02830)

Callout EcuM\_LoopDetection If Loop Detection is enabled, this callout is called on every startup.

<span id="page-34-1"></span>**[SWS\_EcuM\_02623]** ⌈The ECU Manager module shall remember the wakeup

*Rationale for* [SWS\\_EcuM\\_02623:](#page-34-1) The wakeup sources must be validated by the

SWS\_EcuM\_02811) function, the ECU Manager module shall perform the actions in

EcuM\_MainFunction (see section [7.6.4](#page-56-1) [Activities in the WakeupValidation](#page-56-1) 

source resulting from the reset reason translation (see table 1).⌋()

**[SWS\_EcuM\_02684]** ⌈When activated through the [EcuM\\_Init](#page-102-0) (see

the StartPreOS Sequence (see Table 1 – [StartPreOS Sequence\)](#page-34-0).⌋()

Start OS Start the AUTOSAR OS, see [SWS\\_EcuM\\_02603](#page-36-2) no

**Table 1 – StartPreOS Sequence**

Init block I

Get reset reason The reset reason is derived from a call to

module and all other BSW modules.

Init block 0

On ECUs with programmable interrupt priorities, these

This callout may only initialize BSW modules that do not use post-build configuration parameters. The callout may not only contain driver initialization but also any kind of pre-OS, low level initialization code.

This callout is expected to return a pointer to a fully initialized [EcuM\\_ConfigType](#page-95-3) structure containing the post-build configuration data for the ECU Manager

If check fails the [EcuM\\_ErrorHook](#page-120-2) is called. See *[7.3.4](#page-37-0)* [Checking Configuration Consistency](#page-37-0) for details on the

The callout may not only contain driver initialization but any kind of pre-OS, low level initialization code.

Mcu\_GetResetReason and the mapping defined via the EcuMWakeupSource configuration containers. See [8.5.1.2](#page-118-1) [EcuM\\_SetWakeupEvent](#page-118-1) and [8.3.5.3](#page-111-0)

See [SWS\\_EcuM\\_02181](#page-36-1) no

[EcuM\\_GetValidatedWakeupEvents](#page-111-0) (see

priorities must be set before the OS is started.

35 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<sup>4</sup> Optional activities can be switched on or off by configuration. See section [10.1](#page-173-1) [Common Containers](#page-173-1) 

StartPreOS Sequence

EcuM\_AL\_SetProgrammableI

[EcuM\\_DeterminePbConfigura](#page-122-0)

Check consistency of configuration data

[EcuM\\_AL\\_DriverInitOne](#page-122-1)

Select default shutdown

[and configuration parameters](#page-173-1) for details.

[EcuM\\_AL\\_DriverInitZero](#page-121-1)

Callout

nterrupts

Callout

Callout

Callout

target

[Sequence\)](#page-56-1).

<span id="page-34-0"></span>⌋()

[tion](#page-122-0)

AUTOSAR CP Release 4.4.0

yes

yes

no

no

yes

no

yes

«module» Mcu

Integration Code

«module» EcuM

EcuM\_ConfigType\*)

opt Configuration data inconsistent

EcuM\_DeterminePbConfiguration(const

data()

EcuM\_AL\_DriverInitZero()

Check consistency of configuration

EcuM\_ErrorHook(ECUM\_E\_CONFIGURATION\_DATA\_INCONSISTENT)

EcuM\_AL\_DriverInitOne()

Mcu\_GetResetReason(Mcu\_ResetType)

Mcu\_GetResetReason()

EcuM\_SelectShutdownTarget(Std\_ReturnType,

EcuM\_ShutdownTargetType, EcuM\_ShutdownModeType)

StartOS(ECUM\_DEFAULT\_APP\_MODE)

Map reset reason to wakeup

source()

EcuM\_LoopDetection()

<span id="page-35-0"></span>36 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 4 – StartPreOS Sequence**

Init Block I

This call never returns!

Init Block 0

AUTOSAR CP Release 4.4.0

«module» O s

37 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<sup>5</sup> Category II interrupts require a running OS while category I interrupts do not. AUTOSAR OS requires

<sup>6</sup> Optional activities can be switched on or off by configuration. See section [10.1](#page-173-1) [Common Containers](#page-173-1) 

The StartPreOS Sequence is intended to prepare the ECU to initialize the OS and should be kept as short as possible. Drivers should be initialised in the UP phase when possible and the callouts should also be kept short. Interrupts should not be used during this sequence. If interrupts have to be used, only category I interrupts

.

Initialization of drivers and hardware abstraction modules is not strictly defined by the ECU Manager. Two callouts [EcuM\\_AL\\_DriverInitZero](#page-121-1) (see SWS\_EcuM\_02905) and [EcuM\\_AL\\_DriverInitOne](#page-122-1) (see SWS\_EcuM\_02907) are provided to define the init blocks 0 and I. These blocks contain the initialization activities associated with the

MCU\_Init does not provide complete MCU initialization. Additionally, hardware dependent steps have to be executed and must be defined at system design time. These steps are supposed to be taken within the [EcuM\\_AL\\_DriverInitZero](#page-121-1) (see *[8.6.2.2](#page-121-1)* [EcuM\\_AL\\_DriverInitZero](#page-121-1)*,* SWS\_EcuM\_02905) or [EcuM\\_AL\\_DriverInitOne](#page-122-1) callouts (see *[8.6.2.4](#page-122-1)* [EcuM\\_AL\\_DriverInitOne](#page-122-1)*,* SWS\_EcuM\_02907). Details can be

[EcuM\\_GetValidatedWakeupEvents](#page-111-0) (see SWS\_EcuM\_02822) with the configured

<span id="page-36-2"></span>**[SWS\_EcuM\_02603]** ⌈The StartPreOS Sequence shall initialize all basic software

Initialization Activity Comment Opt.*<sup>6</sup>* Start BSW Scheduler no Init BSW Mode Manager no Init BSW Scheduler Initialize the semaphores for critical sections used by BSW

<span id="page-36-3"></span>Start Scheduler Timing Start periodical events for BSW/SWCs no **Table 2 – StartPostOS Sequence**

<span id="page-36-1"></span>**[SWS\_EcuM\_02181]** ⌈The ECU Manager module shall call [8.3.5.3](#page-111-0)

default shutdown target (see section *[7.7](#page-62-1)* [Shutdown Targets](#page-62-1) and EcuMDefaultShutdownTarget [ECUC\\_EcuM\\_00105](#page-177-1)).⌋()

modules

are allowed in the StartPreOS Sequence 1<sup>5</sup>

found in the [Specification of MCU Driver](#page-13-7) [\[10\].](#page-13-7)

modules that are needed to start the OS.⌋()

<span id="page-36-0"></span>**7.3.3 Activities in the StartPostOS Sequence**

each interrupt vector to be exclusively put into one category.

[and configuration parameters](#page-173-1) for details.

StartPreOS sequence.

StartPostOS Sequence

AUTOSAR CP Release 4.4.0

no

«module» BswM

38 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**[SWS\_EcuM\_02932]** ⌈When activated through the EcuM\_StartupTwo (see

StartPostOS Sequence (see Table 2 – [StartPostOS](#page-36-3) 

[Sequence\)](#page-36-3).⌋(SRS\_ModeMgm\_09113)

«module» EcuM

SWS\_EcuM\_02838) function, the ECU Manager module shall perform the actions in

«module» SchM

BswM\_Init(const BswM\_ConfigType \*)

**Figure 5 - StartPostOS Sequence**

**7.3.4.1 The Necessity for Checking Configuration Consistency in the ECU** 

In an AUTOSAR ECU several configuration parameters are set and put into the ECU at different times. Pre-compile parameters are set, inserted into the generated source code and compiled into object code. When the source code has been compiled, linktime parameters are set, compiled, and linked with the previously configured object code into an image that is put into the ECU. Finally, post-build parameters are set, compiled, linked, and put into the ECU at a different time. All these parameters must

SchM\_StartTiming(const SchM\_ConfigType\*)

<span id="page-37-1"></span><span id="page-37-0"></span>**7.3.4 Checking Configuration Consistency**

**Manager**

match to obtain a stable ECU.

SchM\_Init(const SchM\_ConfigType\*)

SchM\_Start()

**.obj Compiled RTE Code**

39 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Per BSW Module**

**.h BSW Configuration Header**

> **. h BSW Pre-Compile Parameters**

**. c BSW Link-Time Parameters**

**. c BSW Post-Build Parameters**

**.XML ECU Configuration Description**

**.XML BSW Pre-Compile Parameters**

**.XML BSW Link-Time Parameters**

**.XML BSW Post-Build Parameters**

code are exactly the same as

This also implies that:

**Generate BSW Configuration**

compiling the post-build parameters.

This can only be done at run-time.

scattered over the different BSW modules.

before initializing the first BSW module.⌋()

an unacceptable delay in the ECU startup process.

**Pre-Compile and Link-Time Part**

**Compile BSW Code**

**.h BSW Header**

**.c BSW Code**

> **.obj Compiled BSW Code**

**.obj Compiled BSW Link-Time Configuration**

**.obj Compiled BSW Post-Build Configuration**

**Post-Build Part**

**Compile BSW Link-Time Configuration**

**Compile BSW Post-Build Configuration**

**Figure 6 – BSW Configuration Steps**

the pre-compile and link-time parameter settings used when configuring and

*Explanation for* [SWS\\_EcuM\\_02796:](#page-38-0) The ECU Manager module checks the

<span id="page-38-0"></span>**[SWS\_EcuM\_02796]** ⌈The ECU Manager module shall not only check the

consistency once before initializing the first BSW module to avoid multiple checks

consistency of its own parameters but of all post-build configurable BSW modules

The ECU Manager Configuration Tool must compute a hash value over all precompile and link-time configuration parameters of all BSW modules and store the value in the link-time *ECUM\_CONFIGCONSISTENCY\_HASH* (see [ECUC\\_EcuM\\_00102\)](#page-175-2) configuration parameter*.* The hash value is necessary for two reasons. First, the precompile and link-time parameters are not accessible at run-time. Second, the check must be very efficient at run-time. Comparing hundreds of parameters would cause

The configuration tool can check the consistency of configuration time parameters itself. The compiler may detect parameter errors at compilation time and the linker may find additional errors at link time. Unfortunately, finding configuration errors in post-build parameters is very difficult. This can only be achieved by checking that the pre-compile and link-time parameter settings used when compiling the

AUTOSAR CP Release 4.4.0

**.obj Compiled SWC Code**

**Link BSW Modules, RTE, and SWCs**

> **Link Post-Build Configuration**

**.exe ECU Code Image**

**.exe ECU Post-Build Data Image**

40 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

To make the hash value independent of the order in which the parameters are written

Finally, a cryptographically strong hash function, e.g. MD5, can be run on the text file to produce the hash value. These hash functions produce completely different hash

The ECU Manager module Configuration Tool must in turn put the computed *ECUM\_CONFIGCONSISTENCY\_HASH* value into the field in the [EcuM\\_ConfigType](#page-95-3)

**[SWS\_EcuM\_02798]** ⌈The ECU Manager module shall check in [EcuM\\_Init](#page-102-0) (see

By computing hash values at configuration time and comparing them at run-time the EcuM code can be very efficient and is furthermore independent of a particular hash computation algorithm. This allows the use of complex hash computation algorithms,

Note that the same hash algorithm can be used to produce the value for the postbuild configuration identifier in the [EcuM\\_ConfigType](#page-95-3) structure. Then the hash algorithm is applied to the post-build parameters instead of the pre-compile and link-

**[SWS\_EcuM\_02799]** ⌈The hash computation algorithm used to compute a hash value over all pre-compile and link-time configuration parameters of all BSW modules shall always produce the same hash value for the same set of configuration data

Note: This chapter is not normative. It describes one possible way to compute hash

A simple CRC over the values of configuration parameters will not serve as a good hash algorithm. It only detects global changes, e.g. one parameter has changed from 1 to 2. But if another parameter changed from 2 to 1, the CRC might stay the same.

Additionally, not only the values of the configuration parameters but also their names must be taken into account in the hash algorithm. One possibility is to build a text file that contains the names of the configuration parameters and containers, separate them from the values using a delimiter, e.g. a colon, and putting each parameter as a

If there are multiple containers of the same type, each container name can be

into the text file, the lines in the file must now be sorted lexicographically.

regardless of the order of configuration parameters in the XML files.⌋()

structure which contains the root of all post-build configuration parameters.

SWS\_EcuM\_02811) that the field in the structure is equal to the value of

⌋*()*

*ECUM\_CONFIGCONSISTENCY\_HASH.*

time parameters.

values.

line into a text file.

e.g. cryptographically strong hash functions.

**7.3.4.2 Example Hash Computation Algorithm**

appended with a number, e.g. "\_0", "\_1" and so on.

values for slightly changed input files.

41 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

A driver's location in the initialization process depends strongly on its implementation

Drivers can be initialized by the ECU Manager module in Init Block 0 or Init Block 1 of the STARTUP phase or re-initialized in the EcuM\_AL\_DriverRestart callout of the WakeupRestart Sequence. Drivers can also be initialized or re-initialized by the

This chapter applies to those AUTOSAR Basic Software drivers, other than SchM and BswM, whose initialization and re-initialization is handled by the ECU Manager

<span id="page-40-2"></span>**[SWS\_EcuM\_02559]** ⌈The configuration of the ECU Manager module shall specify

EcuMDriverInitListZero [ECUC\\_EcuM\\_00114](#page-179-2) and EcuMDriverInitListOne

<span id="page-40-3"></span>**[SWS\_EcuM\_02730]** ⌈The ECU Manager module shall call each driver's init function with the parameters derived from the driver's EcuMModuleService configuration

**[SWS\_EcuM\_02947]** ⌈For re-initialization during WakeupRestart, the integrator shall integrate a restart block into the integration code for [EcuM\\_AL\\_DriverRestart](#page-130-0) (see

**[SWS\_EcuM\_02562]** ⌈EcuMDriverRestartList (see [ECUC\\_EcuM\\_00115\)](#page-179-3) may

contain drivers that serve as wakeup sources. [EcuM\\_AL\\_DriverRestart](#page-130-0) (see SWS\_EcuM\_02923) shall re-arm the trigger mechanism of these drivers' 'wakeup detected' callback (see Section [7.6.4](#page-56-1) [Activities in the WakeupRestart Sequence\)](#page-52-0).⌋()

<span id="page-40-1"></span>**[SWS\_EcuM\_02561]** ⌈The ECU Manager module shall initialize the drivers in

EcuMDriverRestartList in the same order as in the combined list of init block 0

*Hint for* [SWS\\_EcuM\\_02561:](#page-40-1) EcuMDriverRestartList will typically only contain a

[Table 3](#page-41-1) shows one possible (and recommended) sequence of activities for the Init Blocks 0 and I. Depending on hardware and software configuration, BSW modules

the order of initialization calls inside init block 0 and init block 1. (see

[ECUC\\_EcuM\\_00111\)](#page-178-1).⌋(SRS\_BSW\_00416,SRS\_ModeMgm\_09234)

container (see [ECUC\\_EcuM\\_00124\)](#page-181-1).⌋(SRS\_ModeMgm\_09234)

SWS\_EcuM\_02923) using the EcuMDriverRestartList (see

subset of the combined list of init block 0 and init block 1 drivers.

may be added or left out and other sequences may also be possible.

[ECUC\\_EcuM\\_00115\)](#page-179-3)⌋(SRS\_ModeMgm\_09234)

<span id="page-40-0"></span>**7.3.5 Driver Initialization**

and the target hardware design.

BswM during the UP phase.

module and not the BswM.

and init block 1.⌋()

Recommended Init Block

42 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

Init Activity Comment

Any drivers needed to access post-build configuration data

General Purpose Timer

Watchdog Manager

<span id="page-41-0"></span>**7.3.6 DET Initialization**

Default [Error Tracer](#page-14-4) for details.

before the DET is initialized.

[Sequence\)](#page-33-1).⌋()

default.⌋()

initialization is relevant to the system.

Diagnostic Event Manager Pre-Initialization

Default Error Tracer This should always be the first module to be initialized, so that

on OS features.

Watchdog Driver Internal watchdogs only, external ones may need SPI

**Table 3 - Driver Initialization Details, Sample Configuration**

The Default Error Tracer module is a BSW module which contains software used for debugging. The DET must be both initialized (by calling Det\_Init) and started (by calling Det\_Start) before becoming operational. Refer to [\[18\]](#page-14-4) [Specification of](#page-14-4) 

In production environments, the DET module must not be compiled in and in development environments, at least one module must use the DET before its

<span id="page-41-2"></span>**[SWS\_EcuM\_02783]** ⌈If at least one module is configured to track development errors, the ECU Manager module shall initialize the DET before all other drivers during the StartPreOS sequence (see Sectio[n7.3.2](#page-33-1) [Activities in StartPreOS](#page-33-1) 

*Rational for* [SWS\\_EcuM\\_02783:](#page-41-2) Other modules cannot report development errors

<span id="page-41-3"></span>**[SWS\_EcuM\_02634]** ⌈The ECU Manager module shall not start the DET by

<sup>7</sup> Drivers in Init Block 0 are listed in the *EcuMDriverInitListZero* configuration container. <sup>8</sup> Drivers in Init Block I are listed in the *EcuMDriverInitListOne* configuration container.

other modules can report development errors.

These drivers shall not depend on the post-build configuration or

Init Block 0<sup>7</sup>

Init Block I<sup>8</sup>

MCU Driver Port Driver

<span id="page-41-1"></span>ADC Driver ICU Driver PWM Driver OCU Driver

43 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 7 – SHUTDOWN Phase**

*Rationale for* [SWS\\_EcuM\\_02634:](#page-41-3) The system designer has to configure the point where DET is started, preferably into the [EcuM\\_AL\\_DriverInitOne](#page-122-1) callout (see SWS\_EcuM\_02907). The best point for starting DET depends on its implementation

The remaining BSW modules are initialized by the BSW Mode Manager, using a

**[SWS\_EcuM\_04110]**⌈ The configuration of the ECU Manager module shall specify

Refer to Section *[7.1.3](#page-30-0)* [SHUTDOWN Phase](#page-30-0) for an overview of the SHUTDOWN phase. EcuM\_GoDownHaltPoll with shutdown target RESET or OFF initiates the

ECU Manager module shall complete the shutdown and restart immediately

«module» EcuM

OffPreOS Sequence

OffPostOS Sequence

ref

ref

**[SWS\_EcuM\_02756]**⌈When a wakeup event occurs during the shutdown phase, the

«module» Integration Code

«module» O s

EcuM\_Shutdown()

ShutdownOS()

ShutdownHook()

configured function of the ECU Manager (EcuMDriverInitCalloutName ECUC\_EcuM\_00227) created from the configured list of init functions

the order of initialization calls inside the BSW initialization (see

(EcuMDriverInitListBswM [ECUC\\_EcuM\\_00226\)](#page-190-2).

<span id="page-42-1"></span>EcuMDriverInitListBswM [ECUC\\_EcuM\\_00226\)](#page-190-2).⌋ ()

and behavior.

<span id="page-42-0"></span>**7.3.7 BSW Initialization**

**7.4 SHUTDOWN Phase**

BswM

EcuM\_SelectShutdownTarget(Std\_ReturnType,

EcuM\_ShutdownTargetType, EcuM\_ShutdownModeType)

EcuM\_GoDownHaltPoll (Std\_ReturnType, uint16)

SHUTDOWN Phase.

thereafter.⌋()

44 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<sup>9</sup> Optional activities can be switched on or off by configuration. It shall be the system designers choice

if a module is compiled in or not for an ECU design. See chapter . See section [10.1](#page-173-1) [Common](#page-173-1) 

<span id="page-43-0"></span>**7.4.1 Activities in the OffPreOS Sequence**

Set RESET as shutdown target, if wakeup events are pending (default reset mode of

ShutdownOS function.⌋(SRS\_ModeMgm\_09104)

The OS calls the shutdown hook at the end of its shutdown.

*EcuMDefaultResetModeRef*  [\(ECUC\\_EcuM\\_00205\)](#page-177-2) will be used)

reset.⌋(SRS\_ModeMgm\_09104)

[Containers and configuration parameters](#page-173-1) for details.

⌋(SRS\_ModeMgm\_09127)

Shutdown Activity Comment Opt.*<sup>9</sup>* De-init BSW Mode Manager no De-init BSW Scheduler no Check for pending wakeup events Purpose is to detect wakeup events

ShutdownOS Last operation in this OS task no

**[SWS\_EcuM\_02952]** ⌈As its last activity, the ECU Manager module shall call the

**[SWS\_EcuM\_02953]** ⌈The shutdown hook shall call [EcuM\\_Shutdown](#page-103-1) (see SWS\_EcuM\_02812) to terminate the shutdown process. [EcuM\\_Shutdown\(](#page-103-1)see

SWS\_EcuM\_02812) shall not return but switch off the ECU or issue a

**Table 4 – OffPreOS Sequence**

startup

that occurred during shutdown

This action shall only be carried out when pending wakeup events were detected to allow an immediate

[SWS\_EcuM\_03021] ⌈ OffPreOS Sequence

AUTOSAR CP Release 4.4.0

no

no

«module» SchM

«module» BswM

Integration Code

BswM\_Deinit()

SchM\_Deinit()

EcuM\_SelectShutdownTarget(Std\_ReturnType,

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

EcuM\_ShutdownTargetType, EcuM\_ShutdownModeType)

ShutdownOS()

**Figure 8 – OffPreOS Sequence**

The OffPostOS sequence implements the final steps to reach the shutdown target after the OS has been shut down. [EcuM\\_Shutdown](#page-103-1) (see SWS\_EcuM\_02812)

The shutdown target can be either ECUM\_SHUTDOWN\_TARGET\_RESET or ECUM\_SHUTDOWN\_TARGET\_OFF, whereby the specific reset modality is determined by the reset mode. See section [7.7](#page-62-1) [Shutdown Targets](#page-62-1) for details.

45 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

«module» EcuM

EcuM\_OnGoOffOne()

opt Pending wakeup events?

initiates the sequence.

OffPostOS Sequence

<span id="page-44-1"></span><span id="page-44-0"></span>**7.4.2 Activities in the OffPostOS Sequence**

AUTOSAR CP Release 4.4.0

«module» O s

Depends on the selected shutdown

target (RESET or OFF)

46 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<sup>10</sup> Optional activities can be switched on or off by configuration. It shall be the system designers choice

if a module is compiled in or not for an ECU design. See chapter. See section [10.1](#page-173-1) [Common](#page-173-1) 

Shutdown Activity Comment Opt.*<sup>10</sup>* Callout EcuM\_OnGoOffTwo no

**Table 5 – OffPostOS Sequence**

«module» Integration Code

EcuM\_OnGoOffTwo()

EcuM\_AL\_SwitchOff()

**Figure 9 – OffPostOS Sequence**

**[SWS\_EcuM\_04075]** ⌈When the shutdown target is OFF, the ECU Manager module shall call the [EcuM\\_AL\\_SwitchOff](#page-124-0) callout. See section *[8.6.3.3](#page-124-0)* [EcuM\\_AL\\_SwitchOff](#page-124-0)

<span id="page-45-1"></span>**[SWS\_EcuM\_04074]** ⌈When the shutdown target is RESET, the ECU Manager module shall call the [EcuM\\_AL\\_Reset](#page-125-1) callout. See section [8.6.3.4](#page-125-1) [EcuM\\_AL\\_Reset](#page-125-1)

Refer to Section *[7.1.4](#page-30-1)* [SLEEP Phase](#page-30-1) for an overview of the SLEEP phase. EcuM\_GoDownHaltPoll with shutdown target SLEEP initiate the SLEEP phase.

EcuM\_AL\_Reset(EcuM\_ResetType)

Callout [EcuM\\_AL\\_Reset](#page-125-1) or Callout

EcuM

alt Shutdown Target

[Reset]

[Off]

(SWS\_EcuM\_04065) for details.⌋()

(SWS\_EcuM\_02920) for details.⌋()

[Containers and configuration parameters](#page-173-1) for details.

<span id="page-45-0"></span>**7.5 SLEEP Phase**

[EcuM\\_AL\\_SwitchOff](#page-124-0)

AUTOSAR CP Release 4.4.0

no

47 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 10 – SLEEP Phase**

Another module, presumably the BswM, although it could be an SW-C as well, must

ensure that an appropriate ECUM\_STATE\_SLEEP shutdown target has been

selected before calling EcuM\_GoDownHaltPoll.

EcuM\_GoDownHaltPoll with shutdown target SLEEP initiate two control streams, depending on the sleep mode selected (EcuMSleepModeSuspend parameter), that differ structurally in the mechanisms used to realize sleep. They share the sequences

ref

[EcuM\_GoDownHaltPoll called]

ref

[EcuM\_GoDownHaltPoll called]

ref

ref

alt

EcuM\_GoDownHaltPoll (Std\_ReturnType, uint16) «module» EcuM

GoSleep Sequence

Halt Sequence

Polling Sequence

WakeupRestart Sequence

for preparing for and recovering from sleep, however.

EcuM\_SelectShutdownTarget(Std\_ReturnType,

EcuM\_ShutdownTargetType, EcuM\_ShutdownModeType)

«module» BswM

48 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**[SWS\_EcuM\_02960]** ⌈The ECU Manager module shall execute the Halt Sequence in sleep modes that halt the microcontroller. In these sleep modes the ECU Manager

<span id="page-47-0"></span>**7.5.1 Activities in the GoSleep Sequence**

mode.⌋(SRS\_ModeMgm\_09100)

transparent to the OS.⌋()

«module» EcuM

<span id="page-47-1"></span>during GoSleep.⌋()

**7.5.2 Activities in the Halt Sequence**

module does not execute any code.⌋()

In the GoSleep sequence the ECU Manager module configures hardware for the

**[SWS\_EcuM\_02389]** ⌈To set the wakeup sources up for the next sleep mode, the ECU Manager module shall execute the [EcuM\\_EnableWakeupSources](#page-125-2) callout (see

**[SWS\_EcuM\_02951]** ⌈In contrast to the SHUTDOWN phase, the ECU Manager module shall not shut down the OS when entering the SLEEP phase. The sleep mode, i.e. combination of the EcuM SLEEP phase and the Mcu Mode, shall be

Integration Code «module»

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

**Figure 11 – GoSleep Sequence**

<span id="page-47-2"></span>**[SWS\_EcuM\_03010]** ⌈When operating on a multicore ECU ECUM shall reserve a dedicated resource (RES\_AUTOSAR\_ECUM) for each core, which is allocated

:BswM

upcoming sleep phase and sets the ECU up for the next wakeup event.

EcuMWakeupSourceMask (see [ECUC\\_EcuM\\_00152\)](#page-182-0) for the target sleep

[SWS\\_EcuM\\_02546\)](#page-126-0) for each wakeup source that is configured in

BswM\_EcuM\_CurrentWakeup(sources, ECUM\_WKSTATUS\_NONE)

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

AUTOSAR CP Release 4.4.0

«module» Os

49 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<span id="page-48-0"></span>**[SWS\_EcuM\_02863]** ⌈The ECU Manager module shall invoke the

choose an adequate checksum algorithm to perform the check.

processor returns from halt.

[EcuM\\_GenerateRamHash](#page-126-1) (see SWS\_EcuM\_02919) callout before halting the

microcontroller the EcuM\_CheckRamHash (see SWS\_EcuM\_02921) callout after the

In case of applied multi core and existence of "slave" EcuM(s) this check should be executed on the "master" EcuM only. The "master" EcuM generates the hash out of all data that lie within its reach. Private data of "slave" EcuMs are out of scope.⌋()

*Rationale for* [SWS\\_EcuM\\_02863](#page-48-0) : Ram memory may become corrupted when an ECU is held in sleep mode for a long time. The RAM memory's integrity should therefore be checked to prevent unforeseen behavior. The system designer may

Integration Code «module»

«module» Wakeup Source

ECU Returns to Halt (Execution continues with the interrupt above)

«module» Mcu

HALT

<Module>\_CheckWakeup()

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

«module» Os

«module» EcuM

EcuM\_GenerateRamHash()

opt RAM check failed

alt AlarmClock Service Present

[EcuM\_AlarmClock only pending event AND Alarm not expired]

DisableAllInterrupts()

EnableAllInterrupts()

EcuM\_CheckRamHash(uint8)

EcuM\_GenerateRamHash()

EcuM\_ErrorHook(uint16)

Mcu\_SetMode (Mcu\_ModeType)

Mcu\_SetMode()

Activate PLL()

Mcu\_SetMode (Mcu\_ModeType)

DisableAllInterrupts()

alt Validation Needed

[Yes]

[No]

<span id="page-49-0"></span>50 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 12 – Halt Sequence**

This call never returns!

BswM\_EcuM\_CurrentWakeup(sources. ECUM\_WKSTATUS\_PENDING)

BswM\_EcuM\_CurrentWakeup(sources, ECUM\_WKSTATUS\_VALIDATED)

AUTOSAR CP Release 4.4.0

«Peripheral» Wakeup Source

Interrupt()

Return from interrupt()

:BswM

51 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**[SWS\_EcuM\_02961]** ⌈The ECU Manager module shall invoke the

<span id="page-50-0"></span>place a RAM integrity check.⌋()

wakeup event is reported.⌋()

execute code.⌋()

**7.5.3 Activities in the Poll Sequence**

[EcuM\\_GenerateRamHash](#page-126-1) (see SWS\_EcuM\_02919) where the system designer can

**[SWS\_EcuM\_02962]** ⌈The ECU Manager module shall execute the Poll Sequence in

EcuM\_SleepActivity() and EcuM\_CheckWakeup() in a blocking loop until a pending

sleep modes that reduce the power consumption of the microcontroller but still

**[SWS\_EcuM\_03020]** ⌈In the Poll sequence the EcuM shall call the callouts

«module» Wakeup Source

Additional Confidition to Loop: While (AlarmClockService Present AND EcuM\_AlarmClock only pending event AND Alarm not expired)

52 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**[SWS\_EcuM\_02963]** ⌈If a wakeup event (e.g. toggling a wakeup line, communication on a CAN bus etc.) occurs while the ECU is in Halt or Poll, then the ECU Manager

**Figure 13 - Poll Sequence**

«module» EcuM

loop WHILE no pending/validated wakeup events

EcuM\_SleepActivity()

DisableAllInterrupts()

EnableAllInterrupts()

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

Mcu\_SetMode(Mcu\_ModeType)

loop FOR all wakeup sources that need polling

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

opt Wakeup detected

alt Validation Needed

<span id="page-51-1"></span><span id="page-51-0"></span>**7.5.4 Leaving Halt or Poll**

[Yes]

[No]

Integration Code «module»

«module» Os

Mcu

<Module>\_CheckWakeup()

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

BswM\_EcuM\_CurrentWakeup(sources. ECUM\_WKSTATUS\_PENDING)

BswM\_EcuM\_CurrentWakeup(sources. ECUM\_WKSTATUS\_VALIDATED)

module shall regain control and exit the SLEEP phase by executing the

AUTOSAR CP Release 4.4.0

«module» :BswM

53 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

WakeupRestart sequence (see section [7.5.5](#page-52-0) [Activities in the WakeupRestart](#page-52-0) 

An ISR may be invoked to handle the wakeup event, but this depends on the

**[SWS\_EcuM\_04001]** ⌈If irregular events (a hardware reset or a power cycle) occur while the ECU is in Halt or Poll, the ECU Manager module shall restart the ECU in

Wakeup Activity Comment Opt.

are possible.

configuration parameter EcuMNormalMcuModeRef

leave the others armed so that later wakeups

Restore MCU normal mode Selected MCU mode is configured in the

Callout [EcuM\\_AL\\_DriverRestart](#page-130-0) Initialize drivers that need restarting

The ECU Manager module invokes the [EcuM\\_AL\\_DriverRestart](#page-130-0) (see

an example), which in turn must call the [EcuM\\_SetWakeupEvent](#page-118-1) (see

function call. The driver must thus be re-armed to fire the callback again.

<span id="page-52-1"></span>**[SWS\_EcuM\_02539]** ⌈If the ECU Manager module has a list of wakeup source candidates when the WakeupRestart Sequence has finished, the ECU Manager

on driver initialization refer to section [7.3.5](#page-40-0) [Driver Initialization.](#page-40-0)

Callout [EcuM\\_DisableWakeupSources](#page-130-1) Disable currently pending wakeup source but

Unlock Scheduler From this point on, all other tasks may run again. **Table 6 - WakeupRestart Activities**

SWS\_EcuM\_02923) callout which is intended for re-initializing drivers. Among

During re-initialization, a driver must check if one of its assigned wakeup sources was the reason for the previous wakeup. If this test is true, the driver must invoke its 'wakeup detected' callback (see the [Specification of CAN Transceiver Driver](#page-14-5) [\[19\]](#page-14-5) for

others, drivers with wakeup sources typically require re-initialization. For more details

The driver implementation should only invoke the wakeup callback once. Thereafter it should not invoke the wakeup callback again until it has been re-armed by an explicit

hardware and the driver implementation. ⌋()

<span id="page-52-0"></span>**7.5.5 Activities in the WakeupRestart Sequence**

Get the pending wakeup sources

SWS\_EcuM\_02826) function.

<sup>11</sup> Rows marked with × are conditional.

[Sequence\)](#page-52-0).

the STARTUP phase.⌋()

WakeupRestart*<sup>11</sup>*

⌋*()*

«module» Mcu

54 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

 To check if wakeup sources have woken up and to initiate wakeup validation, if necessary (see [7.6.4](#page-56-1) [Activities in the WakeupValidation Sequence\)](#page-56-1)

In the UP Phase, the EcuM\_MainFunction is executed regularly and it has three

**WakeupRestart Sequence**

module shall validate these wakeup source candidates in EcuM\_MainFunction.

Mcu\_SetMode(Mcu\_ModeType)

«module» Os

See *section [7.6.4](#page-56-1)* [Activities in the WakeupValidation Sequence](#page-56-1)*.*

Integration Code

DisableAllInterrupts()

EnableAllInterrupts()

EcuM\_AL\_DriverRestart()

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

**[SWS\_EcuM\_04066]** ⌈

«module» EcuM

<span id="page-53-0"></span>⌋*()*

**7.6 UP Phase**

major functions:

AUTOSAR CP Release 4.4.0

**Figure 14 –**

55 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

To update the Alarm Clock timer

<span id="page-54-0"></span>**7.6.1 Alarm Clock Handling**

update the Alarm Clock Timer⌋()

**[SWS\_EcuM\_04091]** ⌈

⌋(SRS\_ModeMgm\_09136)

**States Description**

<span id="page-54-1"></span>**7.6.2 Wakeup Source State Handling**

Arbitrate RUN and POST\_RUN requests and releases.

**[SWS\_EcuM\_04002]** ⌈When the Alarm Clock service is present (see

decoupled from the rest of ECU management via mode requests.

NONE No wakeup event was detected or has been cleared. PENDING A wakeup event was detected but not yet validated. VALIDATED A wakeup event was detected and succesfully validated.

EXPIRED A wakeup event was detected but validation failed.

[Figure 15](#page-55-0) illustrates the relationship between the wakeup source states and the conditions functions that evoke state changes. The two super-states Disabled and

Validation are only shown here for clarification and better understandability.

The wakeup sources can be in the following states:

See section [7.8.2.1](#page-66-1) [EcuM Clock Time in the UP Phase](#page-66-1) for implementation details.

EcuMAlarmClockPresent [ECUC\\_EcuM\\_00199\)](#page-186-0) the EcuM\_MainFunction shall

Wakeup source are not only handled during wakeup but continuously, in parallel to all other EcuM activities. This functionality runs in the EcuM\_MainFunction fully

ECUM\_WKSTATUS\_EXPIRED entry / BswM\_EcuM\_CurrentWakeup(sources, EXPIRED)

entry / EcuM\_StopWakeupSources()

Timer Expired

EcuM\_SetWakeupEvent(sources)

[With Validation]

56 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

wakeup events have gone back to NONE or EXPIRED, the BswM prepares the BSW

ECUM\_WKSTATUS\_NONE

ECUM\_WKSTATUS\_PENDING entry / BswM\_EcuM\_CurrentWakeup(sources, PENDING)

EcuM\_ClearWakeupEvent(sources)

**Figure 15 - Wakeup Source States**

<span id="page-55-0"></span>**[SWS\_EcuM\_04003]** ⌈When an ECU Manager action causes the state of a wakeup source to change, the ECU Manager module shall issue a mode request to the BswM

When the ECU Manager module is in the UP phase, wakeup events do not usually

however. The ECU Manager module then executes the WakeupRestart Sequence

correctly to the wakeup events, as the reaction depends fully on the current ECU (not

to change the wakeup source's mode to the new the wakeup source state.⌋()

trigger state changes. They trigger the end of the Halt and Poll Sub-Phases,

It is up to the integrator to configure rules in the BswM so that the ECU reacts

If the wakeup source is valid, the BswM returns the ECU to its RUN state. If all

For the communication of these wakeup source states the type EcuM\_WakeupStatusType (see SWS\_ECUM\_04041) is used.

for SLEEP or OFF again and invokes EcuM\_GoDownHaltPoll.

automatically and returns thereafter to the UP phase.

entry / EcuM\_StartWakeupSources() do / exec. wakeup validation seq.

EcuM\_ValidateWakeupEvent()

ECUM\_WKSTATUS\_VALIDATED entry / BswM\_EcuM\_CurrentWakeup(sources, VALIDATED)

EcuM\_SetWakeupEvent(sources)

[No Validation]

entry / ComM\_EcuM\_WakeUpIndication()

ECU Management) state.

entry / BswM\_EcuM\_CurrentWakeup(sources, NONE)

Power On / Initial

57 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

Since wakeup events can be generated unintentionally (e.g. EVM spike on CAN line),

Summarizing: every pending event is validated independently (if configured) and the EcuM publishes the result as a mode request to the BswM, which in turn can trigger

The EcuM manager module offers the following interfaces to ascertain the state of

and manipulates the state of the wakeup sources through the following interfaces

The ECU Manager module can manage up to 32 wakeup sources. The state of the wakeup sources is typically represented at the EcuM interfaces named above by means of an [EcuM\\_WakeupSourceType](#page-97-0) bitmask where the individual wakeup sources correspond to a fixed bit position. There are 5 predefined bit positions and

On the one hand, the ECU Manager module manages the modes of each wakeup source. On the other hand, the ECU Manager module presupposes that there are "internal variables" (i.e. [EcuM\\_WakeupSourceType](#page-97-0) instances) that track which wakeup sources are in a particular state (especially NONE (i.e. cleared), PENDING,

Whether these "internal variables" are indeed implemented is therefore of secondary

VALIDATED and EXPIRED). The ECU Manager module uses these "internal variables" in the respective interface definitions to define the semantics of the

<span id="page-56-1"></span>importance. They are simply used to explain the semantics of the interfaces.

it is necessary to validate wakeups before the ECU resumes full operation.

the rest can be assigned by configuration. See section [8.2.4](#page-97-0)

**7.6.4 Activities in the WakeupValidation Sequence**

state changes in the EcuM.

those wakeup sources:

<span id="page-56-0"></span>**7.6.3 Internal Representation of Wakeup States**

 [EcuM\\_GetPendingWakeupEvents](#page-110-1) [EcuM\\_GetValidatedWakeupEvents](#page-111-0) [EcuM\\_GetExpiredWakeupEvents](#page-112-1)

 [EcuM\\_ClearWakeupEvent](#page-111-1) [EcuM\\_SetWakeupEvent](#page-118-1) [EcuM\\_ValidateWakeupEvent](#page-119-0)

 [EcuM\\_DisableWakeupSources](#page-130-1) [EcuM\\_EnableWakeupSources](#page-125-2) [EcuM\\_StartWakeupSources](#page-132-1) [EcuM\\_StopWakeupSources](#page-133-1)

[EcuM\\_WakeupSourceType](#page-97-0) for details.

interface.

[EcuM\\_CheckWakeup](#page-118-2)

58 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<sup>12</sup> Actually, the first code to be executed may be an ISR, e.g. a wakeup ISR. However, this is specific

The validation mechanism is the same for all wakeup sources. When a wakeup event occurs, the ECU is woken up from its SLEEP state and execution resumes within the MCU\_SetMode service of the MCU driver<sup>12</sup>. When the WakeupRestart Sequence has finished, the ECU Manager module will have a list of pending wakeup events to be validated (see [SWS\\_EcuM\\_02539\)](#page-52-1). The ECU Manager module then releases the BSW Scheduler and all BSW MainFunctions; most notably in this case, the EcuM

*Implementation hint:* Since SchM will be running at the end of the StartPostOS and WakeupRestart sequences, there is the possibility that the EcuM\_MainFunction will initiate validation for a source whose stack has not yet been initialized. The integrator should configure appropriate modes which indicate that the stack is not available and

MainFunction can resume processing.

to hardware and/or driver implementation.

disable the EcuM\_MainFunction accordingly (see [\[15\]\)](#page-14-0).

BswM

«module» ComM

«module» Wakeup Source

NetworkHandleType)

Integration Code «module»

CanSM\_StartWakeupSource(Std\_ReturnType,

59 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

CanSM\_StopWakeupSource(Std\_ReturnType,

NetworkHandleType)

**Figure 16 – The WakeupValidation Sequence**

<span id="page-58-2"></span><span id="page-58-1"></span>**[SWS\_EcuM\_02566]** ⌈The ECU Manager module shall only invoke wakeup validation on those wakeup sources where it is required by configuration. If the

SWS\_EcuM\_02826) shall also imply a call to [EcuM\\_ValidateWakeupEvent](#page-119-0) (see

<span id="page-58-0"></span>**[SWS\_EcuM\_02565]** ⌈The ECU Manager module shall start a validation timeout for each pending wakeup event that should be validated. The timeout shall be event-

validation protocol is not configured (see EcuMValidationTimeout [ECUC\\_EcuM\\_00150\)](#page-183-1), then a call to [EcuM\\_SetWakeupEvent](#page-118-1) (see

specific (see EcuMValidationTimeout [ECUC\\_EcuM\\_00150\)](#page-183-1).⌋()

«module» EcuM

opt Wakeup validated

opt No wakeup event was validated

SWS\_EcuM\_02829).⌋()

EcuM\_StopWakeupSources(EcuM\_WakeupSourceType)

loop WHILE no wakeup event has been validated AND timeout not expired

Start validation timeout()

EcuM\_CheckValidation(EcuM\_WakeupSourceType)

EcuM\_StartWakeupSources(EcuM\_WakeupSourceType)

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

EcuM\_ValidateWakeupEvent(EcuM\_WakeupSourceType)

ComM\_EcuM\_WakeUpIndication(NetworkHandleType)

<Module>\_CheckValidation()

ComM\_EcuM\_PNCWakeUpIndication(PNCHandleType)

BswM\_EcuM\_CurrentWakeup(Source, ECUM\_WKSTATUS\_VALIDATED)

BswM\_EcuM\_CurrentWakeup(Source, ECUM\_WKSTATUS\_EXPIRED)

AUTOSAR CP Release 4.4.0

«module» CanSM

60 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

When a wakeup event occurs, the corresponding driver shall notify the ECU Manager

 After exiting the Halt or Poll sequences. In this scenario, the ECU Manager module invokes [EcuM\\_AL\\_DriverRestart](#page-130-0) (see SWS\_EcuM\_02923) to re-

*Implementation hint for* [SWS\\_EcuM\\_02565:](#page-58-0) It is sufficient for an implementation to provide only one timer, which is prolonged to the largest timeout when new wakeup

**[SWS\_EcuM\_04081]**⌈When the validation timeout expires for a pending wakeup event, the EcuM\_MainFunction sets (OR-operation) set the bit in the internal expired wakeup events variable (see section [7.6.3](#page-56-0) [Internal Representation of](#page-56-0) 

**[SWS\_EcuM\_04082**] ⌈When the validation timeout expires for a pending wakeup event, the EcuM\_MainFunction shall invoke BswM\_EcuM\_CurrentWakeup with an [EcuM\\_WakeupSourceType](#page-97-0) bitmask parameter with the bit corresponding to the wakeup event set and state value parameter set to ECUM\_WKSTATUS\_EXPIRED.⌋()

The BswM will be configured to monitor the wakeup validation through mode switch requests coming from the EcuM as the wakeup sources are validated or the timers

validation then the BswM shall consider wakeup validation to have failed. If at least one of the pending events is validated then the entire validation shall have passed.

expire. If the last validation timeout (see [SWS\\_EcuM\\_02565\)](#page-58-0) expires without

Pending events are validated with a call of [EcuM\\_ValidateWakeupEvent](#page-119-0) (see SWS\_EcuM\_02829). This call must be placed in the driver or the consuming stack

on top of the driver (e.g. the handler). The best place to put this depends on

hardware and software design. See also section [7.6.4.4](#page-60-0) [Requirements for Drivers](#page-60-0) 

If a wakeup occurs on a communication channel, the corresponding bus transceiver driver must notify the ECU Manager module by invoking [EcuM\\_SetWakeupEvent](#page-118-1) (see SWS\_EcuM\_02826) function. Requirements for this notification are described in

**[SWS\_EcuM\_02479]** ⌈The ECU Manager module shall execute the Wakeup Validation Protocol upon the [EcuM\\_SetWakeupEvent](#page-118-1) (see SWS\_EcuM\_02826) function call according to *[7.6.4.2](#page-59-0)* [Interaction of Wakeup Sources and the ECU](#page-59-0) 

The ECU Manager module shall treat all wakeup sources in the same way. The

module of the wakeup. The most likely modalities for this notification are:

<span id="page-59-0"></span>**7.6.4.2 Interaction of Wakeup Sources and the ECU Manager**

events are reported.

[Wakeup States\)](#page-56-0).⌋()

[with Wakeup Sources](#page-60-0) .

**7.6.4.1 Wakeup of Communication Channels**

section *[5.2](#page-16-4)* [Peripherals with Wakeup Capability.](#page-16-4)

[Manager](#page-59-0) later in this chapter.⌋()

procedure shall be as follows:

61 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

The driver must invoke [EcuM\\_SetWakeupEvent](#page-118-1) (see SWS\_EcuM\_02826) once when the wakeup event is detected and supply a [EcuM\\_WakeupSourceType](#page-97-0)

initialize of the relevant drivers, which in turn get a chance to scan their

autonomously for wakeup events; either by polling or by waiting for an

**[SWS\_EcuM\_02975]** ⌈If a wakeup event requires validation then the ECU Manager

**[SWS\_EcuM\_02496]** ⌈If the wakeup event is validated (either immediately or by the wakeup validation protocol), the ECU Manager module shall make the information

If the wakeup source is actually in sleep mode, the driver must scan

**[SWS\_EcuM\_02976]** ⌈If a wakeup event does not require validation, the ECU Manager module shall issue a mode switch request to set the event's mode to

[EcuM\\_GetValidatedWakeupEvents](#page-111-0) (see SWS\_EcuM\_02830) function.⌋()

wakeup validation timeout timer or one timer per wakeup source.⌋()

If only one timer is used, the following approach is proposed:

should prolong the validation timeout of that wakeup source.

<span id="page-60-0"></span>**7.6.4.4 Requirements for Drivers with Wakeup Sources**

**[SWS\_EcuM\_04004]** ⌈The ECU Manager Module shall either provide a single

**[SWS\_EcuM\_02709]** ⌈The ECU Manager module shall start the wakeup validation timeout timer when [EcuM\\_SetWakeupEvent](#page-118-1) (see SWS\_EcuM\_02826) is called.⌋()

**[SWS\_EcuM\_02710]** ⌈[EcuM\\_ValidateWakeupEvent](#page-119-0) shall stop the wakeup validation

**[SWS\_EcuM\_02712]** ⌈If [EcuM\\_SetWakeupEvent](#page-118-1) (see SWS\_EcuM\_02826) is called

subsequently for the same wakeup source, the ECU Manager module shall not

If [EcuM\\_SetWakeupEvent](#page-118-1) (see SWS\_EcuM\_02826) is called for a wakeup source that did not yet fire during the same wakeup cycle then the ECU Manager module

Wakeup timeouts are defined by configuration (see [ECUC\\_EcuM\\_00148\)](#page-183-2)*.*

hardware e.g. for pending wakeup interrupts.

that it is a source of the current ECU wakeup through the

module shall invoke the validation protocol⌋()

ECUM\_WKSTATUS\_VALIDATED.⌋()

<span id="page-60-1"></span>**7.6.4.3 Wakeup Validation Timeout**

The following requirements apply:

timeout timer (see SWS\_EcuM\_02829).⌋()

restart the wakeup validation timeout.⌋()

interrupt.

62 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

parameter identifying the source of the wakeup (see [SWS\\_EcuM\\_02165,](#page-97-2)

prior to driver initialization, both from Halt/Poll or from OFF.⌋()

<span id="page-61-0"></span>**7.6.5 Requirements for Wakeup Validation**

This requirement only applies if hardware provides these capabilities.

Validation is done by calling the [EcuM\\_ValidateWakeupEvent](#page-119-0) (see

Mcu driver, then the EcuM set a wakeup event for default wakeup source

The driver should enable the callback invocation in its initialization function.

[ECUC\\_EcuM\\_00151\)](#page-184-0).

handler, or a manager.

starts or wakes up.

⌋()

the following wakeup sources:

 ECUM\_WKSOURCE\_POWER ECUM\_WKSOURCE\_RESET

 ECUM\_WKSOURCE\_INTERNAL\_RESET ECUM\_WKSOURCE\_INTERNAL\_WDG ECUM\_WKSOURCE\_EXTERNAL\_WDG.

SWS\_EcuM\_02829) function.

ECUM\_WKSOURCE\_RESET instead.⌋()

<span id="page-61-1"></span>**7.6.6 Wakeup Sources and Reset Reason**

[SWS\\_EcuM\\_02166\)](#page-97-3) as specified in the configuration (see EcuMWakeupSourceId,

**[SWS\_EcuM\_02572]** ⌈The ECU Manager module shall detect wakeups that occurr

The driver must provide an API to configure the wakeup source for the SLEEP state, to enable or disable the wakeup source, and to put the related peripherals to sleep.

If the wakeup source requires validation, this may be done by any but only by one appropriate module of the basic software. This may be a driver, an interface, a

**[SWS\_EcuM\_02601]** ⌈If the EcuM cannot determine the reset reason returned by the

The ECU Manager module API only provides one type [\(EcuM\\_WakeupSourceType](#page-97-0), see *[8.2.4](#page-97-0)* [EcuM\\_WakeupSourceType\)](#page-97-0), which can describe all reasons why the ECU

**[SWS\_EcuM\_02625]** ⌈The ECU Manager module shall never invoke validation for

63 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<sup>13</sup> The OFF state requires the capability of the ECU to switch off itself. This is not granted for all

<span id="page-62-0"></span>**7.6.7 Wakeup Sources with Integrated Power Control**

importance.

consider the following topics:

**7.7 Shutdown Targets**

are shutdown targets:

 Off<sup>13</sup> Sleep Reset

hardware designs.

SLEEP can be realized by a system chip which controls the MCU's power supply. Typical examples are CAN transceivers with integrated power supplies which switch

The consequence is that SLEEP looks like OFF to the ECU Manager module on this

The practical impact is that a passive wakeup on CAN looks like a power on reset to the ECU. Hence, the ECU will continue with the STARTUP sequence after a wakeup event. Wakeup validation is required nonetheless and the system designer must

 The CAN transceiver is initialized during one of the driver initialization blocks (under BswM control by default). This is configured or generated code, i.e.

 The CAN transceiver driver API provides functions to find out if it was the CAN transceiver which started the ECU due to a passive wakeup. It is the system designer's responsibility to check the CAN transceiver for wakeup reasons and pass this information on to the ECU Manager module by using the

power off at application request and switch power on upon CAN activity.

code which is under control of the system designer.

[EcuM\\_SetWakeupEvent](#page-118-1) (see SWS\_EcuM\_02826) and

<span id="page-62-1"></span>The CAN transceiver only serves as an example.

[EcuM\\_ClearWakeupEvent](#page-111-1) (see SWS\_EcuM\_02828) functions.

"Shutdown Targets" is a descriptive term for all states ECU where no code is

Note that the time at which a shutdown target is or can be determined is not necessarily the start of the shutdown. Since the BswM now controls most ECU resources, it will determine the time at which the shutdown target should be set and will set it, either directly or indirectly. The BswM must therefore ensure that, for

executed. They are called shutdown targets because they are the destination states where the state machine will drive to when the UP phase is left. The following states

These principles can be applied to all wakeup sources with integrated power control.

type of hardware. This distinction is rather philosophical and not of practical

64 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**[SWS\_EcuM\_04005]** ⌈The ECU Manager module shall define a configurable set of

reset modes (see *EcuMResetMode* [ECUC\\_EcuM\\_00172](#page-191-2) and section [8.2.7](#page-98-1)

example, the shutdown target must be changed from its default to ECUM\_STATE\_SLEEP before calling EcuM\_GoDownHaltPoll.

In previous versions of the ECU Manager module, sleep targets were treated

There are also various modalities for performing a reset which are controlled, or

The ECU Manager module offers a facility to manage these reset modalities by to tracking the time and cause of previous resets. The various reset modalities will be

Refer to section [8.3.4](#page-106-0) [Shutdown Managementf](#page-106-0)or the shutdown management facility's

**[SWS\_EcuM\_02188]** ⌈No wakeup event shall be missed in the SLEEP phase. The Halt or Poll Sequences shall not be entered if a wakeup event has occurred in the

**[SWS\_EcuM\_02957]** ⌈The ECU Manager module may define a configurable set of sleep modes (see *EcuMSleepMode* [ECUC\\_EcuM\\_00131\)](#page-181-2) where each mode itself is

**[SWS\_EcuM\_02958]** ⌈The ECU Manager module shall allow mapping the MCU sleep modes to ECU sleep modes and hence allow them to be addressed as

<span id="page-63-1"></span>⌈The ShutdownTarget Sleep shall put the all cores into sleep.⌋()

accessible through the MCU driver as so-called MCU modes (see [\[10\]\)](#page-13-7).

treated as reset modes, using the same mode facitlities as sleep.

triggered, by different modules: Mcu\_PerformReset WdgM\_PerformReset

interface definitions.

GoSleep sequence.⌋()

a shutdown target.⌋()

shutdown targets.⌋()

**[SWS\_EcuM\_04092]**

**7.7.2 Reset**

<span id="page-63-0"></span>**7.7.1 Sleep**

Toggle I/O Pin via DIO / SPI

specially, as the sleep modes realized in the ECU depended on the capabilities of the ECU. These sleep modes depend on hardware and differ typically in clock settings or other low power features provided by the hardware. These different features are

65 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

Compared to other timing/wakeup mechanisms that could be implemented using general ECU Manager module facilities, the Alarm Clock service will not initiate the

[EcuM\\_ResetType](#page-98-1) SWS\_EcuM\_04044), where each mode itself is a shutdown target.

**[SWS\_EcuM\_04006]** ⌈The ECU Manager module shall allow defining aliases for

**[SWS\_EcuM\_04007]** ⌈The ECU Manager module shall define a configurable set of reset causes (see *EcuMShutdownCause* [ECUC\\_EcuM\\_00175](#page-193-2) and section [8.2.8](#page-99-0) [EcuM\\_ShutdownCauseType](#page-99-0) SWS\_EcuM\_04045). The set shall minimally contain

**[SWS\_EcuM\_04008]** ⌈The ECU Manager Module shall offer facilities (see section

The ECU Manager module provides an optional persistent clock service which

Generally, this service will be realized with timers in the ECU that can induce wakeups. In some cases, external devices can also use a regular interrupt line to periodically wake the ECU up, however. Whatever the mechanism used, the service

remains "active" even during sleep. It thus guarantees that an ECU will be woken up at a certain time in the future (assuming that the hardware does not fail) and provides clock services for long-term activities (i.e. measured in hours to days, even years).

The ECU Manager module maintains a master alarm clock whose value determines the time at which the ECU will be woken up. Moreover the ECU manager manages an internal clock, the EcuM clock, which is used to compare with the master alarm.

Note that the alarm wakeup mechanisms are only relevant to the SLEEP phase. SW-Cs and BSW modules can set and retrieve alarm values during the UP phase (and

only during the UP phase), which will be respected during the SLEEP phase,

The set will minimally contain targets for

Toggle I/O Pin via DIO / SPI⌋()

reset targets (See EcuM180\_Conf).⌋()

 WdgM detected a failure DCM requests shutdownI

Record a shutdown cause

uses one wakeup source privately.

Get a set of recent shutdown causes⌋()

and the time of the reset.⌋()

<span id="page-64-0"></span>**7.8 Alarm Clock**

however.

ECU state machine entered a shutdown state

[8.3.4](#page-106-0) [Shutdown Management\)](#page-106-0) to BSW modules and SW-Cs to

 Mcu\_PerformReset WdgM\_PerformReset

targets for

WakeupRestart Sequence until the timer expires. When the ECU Module detects that its timer has caused a wakeup event, it increments its timer and returns immediately

EcuMAlarmClockPresent [ECUC\\_EcuM\\_00199\)](#page-186-0) the EcuM Manager module shall

maintain an EcuM clock whose time shall be the time in seconds since battery

**[SWS\_EcuM\_04086]** ⌈The EcuM clock shall track time in the UP and SLEEP

**[SWS\_EcuM\_04087]** ⌈Hardware permitting, the EcuM clock time shall not be reset

**[SWS\_EcuM\_04088]** ⌈There shall be one and only one wakeup source assigned to

SW-Cs and BSW modules can each maintain an alarm clock (user alarm clock). Each user alarm clock (see EcuMAlarmClock [ECUC\\_EcuM\\_00184\)](#page-189-1) is associated with an EcuMUser (see [ECUC\\_EcuM\\_00195\)](#page-189-2) which identifies the respective SW-C

**[SWS\_EcuM\_04070]** ⌈Each EcuM User shall have at most one user alarm clock.⌋()

**[SWS\_EcuM\_04071]** ⌈An EcuM User shall not be able to set the value of another

**[SWS\_EcuM\_04072]** ⌈The ECU Manager module shall set always the master alarm

This means as well that when an EcuM User issues an abort on its alarm clock and that user alarm clock determines the current master alarm clock value, the ECU Manager module shall set the master alarm clock value to the next earliest user

<span id="page-65-1"></span>**[SWS\_EcuM\_04073]** ⌈Only authorized EcuM Users can set the EcuM clock time

*Rationale for* [SWS\\_EcuM\\_04073:](#page-65-1) Generally EcuM Users shall not be able to set the EcuM clock time. The EcuM clock time can be set to an arbitrary time to allow testing

clock value to the value of the earliest user alarm clock value.⌋()

(see [ECUC\\_EcuM\\_00197,](#page-192-1) a user list in [ECUC\\_EcuM\\_00168](#page-185-2)⌋()

the EcuM Clock (see EcuMAlarmWakeupSource [ECUC\\_EcuM\\_00200\)](#page-187-1).⌋()

to sleep unless the clock time has exceeded the alarm time.

connect.⌋()

phases.⌋()

by an ECU reset.⌋()

or BSW module.

user's alarm clock.⌋()

alarm clock value.

alarms that take days to expire.

<span id="page-65-0"></span>**7.8.1 Alarm Clocks and Users**

<span id="page-65-2"></span>**[SWS\_EcuM\_04069]** ⌈When the Alarm Clock service is present (see

66 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

67 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**[SWS\_EcuM\_04089]** ⌈If the underlying hardware mechanism is tick based, the

The EcuM\_MainFunction increments the EcuM clock during the UP Phase. It uses standard OS mechanisms (alarms / counters) to derive its time. Note the difference in granularity between the counters and EcuM time, which is measured in seconds

There are two alternatives to increment the EcuM clock during sleep depending on

Within the Halt Sequence (see [7.5.2](#page-47-1) [Activities in the Halt Sequence\)](#page-47-1) the GPT Driver

wakeup channel using the Gpt\_EnableWakeup API. Preferably the Gpt\_StartTimer API will be set to 1 sec but if this value is not reachable the EcuM will need to be woken up more often to accumulate several timer wakeups until 1 sec has been

Within the Poll Sequence (see [7.5.3](#page-50-0) [Activities in the Poll Sequence\)](#page-50-0) the EcuM clock can be periodically updated during the EcuM\_SleepActivity function using the [EcuM\\_SetClock](#page-115-0) function, assuming a notion of time is still available. The clock must

Manager module must evaluate if the master alarm has expired. If so the BswM will

**[SWS\_EcuM\_04009]** ⌈When leaving the Sleep state the ECU Manager Module will abort any active user alarm clock and the master alarm clock. This means that both

**[SWS\_EcuM\_04010]** ⌈User alarms and the master alarm shall be cancelled during the StartPreOS Sequence, in the WakeupRestart Sequence and the OffPreOS

In both situations after the clock has been incremented during Sleep the ECU

clock induced and wakeups due to other events will result in clearing all

must be put in to a GPT\_MODE\_SLEEP to only configure those timer channels required for the time base. It also requires the GPT to enable the timer based

which sleep mode was selected (EcuMSleepModeSuspend parameter)

only be incremented when 1 sec of time has been accumulated.

initiate a full startup or set the ECU in Sleep again.

alarms.⌋(SRS\_ModeMgm\_09187)

Sequence.⌋(SRS\_ModeMgm\_09188)

<span id="page-66-0"></span>**7.8.2 EcuM Clock Time**

[\(SWS\\_EcuM\\_04069\)](#page-65-2).

ECUM shall "correct" the time accordingly⌋()

<span id="page-66-1"></span>**7.8.2.1 EcuM Clock Time in the UP Phase**

**7.8.2.2 EcuM Clock Time in the Sleep Phase**

accumulated to increment the clock value.

68 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

Manager's behavior has to differ on the different cores. This can be accomplished by

**Figure 17: Partitions inside an ECU**

<span id="page-67-1"></span>In a multi core architecture the EcuM has to be distributed in a way, that one instance

There is one designated master core in which the boot loader starts the master EcuM

Each EcuM now starts the core local OS and all core local BswMs (in every partition

via EcuM\_init. The master EcuM starts some drivers, determines the Post Build

configuration and starts all remaining cores with all their satellite EcuMs.

If the same image of EcuM is executed on every core of the ECU, the ECU

<span id="page-67-0"></span>**7.9 MultiCore**

than one core.

per core exists.

resides exactly one BswM).

An example is shown in [Figure 17.](#page-67-1)

per core.

The distribution of BSW modules onto different partitions was introduced.

A partition can be seen as an independent section that is mapped on one core. So every core (both in single and in multi core architectures) contains at least one but also can contain arbitrary numbers of partitions. But no partition can span over more

The BSW modules can be distributed over different partitions and therefore over different cores. Some BSW modules as the BswM have to be included into every partition. Other modules like the OS or the EcuM have be included into one partition

69 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

This section discusses the general mechanisms with which BSW can communicate over cores. It presupposed general knowledge of the SchM, which is described and

the ECU Manager by testing first whether it is on a master or a slave core and act

The ECU Manager module supports the same phases on a MultiCore ECU as are available on conventional ECUs (i.e. STARTUP, UP, SHUTDOWN and SLEEP).

If safety mechanisms are used, The ECU State Manager has to run with full trust

This section uses previous ECU Manager terms for various ECU states, notably Run/PostRun. With flexible ECU management, the system integrator determines the ECU's states' names and semantics. Methods to ensure a de-initialization phase must be upheld, however. The names used here are therefore not normative.

There is one explicit master core. Which core the master core is, is determined by the boot loader. The EcuM of the master core gets started as first BSW module and

When these are started, it initializes together with each satellite EcuM the core local

On every slave core, one satellite EcuM has to run. If a core contains more than one

appropriately.

<span id="page-68-0"></span>**7.9.1 Master Core**

OS and BswM.

<span id="page-68-1"></span>**7.9.2 Slave Core**

specified in the RTE.

performs initialization actions.

Then is starts all other cores with all other EcuMs.

partition, only on EcuM per core has to exist.

<span id="page-68-2"></span>**7.9.3 Master Core – Slave Core Signalling**

level.

70 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

The Operating System provides a basic mechanism for synchronizing the starts of the operating systems on the master and slave cores. The Scheduler Manager provides basic mechanisms for communication of BSW modules across partition boundaries. One BSW Mode Manager per core is responsible for starting and

Refer to the Guide to Mode Management [23] for a more complete description of the solution approaches and for a discussion of the considerations in choosing between

Before calling ShutdownAllCores, the "master" ECU Manager Module must start the shutdown of all "slave" ECU Manager Modules and has to wait until all modules have de-initialized the BSW modules for which they are responsible and successfully

Therefore the master ECU Manager Module sets a shutdown flag which can be read by all slave modules. The EcuM activates afterwards tasks for every configured slave

core. The slave modules read the flag inside the main routine and shutdown if requested. The task name is "EcuM\_SlaveCore<X>\_Task", where X is a number. The task need to be configured by the integrator. The number of tasks which need to be activated can be calculated by counting the instances of EcuMPartitionRef minus

Example: Three instances of EcuMPartitionRef are configured. Then during call of EcuM\_GoDownHaltPoll() "EcuM\_SlaveCore1\_Task" and "EcuM\_SlaveCore2\_Task"

The Operating System extends the OSEK SetEvent function across cores. A task on one core can wait for an event set on another core. Figure 18 illustrates how this applies to the problem of synchronizing the cores before calling ShutdownAllCores

functions accept a bitmask which can be used to indicate shutdown-readiness on the individual slave cores. Each SetEvent call from a "slave" ECU Manager module will stop the "master" ECU Manager module's wait. The "master" ECU Manager module must therefore track the state of the individual slave cores and set the wait until all

The WaitEvent() function can be replaced by a GetEvent() loop if the caller already

would be started. The slave modules read the flag inside the main routine and

(whereby the de-initialization details have been omitted). The Set/WaitEvent

one, because one EcuMFlexPartionRef is used for the master.

**7.9.3.2 Example for Shutdown Synchronization**

**7.9.3.1 BSW Level**

stopping the RTE.

them.

shutdown.

shutdown if requested.

cores have registered their readiness.

has taken a resource or spinlock.

«module» Slave n: EcuM

BSW De-Initialization on

SetEvent(TaskId, Mask)

Slave Core

Master Core Slave Core n

«module» Master: McOs

EcuM\_MainFunction()

«module» Master: EcuM

Set a shutdown flag which can be read by all EcuMs of all slave

cores

alt loop until all cores done

BSW De-Initialization on Master Core

[resource or spinlock already taken]

GetEvent(Mask)

ShutdownAllCores(StatusType)

WaitEvent(Mask)

Unset the shutdown flag

<span id="page-70-0"></span>**7.9.4 UP Phase**

processes the wakeup event.

«module» :BswM

uint16)

EcuM\_GoDownHaltPoll(Std\_ReturnType,

71 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

From the hardware perspective, it is possible that wakeup interrupts could occur on

all cores. Then the whole ECU gets woken up and the EcuM running on that

**Figure 18: Master / Slave Core Shutdown Synchronization (this is an example)**

AUTOSAR CP Release 4.4.0

«module» :McOs

72 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**[SWS\_EcuM\_04011]** ⌈ The EcuM\_MainFunction shall run in all EcuM instances.⌋()

As in the single-core case, the BswM (as configured by the integrator) has the responsibility for controlling ECU resources, establishing that the local core can be powered down or halted as well as de-initializing the appropriate applications and

BSW before handing control over to the EcuM of its core.

startup routines, which call EcuM\_Init on their core.

before executing the first tasks on each core.

core local BswMs are initialized by each EcuM.

local BswMs on the master and all slave cores.⌋()

One BswM on every partition has to start the RTE for that core.

wakeup events of its core.⌋()

<span id="page-71-0"></span>**7.9.5 STARTUP Phase**

BswMs.

on every core.⌋()

**[SWS\_EcuM\_04012]** ⌈ Each instance of the ECU Manager module shall process the

The ECU Manager module functions nearly identically on all cores. That is, as for the single-core case, the ECU Manager module performs the steps specified for Startup; most importantly starting the OS, initializing the SchM and starting the core local

The master EcuM activates all slave cores after calling InitBlock 1 and doing the reset / wakeup housekeeping. After being activated, the slave cores execute their

After each EcuM has called StartOs on its core, the OS synchronizes the cores before executing the core-individual startup hooks and synchronizes the cores again

StartPostOS is executed on each core and the SchM is initialized on each core. All

**[SWS\_EcuM\_04093]** ⌈The ECU Manager module shall start the SchM and the OS

**[SWS\_EcuM\_04014]** ⌈The ECU Manager module shall call BswM\_Init for all core

«module» O s

McOs

«module» Mcu

GetCoreID(CoreIdType)

Integration Code «module»

73 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 19 -Master Core StartPreOS Sequence**

StartOS(ECUM\_DEFAULT\_APP\_MODE)

StartCore(CoreIdType, StatusType\*)

Init Block I

This call never returns!

Init Block 0

**7.9.5.1 Master Core STARTUP**

opt Configuration data inconsistent

EcuM\_DeterminePbConfiguration(const

data()

EcuM\_AL\_DriverInitZero()

Check consistency of configuration

EcuM\_ErrorHook(ECUM\_E\_CONFIGURATION\_DATA\_INCONSISTENT)

EcuM\_AL\_DriverInitOne()

Map reset reason to wakeup

source()

EcuM\_LoopDetection()

Mcu\_GetResetReason(Mcu\_ResetType)

Mcu\_GetResetReason()

EcuM\_SelectShutdownTarget(Std\_ReturnType,

EcuM\_ShutdownTargetType, EcuM\_ShutdownModeType)

loop FOR all configured cores

⌋()

**[SWS\_EcuM\_04015]**⌈

«module» EcuM

EcuM\_ConfigType\*)

«module» BswM

74 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 21 - Slave Core StartPreOS Sequence**

GetCoreID(CoreIdType)

StartOS(ECUM\_DEFAULT\_APP\_MODE)

**Figure 20 - Master Core StartPostOS Sequence**

«module» Os

«module» McOs

**[SWS\_EcuM\_04016]**⌈

⌋()

«module» EcuM

loop over every BswM running in this core

**7.9.5.2 Slave Core STARTUP**

«module» EcuM

**[SWS\_EcuM\_04017]**⌈

SchM\_Start()

SchM\_StartTiming(const SchM\_ConfigType\*)

SchM\_Init(const SchM\_ConfigType\*)

«module» SchM

GetCoreID(CoreIdType)

BswM\_Init(const BswM\_ConfigType \*)

AUTOSAR CP Release 4.4.0

«module» McOs

«module» BswM

75 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 22 - Slave Core StartPostOS Sequence**

Individual core shutdown (i.e. while the rest of the ECU continues to run) is currently

ShutdownAllCores rather than somehow calling ShutdownOS on the individual cores.

Since the master core could issue the ShutdownAllCores before all slave cores are finished processing, the cores must be synchronized before entering SHUTDOWN.

When the ECU shall be shut down, the master ECU Manager module calls

The ShutdownAllCores stops the OS on all cores and stops all cores as well.

⌋()

<span id="page-74-0"></span>⌋()

**7.9.6 SHUTDOWN Phase**

**[SWS\_EcuM\_04018]**⌈

«module» EcuM

loop over every BswM running in this core

SchM\_Init(const SchM\_ConfigType\*)

SchM\_StartTiming()

not supported. All cores are shut down simultaneously.

SchM\_Start()

«module» SchM

BswM\_Init(const BswM\_ConfigType \*)

GetCoreID(CoreIdType)

AUTOSAR CP Release 4.4.0

«module» McOs

76 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

The BswM (which is distributed over all partitions) ascertains that the ECU should be shut down and synchronizes with each BwsM in the ECU. All BswMs induce deinitialization of all the partition's BSWs, SWCs and CDDs and send appropriate

For a shutdown of the ECU, the BswM (which lies in the same partition of the master EcuM) ultimately calls GoOff on the master core which distributes that request to all slave cores. The "master" EcuM de-initializes the BswM, and the SchM. The EcuMs on the slave cores de-initialize their SchM and BswM and then send a signal to indicate that the core is ready for ShutdownOS (again, see section section 7.9.3

The master EcuM waits for the signal from each slave core EcuM and then initiates shutdown as usual on the master core (the master EcuM calls ShutdownAllCores,

signals to the other BswMs to indicate their readiness to shut down.

Master Core – Slave Core Signalling for details).

**7.9.6.1 Master Core SHUTDOWN**

**[SWS\_EcuM\_04019]**⌈

and the ECU is put to bed with the global shutdown hook)

«module» SchM

«module» BswM

GetCoreID(CoreIdType)

Integration Code

BswM\_Deinit()

SchM\_Deinit()

EcuM\_SelectShutdownTarget(Std\_ReturnType,

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

EcuM\_ShutdownTargetType, EcuM\_ShutdownModeType)

WaitEvent(Mask)

ShutdownAllCores(StatusType)

77 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 23 - Master Core OffPreOS Sequence**

«module» EcuM

opt Pending wakeup events?

loop FOR all configured cores

Unset the shutdown flag

loop over every BswM running in this core

EcuM\_OnGoOffOne()

AUTOSAR CP Release 4.4.0

«module» McOs

«module» McOs

78 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

⌋()

⌋()

**[SWS\_EcuM\_04020]**⌈

«module» Integration Code

EcuM\_AL\_SwitchOff()

EcuM\_AL\_Reset(EcuM\_ResetType)

EcuM\_OnGoOffTwo()

GetCoreID(CoreIdType)

**Figure 24 - Master Core OffPostOS Sequence**

EcuM

alt Shutdown Target

[Reset]

[Off]

«module» :SchM

> «module» McOs

79 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 26 - Slave Core OffPostOS Sequence**

SetEvent(TaskId, Mask)

**Figure 25 - Slave Core OffPreOS Sequence**

Integration Code

GetCoreID(CoreIdType)

**7.9.6.2 Slave Core SHUTDOWN**

loop over every BswM running in this core

EcuM\_OnGoOffOne()

Integration Code «module»

SchM\_Deinit()

EcuM\_OnGoOffTwo()

BswM\_Deinit()

«module» EcuM

BswM

GetCoreID(CoreIdType)

**[SWS\_EcuM\_04021]**⌈

«module» EcuM

⌋()

**[SWS\_EcuM\_04022]**⌈

AUTOSAR CP Release 4.4.0

«module» McOs

80 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

⌋()

<span id="page-79-0"></span>**7.9.7 SLEEP Phase**

entering GoHalt.

GoOff.

When the shutdown target Sleep is requested, all cores are put to sleep

are local to a core in the OS, neither the scheduler nor the RTE must be

simultaneously. The MCU must issue a halt for each core. As task timing and priority

synchronized after a halt. Because the master core could issue the MCU halt before all slave cores are finished processing, the cores must be synchronized before

The BswMs ascertain that sleep should be initiated and distribute an appropriate ECU mode to each core. The BSWs, SWCs and CDDs on the slave cores must be

If the ECU is put to sleep, the "halt"s must be synchronized so that all slave cores are halted before the master core computes the checksum. The ECU Manager module on the master core uses the same "signal" mechanism as for synchronizing cores on

Similarly, the ECU Manager module on the master core must validate the checksum

informed by their partition local BswM, de-initialize appropriately and send

appropriate mode requests to the BswM to indicate their readiness.

before releasing the slave cores from the "halt" state

**7.9.7.1 Master Core SLEEP**

**[SWS\_EcuM\_04023]**⌈

Integration Code «module»

GetCoreID(CoreIdType)

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

**Figure 27 - Master Core GoSleep Sequence**

BswM\_EcuM\_CurrentWakeup(sources, ECUM\_WKSTATUS\_NONE)

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

:BswM

81 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

«module» EcuM

⌋()

**[SWS\_EcuM\_04024]**⌈

AUTOSAR CP Release 4.4.0

«module» Os

82 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 28 - Master Core Halt Sequence**

⌋(SRS\_ModeMgm\_09239)

«module» Wakeup Source

Additional Confidition to Loop: While (AlarmClockService Present AND EcuM\_AlarmClock only pending event AND Alarm not expired)

83 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 29 - Master Core Poll Sequence**

**[SWS\_EcuM\_04025]**⌈

loop WHILE no pending wakeup events

opt Wakeup detected

alt [Yes]

[No]

⌋()

loop FOR all wakeup sources that need polling

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

Signal SlaveCores to continue()

**[SWS\_EcuM\_04026]**⌈

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

EcuM\_SleepActivity()

Integration Code «module»

Mcu\_SetMode (Mcu\_ModeType)

DisableAllInterrupts()

EnableAllInterrupts()

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

BswM\_EcuM\_CurrentWakeup(sources, ECUM\_WKSTATUS\_PENDING)

BswMEcuM\_CurrentWakeup(sources, ECUM\_WKSTATUS\_VALIDATED)

<Module>\_CheckWakeup()

«module» Os

Mcu

«module» EcuM

AUTOSAR CP Release 4.4.0

«module» :BswM

«module» O s

Integration Code

DisableAllInterrupts()

EnableAllInterrupts()

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

EcuM\_AL\_DriverRestart()

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

Mcu\_SetMode(Mcu\_ModeType)

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

«module» EcuM

⌋()

**7.9.7.2 Slave Core SLEEP [SWS\_EcuM\_04027]**⌈

84 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 30 - Master Core WakeupRestart Sequence**

AUTOSAR CP Release 4.4.0

«module» Mcu

«module» :BswM

Integration Code

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

**Figure 31 - Slave Core GoSleep Sequence**

GetCoreID(CoreIdType)

85 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

«module» EcuM

⌋()

AUTOSAR CP Release 4.4.0

«module» Os

86 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 32 - Slave Core Halt Sequence**

**[SWS\_EcuM\_04028]**⌈

⌋()

**[SWS\_EcuM\_04029]**⌈

87 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 33 - Slave Core Poll Sequence**

⌋()

**[SWS\_EcuM\_04030]**⌈

«module» Os

Integration Code

DisableAllInterrupts()

EnableAllInterrupts()

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

Mcu\_SetMode(Mcu\_ModeType)

**Figure 34 - Slave Core WakeupRestart Sequence**

**[SWS\_EcuM\_03018]** ⌈The definition of the internal behavior of the the ECU Manager

module shall be as follows. This detailed description is only needed for the

// Runnable entities of the EcuStateManager

symbol "EcuM\_GetShutdownTarget" canbeInvokedConcurrently = TRUE

symbol "EcuM\_SelectShutdownTarget" canbeInvokedConcurrently = TRUE

symbol "EcuM\_GetLastShutdownTarget"

RunnableEntity SelectShutdownTarget

RunnableEntity GetLastShutdownTarget

RunnableEntity GetShutdownTarget

«module» EcuM

<span id="page-87-0"></span>**7.9.8 Runnables and Entry points**

**7.9.8.1 Internal behavior**

configuration of the local RTE.

InternalBehavior EcuStateManager {

⌋()

88 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

«module» Mcu

89 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

canbeInvokedConcurrently = TRUE

symbol "EcuM\_GetShutdownCause" canbeInvokedConcurrently = TRUE

symbol "EcuM\_SelectBootTarget" canbeInvokedConcurrently = TRUE

symbol "EcuM\_SetRelWakeupAlarm" canbeInvokedConcurrently = TRUE

symbol "EcuM\_SetAbsWakeupAlarm" canbeInvokedConcurrently = TRUE

symbol "EcuM\_AbortWakeupAlarm" canbeInvokedConcurrently = TRUE

symbol "EcuM\_GetCurrentTime" canbeInvokedConcurrently = TRUE

symbol "EcuM\_GetWakeupTime" canbeInvokedConcurrently = TRUE

canbeInvokedConcurrently = TRUE

canbeInvokedConcurrently = TRUE

canbeInvokedConcurrently = TRUE

symbol "EcuM\_RequestPOST\_RUN" canbeInvokedConcurrently = TRUE

symbol "EcuM\_ReleasePOST\_RUN" canbeInvokedConcurrently = TRUE

SR000.RequestPOSTRUN -> RequestPOSTRUN SR000.ReleasePOSTRUN -> RequestPOSTRUN

SRnnn.RequestPOSTRUN -> RequestPOSTRUN SRnnn.ReleasePOSTRUN -> RequestPOSTRUN

// Port present for each user. There are NU users

PortArgument {port=SR000, value.type=EcuM\_UserType,

PortArgument {port=SRnnn, value.type=EcuM\_UserType,

symbol "EcuM\_SetClock"

symbol "EcuM\_RequestRUN"

symbol "EcuM\_ReleaseRUN"

symbol "EcuM\_GetBootTarget" canbeInvokedConcurrently = TRUE

symbol "EcuM\_SelectShutdownCause" canbeInvokedConcurrently = TRUE

RunnableEntity SelectShutdownCause

RunnableEntity GetShutdownCause

RunnableEntity SelectBootTarget

RunnableEntity SetRelWakeupAlarm

RunnableEntity SetAbsWakeupAlarm

RunnableEntity AbortWakeupAlarm

RunnableEntity GetCurrentTime

RunnableEntity GetWakeupTime

RunnableEntity SetClock

RunnableEntity RequestRUN

RunnableEntity ReleaseRUN

RunnableEntity RequestPOSTRUN

RunnableEntity ReleasePOSTRUN

SR000.RequestRUN -> RequestRUN SR000.ReleaseRUN -> ReleaseRUN

value.value=EcuM\_User[0].User}

SRnnn.RequestRUN -> RequestRUN SRnnn.ReleaseRUN -> ReleaseRUN

value.value=EcuM\_User[nnn].User}

(...)

RunnableEntity GetBootTarget

90 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<span id="page-89-1"></span>[Figure 35](#page-89-1) illustrates the architectural components of ECU Mode Handling.

**Figure 35 - Architectural Components of ECU Mode Handling**

shutDownTarget.SelectShutdownTarget -> SelectShutdownTarget

shutDownTarget.GetLastShutdownTarget -> GetLastShutdownTarget shutDownTarget.SelectShutdownCause -> SelectShutdownCause

The ECU State Manager provides interfaces for SW-Cs to request and release the

EcuMFlex arbitrates the requests and releases made by SW-Cs and propagates the result to BswM. The cooperation between EcuM and BswM is necessary as only the BswM can decide when a transition to a different mode can be made. Due to the fact that the EcuM does not have an own state machine, the EcuM relies on the state

Furthermore it notifies the BswM about the current arbitration of all requests. And the BswM is notified when the RTE has executed all Runnables belonging to a certain

transitions made by BswM. Therefore the EcuM does not request a state.

shutDownTarget.GetShutdownTarget -> GetShutdownTarget

shutDownTarget.GetShutdownCause -> GetShutdownCause bootTarget.SelectBootTarget -> SelectBootTarget

alarmClock.SetRelWakeupAlarm-> SetRelWakeupAlarm alarmClock.SetAbsWakeupAlarm -> SetAbsWakeupAlarm alarmClock.AbortWakeupAlarm -> AbortWakeupAlarm alarmClock.GetCurrentTime -> GetCurrentTime alarmClock.GetWakeupTime -> GetWakeupTime

bootTarget.GetBootTarget -> GetBootTarget

alarmClock.SetClock -> SetClock

<span id="page-89-0"></span>**7.10EcuM Mode Handling**

modes RUN and POST\_RUN optionally.

};⌋()

mode.

91 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

requests are available and Shutdown Target is set to SLEEP.

SLEEP EcuM requests SLEEP Mode when no RUN and POST\_RUN

⌈ECU Mode Handling shall be applied when the container EcuModeHandling (see

⌈When the BswM sets a state of the EcuM by EcuM\_SetState(), the EcuM shall

⌈When the last RUN request has been released, ECU State Manager module shall request the state POST\_RUN from the BswM, using the API

If a SW-C needs post run activity during POST\_RUN (e.g. shutdown preparation), then it must request POST\_RUN before releasing the RUN request. Otherwise it is

⌈When the ECU State Manager is not in the state which is requested by a SWC, it shall inform BswM about requested states using the BswM\_EcuM\_RequestedState()

POST\_RUN state provides a post run phase for SW-C's and allows them to save

⌈When the last POST\_RUN request has been released, ECU State Manager module shall request the state SHUTDOWN from the BswM, using the API

*Hint: To prevent, that the mode machine instance of ECU Mode lags behind and the states EcuM and the RTE get out of phase, the EcuM can use acknowledgement* 

Note that EcuM only requests Modes from and to RUN and POST\_RUN, the SLEEP Mode has to be set by BswM, as the EcuM has no information about when this Mode

STARTUP Initial value. Set by Rte when Rte\_Start() has been called. RUN As soon as all necesseray BSW modules are inistialized,

POST\_RUN EcuM requests POST\_RUN, when no RUN requests are

SHUTDOWN EcuM requests SHUTDOWN Mode when no RUN and

BswM switches to this Mode.

available.

not guaranteed that this SW-C will get a chance to run its POST\_RUN code.

indicate the corresponding mode to the RTE. ⌋( SRS\_ModeMgm\_09116)

ECUM\_RUNSTATUS\_RELEASED).⌋(SRS\_ModeMgm\_09116)

**[SWS\_EcuM\_04115]**

**[SWS\_EcuM\_04116]**

**[SWS\_EcuM\_04117]**

**[SWS\_EcuM\_04118]**

**[SWS\_EcuM\_04119]**

can be entered.

API.⌋( SRS\_ModeMgm\_09116)

important data or switch off peripherals.

BswM\_EcuM\_RequestedState(SHUTDOWN,

*feedback for the mode switch notification.*

**States Description**

ECUM\_RUNSTATUS\_RELEASED).⌋(SRS\_ModeMgm\_09116)

[10.2\)](#page-185-0) is available.⌋(SRS\_ModeMgm\_09116)

BswM\_EcuM\_RequestedState(POST\_RUN,

POST\_RUN requests are available and Shutdown Target is

set to SHUTDOWN.

The Bootloader is not part of AUTOSAR. Still, the application needs an interface to

[EcuM\\_SelectBootTarget](#page-116-1) (see SWS\_EcuM\_02835) and [EcuM\\_GetBootTarget](#page-116-2) (see

Boot Target

**Figure 36 – Selection of Boot Targets**

Bootloader, system supplier bootloader and application are separate program images, which in many cases even can be flashed separately. The only way to get from one image to another is through reset. The boot menu will branch into the one

activate the bootloader. For this purpose, two functions are provided:

Boot Menu

or other image depending on the selected boot target.

<span id="page-91-2"></span>**7.11.2 Relation to Complex Drivers**

wakeup events specified in this document.

<span id="page-91-0"></span>**7.11Advanced Topics**

<span id="page-91-1"></span>**7.11.1 Relation to Bootloader**

SWS\_EcuM\_02836).

Reset

92 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

If a complex driver handles a wakeup source, it must follow the protocol for handling

AUTOSAR CP Release 4.4.0

Bootloader

SS Bootloader

Application

93 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

A parameter was invalid (unspecific) ECUM\_E\_INVALID\_PAR Assigned by

<span id="page-92-0"></span>**7.11.3 Handling Errors during Startup and Shutdown**

standardized.

their initialization.

<span id="page-92-1"></span>**7.12Errors**

Dem (production errors).

the EcuM\_ErrorHook().

<span id="page-92-2"></span>**7.12.1 Development Errors**

**[SWS\_EcuM\_04032]**⌈

A service was called prior to

disabled by configuration

A function was called which was

A invalid pointer was passed as an

A state, passed as an argument to a service, was out of range (specific

initialization

argument

occur during initialization, e.g. values returned by init functions⌋()

Initialization is a configuration issue (see *EcuMDriverInitListZero* [\(ECUC\\_EcuM\\_00114\)](#page-179-2), EcuMDriverListOne [\(ECUC\\_EcuM\\_00111\)](#page-178-1) and *EcuMDriverRestartList* [\(ECUC\\_EcuM\\_00115\)](#page-179-3)) and therefore cannot be

**[SWS\_EcuM\_02980]** ⌈The ECU Manager module shall ignore all types of errors that

BSW modules are responsible themselves for reporting errors occurring during their initialization directly to the DEM module or the DET module, as specified in their SWSs. The ECU Manager module does not report the errors. The BSW module is also responsible for taking any special measures to react to errors occurring during

AUTOSAR BSW modules normally report their errors to Det (development errors) or

The EcuM handles errors differently and does not report its errors to Dem/Det.

EcuM (besides those individual error codes defined by the integrator).

The value of all errors can be assigned during the implementation.

*Type or error Related error code* Value [hex]

ECUM\_E\_UNINIT Assigned by

ECUM\_E\_SERVICE\_DISABLED Assigned by

ECUM\_E\_NULL\_POINTER Assigned by

ECUM\_E\_STATE\_PAR\_OUT\_OF\_RANGE Assigned by

Implementation

Implementation

Implementation

Implementation

Implementation

If a reporting of errors to Dem/Det is needed the user can perform these actions in

The following subchapters contains all error codes which might be reported from the

ECUM\_E\_UNKNOWN\_WAKEUP\_SOURCE Assigned by

ECUM\_E\_RAM\_CHECK\_FAILED Assigned by

ECUM\_E\_CONFIGURATION\_DATA\_INC

<span id="page-93-5"></span>The initialization failed ECUM\_E\_INIT\_FAILED Assigned by

⌋(SRS\_BSW\_00327, SRS\_BSW\_00337, SRS\_BSW\_00350, SRS\_BSW\_00385)

Type or error Related error code *Value [hex]*

ONSISTENT

**Table 8 – Runtime Errors**

**Table 7 – Development Errors**

94 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

column of [Table 7,](#page-93-5) the ECU Manager module shall call the EcuM\_ErrorHook callout

**[SWS\_EcuM\_04033]** ⌈In the unrecoverable error situations defined in the first

with the parameter value set to the corresponding related error code.⌋()

parameter test)

An unknown wakeup source was passed as a parameter to an API

<span id="page-93-0"></span>**7.12.2 Runtime Errors**

Postbuild configuration data is inconsistent (see section [7.3.2](#page-33-1) [Activities in StartPreOS Sequence\)](#page-33-1)

<span id="page-93-1"></span>**7.12.3 Transient Faults**

There are no transient faults.

<span id="page-93-2"></span>**7.12.4 Production Errors**

<span id="page-93-4"></span>**7.13Error detection**

<span id="page-93-3"></span>There are no production errors.

**7.12.5 Extended Production Errors**

There are no extended production errors.

[Sequence](#page-47-1)

The RAM check during wakeup failed (see section [7.5.2](#page-47-1) [Activities in the Halt](#page-47-1)  AUTOSAR CP Release 4.4.0

Implementation

Implementation

Implementation

Assigned by Implementation

95 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

Clarification to SWS\_EcuM\_04033: EcuM shall assume that the EcuM\_ErrorHook

Clarification to SWS\_EcuM\_04033: In case a Dem error is needed, it is integrator's responsibility to define a strategy to handle it (e.g.: As EcuM does not directly call

Note: The exact error code used when calling EcuM\_ErrorHook() depends on the OS

**[SWS\_EcuM\_02987]** ⌈ When the RAM check fails on wakeup (see section [7.5.2](#page-47-1)

integrator's discretion to allow [EcuM\\_ErrorHook](#page-120-2) to relay the error to the DEM when he judges that the DEM will not write damaged NVRAM blocks.⌋(SRS\_BSW\_00339)

[EcuM\\_ErrorHook](#page-120-2) with the parameter ECUM\_E\_RAM\_CHECK\_FAILED. It is left

[Activities in the Halt Sequence\)](#page-47-1) the ECU Manager module shall invoke

**[SWS\_EcuM\_04139]** ⌈If an OS function call fails and no other fault reaction is defined, the EcuM shall not change the requested state. In such cases an error

will not return (integrator's code).

<span id="page-94-0"></span>**7.14Error notification**

Dem, set the Dem error after a reset recovery).

reporting via EcuM\_ErrorHook() shall be performed.⌋()

function and their return value and is not standardized.

96 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

The ECU Manager module Configuration Tool must generate the structure defined by the EcuM\_ConfigType type specifically for a given set of basic software modules that comprise the ECU configuration. The set of basic software modules is derived from

*Range:* - The content of this structure depends on the post-build

**[SWS\_EcuM\_02801]** ⌈The structure defined by type EcuM\_ConfigType shall hold the post-build configuration parameters for the ECU Manager module as well as pointers to all ConfigType structures of modules that are initialized by the ECU

*Description:* A pointer to such a structure shall be provided to the ECU State Manager

initialization routine for configuration.

configuration of EcuM.

<span id="page-95-0"></span>**8 API specification**

<span id="page-95-1"></span>**8.1 Imported Types**

**[SWS\_EcuM\_02810]**⌈

⌋(SRS\_BSW\_00301)

<span id="page-95-2"></span>⌋()

⌋ ()

corresponding AUTOSAR modules.

This section lists all types imported by the ECU Manager module from the

**[SWS\_EcuM\_03019]** ⌈ECUM\_E\_EARLIER\_ACTIVE and ECUM\_E\_PAST shall be of

*Module Imported Type* BswM BswM\_ConfigType

type Std\_ReturnType and represent the following values

ECUM\_E\_EARLIER\_ACTIVE = 3

ECUM\_E\_PAST = 4

**8.2 Type definitions**

<span id="page-95-3"></span>**8.2.1 EcuM\_ConfigType**

*Type:* Structure

*Available via:* EcuM.h

Manager module.⌋()

*Name:* EcuM\_ConfigType

the corresponding *EcuM* parameters

**[SWS\_EcuM\_04038]** ⌈

97 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**[SWS\_EcuM\_02794]** ⌈The structure defined in the EcuM\_ConfigType type shall contain an additional post-build configuration variant identifier (uint8/uint16/uint32 depending on algorithm to compute the identifier). See also Chapter *[7.3.4](#page-37-0)* [Checking](#page-37-0) 

**[SWS\_EcuM\_02795]** ⌈The structure defined by the EcuM\_ConfigType type shall contain an additional hash code that is tested against the configuration parameter

consistency of the configuration data. See also section [7.3.4](#page-37-0) [Checking Configuration](#page-37-0) 

instances of configuration structures for the modules mentioned above. The pointers

ECUM\_RUNSTATUS\_REQUESTED 1Status requested from EcuM ECUM\_RUNSTATUS\_RELEASED 2Status released from EcuM.

**[SWS\_EcuM\_04121]** ⌈The ECU Manager module shall inform BswM about the state

For each given ECU configuration, the ECU Manager module Configuration Tool

EcuMConfigConsistencyHash (see [ECUC\\_EcuM\\_00102\)](#page-175-2) for checking

must generate an instance of this structure that is filled with the post-build configuration parameters of the ECU Manager module as well as pointers to

*Range:* ECUM\_RUNSTATUS\_UNKNOWN 0 Unknown status. Init Value.

of the Run Request Protocol as listed in the EcuM\_RunStatusType.

*Description:* Result of the Run Request Protocol sent to BswM

are derived from the corresponding EcuM parameters.

[Configuration Consistency.](#page-37-0)⌋()

<span id="page-96-0"></span>**8.2.2 EcuM\_RunStatusType**

*Name:* EcuM\_RunStatusType

**[SWS\_EcuM\_04120]** ⌈

*Type:* uint8

*Available via:* EcuM.h ⌋ (SRS\_ModeMgm\_09116)

⌋(SRS\_ModeMgm\_09116)

<span id="page-96-1"></span>**8.2.3 EcuM\_UserType**

**[SWS\_EcuM\_04067]** ⌈

Name EcuM\_UserType

Description Unique value for each user.

Kind Type

Derived from uint8

Variation --

[Consistency.](#page-37-0)⌋()

-- Hardware reset (bit 1).

wakeup source.

hardware specific.

unhandled exception.

If the Mcu driver cannot distinguish between a power cycle and a reset reason, then this shall be the default

This source may also indicate an

detection supported by hardware

The internal reset typically only resets the µC core but not peripherals or memory controllers. The exact behavior is

98 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

Available via Rte\_EcuM\_Type.h

<span id="page-97-0"></span>**8.2.4 EcuM\_WakeupSourceType**

*Name:* EcuM\_WakeupSourceType

(default)

**[SWS\_EcuM\_04040]** ⌈

*Type:* uint32

*Available via:* EcuM.h

<span id="page-97-1"></span>**8.2.5 EcuM\_WakeupStatusType**

⌋ ()

**[SWS\_EcuM\_00487]**, ⌈The integrator shall define a unique value for each user at system generation time. See [ECUC\\_EcuM\\_00146](#page-190-3)⌋(SRS\_ModeMgm\_09122)

ECUM\_WKSOURCE\_INTERNAL\_RESET -- Internal reset of µC (bit 2)

*Description:* EcuM\_WakeupSourceType defines a bitfield with 5 pre-defined positions (see Range). The bitfield provides one bit for each wakeup source.

In this case, ECUM\_WKSOURCE\_RESET shall be assumed.

<span id="page-97-2"></span>**[SWS\_EcuM\_02165]** ⌈Additional wakeup sources (to the pre-defined sources) shall

<span id="page-97-3"></span>**[SWS\_EcuM\_02166]** ⌈The EcuMWakeupSourceId (see [ECUC\\_EcuM\\_00151\)](#page-184-0) field in the EcuMWakeupSource container shall define the position corresponding to that

be assigned individually to bitfield positions 5 to 31 by configuration. The bit

wakeup source in all instances the EcuM\_WakeupSourceType bitfield.⌋()

assignment shall be done by the configuration tool.⌋()

ECUM\_WKSOURCE\_INTERNAL\_WDG -- Reset by internal watchdog (bit 3) ECUM\_WKSOURCE\_EXTERNAL\_WDG -- Reset by external watchdog (bit 4), if

In WAKEUP, all bits cleared indicates that no wakeup source is known.

In STARTUP, all bits cleared indicates that no reason for restart or reset is known.

*Range:* ECUM\_WKSOURCE\_POWER --Power cycle (bit 0)

ECUM\_WKSOURCE\_RESET

⌋ ()

99 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

ECUM\_RESET\_WDG 1 Watchdog reset via WdgM\_PerformReset

*Range:* ECUM\_RESET\_MCU 0 Microcontroller reset via Mcu\_PerformReset

**[SWS\_EcuM\_04041]** ⌈

*Type:* uint8

*Available via:* EcuM.h

**[SWS\_EcuM\_04042]** ⌈

Kind Type

from uint8

Derived

Range

Variation --

via Rte\_EcuM\_Type.h

**8.2.7 EcuM\_ResetType**

**[SWS\_EcuM\_04044]** ⌈

*Type:* uint8

*Name:* EcuM\_ResetType

Available

<span id="page-98-1"></span>⌋ ()

<span id="page-98-0"></span>**8.2.6 EcuM\_BootTargetType**

Name EcuM\_BootTargetType

⌋ ()

*Name:* EcuM\_WakeupStatusType

*Range:* ECUM\_WKSTATUS\_NONE 0 No pending wakeup event was detected

*Description:* The type describes the possible states of a wakeup source.

ECUM\_WKSTATUS\_VALIDATED 2 The wakeup event is valid

NOTE: This declaration has to be changed to a mode. The name has to be changed.

Description This type represents the boot targets the ECU Manager module can be configured with. The default boot target is ECUM\_BOOT\_TARGET\_OEM\_BOOTLOADER.

ECUM\_BOOT\_TARGET\_APP 0

ECUM\_BOOT\_TARGET\_OEM\_BOOTLOADER 1

ECUM\_BOOT\_TARGET\_SYS\_BOOTLOADER 2

ECUM\_WKSTATUS\_PENDING 1 The wakeup event was detected but not yet validated

ECUM\_WKSTATUS\_EXPIRED 3 The wakeup event has not been validated and has expired therefore

AUTOSAR CP Release 4.4.0

The ECU will boot into the

The ECU will boot into the

The ECU will boot into the system supplier bootloader

application

OEM bootloader

100 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

{256 + ecuc(EcuM/ EcuMConfiguration/ EcuMFlexConfiguration/ EcuMResetMode.

Configured Reset Modes

Description This data type represents the modes of the ECU Manager module.

{ecuc(EcuM/EcuMConfiguration/

EcuMResetMode.SHORT-NAME)}

EcuMFlexConfiguration/

ECUM\_RESET\_IO 2 Reset by toggeling an I/O line.

Description This type describes the cause for a shutdown by the ECU State Manager. It can be

ECUM\_CAUSE\_WDGM 2 Watchdog Manager detected a failure

ECUM\_CAUSE\_ECU\_STATE 1 ECU state machine entered a state for shutdown

Diagnostic Communication Manager requests a

shutdown due to a service request

ECUM\_CAUSE\_UNKNOWN 0 No cause was set.

It can be extended by configuration.

*Available via:* EcuM.h

**[SWS\_EcuM\_04045]** ⌈

Kind Type

from uint8

Derived

Range

Variation --

via Rte\_EcuM\_Type.h

**[SWS\_EcuM\_04101]** ⌈

Kind Type

from uint16

Derived

Range

<span id="page-99-1"></span>**8.2.9 EcuM\_ShutdownModeType**

Name EcuM\_ShutdownModeType

Available

⌋ ()

**8.2.8 EcuM\_ShutdownCauseType**

Name EcuM\_ShutdownCauseType

extended by configuration.

ECUM\_CAUSE\_DCM 3

<span id="page-99-0"></span>⌋ ()

*Description:* This type describes the reset mechanisms supported by the ECU State Manager.

EcuMResetModeId)}

EcuMSleepMode. EcuMSleepModeId)}

{ecuc(EcuM/ EcuMConfiguration/ EcuMCommonConfiguration/

{ecuc(EcuM/EcuMConfiguration/ EcuMCommonConfiguration/ EcuMSleepMode.SHORT-NAME)}

Description This data type represents the time of the ECU Manager module.

Variation --

via Rte\_EcuM\_Type.h

**8.2.10 EcuM\_TimeType**

**[SWS\_EcuM\_04102]** ⌈

Kind Type

Derived from uint32

**[SWS\_EcuM\_04136]** ⌈

Kind Type

Derived from uint8

Description --

Variation --

Available via Rte\_EcuM\_Type.h

Range

Variation --

Name EcuM\_TimeType

Available via Rte\_EcuM\_Type.h

**8.2.11 EcuM\_ShutdownTargetType**

Name EcuM\_ShutdownTargetType

Available

<span id="page-100-0"></span>⌋ ()

<span id="page-100-1"></span>⌋ ()

101 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

ECUM\_SHUTDOWN\_TARGET\_SLEEP 0x0 --

ECUM\_SHUTDOWN\_TARGET\_RESET 0x1 --

ECUM\_SHUTDOWN\_TARGET\_OFF 0x2 --

AUTOSAR CP Release 4.4.0

Configured Sleep Modes

102 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

allowed to call this function and only valid when shutdown target

*Parameters (in):* caller Module ID of the calling module. Only special modules are

⌋ ()

<span id="page-101-0"></span>**8.3 Function Definitions**

**8.3.1.1 EcuM\_GetVersionInfo**

*Service name:* EcuM\_GetVersionInfo

)

None

⌋ (SRS\_BSW\_00407,SRS\_BSW\_00411)

**8.3.2.1 EcuM\_GoDownHaltPoll**

*Service name:* EcuM\_GoDownHaltPoll

)

**[SWS\_EcuM\_91002]** ⌈

*Service ID[hex]:* 0x2c

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-101-2"></span>**8.3.2 Initialization and Shutdown Sequences**

*Description:* Returns the version information of this module.

*Syntax:* Std\_ReturnType EcuM\_GoDownHaltPoll( uint16 caller

*Syntax:* void EcuM\_GetVersionInfo(

**[SWS\_EcuM\_02813]** ⌈

*Service ID[hex]:* 0x00

*Return value:* None

*Available via:* EcuM.h

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

<span id="page-101-1"></span>**8.3.1 General**

This is a list of functions provided for upper layer modules.

Std\_VersionInfoType\* versioninfo

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

E\_OK: If the ShutdownTargetType is SLEEP the call successfully

If the ShutdownTargetType is RESET or OFF this call will not

103 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

is RESET or OFF.

return.

Std\_ReturnType E\_NOT\_OK: The request was not accepted.

*Description:* Instructs the ECU State Manager module to go into a sleep mode, Reset or OFF depending on the previously selected shutdown target.

*Description:* Initializes the ECU state manager and carries out the startup procedure. The

function will never return (it calls StartOS)

⌋ (SRS\_BSW\_00358,SRS\_BSW\_00414,SRS\_BSW\_00101)

*Description:* This function implements the STARTUP II state.

returns, the ECU has left the sleep again.

*Parameters (inout):*

*Return value:*

⌋ ()

*Parameters (out):* None

*Available via:* EcuM.h

<span id="page-102-0"></span>**8.3.2.2 EcuM\_Init**

**[SWS\_EcuM\_02811]** ⌈ *Service name:* EcuM\_Init

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

*Available via:* EcuM.h

<span id="page-102-1"></span>**8.3.2.3 EcuM\_StartupTwo**

*Service name:* EcuM\_StartupTwo

)

None

*Syntax:* void EcuM\_StartupTwo( void

**[SWS\_EcuM\_02838]** ⌈

*Service ID[hex]:* 0x1a

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Available via:* EcuM.h

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

*Syntax:* void EcuM\_Init(

)

None

void

None

104 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*Description:* Typically called from the shutdown hook, this function takes over execution control

and will carry out GO OFF II activities.

EcuM\_ShutdownTargetType state

**[SWS\_EcuM\_02806]** ⌈Caveats of EcuM\_StartupTwo: This function must be called from a task, which is started directly as a consequence of StartOS. I.e. either the

EcuM\_StartupTwo function must be called from a task, which is explicitly started.⌋()

Clarification to SWS\_EcuM\_02806 : The OS offers different mechanisms to activate a task on startup. Normally EcuM\_StartupTwo would be configured as an autostart

The integrator can configure the OS to activate the EcuM\_StartupTwo task by any mechanism, as long as it is started immediately after StartOS is called. The task can also be activated from within another task and this other task could be an autostart

Starting EcuM\_StartupTwo as an autostart task is an implicit activation. The other

EcuM\_StartupTwo function must be called from an autostart task or the

task in the default application mode.

mechanisms would be an explicit activation.

<span id="page-103-1"></span>**8.3.2.4 EcuM\_Shutdown**

*Service name:* EcuM\_Shutdown

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

*Syntax:* void EcuM\_Shutdown( void

None

)

**[SWS\_EcuM\_02812]** ⌈

*Service ID[hex]:* 0x02

*Parameters (out):* None *Return value:* None

*Available via:* EcuM.h ⌋ (SRS\_ModeMgm\_09114)

<span id="page-103-0"></span>**8.3.3 State Management**

**8.3.3.1 EcuM\_ SetState**

*Service name:* EcuM\_SetState

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* void EcuM\_SetState(

*Parameters (in):* state State indicated by BswM.

)

**[SWS\_EcuM\_04122]** ⌈

*Service ID[hex]:* 0x2b

*Parameters* None

*Parameters (inout):*

task.

105 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

Std\_ReturnType E\_OK: The request was accepted by EcuM.

*Description:* Places a request for the RUN state. Requests can be placed by every user made

**[SWS\_EcuM\_04125]**⌈Requests of EcuM\_RequestRUN cannot be nested, i.e. one user can only place one request but not more. Additional or duplicate user requests by the same user shall be reported to DET. Of course the DET will only be notified

**[SWS\_EcuM\_04126]**⌈ An implementation must track requests for each user known

on the ECU. Run requests are specific to the user.⌋ (SRS\_ModeMgm\_09116)

Error Codes of EcuM\_RequestRUN: ECUM\_E\_MULTIPLE\_RUN\_REQUESTS: On

known to the state manager at configuration time.

E\_NOT\_OK: The request was not accepted by EcuM, a detailed error condition was sent to DET (see Error Codes below).

*(inout):*

⌋ ()

*Parameters (out):* None *Return value:* None

*Available via:* EcuM.h

(SRS\_ModeMgm\_09116)

**[SWS\_EcuM\_04124]** ⌈

*Service ID[hex]:* 0x03

*Parameters (out):* None

*Available via:* EcuM.h

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-104-0"></span>**8.3.3.2 EcuM\_RequestRUN**

*Service name:* EcuM\_RequestRUN

)

None

multiple requests by the same user ID

value of the State parameter.

*Description:* Function called by BswM to notify about State Switch.

**[SWS\_EcuM\_04123]** ⌈The EcuM\_SetState function shall set the EcuM State to the

If the State parameter is not a valid value, the EcuM\_SetState function shall not

change the State and if Development Error Reporting is turned on, the

ECUM\_E\_STATE\_PAR\_OUT\_OF\_RANGE error message to the DET module. ⌋

EcuM\_SetState function shall additionally send an

*Syntax:* Std\_ReturnType EcuM\_RequestRUN(

EcuM\_UserType user

under development conditions.⌋ (SRS\_ModeMgm\_09116)

*Parameters (in):* user ID of the entity requesting the RUN state.

106 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

The service is intended for implementing AUTOSAR ports.

Std\_ReturnType E\_OK: The request was accepted by EcuM

*Description:* Places a request for the POST RUN state. Requests can be placed by every user made known to the state manager at configuration time.

Requests for RUN and POST RUN must be tracked independently (in other

**8.3.3.3 EcuM\_ReleaseRUN**

*Service name:* EcuM\_ReleaseRUN

)

None

information about user IDs and their generation.

releasing without a matching request.

**8.3.3.4 EcuM\_RequestPOST\_RUN**

)

None

*Service name:* EcuM\_RequestPOST\_RUN

*Syntax:* Std\_ReturnType EcuM\_RequestPOST\_RUN( EcuM\_UserType user

*Parameters (in):* user ID of the entity requesting the POST RUN state.

words: two independent variables).

*Syntax:* Std\_ReturnType EcuM\_ReleaseRUN(

EcuM\_UserType user

*Parameters (in):* user ID of the entity releasing the RUN state.

below).

Std\_ReturnType E\_OK: The release request was accepted by EcuM

*Description:* Releases a RUN request previously done with a call to EcuM\_RequestRUN. The service is intended for implementing AUTOSAR ports.

Configuration of EcuM\_ReleaseRUN: Refer to [8.2.3](#page-96-1) [EcuM\\_UserType](#page-96-1) for more

Error Codes of EcuM\_ReleaseRUN: ECUM\_E\_MISMATCHED\_RUN\_RELEASE: On

E\_NOT\_OK: The release request was not accepted by EcuM, a detailed error condition was sent to DET (see Error Codes

E\_NOT\_OK: The request was not accepted by EcuM, a detailed error condition was sent to DET (see Error Codes below).

**[SWS\_EcuM\_04127]** ⌈

*Service ID[hex]:* 0x04

*Parameters (out):* None

*Available via:* EcuM.h ⌋ (SRS\_ModeMgm\_09116)

**[SWS\_EcuM\_04128]** ⌈

*Service ID[hex]:* 0x0a

*Parameters (out):* None

*Available via:* EcuM.h ⌋ (SRS\_ModeMgm\_09116)

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

107 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

EcuM\_ShutdownTargetType shutdownTarget,

All requirements of [8.3.3.2](#page-104-0) [EcuM\\_RequestRUN](#page-104-0) apply accordingly to the function

Configuration of EcuM\_RequestPOST\_RUN: Refer to [8.2.3](#page-96-1) [EcuM\\_UserType](#page-96-1) for more

Error Codes of EcuM\_RequestPOST\_RUN: ECUM\_E\_MULTIPLE\_RUN\_REQUESTS:

EcuM\_RequestPOST\_RUN.

information about user IDs and their generation.

On multiple requests by the same user ID.

*Service name:* EcuM\_ReleasePOST\_RUN

*Syntax:* Std\_ReturnType EcuM\_ReleasePOST\_RUN( EcuM\_UserType user

*Parameters (in):* user ID of the entity releasing the POST RUN state.

below). *Description:* Releases a POST RUN request previously done with a call to

Std\_ReturnType E\_OK: The release request was accepted by EcuM

Configuration of EcuM\_ReleasePOST\_RUN: Refer to [8.2.3](#page-96-1) [EcuM\\_UserType](#page-96-1) for more

Error Codes of EcuM\_ReleasePOST\_RUN: ECUM\_E\_MISMATCHED\_RUN\_RELEASE:

EcuM\_RequestPOST\_RUN. The service is intended for implementing AUTOSAR

E\_NOT\_OK: The release request was not accepted by EcuM, a detailed error condition was sent to DET (see Error Codes

**8.3.3.5 EcuM\_ReleasePOST\_RUN**

)

None

ports.

<span id="page-106-0"></span>On releasing without a matching request.

**8.3.4.1 EcuM\_SelectShutdownTarget**

*Service name:* EcuM\_SelectShutdownTarget

*Syntax:* Std\_ReturnType EcuM\_SelectShutdownTarget(

**8.3.4 Shutdown Management**

**[SWS\_EcuM\_02822]** ⌈

information about user IDs and their generation.

**[SWS\_EcuM\_04129]** ⌈

*Service ID[hex]:* 0x0b

*Parameters (out):* None

*Available via:* EcuM.h ⌋ (SRS\_ModeMgm\_09116)

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

ECUM\_SHUTDOWN\_TARGET\_SLEEP) or a reset mechanism (if target is ECUM\_SHUTDOWN\_TARGET\_RESET) as defined by

E\_NOT\_OK: The new shutdown target was not set

EcuM\_SelectShutdownTarget is part of the ECU Manager Module port interface.

108 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

 EcuM\_ShutdownTargetType\* shutdownTarget, EcuM\_ShutdownModeType\* shutdownMode

EcuM\_ShutdownModeType shutdownMode

shutdownTarget The selected shutdown target.

configuration.

⌋ (SRS\_ModeMgm\_09114,SRS\_ModeMgm\_09128,SRS\_ModeMgm\_09235)

**[SWS\_EcuM\_00624]** ⌈The EcuM\_SelectShutdownTarget function shall set the

EcuM\_SelectShutdownTarget shall be the identifier of a sleep or reset mode.

ECUM\_SHUTDOWN\_TARGET\_SLEEP or ECUM\_SHUTDOWN\_TARGET\_RESET. In all other cases, it shall be ignored. Only sleep or reset modes that are defined at configuration time and are stored in the EcuMCommonConfiguration container (see [ECUC\\_EcuM\\_00181\)](#page-175-3) are allowed as parameters.⌋(SRS\_ModeMgm\_09114)

**[SWS\_EcuM\_02585]** ⌈EcuM\_SelectShutdownTarget shall not initiate any setup

*Implementation hint:* The ECU Manager module does not define any mechanism to resolve conflicts arising from requests from different sources. The shutdown target is

activities but only store the value for later use in the SHUTDOWN or SLEEP

*Return value:* Std\_ReturnType E\_OK: The new shutdown target was set

*Description:* EcuM\_SelectShutdownTarget selects the shutdown target.

shutdown target to the value of the shutdownTarget

parameter.⌋(SRS\_ModeMgm\_09114,SRS\_ModeMgm\_09235)

The mode parameter shall only be used if the target parameter equals

**[SWS\_EcuM\_02185]** ⌈The parameter mode of the function

shutdownMode The identfier of a sleep mode (if target is

)

None

*Service ID[hex]:* 0x06

*Parameters (out):* None

*Available via:* EcuM.h

phase.⌋(SRS\_ModeMgm\_09114)

**8.3.4.2 EcuM\_GetShutdownTarget**

)

*Service name:* EcuM\_GetShutdownTarget

*Syntax:* Std\_ReturnType EcuM\_GetShutdownTarget(

always the last value set.

**[SWS\_EcuM\_02824]** ⌈

*Service ID[hex]:* 0x09

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

109 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*Description:* EcuM\_GetLastShutdownTarget returns the shutdown target of the previous

shutdownMode If the out parameter "shutdownTarget" is

*Parameters (in):* None

None

shutdownTarget One of these values is returned:

chosen.

by EcuM\_SelectShutdownTarget.

⌋ (SRS\_ModeMgm\_09128,SRS\_ModeMgm\_09235)

**8.3.4.3 EcuM\_GetLastShutdownTarget**

)

None

*Service name:* EcuM\_GetLastShutdownTarget

Std\_ReturnType E\_OK: The service has succeeded

**[SWS\_EcuM\_02788]** ⌈If the pointer to the shutdownMode parameter is NULL, EcuM\_GetShutdownTarget shall simply ignore the shutdownMode parameter. If Development Error Detection is activated, EcuM\_GetShutdownTarget shall send

the ECUM\_E\_PARAM\_POINTER development error to the DET module.⌋()

*Syntax:* Std\_ReturnType EcuM\_GetLastShutdownTarget(

*Description:* EcuM\_GetShutdownTarget returns the currently selected shutdown target as set

 EcuM\_ShutdownTargetType\* shutdownTarget, EcuM\_ShutdownModeType\* shutdownMode

> ECUM\_SHUTDOWN\_TARGET\_SLEEP ECUM\_SHUTDOWN\_TARGET\_RESET ECUM\_SHUTDOWN\_TARGET\_OFF

ECUM\_SHUTDOWN\_TARGET\_SLEEP, sleepMode tells which

"shutdownTarget" is ECUM\_SHUTDOWN\_TARGET\_RESET, sleepMode tells which of the configured reset modes was actually

E\_NOT\_OK: The service has failed, e.g. due to NULL pointer

of the configured sleep modes was actually chosen. If

shutdownTarget One of these values is returned:

chosen.

Std\_ReturnType E\_OK: The service has succeeded

being passed

being passed

shutdownMode If the out parameter "shutdownTarget" is

ECUM\_SHUTDOWN\_TARGET\_SLEEP ECUM\_SHUTDOWN\_TARGET\_RESET ECUM\_SHUTDOWN\_TARGET\_OFF

EcuM\_GetShutdownTarget is part of the ECU Manager Module port interface.

ECUM\_SHUTDOWN\_TARGET\_SLEEP, sleepMode tells which

"shutdownTarget" is ECUM\_SHUTDOWN\_TARGET\_RESET, sleepMode tells which of the configured reset modes was actually

E\_NOT\_OK: The service has failed, e.g. due to NULL pointer

of the configured sleep modes was actually chosen. If

*Parameters (inout):*

*Parameters (out):*

*Return value:*

*Available via:* EcuM.h

**[SWS\_EcuM\_02825]** ⌈

*Service ID[hex]:* 0x08

*Parameters (inout):*

*Parameters (out):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

EcuM\_GetLastShutdownTarget is part of the ECU Manager Module port interface.

**[SWS\_EcuM\_02156]** ⌈ EcuM\_GetLastShutdownTarget shall return the ECU state from which the last wakeup or power up occurred in the shutdownTarget parameter. EcuM\_GetLastShutdownTarget shall always return the same value until the next

shutdownMode it returns which of the configured sleep modes was actually chosen. If the call of GetLastShutdownTarget() passes ECU\_STATE\_RESET in the parameter shutdownTarget, in the parameter sleepMode it returns which of the

**[SWS\_EcuM\_02337]** ⌈If the pointer to the shutdownMode parameter is NULL, EcuM\_GetLastShutdownTarget shall simply ignore the shutdownMode

parameter and return the last shutdown target regardless of whether it was SLEEP or not. If Development Error Detection is activated, EcuM\_GetShutdownTarget shall send the ECUM\_E\_PARAM\_POINTER development error to the DET module.⌋()

<span id="page-109-0"></span>**[SWS\_EcuM\_02157]** ⌈EcuM\_GetLastShutdownTarget may return a shutdown target in a STARTUP phase that set late in a previous SHUTDOWN phase. If so,

The EcuM\_GetLastShutdownTarget function is intended primarily for use in the ECU STARTUP or RUN states. To simplify implementation, it is acceptable if the

implementation specific limitations shall be clearly documented.⌋()

value is set in late shutdown phase for use during the next startup.

*Syntax:* Std\_ReturnType EcuM\_SelectShutdownCause(

*Parameters (in):* target The selected shutdown cause.

EcuM\_ShutdownCauseType target

*Return value:* Std\_ReturnType E\_OK: The new shutdown cause was set

*Description:* EcuM\_SelectShutdownCause elects the cause for a shutdown.

**[SWS\_EcuM\_02336]** ⌈If the call of GetLastShutdownTarget() passes ECU\_STATE\_SLEEP in the parameter shutdownTarget, in the parameter

110 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

E\_NOT\_OK: The new shutdown cause was not set

EcuM\_SelectShutdownCause is part of the ECU Manager Module port interface.

shutdown process.

⌋ (SRS\_ModeMgm\_09128,SRS\_ModeMgm\_09235)

configured reset modes was actually chosen.⌋()

*Available via:* EcuM.h

shutdown**.** ⌋ **(**SRS\_ModeMgm\_09235)

*Rationale for* [SWS\\_EcuM\\_02157](#page-109-0)

**[SWS\_EcuM\_04050]** ⌈

*Service ID[hex]:* 0x1b

*Parameters (out):* None

*Available via:* EcuM.h

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.3.4.4 EcuM\_SelectShutdownCause**

)

None

*Service name:* EcuM\_SelectShutdownCause

E\_NOT\_OK: The service has failed, e.g. due to NULL pointer

EcuM\_GetShutdownCause is part of the ECU Manager Module port interface.

111 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**8.3.4.5 EcuM\_GetShutdownCause**

)

None

<span id="page-110-1"></span>**8.3.5.1 EcuM\_GetPendingWakeupEvents**

*Service name:* EcuM\_GetPendingWakeupEvents

void

*Reentrancy:* Non-Reentrant, Non-Interruptible

None

*Description:* Gets pending wakeup events.

[EcuM\\_WakeupSourceType](#page-97-0) bitmask.⌋()

)

*Service name:* EcuM\_GetShutdownCause

*Syntax:* Std\_ReturnType EcuM\_GetShutdownCause(

*Parameters (out):* shutdownCause The selected cause of the next shutdown.

EcuM\_SelectShutdownCause.

EcuM\_ShutdownCauseType\* shutdownCause

Std\_ReturnType E\_OK: The service has succeeded

being passed *Description:* EcuM\_GetShutdownCause returns the selected shutdown cause as set by

*Syntax:* EcuM\_WakeupSourceType EcuM\_GetPendingWakeupEvents(

*Return value:* EcuM\_WakeupSourceType All wakeup events

**[SWS\_EcuM\_01156]** ⌈EcuM\_GetPendingWakeupEvents shall return wakeup events which have been set to pending but not yet validated as bits set in a

**[SWS\_EcuM\_02172]** ⌈EcuM\_GetPendingWakeupEvents shall be callable from

interrupt context, from OS context and an OS-free context.⌋()

**[SWS\_EcuM\_04051]** ⌈

*Service ID[hex]:* 0x1c

*Available via:* EcuM.h

<span id="page-110-0"></span>**8.3.5 Wakeup Handling**

**[SWS\_EcuM\_02827]** ⌈

*Service ID[hex]:* 0x0d

*Parameters (in):* None

*Parameters (out):* None

*Available via:* EcuM.h ⌋ (SRS\_ModeMgm\_09126)

*Parameters (inout):*

*Sync/Async:* Synchronous

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

112 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**[SWS\_EcuM\_03003]** ⌈Caveat of EcuM\_GetPendingWakeupEvents: This function

only returns the wakeup events with status ECUM\_WKSTATUS\_PENDING.⌋()

EcuM\_WakeupSourceType sources

**[SWS\_EcuM\_02683]** ⌈EcuM\_ClearWakeupEvent clears all pending events passed as a bit set in the sources in parameter [\(EcuM\\_WakeupSourceType](#page-97-0) bitmask) from the internal pending wakeup events variable, the internal validated events variable and the internal expired events variable (see section [7.6.3](#page-56-0) [Internal](#page-56-0) 

**[SWS\_EcuM\_02807]** ⌈EcuM\_ClearWakeupEvent shall be callable from interrupt

achieved by configuring BswMRules in the BswM module containing BswMActions of

Integration note: The clearing of wakeup sources shall take place during ECU shutdown prior to the call of Dem\_Shutdown() and NvM\_WriteAll(). This can be

type BswMUserCallout with their BswMUserCalloutFunction parameter set to "EcuM\_ClearWakeupEvents(<sources>)". Hereby <sources> needs to be derived from the EcuMWakeupSourceIds in the EcuM configuration. These BswMRules must then be configured in a way that they get triggered during ECU shutdown prior to the

*Syntax:* EcuM\_WakeupSourceType EcuM\_GetValidatedWakeupEvents(

<span id="page-111-1"></span>**8.3.5.2 EcuM\_ClearWakeupEvent**

*Service name:* EcuM\_ClearWakeupEvent

)

*Syntax:* void EcuM\_ClearWakeupEvent(

*Reentrancy:* Non-Reentrant, Non-Interruptible

None

*Description:* Clears wakeup events.

[Representation of Wakeup States\)](#page-56-0).⌋()

context, from OS context and an OS-free context.⌋()

call of Dem\_Shutdown() and NvM\_WriteAll().

<span id="page-111-0"></span>**8.3.5.3 EcuM\_GetValidatedWakeupEvents**

*Service name:* EcuM\_GetValidatedWakeupEvents

void

*Reentrancy:* Non-Reentrant, Non-Interruptible

)

**[SWS\_EcuM\_02830]** ⌈

*Service ID[hex]:* 0x15

*Parameters (in):* None

*Sync/Async:* Synchronous

*Parameters (in):* sources Events to be cleared

**[SWS\_EcuM\_02828]** ⌈

*Service ID[hex]:* 0x16

*Parameters (out):* None *Return value:* None

*Available via:* EcuM.h ⌋ (SRS\_ModeMgm\_09126)

*Parameters (inout):*

*Sync/Async:* Synchronous

113 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*Parameters (inout):*

bitmask.⌋()

*Parameters (out):* None

*Available via:* EcuM.h

**[SWS\_EcuM\_02831]** ⌈

*Service ID[hex]:* 0x19

*Parameters (in):* None

*Parameters (out):* None

*Available via:* EcuM.h ⌋ (SRS\_ModeMgm\_09126)

**8.3.6 Alarm Clock**

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous

None

*Description:* Gets validated wakeup events.

<span id="page-112-1"></span>**8.3.5.4 EcuM\_GetExpiredWakeupEvents**

*Service name:* EcuM\_GetExpiredWakeupEvents

void

*Reentrancy:* Non-Reentrant, Non-Interruptible

None

*Description:* Gets expired wakeup events.

[EcuM\\_WakeupSourceType](#page-97-0) bitmask.⌋()

**8.3.6.1 EcuM\_SetRelWakeupAlarm**

)

⌋ (SRS\_ModeMgm\_09126) **[SWS\_EcuM\_02533]** 

interrupt context, from OS context and an OS-free context.⌋()

*Return value:* EcuM\_WakeupSourceType All wakeup events

⌈EcuM\_GetValidatedWakeupEvents shall return wakeup events which have been set to validated in the internal validated events variable (see section [7.6.3](#page-56-0) [Internal](#page-56-0)  [Representation of Wakeup States\)](#page-56-0) as bits set in a [EcuM\\_WakeupSourceType](#page-97-0)

**[SWS\_EcuM\_02532]** ⌈EcuM\_GetValidatedWakeupEvents shall be callable from

EcuM\_WakeupSourceType All wakeup events: Returns all events that have been

function.

**[SWS\_EcuM\_04076]** ⌈EcuM\_GetExpiredWakeupEvents shall return wakeup events which have been set to validated in the internal expired events variable (see

**[SWS\_EcuM\_02589]** ⌈EcuM\_GetExpiredWakeupEvents shall be callable from

section [7.6.3](#page-56-0) [Internal Representation of Wakeup States\)](#page-56-0) as bits set in a

<span id="page-112-0"></span>interrupt context, from OS context and an OS-free context.⌋()

set and for which validation has failed. Events which do not need validation must never be reported by this

*Syntax:* EcuM\_WakeupSourceType EcuM\_GetExpiredWakeupEvents(

114 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*Description:* EcuM\_SetAbsWakeupAlarm sets the user's wakeup alarm to an absolute point in

Std\_ReturnType E\_OK: The service has succeeded

user The user that wants to set the wakeup alarm.

knowledge of the current time.

E\_NOT\_OK: The service failed

time Absolute time in seconds. Note that, absolute alarms use

ECUM\_E\_EARLIER\_ACTIVE: An earlier alarm is already set ECUM\_E\_PAST: The given point in time has already passed

**[SWS\_EcuM\_04054]** ⌈

*Service ID[hex]:* 0x22

*Parameters (out):* None

*Available via:* EcuM.h

**[SWS\_EcuM\_04057]** ⌈

*Service ID[hex]:* 0x23

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

time.⌋(SRS\_ModeMgm\_09186)

**8.3.6.2 EcuM\_SetAbsWakeupAlarm**

)

None

time.

*Service name:* EcuM\_SetAbsWakeupAlarm

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* EcuM\_SetRelWakeupAlarm

)

None

point in time.

⌋ (SRS\_ModeMgm\_09186,SRS\_ModeMgm\_09190)

time, EcuM\_SetRelWakeupAlarm shall update the wakeup

ECUM\_E\_EARLIER\_ACTIVE.⌋(SRS\_ModeMgm\_09186)

*Syntax:* Std\_ReturnType EcuM\_SetAbsWakeupAlarm( EcuM\_UserType user, EcuM\_TimeType time

*Syntax:* Std\_ReturnType EcuM\_SetRelWakeupAlarm( EcuM\_UserType user, EcuM\_TimeType time

*Parameters (in):* user The user that wants to set the wakeup alarm.

time Relative time from now in seconds.

Std\_ReturnType E\_OK: The service has succeeded

*Description:* EcuM\_SetRelWakeupAlarm sets a user's wakeup alarm relative to the current

**[SWS\_EcuM\_04055]** ⌈If the relative time from now is earlier than the current wakeup

**[SWS\_EcuM\_04056]** ⌈If the relative time from now is later than the current wakeup time, EcuM\_SetRelWakeupAlarm shall not update the wakeup time and shall return

E\_NOT\_OK: The service failed

EcuM\_SetRelWakeupAlarm is part of the ECU Manager Module port interface.

ECUM\_E\_EARLIER\_ACTIVE: An earlier alarm is already set

EcuM\_SetAbsWakeupAlarm is part of the ECU Manager Module port interface.

**[SWS\_EcuM\_04058]** ⌈If the time parameter is earlier than the current wakeup time,

**[SWS\_EcuM\_04059]** ⌈If the time parameter is later than the current wakeup time, EcuM\_SetAbsWakeupAlarm shall not update the wakeup time and shall return

EcuM\_SetAbsWakeupAlarm shall not update the wakeup time and shall return

*Parameters (in):* user The user that wants to cancel the wakeup alarm.

Std\_ReturnType E\_OK: The service has succeeded

*Description:* Ecum\_AbortWakeupAlarm aborts the wakeup alarm previously set by this user.

E\_NOT\_OK: The service failed

EcuM\_AbortWakeupAlarm is part of the ECU Manager Module port interface.

ECUM\_E\_NOT\_ACTIVE: No owned alarm found

*Available via:* EcuM.h

time.⌋(SRS\_ModeMgm\_09186)

⌋ (SRS\_ModeMgm\_09186,SRS\_ModeMgm\_09199)

EcuM\_SetAbsWakeupAlarm shall update the wakeup

ECUM\_E\_EARLIER\_ACTIVE.⌋(SRS\_ModeMgm\_09186)

ECUM\_E\_PAST.⌋(SRS\_ModeMgm\_09186)

**8.3.6.3 EcuM\_AbortWakeupAlarm**

)

*Service name:* EcuM\_AbortWakeupAlarm

None

**[SWS\_EcuM\_04061]** ⌈

*Service ID[hex]:* 0x24

*Parameters (out):* None

*Available via:* EcuM.h

**[SWS\_EcuM\_04062]** ⌈

*Service ID[hex]:* 0x25

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.3.6.4 EcuM\_GetCurrentTime**

*Service name:* EcuM\_GetCurrentTime

)

None

*Syntax:* Std\_ReturnType EcuM\_GetCurrentTime( EcuM\_TimeType\* time

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**[SWS\_EcuM\_04060]** ⌈If the time parameter is earlier than now,

*Syntax:* Std\_ReturnType EcuM\_AbortWakeupAlarm( EcuM\_UserType user

115 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*Parameters (out):* time Absolute time in seconds since battery connect.

E\_NOT\_OK: time points to NULL or the module is not

E\_NOT\_OK: time points to NULL or the module is not

116 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*Description:* EcuM\_SetClock sets the EcuM clock time to the provided value. This API is useful

EcuM\_SetClock is part of the ECU Manager Module port interface.

Std\_ReturnType E\_OK: The service has succeeded

*Description:* EcuM\_GetCurrentTime returns the current value of the EcuM clock (i.e. the time

*Parameters (out):* time Absolute time in seconds for next wakeup. 0xFFFFFFFF means no active alarm.

Std\_ReturnType E\_OK: The service has succeeded

*Description:* EcuM\_GetWakeupTime returns the current value of the master alarm clock (the

EcuM\_GetWakeupTime is part of the ECU Manager Module port interface.

time Absolute time in seconds since battery connect.

for testing the alarm services; Alarms that take days to expire can be tested.

E\_NOT\_OK: The service failed

initialized

minimum absolute time of all user alarm clocks).

EcuM\_GetCurrentTime is part of the ECU Manager Module port interface.

initialized

since battery connect).

*Syntax:* Std\_ReturnType EcuM\_GetWakeupTime( EcuM\_TimeType\* time

*Return value:*

⌋ ()

*Available via:* EcuM.h

**[SWS\_EcuM\_04063]** ⌈

*Service ID[hex]:* 0x26

*Available via:* EcuM.h

<span id="page-115-0"></span>**8.3.6.6 EcuM\_SetClock**

*Service name:* EcuM\_SetClock

)

None

*Syntax:* Std\_ReturnType EcuM\_SetClock(

 EcuM\_UserType user, EcuM\_TimeType time

*Parameters (in):* user User that wants to set the clock

*Return value:* Std\_ReturnType E\_OK: The service has succeeded

**[SWS\_EcuM\_04064]** ⌈

*Service ID[hex]:* 0x27

*Parameters (out):* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.3.6.5 EcuM\_GetWakeupTime**

*Service name:* EcuM\_GetWakeupTime

)

None

117 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*Available via:* EcuM.h ⌋ (SRS\_ModeMgm\_09194)

<span id="page-116-0"></span>**8.3.7 Miscellaneous**

**[SWS\_EcuM\_02835]** ⌈

*Service ID[hex]:* 0x12

*Parameters (out):* None

*Available via:* EcuM.h

<span id="page-116-2"></span>**8.3.7.2 EcuM\_GetBootTarget**

*Service name:* EcuM\_GetBootTarget

)

**[SWS\_EcuM\_02836]** ⌈

*Service ID[hex]:* 0x13

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None *Parameters* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-116-1"></span>**8.3.7.1 EcuM\_SelectBootTarget**

*Service name:* EcuM\_SelectBootTarget

)

None

*Syntax:* Std\_ReturnType EcuM\_SelectBootTarget(

*Parameters (in):* target The selected boot target.

*Description:* EcuM\_SelectBootTarget selects a boot target.

selected target in a way that is compatible with the boot loader.⌋()

which then can be evaluated by the boot manager after a reset.

SW-C's related to diagnostics (boot management).⌋()

*Syntax:* Std\_ReturnType EcuM\_GetBootTarget(

EcuM\_BootTargetType \* target

EcuM\_BootTargetType target

*Return value:* Std\_ReturnType E\_OK: The new boot target was accepted by EcuM

<span id="page-116-3"></span>**[SWS\_EcuM\_02247]** ⌈The service EcuM\_SelectBootTarget shall store the

*Explanation for* [SWS\\_EcuM\\_02247:](#page-116-3) This may mean format AND location. The

implementer must ensure that the boot target information is placed at a safe location

**[SWS\_EcuM\_03000]** ⌈Caveat for the function EcuM\_SelectBootTarget: This service may depend on the boot loader used. This service is only intended for use by

E\_NOT\_OK: The new boot target was not accepted by EcuM

EcuM\_SelectBootTarget is part of the ECU Manager Module port interface.

118 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*(inout):*

reentrant.

<span id="page-117-2"></span>entities.

*Available via:* EcuM.h ⌋ (SRS\_BSW\_00172)

<span id="page-117-0"></span>**8.4 Scheduled Functions**

<span id="page-117-1"></span>**8.4.1 EcuM\_MainFunction**

*Service name:* EcuM\_MainFunction

)

⌋ (SRS\_BSW\_00425,SRS\_BSW\_00373)

*Available via:* SchM\_EcuM.h

**8.5 Callback Definitions**

*Syntax:* void EcuM\_MainFunction( void

while the OS is up and running.

To determine the period, the system designer should consider:

long as the shortest validation timeout.

**[SWS\_EcuM\_02837]** ⌈

*Service ID[hex]:* 0x18

*Parameters (out):* target The currently selected boot target. *Return value:* Std\_ReturnType E\_OK: The service always succeeds. *Description:* EcuM\_GetBootTarget returns the current boot target - see

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non

*Description:* The purpose of this service is to implement all activities of the ECU State Manager

 The function will perform wakeup validation (see 7.8 Wakeup Validation Protocol). The shortest validation timeout typically should limit the period. As a rule of thumb, the period of this function should be approximately half as

EcuM\_MainFunction should not be called from tasks that may invoke runnable

EcuM\_GetBootTarget is part of the ECU Manager Module port interface.

EcuM\_SelectBootTarget.

119 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**[SWS\_EcuM\_04138]** ⌈EcuM\_SetWakeupEvent shall ignore all events passed in the

<span id="page-118-0"></span>**8.5.1 Callbacks from Wakeup Sources**

See *[8.6.4.4](#page-127-0)* [EcuM\\_StartCheckWakeup](#page-127-0) (SWS\_EcuM\_02929) for a description of the

This service EcuM\_CheckWakeup is a Callout of the ECU Manager module as well as a Callback that wakeup sources invoke when they process wakeup interrupts.

⌋ (SRS\_BSW\_00359,SRS\_BSW\_00360,SRS\_BSW\_00440,SRS\_ModeMgm\_09098)

**[SWS\_EcuM\_01117]** ⌈EcuM\_SetWakeupEvent sets (OR-operation) all events passed as a bit set in the sources in parameter [\(EcuM\\_WakeupSourceType](#page-97-0)

bitmask) in the internal pending wakeup events variable (see section [7.6.3](#page-56-0) [Internal](#page-56-0) 

**[SWS\_EcuM\_02707]** ⌈EcuM\_SetWakeupEvent shall start the wakeup validation

**[SWS\_EcuM\_02867]** ⌈If Development Error Reporting is turned on and parameter

EcuM\_SetWakeupEvent shall not update its internal variable and shall send the ECUM\_E\_UNKNOWN\_WAKEUP\_SOURCE error message to the DET module instead.⌋()

**[SWS\_EcuM\_02171]** ⌈EcuM\_SetWakeupEvent must be callable from interrupt

timeout timer according to section [7.6.4.3](#page-60-1) [Wakeup Validation Timeout.](#page-60-1)⌋()

"sources" contains an unknown (unconfigured) wakeup source,

context, from OS context and an OS-free context.⌋(SRS\_BSW\_00333)

sources parameter that are not associated to the selected sleep mode.⌋

EcuM\_WakeupSourceType sources

*Parameters (in):* sources Value to be set

<span id="page-118-2"></span>**8.5.1.1 EcuM\_CheckWakeup**

EcuM\_CheckWakeup function.

<span id="page-118-1"></span>**8.5.1.2 EcuM\_SetWakeupEvent**

*Service name:* EcuM\_SetWakeupEvent

)

*Syntax:* void EcuM\_SetWakeupEvent(

*Reentrancy:* Non-Reentrant, Non-Interruptible

None

*Description:* Sets the wakeup event.

[Representation of Wakeup States\)](#page-56-0).⌋()

**[SWS\_EcuM\_02826]** ⌈

*Service ID[hex]:* 0x0c

*Parameters (out):* None *Return value:* None

*Available via:* EcuM.h

*Parameters (inout):*

*Sync/Async:* Synchronous

120 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**[SWS\_EcuM\_02790]** ⌈EcuM\_ValidateWakeupEvent shall return without effect for all sources except communication channels when called while the ECU Manager

<span id="page-119-0"></span>**8.5.1.3 EcuM\_ValidateWakeupEvent**

)

None

[Representation of Wakeup States\)](#page-56-0).⌋()

ECUM\_WKSTATUS\_VALIDATED.⌋()

module is in the RUN state.⌋()

is configured.⌋()

*Service name:* EcuM\_ValidateWakeupEvent

*Syntax:* void EcuM\_ValidateWakeupEvent(

*Parameters (in):* sources Events that have been validated

⌋ (SRS\_BSW\_00359,SRS\_BSW\_00360,SRS\_BSW\_00440)

**[SWS\_EcuM\_04079]** ⌈EcuMValidateWakeupEvent shall invoke

<span id="page-119-1"></span>**[SWS\_EcuM\_02645]** ⌈EcuM\_ValidateWakeupEvent shall invoke ComM\_EcuM\_WakeUpIndication for each wakeup event if the EcuMComMChannelRef parameter (see [ECUC\\_EcuM\\_00101\)](#page-184-1) in the

parameter contains an unknown (unconfigured) wakeup source, EcuM\_ValidateWakeupEvent shall ignore the call and send the

interrupt context and task context.⌋(SRS\_BSW\_00333)

EcuM\_WakeupSourceType sources

*Description:* After wakeup, the ECU State Manager will stop the process during the WAKEUP

indicated in the sources parameter have been validated.

**[SWS\_EcuM\_04078]** ⌈EcuM\_ValidateWakeupEvent sets (OR-operation) all events passed as a bit set in the sources in parameter [\(EcuM\\_WakeupSourceType](#page-97-0) bitmask) in the internal validated wakeup events variable (see section [7.6.3](#page-56-0) [Internal](#page-56-0) 

BswM\_EcuM\_CurrentWakeup with its sources parameter and state value

EcuMWakeupSource configuration container for the corresponding wakeup source

**[SWS\_EcuM\_02868]** ⌈If Development Error Reporting is turned on and the sources

ECUM\_E\_UNKNOWN\_WAKEUP\_SOURCE error message to the DET module.⌋()

**[SWS\_EcuM\_02345]** ⌈EcuM\_ValidateWakeupEvent shall be callable from

VALIDATION state/sequence to wait for validation of the wakeup event.This API service is used to indicate to the ECU Manager module that the wakeup events

**[SWS\_EcuM\_02829]** ⌈

*Service ID[hex]:* 0x14

*Parameters (out):* None *Return value:* None

*Available via:* EcuM.h

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

121 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

is not possible to continue processing and the ECU must be

"ECUM\_E\_CONFIGURATION\_DATA\_INCONSISTENT" occur. In this situation it

stopped. The integrator may choose the modality how the ECU is stopped, i.e.

**[SWS\_EcuM\_02791]** ⌈EcuM\_ValidateWakeupEvent shall have full effect in any ECU Phase for those sources that correspond to a communication channel (see

ComM\_EcuM\_PNCWakeUpIndication for each wakeup event and for every

[ECUC\\_EcuM\\_00228\)](#page-184-2) in the EcuMWakeupSource configuration container for

Callouts are code fragments that must be added to the ECU Manager module during

ECU integration. The content of most callouts is hand-written code. The ECU Manager module configuration tool generates a default implementation for some callouts which is edited manually by the integrator. Conceptually, these callouts

**[SWS\_EcuM\_04112]** ⌈EcuM\_ValidateWakeupEvent shall invoke

referenced PNC if at least one EcuMComMPNCRef parameter (see

<span id="page-120-0"></span>the corresponding wakeup source is configured.⌋()

[SWS\\_EcuM\\_02645\)](#page-119-1).⌋()

**8.6 Callout Definitions**

belong to the ECU integration code.

<span id="page-120-1"></span>**8.6.1 Generic Callouts**

<span id="page-120-2"></span>**8.6.1.1 EcuM\_ErrorHook**

*Service name:* EcuM\_ErrorHook

*Syntax:* void EcuM\_ErrorHook(

None

*Available via:* EcuM\_Externals.h

)

uint16 reason

*Parameters (in):* reason Reason for calling the error hook

reset, halt, restart, safe state etc.

*Description:* The ECU State Manager will call the error hook if the error codes "ECUM\_E\_RAM\_CHECK\_FAILED" or

The ECU Manager module can invoke EcuM\_ErrorHook: in all phases

**[SWS\_EcuM\_02904]** ⌈

*Service ID[hex]:* 0x30

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

122 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*Description:* This callout shall provide driver initialization and other hardware-related startup

*Description:* If the configuration parameter EcuMSetProgrammableInterrupts is set to true, this

interrupts on ECUs with programmable interrupts.

callout EcuM\_AL\_SetProgrammableInterrupts is executed and shall set the

Class of EcuM\_ErrorHook: Mandatory

<span id="page-121-0"></span>**8.6.2 Callouts from the STARTUP Phase**

**[SWS\_EcuM\_04085]** ⌈

*Service ID[hex]:* 0x4A

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

**[SWS\_EcuM\_02905]** ⌈

*Service ID[hex]:* 0x31

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

⌋ ()

**8.6.2.1 EcuM\_AL\_SetProgrammableInterrupts**

*Service name:* EcuM\_AL\_SetProgrammableInterrupts

void

)

None

*Available via:* EcuM\_Externals.h

<span id="page-121-1"></span>**8.6.2.2 EcuM\_AL\_DriverInitZero**

*Service name:* EcuM\_AL\_DriverInitZero

)

None

*Syntax:* void EcuM\_AL\_DriverInitZero( void

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Syntax:* void EcuM\_AL\_SetProgrammableInterrupts(

EcuM\_ErrorHook is integration code and the integrator is free to define additional individual error codes to be passed as the reason parameter. These codes shall not conflict with the development and production error codes as defined in [Table 1](#page-34-0) and

[Table 7](#page-93-5) nor with the standard error codes, i.e. E\_OK, E\_NOT\_OK, etc.

activities for loading the post-build configuration data. Beware: Here only pre-

const EcuM\_ConfigType\* Pointer to the EcuM post-build configuration which

determine which post-build configuration shall be used in the remainder of the startup process. It shall load this configuration data into a piece of memory that is accessible by all BSW modules and shall return a pointer to the EcuM post-build

configurations.

configuration as a base for all BSW module post-build configrations.

*Description:* This callout should evaluate some condition, like port pin or NVRAM value, to

The ECU Manager module invokes EcuM\_DeterminePbConfiguration early in

the PreOS Sequence (see section [7.3.2](#page-33-1) [Activities in StartPreOS Sequence\)](#page-33-1)

contains pointers to all other BSW module post-build

compile and link-time configurable modules may be used.

The ECU Manager module invokes EcuM\_AL\_DriverInitZero early in the PreOS

The ECU Manager module configuration tool must generate a default implementation of the EcuM\_AL\_DriverInitZero callout (SWS\_EcuM\_02905) from the sequence of modules defined in the EcuMDriverInitListZero configuration container (see

[ECUC\\_EcuM\\_00114\)](#page-179-2). See also [SWS\\_EcuM\\_02559](#page-40-2) and [SWS\\_EcuM\\_02730.](#page-40-3)

*Syntax:* const EcuM\_ConfigType\* EcuM\_DeterminePbConfiguration(

Sequence (see section [7.3.2](#page-33-1) [Activities in StartPreOS Sequence\)](#page-33-1)

*Available via:* EcuM\_Externals.h

<span id="page-122-0"></span>**8.6.2.3 EcuM\_DeterminePbConfiguration**

*Service name:* EcuM\_DeterminePbConfiguration

void

)

None

*Available via:* EcuM\_Externals.h

Content is written manually.

**[SWS\_EcuM\_02907]** ⌈

<span id="page-122-1"></span>**8.6.2.4 EcuM\_AL\_DriverInitOne**

*Service name:* EcuM\_AL\_DriverInitOne

*Syntax:* void EcuM\_AL\_DriverInitOne( void

**[SWS\_EcuM\_02906]** ⌈

*Service ID[hex]:* 0x32

*Parameters (in):* None

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ ()

123 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

124 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*Description:* If the configuration parameter EcuMResetLoopDetection is set to true, this callout

EcuM\_LoopDetection is called on every startup.

*Description:* This callout shall provide driver initialization and other hardware-related startup

The ECU Manager module configuration tool must generate a default implementation of the EcuM\_AL\_DriverInitOne callout from the sequence of modules defined in the EcuMDriverInitListOne configuration container (see [ECUC\\_EcuM\\_00111\)](#page-178-1).

The ECU Manager module invokes EcuM\_AL\_DriverInitOne in the PreOS

Besides driver initialization, the following initialization sequences should be

activities in case of a power on reset.

Sequence (see section [7.3.2](#page-33-1) [Activities in StartPreOS Sequence\)](#page-33-1)

See also [SWS\\_EcuM\\_02559](#page-40-2) and [SWS\\_EcuM\\_02730.](#page-40-3)

considered in this block: MCU initialization according to

AUTOSAR\_SWS\_Mcu\_Driver chapter 9.1.

**8.6.2.5 EcuM\_LoopDetection**

*Service name:* EcuM\_LoopDetection

)

None

*Available via:* EcuM\_Externals.h

**8.6.3 Callouts from the SHUTDOWN Phase**

*Syntax:* void EcuM\_LoopDetection( void

**[SWS\_EcuM\_04137]** ⌈

*Service ID[hex]:* 0x4B

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

<span id="page-123-0"></span>⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

)

None

*Available via:* EcuM\_Externals.h

*Service ID[hex]:* 0x33

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

125 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*Description:* This call allows the system designer to notify that the GO OFF II state is about to

The ECU Manager module invokes EcuM\_OnGoOffTwo on entry to the OffPostOS

Sequence (see section [7.4.2](#page-44-0) [Activities in the OffPostOS Sequence\)](#page-44-0).

*Description:* This call allows the system designer to notify that the GO OFF I state is about to

The ECU Manager module invokes EcuM\_OnGoOffOne on entry to the OffPreOS

Sequence (see section [7.4.1](#page-43-0) [Activities in the OffPreOS Sequence\)](#page-43-0).

**8.6.3.1 EcuM\_OnGoOffOne**

*Service name:* EcuM\_OnGoOffOne

)

None

*Available via:* EcuM\_Externals.h

**8.6.3.2 EcuM\_OnGoOffTwo**

*Service name:* EcuM\_OnGoOffTwo

)

None

*Available via:* EcuM\_Externals.h

<span id="page-124-0"></span>**8.6.3.3 EcuM\_AL\_SwitchOff**

*Service name:* EcuM\_AL\_SwitchOff

**[SWS\_EcuM\_02920]** ⌈

be entered.

*Syntax:* void EcuM\_OnGoOffTwo( void

**[SWS\_EcuM\_02917]** ⌈

*Service ID[hex]:* 0x3D

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

be entered.

*Syntax:* void EcuM\_OnGoOffOne( void

**[SWS\_EcuM\_02916]** ⌈

*Service ID[hex]:* 0x3C

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

126 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*Description:* This callout shall take the code for shutting off the power supply of the ECU. If the ECU cannot unpower itself, a reset may be an adequate reaction.

The ECU Manager module invokes EcuM\_AL\_SwitchOff as the last activity in the OffPostOS Sequence (see section [7.4.2](#page-44-0) [Activities in the OffPostOS Sequence\)](#page-44-0).

Note: In some cases of HW/SW concurrency, it may happen that during the power down in EcuM\_AL\_SwitchOff (endless loop) some hardware (e.g. a CAN transceiver)

switches on the ECU again. In this case the ECU may be in a deadlock until the hardware watchdog resets the ECU. To reduce the time until the hardware watchdog fixes this deadlock, the integrator code in EcuM\_AL\_SwitchOff as last action can

limit the endless loop and after a sufficient long time reset the ECU using

EcuM\_ResetType reset

*Description:* This callout shall take the code for resetting the ECU.

*Parameters (in):* reset Type of reset to be performed.

*Syntax:* void EcuM\_AL\_SwitchOff( void

)

None

*Available via:* EcuM\_Externals.h

*Service ID[hex]:* 0x3E

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

Mcu\_PerformReset().

<span id="page-125-1"></span>**8.6.3.4 EcuM\_AL\_Reset**

*Service name:* EcuM\_AL\_Reset

*Syntax:* void EcuM\_AL\_Reset(

None

*Available via:* EcuM\_Externals.h

**8.6.4 Callouts from the SLEEP Phase**

<span id="page-125-2"></span>**8.6.4.1 EcuM\_EnableWakeupSources**

)

**[SWS\_EcuM\_04065]** ⌈

*Service ID[hex]:* 0x4C

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

<span id="page-125-0"></span>⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

127 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

Sequence just before putting the ECU physically to sleep (see section [7.5.2](#page-47-1) [Activities](#page-47-1) 

IThe ECU Manager module invokes EcuM\_GenerateRamHash: in the Halt

**[SWS\_EcuM\_02918]** ⌈

*Service ID[hex]:* 0x3F

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

sleep mode.⌋()

**[SWS\_EcuM\_02919]** ⌈

*Service ID[hex]:* 0x40

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

[in the Halt Sequence\)](#page-47-1).

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* EcuM\_EnableWakeupSources

)

None

*Available via:* EcuM\_Externals.h

<span id="page-126-1"></span>**8.6.4.2 EcuM\_GenerateRamHash**

*Service name:* EcuM\_GenerateRamHash

None

*Description:* see EcuM\_CheckRamHash *Available via:* EcuM\_Externals.h

)

*Syntax:* void EcuM\_GenerateRamHash( void

*Syntax:* void EcuM\_EnableWakeupSources(

EcuM\_WakeupSourceType wakeupSource

*Parameters (in):* wakeupSource --

*Description:* The ECU Manager Module calls EcuM\_EnableWakeupSource to allow the system

SLEEP will be entered and to adjust their source accordingly.

The ECU Manager module invokes EcuM\_EnableWakeupSources in the GoSleep

<span id="page-126-0"></span>**[SWS\_EcuM\_02546]** ⌈The ECU Manager module shall derive the wakeup sources to

EcuMWakeupSource (see [ECUC\\_EcuM\\_00152\)](#page-182-0) bitfield configured for the current

Sequence (see section [7.5.1](#page-47-0) [Activities in the GoSleep Sequence\)](#page-47-0)

be enabled (and used as the wakeupSource parameter) from the

designer to notify wakeup sources defined in the wakeupSource bitfield that

128 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

If EcuMCheckWakeupTimeout ≤ 0 the API call is ignored by the EcuM.

*Description:* This API is called by the ECU Firmware to start the CheckWakeupTimer for the

If EcuMCheckWakeupTimeout > 0 the CheckWakeupTimer for the WakeupSource

*Parameters (in):* WakeupSource For this wakeup source the corresponding CheckWakeupTimer

**8.6.4.3 EcuM\_SleepActivity**

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* EcuM\_SleepActivity

)

None

Manager.

*Available via:* EcuM\_Externals.h

<span id="page-127-0"></span>**8.6.4.4 EcuM\_StartCheckWakeup**

*Service name:* EcuM\_StartCheckWakeup

None

is started.

)

*Syntax:* void EcuM\_StartCheckWakeup(

halted (i.e. clock is reduced).

*Description:* This callout is invoked periodically in all reduced clock sleep modes.

The ECU Manager module invokes EcuM\_SleepActivity periodically during the Poll Sequence (see section [7.5.3](#page-50-0) [Activities in the Poll Sequence\)](#page-50-0) if the MCU is not

Note: If called from the Poll sequence the EcuMcalls this callout functions in a blocking loop at maximum frequency. The callout implementation must ensure by other means if callout code shall be executed with a lower period. The integrator may choose any method to control this, e.g. with the help of OS counters, OS alarms,

EcuM\_WakeupSourceType WakeupSource

shall be started.

corresponding WakeupSource.

It is explicitely allowed to poll wakeup sources from this callout and to call wakeup notification functions to indicate the end of the sleep state to the ECU State

*Syntax:* void EcuM\_SleepActivity( void

**[SWS\_EcuM\_02928]** ⌈

*Service ID[hex]:* 0x41

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

or Gpt timers.

**[SWS\_EcuM\_04096]** ⌈

*Service ID[hex]:* 0x00

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ ()

129 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

Wakeup returns a negative Result (no Wakeup by this Source). The API cancels the CheckWakeupTimer for the WakeupSource.

*Available via:* EcuM\_Externals.h

*Service name:* EcuM\_CheckWakeup

)

None

*Available via:* EcuM\_Externals.h

CheckWakeupTimer is cancelled.⌋()

**8.6.4.6 EcuM\_EndCheckWakeup**

*Service name:* EcuM\_EndCheckWakeup

None

*Available via:* EcuM\_Externals.h

source is finished.

)

*Syntax:* void EcuM\_EndCheckWakeup(

*Syntax:* void EcuM\_CheckWakeup(

EcuM\_WakeupSourceType wakeupSource

*Parameters (in):* wakeupSource --

*Description:* This callout is called by the EcuM to poll a wakeup source. It shall also be called

that may be connected to the same interrupt.

If EcuM\_SetWakeupEvent is called for the corresponding wakeup source the

EcuM\_WakeupSourceType WakeupSource

*Description:* This API is called by any SW Module whose wakeup source is checked

*Parameters (in):* WakeupSource For this wakeup source the corresponding

by the ISR of a wakeup source to set up the PLL and check other wakeup sources

CheckWakeupTimer shall be canceled.

asynchronously (e.g. asynchronous Can Trcv Driver) and the Check of the

If the correponding CheckWakeupTimer is canceled the check of this wakeup

**8.6.4.5 EcuM\_CheckWakeup**

**[SWS\_EcuM\_02929]** ⌈

*Service ID[hex]:* 0x42

*Parameters (out):* None *Return value:* None

**[SWS\_EcuM\_04098]** ⌈

**[SWS\_EcuM\_02927]** ⌈

*Service ID[hex]:* 0x00

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ ()

130 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

The ECU Manager module invokes EcuM\_CheckWakeup periodically during the Poll Sequence (see section [7.5.3](#page-50-0) [Activities in the Poll Sequence\)](#page-50-0) if the MCU is not halted,

**[SWS\_EcuM\_04080]** ⌈The ECU Manager module shall derive the wakeup sources to

EcuMWakeupSource (see [ECUC\\_EcuM\\_00152\)](#page-182-0) bitfield configured for the current sleep mode. The integration code used for this callout must determine which wakeup

else: RAM integrity test passed *Description:* This callout is intended to provide a RAM integrity test. The goal of this test is to

detect RAM integrity defects with a sufficient probability.

The RAM check itself is provided by the system designer.

ensure that after a long SLEEP duration, RAM contents is still consistent. The check does not need to be exhaustive since this would consume quite some processing time during wakeups. A well designed check will execute quickly and

This specification does not make any assumption about the algorithm chosen for a

The areas of RAM which will be checked have to be chosen carefully. It depends on the check algorithm itself and the task structure. Stack contents of the task executing the RAM check e.g. very likely cannot be checked. It is good practice to have the hash generation and checking in the same task and that this task is not preemptible and that there is only little activity between hash generation and hash

In case of applied multi core and existence of Satellite-EcuM(s): this API will be

Note: If called from the Poll sequence the EcuMcalls this callout functions in a blocking loop at maximum frequency. The callout implementation must ensure by other means if callout code shall be executed with a lower period. The integrator may choose any method to control this, e.g. with the help of OS counters, OS alarms,

be checked (and used as the wakeupSource parameter) from the

⌋ ()

or Gpt timers.

or when handling a wakeup interrupt.

sources must be checked.⌋()

**[SWS\_EcuM\_02921]** ⌈

*Service ID[hex]:* 0x43

*Parameters (in):* None

*Parameters (out):* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.6.4.7 EcuM\_CheckRamHash**

*Service name:* EcuM\_CheckRamHash

)

None

*Return value:* uint8 0: RAM integrity test failed

particular ECU.

called by the Master-EcuM only.

check.

*Available via:* EcuM\_Externals.h

*Syntax:* uint8 EcuM\_CheckRamHash( void

131 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*Description:* This callout shall provide driver initialization and other hardware-related startup

The ECU Manager module invokes EcuM\_CheckRamHash early in the

[Sequence\)](#page-52-0)

**[SWS\_EcuM\_02922]** ⌈

*Service ID[hex]:* 0x44

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

[Sequence\)](#page-52-0)

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-130-1"></span>**8.6.4.8 EcuM\_DisableWakeupSources**

)

None

*Available via:* EcuM\_Externals.h

<span id="page-130-0"></span>**8.6.4.9 EcuM\_AL\_DriverRestart**

*Service name:* EcuM\_AL\_DriverRestart

)

None

**[SWS\_EcuM\_02923]** ⌈

*Service ID[hex]:* 0x45

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

the ECU up.

determine which wakeup sources must be disabled.⌋()

*Syntax:* void EcuM\_AL\_DriverRestart( void

activities in the wakeup case.

*Service name:* EcuM\_DisableWakeupSources

*Syntax:* void EcuM\_DisableWakeupSources(

WakeupRestart Sequence (see section [7.5.5](#page-52-0) [Activities in the WakeupRestart](#page-52-0) 

EcuM\_WakeupSourceType wakeupSource

*Parameters (in):* wakeupSource --

The ECU Manager module invokes EcuM\_DisableWakeupSources in the WakeupRestart Sequence (see section [7.5.5](#page-52-0) [Activities in the WakeupRestart](#page-52-0) 

*Description:* The ECU Manager Module calls EcuM\_DisableWakeupSources to set the wakeup

**[SWS\_EcuM\_04084]** ⌈The ECU Manager module shall derive the wakeup sources to be disabled (and used as the wakeupSource parameter) from the internal pending events variable (NOT operation). The integration code used for this callout must

source(s) defined in the wakeupSource bitfield so that they are not able to wake

132 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*Available via:* EcuM\_Externals.h

The ECU Manager module invokes EcuM\_EcuM\_AL\_DriverRestart in the WakeupRestart Sequence (see section [7.5.5](#page-52-0) [Activities in the WakeupRestart](#page-52-0) 

implementation of the EcuM\_AL\_DriverRestart callout from the sequence of modules defined in the EcuMDriverRestartList configuration container (see [ECUC\\_EcuM\\_00115\)](#page-179-3). See also [SWS\\_EcuM\\_02561,](#page-40-1) [SWS\\_EcuM\\_02559](#page-40-2) and

The ECU Manager module Configuration Tool shall generate a default

⌋ ()

[Sequence\)](#page-52-0)

[SWS\\_EcuM\\_02730.](#page-40-3)

133 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*Description:* This callout is called by the EcuM to validate a wakeup source. If a valid wakeup

has been detected, it shall be reported to EcuM via

EcuM\_ValidateWakeupEvent().

<span id="page-132-0"></span>**8.6.5 Callouts from the UP Phase**

<span id="page-132-1"></span>**8.6.5.1 EcuM\_StartWakeupSources**

)

None

*Available via:* EcuM\_Externals.h

**8.6.5.2 EcuM\_CheckValidation**

*Service name:* EcuM\_CheckValidation

)

None

*Available via:* EcuM\_Externals.h

*Syntax:* void EcuM\_CheckValidation(

**[SWS\_EcuM\_02925]** ⌈

*Service ID[hex]:* 0x47

*Parameters (out):* None *Return value:* None

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* EcuM\_StartWakeupSources

*Syntax:* void EcuM\_StartWakeupSources(

perform wakeup validation.

EcuM\_WakeupSourceType wakeupSource

*Parameters (in):* wakeupSource --

*Description:* The callout shall start the given wakeup source(s) so that they are ready to

WakeupValidation Sequence (see section [7.6.4](#page-56-1) [Activities in the WakeupValidation](#page-56-1) 

EcuM\_WakeupSourceType wakeupSource

*Parameters (in):* wakeupSource --

The EcuM Manager module invokes EcuM\_StartWakeupSources in the

**[SWS\_EcuM\_02924]** ⌈

*Service ID[hex]:* 0x46

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

[Sequence\)](#page-56-1).

*Parameters (inout):*

⌋ ()

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

134 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

ComM\_EcuM\_PNCWakeUpIndication ComM\_EcuM.h Notification of a wake up on the corresponding

This chapter defines all interfaces which are required to fulfill the core functionality of

BswM\_EcuM\_CurrentWakeup BswM\_EcuM.h Function called by EcuM to indicate the current

CanSM\_StartWakeupSource CanSM.h This function shall be called by EcuM when a

CanSM\_StopWakeupSource CanSM.h This function shall be called by EcuM when a

state of a wakeup source.

wakeup source shall be started.

wakeup source shall be stopped.

BswM\_Deinit BswM.h Deinitializes the BSW Mode Manager.

BswM\_Init BswM.h Initializes the BSW Mode Manager.

The EcuM Manager module invokes EcuM\_CheckValidation in the

[Sequence\)](#page-56-1).

*Parameters (inout):*

[Sequence\)](#page-56-1).

the module.

**[SWS\_EcuM\_02858]** ⌈

⌋ ()

**[SWS\_EcuM\_02926]** ⌈

*Service ID[hex]:* 0x48

*Parameters (out):* None *Return value:* None

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-133-1"></span>**8.6.5.3 EcuM\_StopWakeupSources**

)

None

validation.

*Available via:* EcuM\_Externals.h

<span id="page-133-0"></span>**8.7 Expected Interfaces**

*Service name:* EcuM\_StopWakeupSources

*Syntax:* void EcuM\_StopWakeupSources(

WakeupValidation Sequence (see section [7.6.4](#page-56-1) [Activities in the WakeupValidation](#page-56-1) 

EcuM\_WakeupSourceType wakeupSource

*Parameters (in):* wakeupSource --

*Description:* The callout shall stop the given wakeup source(s) after unsuccessful wakeup

WakeupValidation Sequence (see section [7.6.4](#page-56-1) [Activities in the WakeupValidation](#page-56-1) 

The EcuM Manager module invokes EcuM\_StopWakeupSources in the

In this chapter all interfaces required from other modules are listed.

*API function Header File Description*

process events reported by BSW-modules.

Scheduler part of the RTE of the core on which it

This service releases all system resources allocated by the Basic Software Scheduler part

system resources used by the Basic Software Scheduler part of the RTE for the core on which

partial network cluster.

hardware, if supported.

channel.

is called.

on that core.

it is called.

ComM\_EcuM\_WakeUpIndication ComM\_EcuM.h Notification of a wake up on the corresponding

Dem\_Init Dem.h Initializes or reinitializes this module. Dem\_PreInit Dem.h Initializes the internal states necessary to

Mcu\_GetResetReason Mcu.h The service reads the reset type from the

SchM\_Deinit SchM.h SchM\_Deinit is used to finalize Basic Software

SchM\_Init SchM.h SchM\_Init is intended to allocate and initialize

**Table 9 - Mandatory interfaces**

This chapter defines all interfaces which are required to fulfill an optional functionality

BswM\_EcuM\_RequestedState BswM\_EcuM.h Function called by EcuM to notify about current Status of

the Run Request Protocol.

Adc\_Init Adc.h Initializes the ADC hardware units and driver.

Det\_Init Det.h Service to initialize the Default Error Tracer. Det\_ReportError Det.h Service to report development errors.

Can\_Init Can.h This function initializes the module. CanTrcv\_Init CanTrcv.h Initializes the CanTrcv module.

EthSwt\_Init EthSwt.h Initializes the Ethernet Switch Driver

EthTrcv\_Init EthTrcv.h Initializes the Ethernet Transceiver Driver

Eth\_Init Eth.h Initializes the Ethernet Driver

Fls\_Init Fls.h Initializes the Flash Driver.

Mcu\_Init Mcu.h This service initializes the MCU driver. Mcu\_PerformReset Mcu.h The service performs a microcontroller reset. Mcu\_SetMode Mcu.h This service activates the MCU power modes.

Dem\_Shutdown Dem.h Shuts down this module.

GetResource Os.h --

ReleaseResource Os.h --

ShutdownOS Os.h -- StartOS Os.h --

*API function Header File Description*

<span id="page-134-0"></span>**8.7.1 Optional Interfaces**

**[SWS\_EcuM\_02859]** ⌈

of the module.

⌋ ()

135 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

EthSwt\_SwitchInit EthSwt.h Initializes the indexed swtich with a given configuration

for the switch index

136 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*Description:* This callback shall provide BSW module initializations to be called by the BSW

Fr\_Init Fr.h Initializes the Fr.

FrTrcv\_Init FrTrcv.h This service initializes the FrTrcv.

Icu\_Init Icu.h This function initializes the driver.

Gpt\_Init Gpt.h Initializes the GPT driver.

Lin\_Init Lin.h Initializes the LIN module.

Ocu\_Init Ocu.h Service for OCU initialization. Port\_Init Port.h Initializes the Port Driver module. Pwm\_Init Pwm.h Service for PWM initialization.

Spi\_Init Spi.h Service for SPI initialization.

Wdg\_Init Wdg.h Initializes the module.

⌋ ()

<span id="page-135-0"></span>**8.7.2 Configurable interfaces**

**[SWS\_EcuM\_91001]** ⌈

*Service ID[hex]:* 0x28

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Available via:* EcuM.h

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.7.2.1 Callbacks from the STARTUP phase**

*Service name:* EcuM\_AL\_DriverInitBswM\_<x>

void

)

None

Mode Manager.

*Syntax:* void EcuM\_AL\_DriverInitBswM\_<x>(

GetCoreID Os.h The function returns a unique core identifier.

LinTrcv\_Init LinTrcv.h Initializes the Lin Transceiver Driver module.

IoHwAb\_Init<Init\_Id> IoHwAb.h Initializes either all the IO Hardware Abstraction software

ShutdownAllCores Os.h After this service the OS on all AUTOSAR cores is shut

StartCore Os.h It is not supported to call this function after StartOS().

on the core.

WdgM\_PerformReset WdgM.h Instructs the Watchdog Manager to cause a watchdog reset.

**Table 10 - Optional Interfaces**

or is a part of the IO Hardware Abstraction.

down. Allowed at TASK level and ISR level and also internally by the OS. The function will never return. The

The function starts the core specified by the parameter CoreID. The OUT parameter allows the caller to check whether the operation was successful or not. If a core is started by means of this function StartOS shall be called

function will force other cores into a shutdown.

137 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

The EcuM\_AL\_DriverInitBswM\_<x> callbacks are called by the BSW Mode Manager during initialization. The ECU Manager module configuration tool must generate a default implementation of the EcuM\_AL\_DriverInitBswM\_<x> callbacks from the sequence of modules defined in the EcuMDriverInitListBswM configuration container

**[SWS\_EcuM\_04114]** ⌈EcuM\_AL\_DriverInitBswM\_<x> is generated for every

EcuM\_AL\_DriverInitBswM\_<x>, where <x> represents the short name of the

This chapter specifies the port interfaces and ports needed to access the ECU

The EcuM\_ShutdownTarget client-server interface allows an SW-C to select a

Note that the ECU Manager module does not offer a port interface to allow a SW-C

<span id="page-136-1"></span>**8.8.1 Ports and Port Interface for EcuM\_ShutdownTarget Interface**

shutdown target which will be respected during the next shutdown phase.

Comment A SW-C can select a shutdown target using this interface

0 E\_OK

1 E\_NOT\_OK

configured EcuMDriverInitListBswM. The name of the generated functions shall be

(see [ECUC\\_EcuM\\_00226\)](#page-190-2). See also SWS\_EcuM\_04110.

<span id="page-136-0"></span>EcuMDriverInitListBswM container.⌋()

Manager module over the VFB.

**8.8.1.1 General Approach**

to initiate shutdown, however.

Name EcuM\_ShutdownTarget

**8.8.1.2 Service Interfaces**

**[SWS\_EcuM\_03011]** ⌈

IsService true

Variation --

Possible Errors

Operations

**8.8 Specification of the Port Interfaces**

⌋ ()

Comment The shutdown target of the previous shutdown

The sleep mode (if target is

mechanism (if target is

shutdown

Comments Returns the selected shutdown cause as set by the operation SelectShutdownCause.

Type EcuM\_ShutdownCauseType

Comment The selected cause of the next shutdown

Type EcuM\_ShutdownModeType

ECUM\_SHUTDOWN\_TARGET\_SLEEP) or the reset

ECUM\_SHUTDOWN\_TARGET\_RESET) of the

Type EcuM\_ShutdownTargetType

138 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

Comments Returns the currently selected shutdown target for the next shutdown as set by the

GetLastShutdownTarget

shutdownTarget

shutdownMode

Variation --

Parameters

Possible Errors

GetShutdownCause

Parameters shutdownCause

Variation --

Possible Errors

GetShutdownTarget

Variation --

Comments Returns the shutdown target of the previous shutdown

Variation --

Comment

Variation --

Variation --

E\_OK Operation successful

operation SelectShutdownTarget.

Direction OUT

E\_NOT\_OK The shutdown cause has not been set

Parameters shutdownTarget Comment The shutdown target of the next shutdown

E\_OK Operation successful

E\_NOT\_OK Operation not successful

Direction OUT

Direction OUT

Type EcuM\_ShutdownTargetType

The sleep mode (if target is

mechanism (if target is

shutdown

Type EcuM\_ShutdownModeType

Comment The selected shutdown cause

Type EcuM\_ShutdownCauseType

ECUM\_SHUTDOWN\_TARGET\_SLEEP) or the reset

ECUM\_SHUTDOWN\_TARGET\_RESET) of the

Variation --

Comment

Variation --

Variation --

Direction IN

E\_NOT\_OK The new shutdown cause was not set

Comments The SW-C selects the cause corresponding to the next shutdown target

Variation --

Direction IN

E\_OK Operation successful

E\_OK Operation successful

E\_NOT\_OK Operation not successful

Direction OUT

shutdownMode

Possible Errors

SelectShutdownCause

Parameters shutdownCause

SelectShutdownTarget

shutdownTarget

Variation --

Parameters

Comments --

Variation --

Possible Errors

Direction OUT

139 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

Comment The selected shutdown cause

Type EcuM\_ShutdownTargetType

shutdownMode Comment The identfier of a sleep mode (if shutdownTarget is

ECUM\_SHUTDOWN\_TARGET\_SLEEP) or a reset

ECUM\_SHUTDOWN\_TARGET\_RESET) as defined by

mechanism (if shutdownTarget is

configuration.

Variation --

Direction IN

E\_OK The new shutdown target was set.

sleep or reset mode (see [ECUC\\_EcuM\\_00132\)](#page-182-1) relevant to SelectShutdownTarget, GetShutdownTarget and

<span id="page-139-0"></span>**8.8.2 Port Interface for EcuM\_BootTarget Interface**

otherwise it shall be ignored.⌋()

**8.8.2.1 General Approach**

**8.8.2.2 Service Interfaces**

Name EcuM\_BootTarget

EcuM\_BootTarget.

0 E\_OK

1 E\_NOT\_OK

EcuM\_BootTarget.

**[SWS\_EcuM\_03012]** ⌈

IsService true

Variation --

Possible Errors

Operations

E\_NOT\_OK The new shutdown target was not set

**[SWS\_EcuM\_02979]** ⌈The shutdownMode parameter shall determine the specific

ECUM\_SHUTDOWN\_TARGET\_SLEEP or ECUM\_SHUTDOWN\_TARGET\_RESET,

A SW-C that wants to select a boot target must require the client-server interface

Comment A SW-C that wants to select a boot target must use the client-server interface

GetLastShutdownTarget. The ECU Manager module shall only use the shutdownMode parameter is if the shutdownTarget parameter is equal to

Possible Errors

⌋ ()

Type EcuM\_ShutdownModeType

140 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

Comment The currently selected boot target

Type EcuM\_BootTargetType

Comment The selected boot target

Type EcuM\_BootTargetType

Variation --

Variation --

Direction IN

A SW-C that wants to use an alarm clock must require the client-server interface

The EcuM\_AlarmClock interface uses port-defined argument values to identify the user that manages its alarm clock. See [SWS\_Rte\_1350] in the [Specification of RTE](#page-14-0)

<span id="page-140-0"></span>**8.8.3 Port Interface for EcuM\_AlarmClock Interface**

[\[15\]](#page-14-0) for a description of port-defined argument values.

E\_OK The new boot target was accepted by EcuM

E\_NOT\_OK The new boot target was not accepted by EcuM

Possible Errors E\_OK Operation successful (the service always succeeds)

Direction OUT

141 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

GetBootTarget

Variation --

Parameters target

Comments Selects a boot target

SelectBootTarget

Possible Errors

⌋ ()

Variation --

Parameters target

**8.8.3.1 General Approach**

**8.8.3.2 Service Interfaces [SWS\_EcuM\_04105]** ⌈

EcuM\_AlarmClock.

Comments Returns the current boot target

142 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

ECUM\_E\_PAST The desired point in time has already passed

Comment

Variation --

Direction IN

Absolute time in seconds. Note that, absolute alarms use knowledge of the

current time

Type EcuM\_TimeType

Name EcuM\_AlarmClock

IsService true

Possible Errors

Operations

AbortWakeupAlarm

Variation --

SetAbsWakeupAlarm

Variation --

Parameters time

Possible Errors

Possible Errors

EcuM\_AlarmClock.

0 E\_OK

1 E\_NOT\_OK

4 ECUM\_E\_PAST

Comment A SW-C that wants to use an alarm clock must use the client-server interface

Variation {ecuc(EcuM/EcuMFlexGeneral/EcuMAlarmClockPresent)} == True

3 ECUM\_E\_EARLIER\_ACTIVE

5 ECUM\_E\_NOT\_ACTIVE

Comments Aborts the wakeup alarm previously set by this user

E\_OK Operation successful

ECUM\_E\_NOT\_ACTIVE No active alarm found

E\_OK Operation successful

ECUM\_E\_EARLIER\_ACTIVE An earlier alarm is already set

E\_NOT\_OK Service failed

E\_NOT\_OK Service failed

Comments Sets the user's wakeup alarm to an absolute point in time

Comment Absolute time in seconds since battery

Comment Relative time from now in seconds

Type EcuM\_TimeType

Variation --

Direction IN

connect

Type EcuM\_TimeType

Variation --

Direction IN

E\_OK Operation successful

E\_NOT\_OK Service failed

Comments Sets a user's wakeup alarm relative to the current point in time

E\_OK Operation successful

ECUM\_E\_EARLIER\_ACTIVE An earlier alarm is already set

E\_NOT\_OK Service failed

<span id="page-142-0"></span>**8.8.4 Port Interface for EcuM\_Time Interface**

**8.8.4.1 General Approach**

server interface EcuM\_Time.

**8.8.4.2 Data Types**

143 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

A SW-C that wants to use the time functionality of the EucM must require the client-

SetClock

Possible Errors

Variation --

Parameters time

SetRelWakeupAlarm

Variation --

Parameters time

Possible Errors

⌋ ()

Comments Sets the EcuM clock time to the provided value

144 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

E\_NOT\_OK time points to NULL or the module is not initialized

The EcuM\_Time service does not have any specific data types.

0 E\_OK

Comments Returns the current value of the EcuM clock (i.e. the time in seconds since battery

Type EcuM\_TimeType

E\_NOT\_OK time points to NULL or the module is not initialized

Comments Returns the current value of the master alarm clock (the minimum absolute time of

Type EcuM\_TimeType

Variation --

E\_OK Operation successful

Direction OUT

Variation --

E\_OK Operation successful

all user alarm clocks)

Direction OUT

1 E\_NOT\_OK

Comment Absolute time in seconds since battery connect

Comment Absolute time in seconds for next wakeup.

0xFFFFFFFF means no active alarm.

Name EcuM\_Time

Comment --

Variation --

connect)

IsService true

**8.8.4.3 Service Interfaces [SWS\_EcuM\_04109]** ⌈

Possible Errors

GetCurrentTime

Variation --

Parameters time

Possible Errors

GetWakeupTime

Variation --

Parameters time

Possible Errors

Operations

145 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

E\_NOT\_OK The request was not accepted by EcuM, a detailed error condition

⌋ ()

**[SWS\_EcuM\_04130]**

 requesting RUN releasing RUN

**8.8.5.1 General Approach**

EcuM\_StateRequest.

**8.8.5.2 Data Types**

**8.8.5.3 Service Interfaces**

IsService true

Variation --

Possible Errors

ReleasePOSTRUN

Comments --

Variation --

Operations

Possible Errors

**[SWS\_EcuM\_04131]** ⌈

 requesting POST\_RUN releasing POST\_RUN ⌋( SRS\_ModeMgm\_09116)

No data types are needed for this interface.

Name EcuM\_StateRequest

Comment Interface to request a specific ECU state

0 E\_OK

1 E\_NOT\_OK

E\_OK The request was accepted by EcuM

<span id="page-144-0"></span>**8.8.5 Port Interface for EcuM\_StateRequest Interface**

⌈The ECU State Manager module shall provide System Services for the following functionalities when the container EcuMModeHandling (see 10.2.1) is available:

A SW-C which needs to keep the ECU alive or needs to execute any operations

This interface uses port-defined argument values to identify the user that requests modes. See [SWS\_Rte\_1350] for a description of port-defined argument values.

before the ECU is shut down shall require the client-server interface

146 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**[SWS\_EcuM\_04132]** ⌈ The mode port of the ECU State Manager module shall

was sent to DET

E\_OK The request was accepted by EcuM

E\_OK The request was accepted by EcuM

E\_OK The request was accepted by EcuM

was sent to DET

<span id="page-145-0"></span>**8.8.6 Port Interface for EcuM\_CurrentMode Interface**

**8.8.6.1 General Approach**

declare the following modes: STARTUP

> POST\_RUN SLEEP

SHUTDOWN

RUN

was sent to DET

was sent to DET

E\_NOT\_OK The request was not accepted by EcuM, a detailed error condition

E\_NOT\_OK The request was not accepted by EcuM, a detailed error condition

E\_NOT\_OK The request was not accepted by EcuM, a detailed error condition

ReleaseRUN

Possible Errors

Comments --

Variation --

RequestPOSTRUN

Comments --

Variation --

Possible Errors

RequestRUN

Possible Errors

⌋ ()

Comments --

Variation --

147 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

Modes POST\_RUN --

This definition is a simplified view of ECU Modes that applications do need to know. It

**[SWS\_EcuM\_04133]** ⌈ Mode changes shall be notified to SW-Cs through the RTE

This specification assumes that the port name is currentMode and that the direct API of RTE will be used. Under these conditions mode changes signaled by invoking

where mode is the new mode to be notified. The value range is specified by the

A SW-C which wants to be notified of mode changes should require the mode switch

The mode declaration group EcuM\_Mode represents the modes of the ECU State

does not restrict or limit in any way how application modes could be defined.

Applications modes are completely handled by the application itself.

Rte\_StatusType Rte\_Switch\_currentMode\_currentMode(

Rte\_ModeType\_EcuM\_Mode mode)

previous requirement. The return value shall be ignored.

Manager module that will be notified to the SW-Cs.

Name EcuM\_Mode

Initial mode STARTUP

On transition value --

Kind ModeDeclarationGroup

Category ALPHABETIC\_ORDER

⌋(SRS\_ModeMgm\_09116)

mode ports when the mode change occurs.

interface EcuM\_CurrentMode. ⌋()

ModeDeclarationGroup EcuM\_Mode {

initialMode = STARTUP

**8.8.6.2 Data Types**

{ STARTUP,

**[SWS\_EcuM\_04107]** ⌈

RUN, POST\_RUN, SLEEP, SHUTDOWN

}

};

RUN --

SHUTDOWN --

SLEEP --

STARTUP --

WAKE\_SLEEP --

Description --

Name EcuM\_CurrentMode

Comment Interface to read the current ECU mode

**8.8.6.4 Definition of the ECU Manager Service**

implementation does not depend on these definitions.

required these ECU Manager module ports from the RTE.

The EcuM provides the following ports:

Name AlarmClock\_{UserName}

**[SWS\_EcuM\_03017]** ⌈

ModeGroup currentMode EcuM\_Mode

This section provides guidance on the definition of the ECU Manager module

of ports provided by the ECU Manager module service). Also note a SW-C's

Service. Note that these definitions can only be completed during ECU configuration (since certain ECU Manager module configuration parameters determine the number

In an AUTOSAR system, there are ports both above and below the RTE. The ECU Manager module service description defines ports provided to the RTE and the descriptions of every SW-C that uses this service must contain "service ports" which

**8.8.6.3 Service Interfaces**

**[SWS\_EcuM\_04108]** ⌈

IsService true

Variation --

⌋ ()

⌋ ()

148 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

defined argument values to identify the user that manages its alarm clock.

Description Provides to SW-Cs an alarm clock. The EcuM\_AlarmClock port uses port-

Kind ProvidedPort Interface EcuM\_AlarmClock

{ecuc(EcuM/EcuMConfiguration/

EcuMFlexUser.value)}

{ecuc(EcuM/EcuMFlexGeneral/EcuMAlarmClockPresent)} == true UserName = {ecuc(EcuM/EcuMConfiguration/EcuMFlexConfiguration/

Description Provides an interface to SW-Cs to select a new boot target and query the current boot

Description Provides an interface to SW-Cs to select a new shutdown target and query the current

EcuMFlexConfiguration/EcuMFlexUserConfig/

149 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

Port Defined Argument Value(s)

Variation

**[SWS\_EcuM\_04110]** ⌈

Name BootTarget\_{UserName}

target.

Name ShutdownTarget\_{UserName}

shutdown target.

**[SWS\_EcuM\_04111]** ⌈

**[SWS\_EcuM\_04112]** ⌈

Description --

Variation --

**[SWS\_EcuM\_04113]** ⌈ Name time

Variation --

Name currentMode

⌋ ()

⌋ ()

⌋ ()

⌋ ()

Value

Type EcuM\_UserType

EcuMAlarmClock.SHORT-NAME)}

Kind ProvidedPort Interface EcuM\_BootTarget

Variation UserName = {ecuc(EcuM/EcuMConfiguration/EcuMFlexConfiguration/ EcuMFlexUserConfig/EcuMFlexUser.SHORT-NAME)}

Kind ProvidedPort Interface EcuM\_ShutdownTarget

Variation UserName = {ecuc(EcuM/EcuMConfiguration/EcuMFlexConfiguration/ EcuMFlexUserConfig/EcuMFlexUser.SHORT-NAME)}

Kind ProvidedPort Interface EcuM\_CurrentMode

Kind ProvidedPort Interface EcuM\_Time

Description Provides the EcuM's time service to SWCs

150 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**[SWS\_EcuM\_03009]** ⌈If Development Error Detection is enabled for this module, then all functions shall test input parameters and running conditions and use the

⌋ ()

**[SWS\_EcuM\_04135]** ⌈

Port Defined Argument Value(s)

**[SWS\_EcuM\_04094]**

generated by the RTE.

**[SWS\_EcuM\_04095]**

a EcuM runs in. ⌋()

functions to cross partition boundaries.

<span id="page-149-0"></span>**8.9 API Parameter Checking**

following error codes in an adequate way:

⌋ ()

Name StateRequest\_{UserName}

Kind ProvidedPort Interface EcuM\_StateRequest

Type EcuM\_UserType

Description Provides an interface to SW-Cs to request state changes of the ECU state.

Variation UserName = {ecuc(EcuM/EcuMConfiguration/EcuMFlexConfiguration/ EcuMFlexUserConfig/EcuMFlexUser.SHORT-NAME)}

⌈In the case of a MultiCore ECU, the EcuM AUTOSAR service (Standardized

⌈In the case of a MultiCore ECU, the EcuM C-API Interfaces (Standardized

Interfaces) which are used by other BSW modules shall be offered in every partition

The C-API interfaces which are used by other BSW module to communicate with the EcuM are offered by every EcuM instance because every EcuM instance can do some independent actions. If BSW modules want to use the EcuM but are inside partitions that contain no own EcuM instance. These modules can use the SchM

Although the EcuM service interfaces are available on every core (see section 7.9 MultiCore for details), the EcuC allows the provided ports to be bound to the interface on a particular partition, and therefore to a particular core (see the Specification of ECU Configuration [5]) and only that port will be visible to the VFB. In the case of Multi-Core, this should be bound to the master core. SW-Cs and CDDs on the ECU that need to access EcuM Services can access the master core via the IOC as

AUTOSAR Interfaces) may be offered on one or more cores. ⌋()

The port uses port-defined argument values to identify the user.

Value {ecuc(EcuM/EcuMConfiguration/EcuMFlexConfiguration/ EcuMFlexUserConfig/EcuMFlexUser.value)}

151 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

ECUM\_E\_UNINIT

⌋(SRS\_BSW\_00323)

 ECUM\_E\_SERVICE\_DISABLED ECUM\_E\_PARAM\_POINTER ECUM\_E\_INVALID\_PAR

Specific development errors are listed in the functions, where they apply.

152 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

The Wake-up Sequences show how a number of modules cooperate to put the ECU into a sleep state to be able to wake up and startup the ECU when a wake up event

The General Purpose Timer (GPT) is one of the possible wake up sources. Usually the GPT is started before the ECU is put to sleep and the hardware timer causes an interrupt when it expires. The interrupt wakes the microcontroller, and executes the interrupt handler in the GPT module. It informs the ECU State Manager module that a GPT wake up has occurred. In order to distinguish different GPT channels that caused the wake up, the integrator can assign a different wake up source identifier to

each GPT channel. [Figure 37](#page-153-0) shows the corresponding sequence of calls.

Sequence charts showing the behavior of the ECU Manager module in various states

are contained in the flow of the specification text. The following list shows all

<span id="page-151-0"></span>**9 Sequence Charts**

<span id="page-151-1"></span>**9.1 State Sequences**

<span id="page-151-3"></span>has occurred.

sequence charts presented in this specification.

Figure 3 – [STARTUP Phase](#page-33-2)

Figure 4 – [StartPreOS Sequence](#page-35-0)

Figure 5 - [StartPostOS Sequence](#page-37-1)

Figure 7 – SHUTDOWN Phase

Figure 8 – [OffPreOS Sequence](#page-44-1)

Figure 9 – [OffPostOS Sequence](#page-45-1)

Figure 11 – [GoSleep Sequence](#page-47-2)

Figure 14 – WakeupRestart Sequence

Figure 16 – [The WakeupValidation Sequence](#page-58-1)

Figure 10 – SLEEP Phase

Figure 12 – [Halt Sequence](#page-49-0)

Figure 13 - [Poll Sequence](#page-51-1)

<span id="page-151-2"></span>**9.2 Wakeup Sequences**

**9.2.1 GPT Wakeup Sequences**

«module» Gpt

If the Scheduler will not be acquired as resource it is not assured that the program flow continues after HALT instruction because re-scheduling takes place after occurrence of an ISR Cat 2.

> Return from interrupt()

Wakeup interrupt()

Integration Code «Peripheral»

«module» Os

Gpt\_StartTimer (Gpt\_ChannelType, Gpt\_ValueType)

Gpt\_EnableWakeup(Gpt\_ChannelType)

Gpt\_EnableWakeup()

Gpt\_SetMode(Gpt\_ModeType)

«module» EcuM

GOSLEEP

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

EcuM\_EnableWakeupSources()

SLEEP

Mcu\_SetMode (Mcu\_ModeType)

Mcu\_SetMode (Mcu\_ModeType)

Mcu\_SetMode()

DisableAllInterrupts()

EnableAllInterrupts()

EnableAllInterrupts()

Mcu\_SetMode()

GetResource()

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

DisableAllInterrupts()

WAKEUP I

EcuM\_DisableWakeupSources()

ReleaseResource()

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

«module» Mcu

HALT

Execution continues after HALT instruction.

EcuM\_CheckWakeup()

Gpt\_CheckWakeup()

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

Gpt\_CheckWakeup(EcuM\_WakeupSourceType)

EcuM\_SetWakeupEvent()

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

153 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

Gpt\_SetMode(Gpt\_ModeType)

Gpt\_DisableWakeup()

Gpt\_DisableWakeup(Gpt\_ChannelType)

Release Scheduler resource to allow other tasks to run.

AUTOSAR CP Release 4.4.0

GPT Hardware

154 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 37 – GPT wake up by interrupt**

<span id="page-153-0"></span>If the GPT hardware is capable of latching timer overruns, it is also possible to poll

the GPT for wake ups as shown in [Figure 38.](#page-155-0)

«module» Gpt

Mcu\_SetMode() puts the microcontroller in some power saving mode. In this mode software execution continues, but with reduced clock speed.

155 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

Mcu\_SetMode()

Mcu\_SetMode (Mcu\_ModeType)

EcuM\_SetWakeupEvent()

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

Gpt\_CheckWakeup(EcuM\_WakeupSourceType)

Gpt\_CheckWakeup()

EnableAllInterrupts()

DisableAllInterrupts()

ReleaseResource()

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

EcuM\_DisableWakeupSources()

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

tasks to run.

Gpt\_DisableWakeup(Gpt\_ChannelType)

Gpt\_SetMode(Gpt\_ModeType)

Gpt\_DisableWakeup()

Release Scheduler resource to allow other

«module» EcuM

GOSLEEP

SLEEP

loop WHILE no pending wakeup events

EcuM\_SleepActivity()

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

EcuM\_CheckWakeup()

EcuM\_SleepActivity()

EcuM\_EnableWakeupSources()

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

DisableAllInterrupts()

Mcu\_SetMode (Mcu\_ModeType)

Mcu\_SetMode()

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

GetResource()

EnableAllInterrupts()

opt Wakeup detected

WAKEUP I

Integration Code «module»

Os

Gpt\_StartTimer (Gpt\_ChannelType, Gpt\_ValueType)

«module» Mcu

Acquire the Scheduler to prevent other tasks

from running.

Gpt\_SetMode(Gpt\_ModeType)

Gpt\_EnableWakeup(Gpt\_ChannelType)

Gpt\_EnableWakeup()

156 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<span id="page-155-1"></span><span id="page-155-0"></span>**Figure 38 – GPT wake up by polling**

157 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

The Input Capture Unit (ICU) is another wake up source. In contrast to GPT, the ICU driver is not itself the wake up source. It is just the module that processes the wake

responsible for that wake up. This makes it necessary for EcuM\_CheckWakeup (see SWS\_EcuM\_02929) to ask the module that is the actual wake up source. In order to know which module to ask, the ICU has to pass the identifier of the wake up source

up interrupt. Therefore, only the driver of the wake up source can tell if it was

For shared interrupts the Integration Code may have to check multiple wake up sources within EcuM\_CheckWakeup (see SWS\_EcuM\_02929). To this end, the ICU has to pass the identifiers of all wake up sources that may have caused this interrupt

Since the ICU is only responsible for processing the wake up interrupt, polling the ICU is not sensible. For polling the wake up sources have to be checked directly as

to EcuM\_CheckWakeup. Note that, EcuM\_WakeupSourceType (see [8.2.4](#page-97-0) [EcuM\\_WakeupSourceType\)](#page-97-0) contains one bit for each wake up source, so that

multiple wake up sources can be passed in one call.

[Figure 39](#page-158-0) shows the resulting sequence of calls.

<span id="page-156-0"></span>**9.2.2 ICU Wakeup Sequences**

to EcuM\_CheckWakeup.

shown in Figure 38.

«module» Icu

Wakeup Source

If the Scheduler will not be acquired as resource it is not assured that the program flow continues after HALT instruction because re-scheduling takes place after occurrence of an ISR Cat 2.

158 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

Release Scheduler resource to allow other tasks to run.

Icu\_DisableWakeup()

Icu\_DisableWakeup(Icu\_ChannelType)

«module» EcuM

GOSLEEP

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

EcuM\_EnableWakeupSources()

SLEEP

Mcu\_SetMode (Mcu\_ModeType)

> activate PLL()

> > Mcu\_SetMode()

EnableAllInterrupts()

DisableAllInterrupts()

Mcu\_SetMode (Mcu\_ModeType) Mcu\_SetMode()

EnableAllInterrupts()

DisableAllInterrupts()

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

ReleaseResource()

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

EcuM\_DisableWakeupSources()

GetResource()

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

WAKEUP I

Integration Code «module»

«module» Mcu

Icu\_EnableWakeup() Icu\_EnableWakeup(Icu\_ChannelType)

HALT

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

EcuM\_CheckWakeup()

<Module>\_CheckWakeup()

Execution continues after HALT instruction.

«module» O s

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

<Module>\_CheckWakeup (EcuM\_WakeupSourceType)

EcuM\_SetWakeupEvent()

AUTOSAR CP Release 4.4.0

Wakeup interrupt()

Return from interrupt()

«Peripheral» ICU Hardware

159 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<span id="page-158-0"></span>**Figure 39 – ICU wake up by interrupt**

160 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<span id="page-159-0"></span>**9.2.3 CAN Wakeup Sequences**

Communication Manager module.

the integrator code of EcuM\_CheckWakeup().

CanIf\_CheckWakeup() was called with.

sense to configure them with different wake up sources.

On CAN a wake up can be detected by the transceiver or the communication controller using either an interrupt or polling. Wake up source identifiers should be shared between transceiver and controller as the ECU State Manager module only

In interrupt case or in shared interrupt case it is not clear which specific wake up source (CAN controller, CAN transceiver, LIN controller etc.) detected the wake up.

EcuM\_CheckWakeup(wakeupSource), which could stand for a shared interrupt or just for an interrupt channel, to specific wake up sources which are passed to

CanIf\_CheckWakeup(WakeupSource). So here the parameters wakeupSource from EcuM\_CheckWakeup() could be different to WakeupSource of CanIf\_CheckWakeup or they could equal. It depends on the hardware topology and the implementation in

During CanIf\_CheckWakeup(WakeupSource) the CAN Interface module (CanIf) will check if any device (CAN communication controller or transceiver) is configured with the value of "WakeupSource". If this is the case, the device is checked for wake up via the corresponding device driver module. If the device detected a wake up, the device driver informs EcuM via EcuM\_SetWakeupEvent(sources). The parameter "sources" is set to the configured value at the device. Thus it is set to the value

Multiple devices might be configured with the same wake up source value. But if devices are connected to different bus medium and they are wake-able, it makes

The following CAN Wake-up Sequences are partly optional, because there is no specification for the "Integration Code". Thus it is implementation specific if e.g. during EcuM\_CheckWakeup() the CanIf is called to check the wake up source.

needs to know the network that has woken up and passes that on to the

Therefore the integrator has to assign the derived wakeupSource of

«module» CanTrcv

«module» Can

CanTrcv\_SetWakeupMode(uint8, CanTrcv\_TrcvWakeupModeType)

CanTrcv\_CheckWakeup(uint8): Std\_ReturnType

> Return from interrupt()

Wakeup interrupt()

CanTrcv\_SetWakeupMode(uint8, CanTrcv\_TrcvWakeupModeType)

«module» CanIf

«module» Icu

CanSM will have called CanIf\_SetControllerMode and CanIf\_SetTransceiverMode when going to sleep.

If the Scheduler will not be acquired as resource it is not assured that the program flow continues after HALT instruction because re-scheduling takes place after occurrence of an ISR Cat 2.

«module» Mcu

CanIf\_SetTrcvWakeupMode(uint8, CanTrcv\_TrcvWakeupModeType)

Icu\_EnableWakeup(Icu\_ChannelType)

HALT

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

CanIf\_CheckWakeup(EcuM\_WakeupSourceType):

Std\_ReturnType

activate PLL()

Execution continues after HALT instruction.

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

«module» Os

«module» Integration Code

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

EcuM

GOSLEEP

SLEEP

WAKEUP I

WAKEUP VALIDATION ReleaseResource(uint8)

DisableAllInterrupts()

Mcu\_SetMode (Mcu\_ModeType)

EnableAllInterrupts()

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

EnableAllInterrupts()

Mcu\_SetMode()

Mcu\_SetMode (Mcu\_ModeType)

DisableAllInterrupts()

GetResource(uint8)

161 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

Release Scheduler resource to allow other tasks to run.

CanIf\_SetTrcvWakeupMode(uint8, CanTrcv\_TrcvWakeupModeType)

Icu\_DisableWakeup(Icu\_ChannelType)

AUTOSAR CP Release 4.4.0

«Peripheral» CanController

«Peripheral» CAN Transceiver Hardware

162 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 41 – CAN controller wake up by interrupt**

Wake up by polling is possible both for CAN transceiver and controller. The ECU State Manager module will regularly check the CAN Interface module, which in turn asks either the CAN Driver module or the CAN Transceiver Driver module depending

<span id="page-161-0"></span>**Figure 40 – CAN transceiver wake up by interrupt** [Figure 40](#page-161-0) shows the CAN transceiver wakeup via interrupt. The interrupt is usually

A CAN controller wakeup by interrupt works similar to the GPT wakeup. Here the interrupt handler and the CheckWakeup functionality are both encapsulated in the

> «module» Icu

If the Scheduler will not be acquired as resource it is not assured that the program flow continues after HALT instruction because re-scheduling takes place after occurrence of an ISR Cat 2.

CanIf

handled by the ICU Driver as described in Chapter [9.2.2.](#page-155-1)

Integration Code «module»

«module» Mcu

CanSM will have called CanIf\_SetControllerMode and CanIf\_SetTransceiverMode when going to sleep.

HALT

CanIf\_CheckWakeup(EcuM\_WakeupSourceType) :

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

Std\_ReturnType

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

Execution continues after HALT instruction.

Release Scheduler resource to allow other tasks to run.

CAN Driver module, as shown in [Figure 41.](#page-161-1)

«module» Os

«module» EcuM

GOSLEEP

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

GetResource(uint8)

DisableAllInterrupts()

Mcu\_SetMode(Mcu\_ModeType)

Activate PLL()

Mcu\_SetMode()

Mcu\_SetMode(Mcu\_ModeType)

EnableAllInterrupts()

DisableAllInterrupts()

ReleaseResource(uint8)

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

SLEEP

WAKEUP I

<span id="page-161-1"></span>WAKEUP VALIDATION AUTOSAR CP Release 4.4.0

«Peripheral» CanController

«Peripheral» CAN Transceiver Hardware

«module» CanTrcv

Wakeup interrupt()

Return from interrupt()

«module» Can

Can\_CheckWakeup(Std\_ReturnType, uint8)

«module» CanTrcv

«module» Can

Can\_CheckWakeup(Std\_ReturnType, uint8)

CanTrcv\_CheckWakeup(Std\_ReturnType, uint8)

163 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 42 – CAN controller or transceiver wake up by polling**

<span id="page-162-0"></span>After the detection of a wake up event from the CAN transceiver or controller by

Release Scheduler resource to allow other tasks to run.

either interrupt or polling, the wake up event can be validated (see

on the wake up source parameter passed to the CAN Interface module, as shown in

«module» Icu

Mcu\_SetMode() puts the microcontroller in some power saving mode. In this mode software execution continues, but with reduced clock speed.

«module» Mcu

CanSM will have called CanIf\_SetControllerMode and CanIf\_SetTransceiverMode when going to sleep.

CanIf\_CheckWakeup(EcuM\_WakeupSourceType) :

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

Std\_ReturnType

Acquire the Scheduler to prevent other tasks from running.

«module» Os

«module» CanIf

[Figure 42.](#page-162-0)

EcuM

GOSLEEP

SLEEP

«module» Integration Code

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

GetResource(uint8)

DisableAllInterrupts()

EnableAllInterrupts()

Mcu\_SetMode(Mcu\_ModeType)

loop WHILE no pending wakeup events

EcuM\_SleepActivity()

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

[CAN Controller]

opt Wakeup Detected

[CAN Transceiver] opt Wakeup Detected

WAKEUP I

WAKEUP VALIDATION

alt WakeupSource parameter of CanIf\_CheckWakeup()

DisableAllInterrupts()

EnableAllInterrupts()

ReleaseResource(uint8)

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

Mcu\_SetMode(Mcu\_ModeType) Mcu\_SetMode()

AUTOSAR CP Release 4.4.0

«Peripheral» CanController

«Peripheral» CAN Transceiver Hardware

164 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

[SWS\\_EcuM\\_02566\)](#page-58-2). This is done by switching on the corresponding CAN

module are mentioned.

SWS\_EcuM\_02925).

will forward CAN messages.

transceiver and controller in EcuM\_StartWakeupSources (see SWS\_EcuM\_02924). It depends on the used CAN transceivers and controllers, which function calls in Integrator Code EcuM\_StartWakeupSource are necessary. In Figure 43 e.g. the needed function calls to start and stop the wake up sources from CAN state manager

Note that, although controller and transceiver are switched on, no CAN message will

Only when the corresponding PDU channel modes of the CanIf are set to "Online", it

The CanIf recognizes the successful reception of at least one message and records it

The ECU State Manager module will, after successful validation, continue the normal

be forwarded by the CAN interface module (CanIf) to any upper layer module.

as a successful validation. During validation the ECU State Manager module regularly checks the CanIf in Integrator Code EcuM\_CheckValidation (see

EcuM\_StopWakeupSources (see SWS\_EcuM\_02926) and go back to sleep.

startup of the CAN network via the Communication Manager module. Otherwise, it will shutdown the CAN controller and transceiver in

The resulting sequence is shown in [Figure 43.](#page-165-0)

«module» Icu

165 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

«module» EcuM

WAKEUP VALIDATION

loop Validate Wakeup Event

EcuM\_CheckValidation(EcuM\_WakeupSourceType)

Stop validation timeout()

Start validation timeout()

NetworkHandleType)

EcuM\_StartWakeupSources(EcuM\_WakeupSourceType)

CanSM\_StartWakeupSource(Std\_ReturnType,

alt Check Validation Result [SUCCESSFUL VALIDATION]

[NO VALIDATION YET]

[VALIDATION TIMEOUT]

GOSLEEP

CanSM\_StopWakeupSource(Std\_ReturnType,

NetworkHandleType)

EcuM\_StopWakeupSources(EcuM\_WakeupSourceType)

Detect validation timeout()

Integration Code «module»

«module» CanSM

Mcu

On CAN successful validation is indicated by

CanIf\_CheckValidation(EcuM\_WakeupSourceType)

a correctly received message.

EcuM\_ValidateWakeupEvent(EcuM\_WakeupSourceType)

AUTOSAR CP Release 4.4.0

«module» CanIf

166 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<span id="page-165-0"></span>**Figure 43 – CAN wake up validation**

167 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<span id="page-166-0"></span>**9.2.4 LIN Wakeup Sequences**

[Figure 44](#page-167-0) shows the LIN transceiver wakeup via interrupt. The interrupt is usually

handled by the ICU Driver as described in Chapter [9.2.2.](#page-155-1)

«module» Lin

Wakeup interrupt()

Return from interrupt()

LinTrcv\_CheckWakeup(uint8)

«module» LinIf

LinSM will already have called LinIf\_GotoSleep when changing to NO\_COM state. In Sleep state the LIN Controller is wakeable or not by configuration.

«module» Icu

If the Scheduler will not be acquired as resource it is not assured that the program flow continues after HALT instruction because re-scheduling takes place after occurrence of an ISR Cat 2.

«module» Mcu

HALT

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

LinIf\_CheckWakeup(EcuM\_WakeupSourceType)

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

Execution continues after HALT instruction.

Mcu\_SetMode()

Activate PLL()

DisableAllInterrupts()

EnableAllInterrupts()

ReleaseResource(uint8)

EnableAllInterrupts()

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

Mcu\_SetMode (Mcu\_ModeType) «module» Os

Icu\_EnableWakeup(Icu\_ChannelType)

«module» Integration Code

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

GetResource(uint8)

DisableAllInterrupts()

Mcu\_SetMode (Mcu\_ModeType)

EcuM

GOSLEEP

SLEEP

WAKEUP I

<span id="page-167-0"></span>168 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 44 – LIN transceiver wake up by interrupt**

Release Scheduler resource to allow other tasks to run.

Icu\_DisableWakeup(Icu\_ChannelType)

AUTOSAR CP Release 4.4.0

«module» LinTrcv

«Peripheral» Lin Transceiver Hardware

169 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 45 – LIN controller wake up by interrupt**

Release Scheduler resource to allow other tasks to run.

LinSM, which will then call LinIf\_Wakeup.

EcuM will later inform ComM about the wakeup which in turn will inform

As shown in Figure 46, the LIN controller wake up by interrupt works similar to the CAN controller wake up by interrupt. In both cases the Driver module encapsulates

> «module» Icu

If the Scheduler will not be acquired as resource it is not assured that the program flow continues after HALT instruction because re-scheduling takes place after occurrence of an ISR Cat 2.

LinSM will already have called LinIf\_GotoSleep when changing to NO\_COM state. In Sleep state the LIN Controller is wakeable or not by configuration.

«module» Mcu

Nothing to be done in this callout.

HALT

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

LinIf\_CheckWakeup(EcuM\_WakeupSourceType)

Execution continues after HALT instruction.

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

Mcu\_SetMode()

Mcu\_SetMode (Mcu\_ModeType)

EnableAllInterrupts()

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

DisableAllInterrupts()

EnableAllInterrupts()

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

«module» Os

«module» LinIf

«module» Lin

Lin\_CheckWakeup(uint8)

the interrupt handler.

«module» Integration Code

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

DisableAllInterrupts()

Mcu\_SetMode (Mcu\_ModeType)

> Activate PLL()

EcuM

GOSLEEP

SLEEP

WAKEUP I

AUTOSAR CP Release 4.4.0

«module» LinTrcv

Wakeup interrupt()

Return from interrupt()

«Peripheral» LinController/UART

170 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 46 – LIN controller or transceiver wake up by polling**

Wake up by polling is possible for LIN transceiver and controller. The ECU State Manager module will regularly check the LIN Interface module, which in turn asks either the LIN Driver module or the LIN Transceiver Driver module, as shown in

> «module» Icu

LinSM will already have called LinIf\_GotoSleep when changing to NO\_COM state. In Sleep state the LIN Controller is wakeable or not by configuration.

> Mcu\_SetMode() puts the microcontroller in some power saving mode. In this mode software execution continues, but with reduced clock speed.

«module» Mcu

Nothing to be done in this callout.

Acquire the Scheduler to prevent other tasks from running.

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

LinIf\_CheckWakeup(EcuM\_WakeupSourceType)

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

«module» Integration Code

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

Mcu\_SetMode (Mcu\_ModeType)

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

EcuM

GOSLEEP

SLEEP

loop WHILE no pendings wakeup events

GetResource(uint8)

alt WakeupSource parameter of LinIf\_CheckWakeup()

WAKEUP I

ReleaseResource(uint8)

Release Scheduler resource to allow other tasks to run.

<span id="page-169-0"></span>Note that LIN does not require wakeup validation.

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

Mcu\_SetMode (Mcu\_ModeType) «module» LinIf

«module» Lin

Lin\_CheckWakeup(uint8)

LinTrcv\_CheckWakeup(uint8)

\*

[Figure 46.](#page-169-0)

«module» O s

AUTOSAR CP Release 4.4.0

«module» LinTrcv

«Peripheral» Lin Transceiver Hardware

171 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

For FlexRay a wake up is only possible via the FlexRay transceivers. There are two transceivers for the two different channels in a FlexRay cluster. They are treated as

belonging to one network and thus, there should be only one wake up source

[Figure 47](#page-171-0) shows the FlexRay transceiver wakeup via interrupt. The interrupt is

usually handled by the ICU Driver as described in Chapter [9.2.2.](#page-155-1)

<span id="page-170-0"></span>**9.2.5 FlexRay Wakeup Sequences**

identifier configured for both channels.

«module» FrTrcv

172 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 47 – FlexRay transceiver wake up by interrupt**

<span id="page-171-0"></span>Note that in EcuM\_CheckWakeup (see SWS\_EcuM\_02929) there need to be two

separate calls to FrIf\_WakeupByTransceiver, one for each FlexRay channel.

«module» Os

Icu\_EnableWakeup()

Icu\_EnableWakeup(Icu\_ChannelType)

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

FrIf\_CheckWakeupByTransceiver(uint8, Fr\_ChannelType)

EcuM\_CheckWakeup()

Mcu

HALT

Execution continues after HALT instruction.

FrIf\_CheckWakeupByTransceiver()

EcuM\_SetWakeupEvent() EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

Mcu\_SetMode()

EnableAllInterrupts()

DisableAllInterrupts()

EnableAllInterrupts()

Mcu\_SetMode()

Mcu\_SetMode (Mcu\_ModeType)

activate PLL()

Release Scheduler resource to allow other tasks to run.

Icu\_DisableWakeup() Icu\_DisableWakeup(Icu\_ChannelType) «module» Icu

If the Scheduler will not be acquired as resource it is not assured that the program flow continues after HALT instruction because re-scheduling takes place after occurrence of an ISR Cat 2.

«module» FrIf

«module» Fr

This call has to be repeated for both FlexRay channels on the same network (i.e. FlexRay cluster)!

FrTrcv\_CheckWakeupByTransceiver(uint8)

Wakeup interrupt()

FrTrcv\_CheckWakeupByTransceiver()

Return from interrupt()

Integration Code «module»

«module» EcuM

GOSLEEP

SLEEP

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

GetResource()

DisableAllInterrupts()

EcuM\_EnableWakeupSources()

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

Mcu\_SetMode (Mcu\_ModeType)

opt Wakeup detected

WAKEUP I

EcuM\_DisableWakeupSources()

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

ReleaseResource()

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

AUTOSAR CP Release 4.4.0

«Peripheral» FlexRay Controller

«Peripheral» FlexRay Transceiver Hardware

«module» FrTrcv

«module» Fr

This call has to be repeated for both FlexRay channels on the

FrTrcv\_CheckWakeupByTransceiver()

FrTrcv\_CheckWakeupByTransceiver(uint8)

same network (i.e. FlexRay cluster)!

«module» FrIf

«module» Icu

Mcu\_SetMode() puts the microcontroller in some power saving mode. In this mode software execution continues, but with reduced clock speed.

«module» Mcu

Acquire the Scheduler to prevent other tasks from running.

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

EcuM\_SetWakeupEvent()

FrIf\_CheckWakeupByTransceiver()

FrIf\_CheckWakeupByTransceiver(uint8, Fr\_ChannelType)

«module» Os

Mcu\_SetMode()

Mcu\_SetMode (Mcu\_ModeType)

DisableAllInterrupts()

GetResource()

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

EnableAllInterrupts()

«module» Integration Code

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

loop WHILE no pending wakeup events

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

EcuM\_CheckWakeupEvent()

EcuM\_SleepActivity()

opt Wakeup detected

WAKEUP I

DisableAllInterrupts()

EnableAllInterrupts()

Mcu\_SetMode (Mcu\_ModeType)

Mcu\_SetMode()

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

ReleaseResource()

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

EcuM

GOSLEEP

SLEEP

173 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

**Figure 48 – FlexRay transceiver wake up by polling**

Release Scheduler resource to allow other tasks to run.

AUTOSAR CP Release 4.4.0

«Peripheral» FlexRay Controller

«Peripheral» FlexRay Transceiver Hardware

174 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*Description* This container holds the general, pre-compile configuration parameters.

<span id="page-173-0"></span>**10 Configuration specification**

*SWS Item* **ECUC\_EcuM\_00225 :** 

*Supported Config Variants* VARIANT-POST-BUILD

*SWS Item* **ECUC\_EcuM\_00116 :** 

*Container Name* EcuMGeneral

*Container Name Multiplicity Scope / Dependency* 

*Module Name EcuM*

*Post-Build Variant Support* true

EcuMFlexGeneral 0..1

*Included Containers* 

<span id="page-173-3"></span>**10.1.2 EcuMGeneral**

*Configuration Parameters* 

containers.

<span id="page-173-2"></span>**10.1.1 EcuM**

module ECU Manager.

In general, this chapter defines configuration parameters and their clustering into

Chapters 10.1 and 10.2 specify the structure (containers) and the parameters of the

<span id="page-173-1"></span>Chapter 10.3 specifies published information of the module ECU State Manager.

The following chapters summarize all configuration parameters. The detailed

but only if the implementation of the initialized BSW module supports this.

*Module Description* Configuration of the EcuM (ECU State Manager) module.

The following containers contain various references to initialization structures of BSW modules. NULL shall be a valid reference meaning 'no configuration data available'

EcuMConfiguration 1 This container contains the configuration (parameters) of the ECU State Manager.

EcuMGeneral 1 This container holds the general, pre-compile configuration parameters.

parameters for the EcuMFlex.

Only applicable if EcuMFlex is implemented.

This container holds the general, pre-compile configuration

**10.1Common Containers and configuration parameters**

meanings of the parameters describe Chapters 7 and Chapter 8.

175 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*SWS Item* **ECUC\_EcuM\_00108 :**  *Name* EcuMDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EcuM\_00118 :**  *Name* EcuMIncludeDet *Parent Container* EcuMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EcuM\_00121 :**  *Name* EcuMMainFunctionPeriod

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_EcuM\_00149 :**  *Name* EcuMVersionInfoApi *Parent Container* EcuMGeneral

*Type* EcucBooleanParamDef

Manager

Unit: [s]

*Description* Switches the version info API on or off

*Description* Switches the development error detection and notification on or off.

*Value Configuration Class Pre-compile time* X VARIANT-POST-BUILD *Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-POST-BUILD *Link time* -- *Post-build time* --

*Description* This parameter defines the schedule period of EcuM\_MainFunction.

*Value Configuration Class Pre-compile time* X VARIANT-POST-BUILD *Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-POST-BUILD

*Description* If defined, the according BSW module will be initialized by the ECU State

 true: detection and notification is enabled. false: detection and notification is disabled.

*Parent Container* EcuMGeneral

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Range* ]0 .. INF[

*Scope / Dependency* scope: ECU

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* EcuMGeneral

176 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* This container contains the configuration (parameters) of the ECU State

(parameters) of the ECU State Manager.

Only applicable if EcuMFlex is implemented.

generated across all pre-compile and link-time parameters of all BSW

EcucParamConfContainerDef instances or subContainers which have

and link-time parameters, except for parameters located in

been introduced at post-build configuration time.

In the post-build phase a hash value is generated across all pre-compile

This hash value is compared against each other and allows checking the

This container contains the configuration (parameters) of the

EcuMCommonConfiguration 1 This container contains the common configuration

EcuMFlex.

*Description* This container contains the common configuration (parameters) of the

*Description* In the pre-compile and link-time configuration phase a hash value is

consistency of the entire configuration.

18446744073709551615

<span id="page-175-3"></span><span id="page-175-2"></span>ECU State Manager.

modules.

*Scope / Dependency* scope: local

*No Included Containers* 

<span id="page-175-0"></span>**10.1.3 EcuMConfiguration**

*Configuration Parameters* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 ..

*Default value* --

EcuMFlexConfiguration 0..1

<span id="page-175-1"></span>**10.1.4 EcuMCommonConfiguration**

*SWS Item* **ECUC\_EcuM\_00181 :**  *Container Name* EcuMCommonConfiguration

*SWS Item* **ECUC\_EcuM\_00102 :**  *Name* EcuMConfigConsistencyHash *Parent Container* EcuMCommonConfiguration

*Type* EcucIntegerParamDef

*Included Containers* 

*SWS Item* **ECUC\_EcuM\_00103 :**  *Container Name* EcuMConfiguration

Manager.

*Container Name Multiplicity Scope / Dependency* 

*Link time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

In case of multi core each core shall have an own OsResource.

*Pre-compile time* X VARIANT-POST-BUILD

This container describes the default shutdown target to be selected by EcuM. The actual shutdown target may be overridden by the EcuM\_SelectShutdownTarget service.

This container holds a list of modules to be initialized. Each module in the list will be called for initialization in the list order.

All modules in this list are initialized before the OS is started

This container holds a list of modules to be initialized. Each module in the list will be called for initialization in the list order.

All modules in this list are initialized before the post-build configuration has been loaded and the OS is initialized. Therefore, these modules may not use post-build

and so these modules require no OS support.

*Post-build time* --

*Link time* --

*Link time* -- *Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-POST-BUILD *Link time* -- *Post-build time* --

ECU into sleep mode.

*Description* The default application mode loaded when the ECU comes out of reset.

*Description* This parameter is a reference to a OS resource which is used to bring the

177 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

configuration.

EcuMDriverRestartList 0..1 List of modules to be initialized.

Container for Init Block I.

Container for Init Block 0.

*Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

EcuMDefaultShutdownTarget 1

EcuMDriverInitListOne 0..1

EcuMDriverInitListZero 0..1

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EcuM\_00104 :**  *Name* EcuMDefaultAppMode *Parent Container* EcuMCommonConfiguration

*Type* Reference to [ OsAppMode ]

*SWS Item* **ECUC\_EcuM\_00183 :**  *Name* EcuMOSResource

*Parent Container* EcuMCommonConfiguration

*Type* Reference to [ OsResource ]

*Container Name Multiplicity Scope / Dependency* 

*Value Configuration Class Pre-compile time* --

*Value Configuration Class Pre-compile time* --

These containers describe the configured sleep modes. The names of these containers specify the symbolic names of

<span id="page-177-1"></span>This container describes the default shutdown target to be selected by

EcuM. The actual shutdown target may be overridden by the

the ECU comes out of reset. If EcuMShutdownTargetSleep is selected, the parameter

ECUM\_SHUTDOWN\_TARGET\_OFF in

ECUM\_SHUTDOWN\_TARGET\_RESET in EcuM\_ShutdownTargetType. This literal is only

ECUM\_SHUTDOWN\_TARGET\_SLEEP in

EcuM\_ShutdownTargetType.

be applicable for EcuMFlex.

EcuM\_ShutdownTargetType.

<span id="page-177-2"></span>parameter selects the default reset mode. Otherwise this parameter may

the different sleep modes.

EcuMWakeupSource 1..32 These containers describe the configured wakeup sources.

EcuM\_SelectShutdownTarget service.

*Description* This parameter describes the state part of the default shutdown target selected when

EcuMDefaultSleepModeRef selects the specific sleep mode.

EcuMShutdownTargetReset Corresponds to

EcuMShutdownTargetSleep Corresponds to

*Range* EcuMShutdownTargetOff Corresponds to

*Pre-compile time* -- *Link time* --

be ignored.

*Type* Symbolic name reference to [ EcuMResetMode ]

178 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*Post-build time* X VARIANT-POST-BUILD

*Description* If EcuMDefaultShutdownTarget is EcuMShutdownTargetReset, this

EcuMSleepMode 1..256

<span id="page-177-0"></span>**10.1.5 EcuMDefaultShutdownTarget**

*SWS Item* **ECUC\_EcuM\_00107 :**  *Name* EcuMDefaultShutdownTarget

*Container* EcuMDefaultShutdownTarget

*Type* EcucEnumerationParamDef

scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true

*Post-Build Variant* 

*SWS Item* **ECUC\_EcuM\_00205 :**  *Name* EcuMDefaultResetModeRef *Parent Container* EcuMDefaultShutdownTarget

*Description* 

*Parent* 

*Multiplicity* 1

*Post-Build* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Variant Value* true

*Configuration Parameters* 

*SWS Item* **ECUC\_EcuM\_00105 :**  *Container Name* EcuMDefaultShutdownTarget

179 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

EcuMDriverInitItem 1..\* These containers describe the entries in a driver init list.

list will be called for initialization in the list order.

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

<span id="page-178-0"></span>**10.1.6 EcuMDriverInitListOne**

*SWS Item* **ECUC\_EcuM\_00111 :**  *Container Name* EcuMDriverInitListOne

*Container Name Multiplicity Scope / Dependency* 

*No Included Containers* 

*Description* 

*Configuration Parameters* 

*Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EcuM\_00106 :**  *Name* EcuMDefaultSleepModeRef *Parent Container* EcuMDefaultShutdownTarget

*Pre-compile time* -- *Link time* --

*Link time* --

*Description* If EcuMDefaultShutdownTarget is EcuMShutdownTargetSleep, this

*Pre-compile time* -- *Link time* --

*Link time* --

<span id="page-178-1"></span>Container for Init Block I.

modules require no OS support.

*Value Configuration Class Pre-compile time* --

be ignored.

*Value Configuration Class Pre-compile time* --

*Type* Symbolic name reference to [ EcuMSleepMode ]

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

parameter selects the default sleep mode. Otherwise this parameter may

This container holds a list of modules to be initialized. Each module in the

All modules in this list are initialized before the OS is started and so these

*Class* 

This container holds a list of modules to be initialized. Each module in the

All modules in this list are initialized before the post-build configuration has been loaded and the OS is initialized. Therefore, these modules may not

180 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

EcuM\_AL\_DriverInitItems and in EcuM\_AL\_DriverInitRestart based on the

Requirements for EcuM to initialize the BSW modules in EcuM\_DriverInit and in

1.) EcuM code generator shall determine the function names in

<span id="page-179-0"></span>**10.1.7 EcuMDriverInitListZero**

*Description* 

*Configuration Parameters* 

<span id="page-179-1"></span>**10.1.8 EcuMDriverRestartList**

*Configuration Parameters* 

**[ECUC\_EcuM\_02719]** ⌈

**[ECUC\_EcuM\_02720]** ⌈

**[ECUC\_EcuM\_02721]** ⌈

EcuM\_DriverRestart:

*Included Containers* 

⌋ ( )

⌋ ( )

<span id="page-179-3"></span>*SWS Item* **ECUC\_EcuM\_00115 :**  *Container Name* EcuMDriverRestartList

*Description* List of modules to be initialized.

*Container Name Multiplicity Scope / Dependency* 

container has the same structure as EcuM\_DriverInitItem.

*Included Containers* 

*SWS Item* **ECUC\_EcuM\_00114 :**  *Container Name* EcuMDriverInitListZero

<span id="page-179-2"></span>Container for Init Block 0.

use post-build configuration.

EcuMDriverInitItem 1..\* These containers describe the entries in a driver init list.

EcuMDriverInitItem 1..\* These containers describe the entries in a driver init list.

A configuration tool shall fill the callout EcuM\_AL\_DriverRestart with initialization

EcuM\_DriverInitListOne and EcuM\_DriverInitListTwo. This list may be a real subset though. In all other cases, the generation tool shall report an error. The included

Entries in this list must appear in the same order as in the combined list of

calls to the listed drivers in the order in which they occur in the list.

*Container Name Multiplicity Scope / Dependency* 

list will be called for initialization in the list order.

referenced module instance in <EcuMModuleRef> and take this as <Mip>.

2.) If <EcuMModuleService> is not configured it shall be "Init" by default.

Therefore the function name is <Mip>\_<EcuModuleService>

- EcuMModuleRef: ..../EcucModuleConfigurationValues/Dem

- EcuMModuleRef: .../EcucModuleConfigurationValues/Dem

In EcuMDriverInitListZero, the EcuMModuleParameter of the EcuMDriverInitItem

These containers describe the entries in a driver init list.

EcuM shall call this function with NULL Pointer:

POSTBUILD\_PTRIf POSTBUILD\_PTR is configured EcuM expects as prototype: void

EcuM shall call this function with a valid pointer:

<Mip>\_<EcuMModuleService>(void). EcuM will call

<Mip>\_<EcuMModuleService>(NULL).

<Mip>\_<EcuMModuleService>(const <Mip>\_ConfigType\* <Mip>\_Config).

<Mip>\_<EcuMModuleService>(const <Mip>\_ConfigType\* <Mip>\_Config).

<Mip>\_<EcuMModuleService>(&<Mip>\_Config[Predefinedvariant.shortName]).

- EcuMServiceId: "" => Can be empty because it's Init

- EcuMModuleParameter: "POSTBUILD\_PTR"

**Attributes:**

requiresIndex=true

*Description* Definition of the function prototype and the parameter passed to the function.

*Range* NULL\_PTR If NULL\_PTR is configured EcuM expects as prototype: void

3.) Evaluation of <EcuMModuleParameter>

Example of Dem Initialization in EcuM\_DriverInitItemsOne:

- EcuMDriverInitItem: DemPreInit - EcuMModuleParameter: VOID

- EcuMModuleServiceId: "PreInit"

- EcuMDriverInitItem: DemInit

must be configured always to VOID.⌋ ( )

*SWS Item* **ECUC\_EcuM\_00110 :**  *Container Name* EcuMDriverInitItem

Dem\_PreInit();

*Description* 

*Parent* 

*Multiplicity* 1

*Post-Build* 

*Variant Value* false

Dem\_Init(&Dem\_Config);

<span id="page-180-0"></span>**10.1.9 EcuMDriverInitItem**

*Configuration Parameters* 

*SWS Item* **ECUC\_EcuM\_00224 :**  *Name* EcuMModuleParameter

*Type* EcucEnumerationParamDef

*Container* EcuMDriverInitItem

181 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

VOID If VOID is configured EcuM expects as prototype: void

<Mip>\_<EcuMModuleService>().

182 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<span id="page-181-2"></span>These containers describe the configured sleep modes.

The names of these containers specify the symbolic names of the different

*Value Configuratio n Class* 

*Scope / Dependency*  *Pre-compile time* X All Variants

*Description* The service to be called to initialize that module, e.g. Init, PreInit, Start etc. If nothing is defined "Init" is taken by default.

*Pre-compile time* X All Variants

*Description* Foreign reference to the configuration of a module instance which shall be

*Type* Foreign reference to [ ECUC-MODULE-CONFIGURATION-VALUES ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

initialized by EcuM

*Value Configuration Class Pre-compile time* X All Variants

sleep modes.

*Link time* -- *Post-build time* --

*SWS Item* **ECUC\_EcuM\_00124 :**  *Name* EcuMModuleService *Parent Container* EcuMDriverInitItem

*Type* EcucStringParamDef

<span id="page-181-1"></span>scope: local

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EcuM\_00223 :**  *Name* EcuMModuleRef *Parent Container* EcuMDriverInitItem

*Multiplicity Configuration* 

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-181-0"></span>**10.1.10 EcuMSleepMode**

*Configuration Parameters* 

*SWS Item* **ECUC\_EcuM\_00131 :**  *Container Name* EcuMSleepMode

*Post-Build Variant* 

*Class* 

183 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*Pre-compile time* X VARIANT-POST-BUILD

*Description* These parameters are references to the wakeup sources that shall be

*SWS Item* **ECUC\_EcuM\_00132 :**  *Name* EcuMSleepModeId *Parent Container* EcuMSleepMode

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EcuM\_00152 :**  *Name* EcuMWakeupSourceMask

*Parent Container* EcuMSleepMode

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_EcuM\_00136 :**  *Name* EcuMSleepModeSuspend

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EcuM\_00133 :** 

*Parent Container* EcuMSleepMode

*Name* EcuMSleepModeMcuModeRef

sleep mode.

*Type* Symbolic name reference to [ McuModeSettingConf ]

*Value Configuration Class Pre-compile time* X VARIANT-POST-BUILD *Link time* -- *Post-build time* --

<span id="page-182-0"></span>enabled for this sleep mode.

*Link time* --

*Type* Symbolic name reference to [ EcuMWakeupSource ]

*Parent Container* EcuMSleepMode

*Description* This ID identifies this sleep mode in services like

must be set to false.

*Value Configuration Class Pre-compile time* X VARIANT-POST-BUILD *Link time* -- *Post-build time* --

<span id="page-182-1"></span>EcuM\_SelectShutdownTarget.

*Value Configuration Class Pre-compile time* X VARIANT-POST-BUILD *Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Flag, which is set true, if the CPU is suspended, halted, or powered off in

*Description* This parameter is a reference to the corresponding MCU mode for this

the sleep mode. If the CPU keeps running in this sleep mode, then this flag

184 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*Description* The validation timeout (period for which the ECU State Manager will wait

for the validation of a wakeup event) can be defined for each wakeup

When the timeout is not instantiated, there is no validation routine and the

source independently. The timeout is specified in seconds.

ECU Manager shall not validate the wakeup source.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-POST-BUILD *Link time* -- *Post-build time* --

*Description* These containers describe the configured wakeup sources.

The unit is in seconds.

*Description* This Parameter is the initial Value for the Time of the EcuM to delay shut

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-183-2"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

asynchronously (CheckWakeupTimer).

<span id="page-183-1"></span>down of the ECU if the check of the Wakeup Source is done

*Scope / Dependency* scope: local

<span id="page-183-0"></span>**10.1.11 EcuMWakeupSource**

*SWS Item* **ECUC\_EcuM\_00150 :**  *Container Name* EcuMWakeupSource

*SWS Item* **ECUC\_EcuM\_00208 :**  *Name* EcuMCheckWakeupTimeout

*Parent Container* EcuMWakeupSource

*Type* EcucFloatParamDef

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* [0 .. 10] *Default value* 0

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Range* [0 .. INF]

*SWS Item* **ECUC\_EcuM\_00148 :**  *Name* EcuMValidationTimeout *Parent Container* EcuMWakeupSource

*Type* EcucFloatParamDef

*Multiplicity Configuration* 

<span id="page-184-0"></span>*Pre-compile time* X VARIANT-POST-BUILD

*Link time* -- *Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-POST-BUILD *Link time* -- *Post-build time* --

*Description* This parameter defines the identifier of this wakeup source.

*Value Configuration Class Pre-compile time* X VARIANT-POST-BUILD *Link time* -- *Post-build time* --

*Description* This parameter describes if the wakeup source needs polling.

*Value Configuration Class Pre-compile time* X VARIANT-POST-BUILD *Link time* -- *Post-build time* --

*Description* This parameter is a reference to a Network (channel) defined in the

is not a communication channel.

*Link time* -- *Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-POST-BUILD *Link time* -- *Post-build time* --

*Type* Symbolic name reference to [ ComMChannel ]

<span id="page-184-1"></span>Communication Manager. No reference indicates that the wakeup source

<span id="page-184-2"></span>*Pre-compile time* X VARIANT-POST-BUILD

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

185 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EcuM\_00228 :** 

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* 0 .. 31 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EcuM\_00153 :**  *Name* EcuMWakeupSourcePolling *Parent Container* EcuMWakeupSource

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EcuM\_00101 :**  *Name* EcuMComMChannelRef *Parent Container* EcuMWakeupSource

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EcuM\_00151 :**  *Name* EcuMWakeupSourceId *Parent Container* EcuMWakeupSource

*Class* 

186 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

Only applicable if EcuMFlex is implemented.

<span id="page-185-2"></span>This container holds the general, pre-compile configuration parameters for

*Name* EcuMComMPNCRef *Parent Container* EcuMWakeupSource

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

<span id="page-185-1"></span>**10.2.1 EcuMFlexGeneral**

*Configuration Parameters* 

*Description* 

*SWS Item* **ECUC\_EcuM\_00168 :**  *Container Name* EcuMFlexGeneral

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EcuM\_00128 :**  *Name* EcuMResetReasonRef *Parent Container* EcuMWakeupSource

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

Manager.

network.

*Type* Symbolic name reference to [ ComMPnc ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* This is a reference to a one or more PNC's defined in the Communication

*Pre-compile time* X All Variants

*Description* This parameter describes the mapping of reset reasons detected by the

*Pre-compile time* X VARIANT-POST-BUILD

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

MCU driver into wakeup sources.

*Link time* -- *Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-POST-BUILD *Link time* -- *Post-build time* --

<span id="page-185-0"></span>**10.2EcuM-Flex Containers and configuration parameters**

the EcuMFlex.

*Type* Symbolic name reference to [ McuResetReasonConf ]

No reference indicates that the wakeup source is not assigned to a partial

187 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*SWS Item* **ECUC\_EcuM\_00199 :**  *Name* EcuMAlarmClockPresent *Parent Container* EcuMFlexGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EcuM\_00221 :**  *Name* EcuMModeHandling *Parent Container* EcuMFlexGeneral

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Description* If false, Run Request Protocol is not performed.

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EcuM\_00210 :** 

*Parent Container* EcuMFlexGeneral

*Name* EcuMSetProgrammableInterrupts

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EcuM\_00171 :**  *Name* EcuMResetLoopDetection

*Type* EcucBooleanParamDef

*Parent Container* EcuMFlexGeneral

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*Description* This flag indicates whether the optional AlarmClock feature is present.

*Pre-compile time* X VARIANT-POST-BUILD

parameter exists and is set to true, the callout "EcuM\_LoopDetection" is

<span id="page-186-0"></span>*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-POST-BUILD *Link time* -- *Post-build time* --

*Description* If false, no reset loop detection is performed. If this configuration

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* If this configuration parameter exists and is to true, the callout

*Value Configuration Class Pre-compile time* X All Variants

called during startup of EcuM (during StartPreOS).

*Pre-compile time* X All Variants

"EcuM\_AL\_SetProgrammableInterrupts" is called during startup of EcuM

*Pre-compile time* X VARIANT-POST-BUILD

(during StartPreOS).

*Link time* -- *Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-POST-BUILD *Link time* -- *Post-build time* --

<span id="page-187-1"></span>used for the EcuM AlarmClock.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Type* Symbolic name reference to [ EcuMWakeupSource ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter describes the reference to the EcuMWakeupSource being

*Pre-compile time* X All Variants

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-187-0"></span>**10.2.2 EcuMFlexConfiguration**

*SWS Item* **ECUC\_EcuM\_00167 :**  *Container Name* EcuMFlexConfiguration

*SWS Item* **ECUC\_EcuM\_00204 :**  *Name* EcuMNormalMcuModeRef *Parent Container* EcuMFlexConfiguration

after a sleep.

*Multiplicity Configuration* 

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Description* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EcuM\_00200 :**  *Name* EcuMAlarmWakeupSource

*Parent Container* EcuMFlexGeneral

*Post-Build Variant* 

*Class* 

*Type* EcucBooleanParamDef

188 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*Description* This parameter is a reference to the normal MCU mode to be restored

Only applicable if EcuMFlex is implemented.

This container contains the configuration (parameters) of the EcuMFlex.

Please note that in case of a multicore ECU this reference is mandatory.

These containers describe the configured alarm clocks. The name of these conatiners allows giving a symbolic name

These containers describe the identifiers that are needed to refer to a software component or another appropriate entity in

This container describes the collection of allowed users which are allowed to call the EcuM\_GoDownHaltPoll API (only applies in the case that the previously set shutdown target is

These containers describe the configured shut down or reset

ECUM\_CAUSE\_ECU\_STATE - ECU state machine

ECUM\_CAUSE\_WDGM - WdgM detected failure,

The name of these containers allows to give one of the following symbolic names to the different shut down causes:

These containers describe the configured reset modes. The name of these containers allows one of the following symbolic names to be given to the different reset modes:

the system which uses the EcuMFlex Interfaces.

TARGET\_RESET or TARGET\_OFF).

 ECUM\_RESET\_MCU ECUM\_RESET\_WDG ECUM\_RESET\_IO.

are allowed to call the EcuM\_SetClock API.

entered a state for shutdown,

189 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

EcuMSetClockAllowedUsers 0..1 This container describes the collection of allowed users which

causes.

*Type* Symbolic name reference to [ McuModeSettingConf ]

*Link time* -- *Post-build time* --

*Description* Reference denotes the partition a EcuM shall run inside.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

BswM.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Pre-compile time* X All Variants

to one alarm clock. EcuMDriverInitListBswM 0..\* This container holds a list of modules to be initialized by the

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant Value* false

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

EcuMAlarmClock 0..\*

EcuMFlexUserConfig 1..256

EcuMGoDownAllowedUsers 0..1

EcuMResetMode 1..256

EcuMShutdownCause 1..256

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EcuM\_00217 :**  *Name* EcuMPartitionRef *Parent Container* EcuMFlexConfiguration

*Type* Reference to [ EcucPartition ]

ECUM\_CAUSE\_DCM - Dcm requests shutdown (split

into UDS services?), and values from configuration.

<span id="page-189-1"></span>These containers describe the configured alarm clocks.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* This parameter allows to define a timeout for this alarm clock.

<span id="page-189-2"></span>*Link time* -- *Post-build time* --

*Description* This parameter allows an alarm to be assigned to a user.

*Link time* --

*Type* Symbolic name reference to [ EcuMFlexUserConfig ]

*Value Configuration Class Pre-compile time* X All Variants

The name of these conatiners allows giving a symbolic name to one alarm

<span id="page-189-0"></span>**10.2.3 EcuMAlarmClock**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* false

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EcuM\_00188 :**  *Name* EcuMAlarmClockTimeOut

*Parent Container* EcuMAlarmClock

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_EcuM\_00195 :**  *Name* EcuMAlarmClockUser *Parent Container* EcuMAlarmClock

*Description* 

*SWS Item* **ECUC\_EcuM\_00184 :**  *Container Name* EcuMAlarmClock

*SWS Item* **ECUC\_EcuM\_00186 :**  *Name* EcuMAlarmClockId *Parent Container* EcuMAlarmClock

clock.

*Description* This ID identifies this alarmclock.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

190 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

191 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

*Link time* --

*Pre-compile time* X VARIANT-POST-BUILD

*Description* Denotes in which "EcucPartition" the user of the EcuM is executed.

<span id="page-190-2"></span>*Post-build time* --

*Description* This container holds a list of modules to be initialized by the BswM.

<span id="page-190-1"></span>EcuMDriverInitItem 1..\* These containers describe the entries in a driver init list.

<span id="page-190-3"></span>uses the EcuMFlex Interfaces.

*Value Configuration Class Pre-compile time* X VARIANT-POST-BUILD *Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

These containers describe the identifiers that are needed to refer to a software component or another appropriate entity in the system which

*Scope / Dependency* scope: local

<span id="page-190-0"></span>**10.2.4 EcuMDriverInitListBswM**

*SWS Item* **ECUC\_EcuM\_00226 :**  *Container Name* EcuMDriverInitListBswM

*SWS Item* **ECUC\_EcuM\_00201 :**  *Container Name* EcuMFlexUserConfig

*SWS Item* **ECUC\_EcuM\_00146 :** 

*Description* Parameter used to identify one user.

*Name* EcuMFlexUser *Parent Container* EcuMFlexUserConfig

*Container Name Multiplicity Scope / Dependency* 

*No Included Containers* 

*Configuration Parameters* 

**10.2.5 EcuMFlexUserConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EcuM\_00203 :**  *Name* EcuMFlexEcucPartitionRef *Parent Container* EcuMFlexUserConfig

*Type* Reference to [ EcucPartition ]

*Included Containers* 

*Description* 

This container describes the collection of allowed users which are allowed to call the EcuM\_GoDownHaltPoll API (only applies in the case that the previously set shutdown target is TARGET\_RESET or TARGET\_OFF).

192 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

to be given to the different reset modes:

 ECUM\_RESET\_MCU ECUM\_RESET\_WDG

<span id="page-191-2"></span>These containers describe the configured reset modes.

The name of these containers allows one of the following symbolic names

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-POST-BUILD *Link time* -- *Post-build time* --

*Scope / Dependency* scope: local

<span id="page-191-0"></span>**10.2.6 EcuMGoDownAllowedUsers**

*SWS Item* **ECUC\_EcuM\_00206 :**  *Container Name* EcuMGoDownAllowedUsers

*SWS Item* **ECUC\_EcuM\_00207 :** 

*Name* EcuMGoDownAllowedUserRef *Parent Container* EcuMGoDownAllowedUsers *Description* This references an allowed user.

*Type* Symbolic name reference to [ EcuMFlexUserConfig ]

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*No Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EcuM\_00172 :**  *Container Name* EcuMResetMode

*Multiplicity Configuration* 

*No Included Containers* 

<span id="page-191-1"></span>**10.2.7 EcuMResetMode**

*Description* 

*Post-Build Variant* 

*Class* 

193 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

ECUM\_RESET\_IO.

EcuM\_SelectShutdownTarget.

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* This container describes the collection of allowed users which are allowed

*Description* These parameters describe the references to the users which are allowed

*Pre-compile time* X All Variants

<span id="page-192-1"></span>to call the EcuM\_SetClock API.

to call the EcuM\_SetClock API.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Type* Symbolic name reference to [ EcuMFlexUserConfig ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* This ID identifies this reset mode in services like

*Value Configuration Class Pre-compile time* X All Variants

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-192-0"></span>**10.2.8 EcuMSetClockAllowedUsers**

*SWS Item* **ECUC\_EcuM\_00197 :**  *Container Name* EcuMSetClockAllowedUsers

*SWS Item* **ECUC\_EcuM\_00198 :** 

*Name* EcuMSetClockAllowedUserRef *Parent Container* EcuMSetClockAllowedUsers

*SWS Item* **ECUC\_EcuM\_00173 :**  *Name* EcuMResetModeId *Parent Container* EcuMResetMode

<span id="page-193-2"></span>These containers describe the configured shut down or reset causes.

ECUM\_CAUSE\_WDGM - WdgM detected failure,

names to the different shut down causes:

and values from configuration.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

Currently there exists no published information except the ones specified in SWS

state for shutdown,

services?),

The name of these containers allows to give one of the following symbolic

ECUM\_CAUSE\_ECU\_STATE - ECU state machine entered a

ECUM\_CAUSE\_DCM - Dcm requests shutdown (split into UDS

194 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<span id="page-193-0"></span>**10.2.9 EcuMShutdownCause**

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

<span id="page-193-1"></span>*No Included Containers* 

BSW General.

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

**10.3Published Information**

*SWS Item* **ECUC\_EcuM\_00175 :**  *Container Name* EcuMShutdownCause

*SWS Item* **ECUC\_EcuM\_00176 :**  *Name* EcuMShutdownCauseId *Parent Container* EcuMShutdownCause

*Description* This ID identifies this shut down cause.

*Value Configuration Class Pre-compile time* X All Variants

195 of 195 Document ID 078: AUTOSAR\_SWS\_ECUStateManager - AUTOSAR confidential -

<span id="page-194-0"></span>**11 Not applicable requirements**

W\_00334)

**[SWS\_EcuM\_NA\_0]**⌈These requirements are not applicable to this

specification.⌋(SRS\_BSW\_00159,SRS\_BSW\_00167,SRS\_BSW\_00406,SRS\_BSW\_ 00437,SRS\_BSW\_00168,SRS\_BSW\_00426,SRS\_BSW\_00427,SRS\_BSW\_00432,S RS\_BSW\_00417,SRS\_BSW\_00422,SRS\_BSW\_00161,SRS\_BSW\_00162,SRS\_BS W\_00005,SRS\_BSW\_00415,SRS\_BSW\_00325,SRS\_BSW\_00164,SRS\_BSW\_0016 0,SRS\_BSW\_00453,SRS\_BSW\_00413,SRS\_BSW\_00347,SRS\_BSW\_00307,SRS\_ BSW\_00450,SRS\_BSW\_00410,SRS\_BSW\_00314,SRS\_BSW\_00348,SRS\_BSW\_0 0353,SRS\_BSW\_00361,SRS\_BSW\_00439,SRS\_BSW\_00449,SRS\_BSW\_00308,S RS\_BSW\_00309,SRS\_BSW\_00330,SRS\_BSW\_00010,SRS\_BSW\_00341,SRS\_BS