**Network Management**

 Renamed "default error" to "developement error".

 Changed DET error name from "LINNM\_E\_NO\_INIT" to "LINNM\_E\_UNINIT".

 The configuration parameters LinNmNodeIdEnabled and

Editorial changes.

API functions.

Editorial changes.

DET renaming. Updated the SWS for

(0..INF).

Updated requirement

ECUC\_LinNm\_00028 for

LinNmNodeDetectionEnabled are moved from LinNmGlobalConfig container to LinNmChannelConfig.

LinNm\_MainFunction calling period

Harmonize descriptions of identical

Introduced reliable TxConfirmation.

Updated the SWS requirements for

LinNmComUserDataSupport. Removed SWS requirement SWS\_LinNm\_00040. Removed SWS numbers

with SWS\_LinNm\_00173,

SWS\_LinNm\_00174.

LINNM170, LINNM171 and updated

1 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

**Document Title Specification of LIN** 

Release Management

Release Management

Release Management

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 297

**Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

Added SWS\_LinNm\_00172 for

LinNm\_MainFunction, ECUC\_LinNm\_00027 for LinNmTimeoutTime and ECUC\_LinNm\_00028 for LinNmMainFunctionPeriod. Updated SWS\_LinNm\_00029 and SWS\_LinNm\_00054 for LinNm

initialization ConfigPtr.

Updated "Figure 7-1", "Figure 7-2"

elapsed in passive startup.

Removed SWS\_LinNm\_00003

Removed chapter(s) on change

Corrected Sync / Async value of NM

Added support for NM Coordinator

Changed Nm\_ReturnType to

"Module Abbreviation"

Updated "Module short name" to

API functions

Editorial changes

documentation

Synchronization

Std\_ReturnType

Initial release

 Renamed MemMap.h to LinNm\_MemMap.h

APIs

 Updated the requirements for const usage in function parameters.

Harmonize descriptions of identical

and "9.2 LinNm\_PassiveStartUp" to enter the Lin channel into sleep mode once the LinNmTimeoutTime

LinNm\_ConfigType, LINNM170 for

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Administration

Administration

Administration

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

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

3 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

<span id="page-5-0"></span>**1 Introduction and Functional Overview**

network.

please refer to [\[8\].](#page-7-2)

LIN2.x and LIN1.x.

The AUTOSAR LIN Network Management is a hardware independent protocol that can only be used on LIN (for limitations refer to chapter [4.1\)](#page-9-1). Its main purpose is to coordinate the transition between normal operation and bus-sleep mode of the

For a general understanding of the AUTOSAR Network Management functionality

Moreover, the LIN stack in AUTOSAR supports Master behavior and the protocols

6 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

<span id="page-6-0"></span>**2 Acronyms and abbreviations**

*Description:*

**API** Application Programming Interface

**LinNm** Abbreviation for LIN Network Management

*Acronym/abb reviation:*

**BSW** Basic Software **DET** Default Error Tracer

**NM** Network Management **PDU** Protocol Data Unit **SDU** Service Data Unit

7 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

<span id="page-7-1"></span><span id="page-7-0"></span>**3 Related documentation**

**3.1 Input documents** 

[4] Requirements on LIN

AUTOSAR\_SRS\_LIN.pdf

[6] Specification of ECU Configuration

[7] Specification of BSW Scheduler

[1] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral

[3] Requirements on Network Management

AUTOSAR\_SRS\_NetworkManagement.pdf

[5] Specification of Communication Stack Types

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SWS\_BSW\_Scheduler.pdf

[9] Specification of Communication Manager AUTOSAR\_SWS\_COMManager.pdf

[10] Specification of ECU State Manager

[11] Specification of Operating System AUTOSAR\_SWS\_OS.pdf

[12] Specification of Default Error Tracer

[13] Specification of Standard Types

[14] Specification of Platform Types

AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_SWS\_StandardTypes.pdf

AUTOSAR\_SWS\_PlatformTypes.pdf

AUTOSAR\_SWS\_CompilerAbstraction.pdf

[15] Specification of Compiler Abstraction

AUTOSAR\_SWS\_CommunicationStackTypes.pdf

<span id="page-7-2"></span>[8] Specification of Generic Network Management Interface AUTOSAR\_SWS\_NetworkManagementInterface.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] General Requirements on Basic Software Modules

8 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

[16] Basic Software Module Description Template,

<span id="page-8-2"></span>[18] General Specification of Basic Software Modules

[17] List of Basic Software Modules

AUTOSAR\_TR\_BSWModuleList

<span id="page-8-0"></span>**3.2 Related standards and norms**

**3.3 Related specification**

<span id="page-8-1"></span>Not available.

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

9 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[18\]](#page-8-2) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

BSW General), which is also valid for LIN Network Management.

required specification for LIN Network Management.

<span id="page-9-1"></span><span id="page-9-0"></span>**4 Constraints and assumptions**

3. LinNm is only applicable for LIN systems.

example ECU belonging to two LinNm clusters.

**id AUTOSAR NM Stack on LIN**

**:Nm**

**:LinNm :LinNm**

**:LinIf**

<span id="page-9-3"></span>The LinNm strategy management does no need of specific coordination algorithm (like CanNm for example). Indeed, the LIN master can send to sleep and wake-up all

The LinNm module can be applied to any car domain under limitations

Figure 4-1

<span id="page-9-2"></span>LIN slaves connected to the bus without waiting their approvals.

**4.2 Applicability to car domains**

provided above.

1. One instance of LinNm is associated with only one network management cluster in one network. One network management cluster can have multiple instance of

The [Figure 4-1](#page-9-3) presents an AUTOSAR Network Management stack within an

2. One instance of LinNm is associated with only one network within the same

**4.1 Limitations**

ECU.

LinNm in one node.

10 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

**DET** 

Det\_ReportError

<span id="page-10-0"></span>**5 Dependencies to other modules**

Management Interface (Nm).

**Nm**

**LinNm**

**id LinNm**

LinNm\_\*

LIN Network Management (LinNm) and provides services to the Generic Network

11 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

Figure 5-1 Dependencies to other modules

<span id="page-11-0"></span>**5.1 File Structure**

SRS\_BSW\_00308)

<span id="page-11-1"></span>**5.1.1 Code File Structure**

**5.1.2 Header File Structure**

ComStack\_Types.h

ComStack\_Types.h

Management Interface)

SRS\_BSW\_00361, SRS\_BSW\_00301)

12 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

**[SWS\_LinNm\_00000]** ⌈The code file structure shall not be defined within this specification completely. ⌋ (SRS\_BSW\_00419, SRS\_BSW\_00346, SRS\_BSW\_00158,

<span id="page-11-2"></span>Note: No Post Build time configurable parameters for this Module.

LinNm.h (for declaration of provided interface functions)

SRS\_BSW\_00158, SRS\_BSW\_00370, SRS\_BSW\_00302)

**[SWS\_LinNm\_00001]** ⌈The LinNm module shall provide the following H-files.

(SRS\_BSW\_00345, SRS\_BSW\_00381, SRS\_BSW\_00412, SRS\_BSW\_00346,

**[SWS\_LinNm\_00002]** ⌈The LinNm module shall include the following H-files.

o Compiler.h (for compiler specific language extensions)

Nm\_Cbk.h (for LinNm specific callbacks of Generic Generic Network

LinNm\_MemMap.h (for Memory Mapping) ⌋ (SRS\_BSW\_00348, SRS\_BSW\_00353,

 Det.h (for interface of DET – included only if DET is configured) NmStack\_Types.h (for common network management types) SchM\_LinNm.h (for services of the Basic Software Scheduler)

Note: The following header files are indirectly included by

o Std\_Types.h (for AUTOSAR standard types ) o Platform\_Types.h (for platform specific types)

LinNm.h (for declaration of provided interface functions)

 LinNm\_Cbk.h (for declaration of provided call-back functions) LinNm\_Cfg.h (for pre-compile time configurable parameters) ⌋

<span id="page-12-0"></span>**6 Requirements traceability**

**Requirement Description Satisfied by** BSW00434 - SWS\_LinNm\_00165 BSW136 - SWS\_LinNm\_00165 BSW139 - SWS\_LinNm\_00165 BSW140 - SWS\_LinNm\_00165

Abstraction Layer (MCAL) shall not be processor and

shall be documented for a defined configuration for all

strictly separate configuration from implementation

microcontroller abstraction layer which provides a standardized interface to higher software layers

be done by the Operating System, complex drivers or

information about their dependency from faults, signal

SRS\_BSW\_00305 Data types naming convention SWS\_LinNm\_00165

SRS\_BSW\_00307 Global variables naming convention SWS\_LinNm\_00165

global data in their header files, but in the C file

all global data with read-only purposes by explicitly

Software Modules shall be compatible with the

export information needed by other modules

SRS\_BSW\_00005 Modules of the µC Abstraction Layer (MCAL) may not have hard coded horizontal interfaces

SRS\_BSW\_00006 The source code of software modules above the µC

SRS\_BSW\_00010 The memory consumption of all Basic SW Modules

SRS\_BSW\_00158 All modules of the AUTOSAR Basic Software shall

SRS\_BSW\_00160 Configuration files of AUTOSAR Basic SW module shall be readable for human beings

SRS\_BSW\_00161 The AUTOSAR Basic Software shall provide a

SRS\_BSW\_00162 The AUTOSAR Basic Software shall provide a hardware abstraction layer

SRS\_BSW\_00170 The AUTOSAR SW Components shall provide

qualities, driver demands

strategy used in the system

SRS\_BSW\_00301 All AUTOSAR Basic Software Modules shall only import the necessary information

SRS\_BSW\_00302 All AUTOSAR Basic Software Modules shall only

and platform independent

SRS\_BSW\_00306 AUTOSAR Basic Software Modules shall be compiler

SRS\_BSW\_00308 AUTOSAR Basic Software Modules shall not define

SRS\_BSW\_00309 All AUTOSAR Basic Software Modules shall indicate

assigning the const keyword

modules

SRS\_BSW\_00164 The Implementation of interrupt service routines shall

SRS\_BSW\_00168 SW components shall be tested by a function defined in a common API in the Basis-SW

SRS\_BSW\_00172 The scheduling strategy that is built inside the Basic

compiler dependent.

supported platforms.

13 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00000, SWS\_LinNm\_00001

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00002

SWS\_LinNm\_00001

SWS\_LinNm\_00165

SWS\_LinNm\_00000

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_LinNm\_00165

Modules shall be enumerated according specific rules

functions that are running in interrupt context shall be

SRS\_BSW\_00326 - SWS\_LinNm\_00165

SRS\_BSW\_00335 Status values naming convention SWS\_LinNm\_00165 SRS\_BSW\_00336 Basic SW module shall be able to shutdown SWS\_LinNm\_00165 SRS\_BSW\_00339 Reporting of production relevant error status SWS\_LinNm\_00165

SRS\_BSW\_00345 BSW Modules shall support pre-compile configuration SWS\_LinNm\_00001

placed and organized in a standard type header file

specific scope shall be placed and organized in a

SRS\_BSW\_00370 - SWS\_LinNm\_00001

compiler specific scope shall be placed and organized in a compiler specific type and keyword

where source code is used and runtime is critical

SRS\_BSW\_00314 All internal driver modules shall separate the interrupt frame definition from the service routine

SRS\_BSW\_00321 The version numbers of AUTOSAR Basic Software

SRS\_BSW\_00323 All AUTOSAR Basic Software Modules shall check passed API parameters for validity

SRS\_BSW\_00328 All AUTOSAR Basic Software Modules shall avoid

SRS\_BSW\_00330 It shall be allowed to use macros instead of functions

SRS\_BSW\_00331 All Basic Software Modules shall strictly separate error and status information

SRS\_BSW\_00333 For each callback function it shall be specified if it is called from interrupt context or not

SRS\_BSW\_00334 All Basic Software Modules shall provide an XML file that contains the meta data

SRS\_BSW\_00341 Module documentation shall contains all needed

SRS\_BSW\_00346 All AUTOSAR Basic Software Modules shall provide at least a basic set of module files

SRS\_BSW\_00347 A Naming seperation of different instances of BSW

SRS\_BSW\_00348 All AUTOSAR standard types and constants shall be

SRS\_BSW\_00353 All integer type definitions of target and compiler

SRS\_BSW\_00361 All mappings of not standardized keywords of

SRS\_BSW\_00375 Basic Software Modules shall report wake-up

SRS\_BSW\_00377 A Basic Software Module can return a module

SRS\_BSW\_00381 The pre-compile time parameters shall be placed into a separate configuration header file

drivers shall be in place

single type header

header

reasons

specific types

informations

SRS\_BSW\_00325 The runtime of interrupt service routines and

the duplication of code

kept short

14 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00047, SWS\_LinNm\_00048

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00000, SWS\_LinNm\_00001

SWS\_LinNm\_00165

SWS\_LinNm\_00002

SWS\_LinNm\_00002

SWS\_LinNm\_00002

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SRS\_BSW\_00387 - SWS\_LinNm\_00165

SRS\_BSW\_00410 Compiler switches shall have defined values SWS\_LinNm\_00165

the Dem module and shall be retrieved by the other

module shall be separated into a dedicated header

error events only after the DEM is fully operational.

implemented as "const" it should be placed into a

describable with the means of the SW-C Template

means to model the defined trigger conditions of

SRS\_BSW\_00429 Access to OS is restricted SWS\_LinNm\_00165

SRS\_Lin\_01564 A Schedule Table Manager shall be available SWS\_LinNm\_00165

SRS\_Nm\_00050 The NM shall provide the current state of NM SWS\_LinNm\_00165

functions for read/receive and write/transmit data

SRS\_BSW\_00409 All production code error ID symbols are defined by

SRS\_BSW\_00412 References to c-configuration parameters shall be placed into a separate h-file

SRS\_BSW\_00413 An index-based accessing of the instances of BSW

SRS\_BSW\_00415 Interfaces which are provided exclusively for one

SRS\_BSW\_00416 The sequence of modules to be initialized shall be

SRS\_BSW\_00417 Software which is not part of the SW-C shall report

SRS\_BSW\_00419 If a pre-compile time configuration parameter is

SRS\_BSW\_00423 BSW modules with AUTOSAR interfaces shall be

SRS\_BSW\_00424 BSW module main processing functions shall not be allowed to enter a wait state

SRS\_BSW\_00425 The BSW module description template shall provide

SRS\_BSW\_00426 BSW Modules shall ensure data consistency of data which is shared between BSW modules

SRS\_BSW\_00427 ISR functions shall be defined and documented in the BSW module description template

SRS\_BSW\_00432 Modules should have separate main processing

SRS\_Lin\_01515 The LIN Interface shall provide an API to wake-up a

SRS\_Lin\_01523 There shall be an API call to send the LIN bus to

SRS\_Nm\_00043 NM shall not prohibit bus traffic with NM not being

SRS\_Nm\_00046 It shall be possible to trigger the startup of all Nodes

SRS\_Nm\_00048 NM shall put the communication controller into sleep mode if there is no bus communication

SRS\_Nm\_00051 NM shall inform application when NM state changes

modules shall be done

file

configurable

separate c-file

schedulable objects

LIN channel cluster

at any Point in Time.

sleep-mode.

initialized

occur.

path

BSW modules from Dem configuration

15 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

SWS\_LinNm\_00165

SWS\_LinNm\_00001

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00000

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SRS\_Nm\_00052 The NM interface shall signal to the application that all other ECUs are ready to sleep.

SRS\_Nm\_00053 NM on a node which is or become bus unavailable shall have a deterministic Behavior

SRS\_Nm\_00054 There shall be a deterministic time from the point

where bus is switched off.

SRS\_Nm\_00137 NM shall perform communication system error

generated by NM itself.

one or more ECUs

send user data

the NM-message

user data

SRS\_Nm\_00142 NM shall guarantee an upper limit for the bus load

SRS\_Nm\_00144 NM shall support communication clusters of up to 64

SRS\_Nm\_00145 On a properly configured node, NM shall tolerate a

SRS\_Nm\_00146 The NM shall tolerate a time jitter of NM messages in

SRS\_Nm\_00151 The Network Management algorithm shall allow any

SRS\_Nm\_00153 The Network Management shall optionally provide a possibility to detect present nodes

SRS\_Nm\_00154 The Network Management API shall be independent from the communication bus

SRS\_Nm\_02504 The NM API shall optionally give the possibility to get

SRS\_Nm\_02505 The NM shall optionally set the local node identifier to

identifier that is unique in the NM-cluster

least one other ECUs is not ready to sleep anymore.

SRS\_Nm\_02509 The NM interface shall signal to the application that at

immediately transmit the confirmation

SRS\_Nm\_02512 The NM shall give the possibility to enable or disable

configured for an active NM node

Management of a node in Cluster Shutdown

the network management related communication

SRS\_Nm\_02506 The NM API shall give the possibility to read the source node identifier of the sender

SRS\_Nm\_02508 Every node shall have associated with it a node

SRS\_Nm\_02510 For CAN NM it shall be optionally possible to

SRS\_Nm\_02511 It shall be possible to configure the Network

SRS\_Nm\_02503 The NM API shall optionally give the possibility to

behavior.

ECUs

where all nodes agree to go to bus sleep to the point

SRS\_Nm\_00143 The bus load caused by NM shall be predictable. SWS\_LinNm\_00165

SRS\_Nm\_00147 The NM algorithm shall be processor independent. SWS\_LinNm\_00165

node to integrate into an already running NM cluster

handling for errors that have impact on the NM

loss of a predefined number of NM messages

16 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

SWS\_LinNm\_00165

<span id="page-16-1"></span><span id="page-16-0"></span>**7 Functional specification**

then mode shall be changed to Bus Sleep mode. ⌋ ( )

mode shall be changed to Network mode. ⌋ ( )

mode shall be changed to Network mode. ⌋ ( )

events triggering the state transitions are in normal typeface.

**7.1 Coordination algorithm**

bus sleep mode.

following requirement:

17 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

The AUTOSAR LinNm is based on a basic state machine to go to network mode or

The main concept of the AUTOSAR LinNm state machine can be defined by the

**[SWS\_LinNm\_00004]** ⌈If LinNm\_NetworkRelease is called in the Network mode

**[SWS\_LinNm\_00161]** ⌈If LinNm\_PassiveStartUp is called in Bus Sleep Mode, then

**[SWS\_LinNm\_00162]** ⌈If LinNm\_NetworkRequest is called in Bus Sleep Mode, then

The [Figure 7-1](#page-17-0) shows an overview of the state diagram for the AUTOSAR LinNm state machine from point of view of one single node in the network management cluster (one state machine per network). All services called by AUTOSAR LinNm module are in italic typeface, the bus-communication state is underlined and the

Power ON Power OFF

Bus Sleep Mode

LinNm\_NetworkRelease

/Notify Bus Sleep

Mode

LinNm\_Init /Initialization of

LinNm

[Network not requested] /LinNmTimeoutTime

<span id="page-17-0"></span>elapsed

Network Mode

Figure 7-1

LinNm\_PassiveStartUp

Power Off

18 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

LinNm\_NetworkRequest /Notify Network Mode

<span id="page-18-0"></span>**7.2 Operational Modes**

algorithm are described in detail.

visible at the module's interface:

Bus-Sleep Mode⌋ ( )

perform a transition to Bus-Sleep Mode.⌋ ()

Network Mode

<span id="page-18-1"></span>Nm\_BusSleepMode). ⌋ ( )

**7.2.1 Network Mode**

**Nm\_NetworkMode.** ⌋ ( )

<span id="page-18-2"></span>**7.2.2 Bus-Sleep Mode**

function **Nm\_BusSleepMode**. ⌋ ( )

communication is explicitly requested.

LinNm module shall enter the Network Mode. ⌋ ( )

19 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

In the following chapter operational modes of the AUTOSAR LinNm coordination

**[SWS\_LinNm\_00005]** ⌈The AUTOSAR LinNm shall contain two operational modes

**[SWS\_LinNm\_00006]** ⌈Changes of the AUTOSAR LinNm operational modes shall be notified to the upper layer (NM) by means of callback functions (Nm\_NetworkMode,

**[SWS\_LinNm\_00008]** ⌈When the Network Mode is entered; LinNm shall notify the upper layer (NM) of the new current operational mode by calling the callback function

**[SWS\_LinNm\_00174]** ⌈ If Network Mode has been entered due to a call of function **LinNm\_PassiveStartUp** and if within the time configured by the parameter LinNmTimeoutTime network has not been requested; then LinNm module shall

**Note:** If configuration parameter LinNmTimeoutTime is set to 0 LinNm module shall immediately leave Network Mode after entering it; if no network has been requested.

The communication controller is switched into the sleep mode and power

**[SWS\_LinNm\_00012]** ⌈When Bus-Sleep Mode is entered, except by default at initialization, the LinNm module shall notify the upper layer by calling the callback

**Note:** In the Bus-Sleep Mode is assumed that the network is released, unless bus

**[SWS\_LinNm\_00014]** ⌈When the network is requested in Bus-Sleep Mode, the

consumption is reduced to the adequate level in the Bus-Sleep Mode.

Network states (i.e. 'NM\_STATE\_NORMAL\_OPERATION' and 'NM\_STATE\_BUS\_SLEEP') are two additional states of the AUTOSAR LinNm state machine that exist in parallel to the state machine. Network states denote, whether the software components need to communicate on the bus (the network state is then 'requested'); or whether the software components don't have to communicate on the

**[SWS\_LinNm\_00015]** ⌈The function call **LinNm\_NetworkRequest** shall request the network. I.e. the LinNm module shall change network state to

**[SWS\_LinNm\_00016]** ⌈The function call **LinNm\_NetworkRelease** shall release the network. I.e. the LinNm module shall change network state to

**[SWS\_LinNm\_00160]** ⌈If **LinNm\_PassiveStartUp** is called in Bus Sleep

**[SWS\_LinNm\_00103]** ⌈The Modes and States shall be available for

<span id="page-19-0"></span>**7.3 Network states** 

bus (the bus network state is then 'released').

'NM\_STATE\_BUS\_SLEEP'. ⌋ ( )

debugging. ⌋ ( )

'NM\_STATE\_NORMAL\_OPERATION'. ⌋ ( )

Mode, then LinNm shall change network state to

NM\_STATE\_NORMAL\_OPERATION. ⌋ ( )

20 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

LinNm\_NetworkRelease

21 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

Note: The LinNm module should be initialized before any other network

Lin Network NM\_STATE\_UNINIT

LinNmTimeoutTime expired in passive startup

<span id="page-20-0"></span>**7.4 Initialization**

NM\_STATE\_UNINIT. ⌋ ( )

NM\_STATE\_BUS\_SLEEP. ⌋ ( )

management service is called.

it is not known if the other module is initialized. ⌋ ( )

NM\_STATE\_BUS\_SLEEP

LinNm\_Init

NM\_STATE\_NORMAL\_OPERATION

Figure 7-2

**[SWS\_LinNm\_00017]** ⌈During initialization of the LinNm module (**LinNm\_Init**) the LinNm module shall set the Network Management State to

**[SWS\_LinNm\_00018]** ⌈If the initialization of the LinNm module (**LinNm\_Init**) is successful, the LinNm module shall set the Network Management State to

**[SWS\_LinNm\_00102]** ⌈No callouts shall be made from the init function, since

LinNm\_PassiveStartUp

LinNm\_NetworkRequest

**[SWS\_LinNm\_00019]** ⌈If initialized, by default, the LinNm module shall set

**[SWS\_LinNm\_00020]** ⌈If initialized, by default, the LinNm module shall enter

**[SWS\_LinNm\_00022]** ⌈If LinNm\_PassiveStartUp is called in the Network

**[SWS\_LinNm\_00156]** ⌈If LinNm\_NetworkRequest is called in the Network

Mode, the LinNm module shall not execute this service and shall return

Mode, the LinNM module shall not execute this service and shall return

**[SWS\_LinNm\_00157]** ⌈If LinNm\_NetworkRelease is called in the Bus Sleep Mode, the LinNM module shall not execute this service and shall return

**[SWS\_LinNm\_00025]** ⌈If LinNm is not initialized the LinNm module shall reject each call of a LinNm function with the respective error code, except

**[SWS\_LinNm\_00026]** ⌈The AUTOSAR LinNm state machine shall be processor independent, which means it shall not rely on any processor specific hardware support and thus shall be realizable on any processor

the network state to NM\_STATE\_BUS\_SLEEP. ⌋ ( )

LinNm\_Init and LinNm\_GetVersionInfo. ⌋ ( )

architecture that is in the scope of AUTOSAR. ⌋ ( )

the Bus-Sleep Mode. ⌋ ( )

E\_NOT\_OK. ⌋ ( )

E\_NOT\_OK. ⌋ ( )

E\_NOT\_OK. ⌋ ( )

<span id="page-21-1"></span>**7.5.1 Processor architecture**

<span id="page-21-2"></span>**7.5.2 Timing parameters** 

There is no configuration parameter.

<span id="page-21-0"></span>**7.5 Execution**

22 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

<span id="page-22-0"></span>**7.6 Additional features**

<span id="page-22-1"></span>**7.6.1 State change notification**

state is modified. ⌋ ( )

<span id="page-22-2"></span>**7.7 Error classification**

<span id="page-22-3"></span>**7.7.1 Development Errors**

API service used without module initialization

API service called with wrong channel

passed as an argument.

Null pointer has been

LinNm initialization has been failed, e.g.

configuration set doesn't exist.

API call with invalid

**7.7.2 Runtime Errors**

**7.7.3 Transient Faults**

<span id="page-22-5"></span>There are no runtime errors.

There are no transient faults.

handle

selected

Parameter

<span id="page-22-4"></span>⌋ ( )

**[SWS\_LinNm\_00061]** ⌈If the configuration parameter

software module. For each error, a value shall be defined.

depending on its build version (development).

**LINNM\_STATE\_CHANGE\_IND\_ENABLED** is defined, the LinNm module shall call the callback function **Nm\_StateChangeNotification** each time the bus

This chapter shall list all Development Errors that can be detected within this

**[SWS\_LinNm\_00029]** ⌈The following errors shall be detectable by the LinNm

*Type or error Relevance Related error code Error Value*

Development LINNM\_E\_UNINIT 0x01

Development LINNM\_E\_INVALID\_CHANNEL 0x02

Development LINNM\_E\_PARAM\_POINTER 0x12

Development LINNM\_E\_INIT\_FAILED 0x13

Development LINNM\_E\_INVALID\_PARAMETER 0x14

23 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

<span id="page-23-0"></span>**7.7.4 Production Errors**

<span id="page-23-2"></span>**7.8 Error detection**

**7.9 Error notification**

action.⌋ ( )

<span id="page-23-4"></span>values.⌋ ( )

**7.10 Application notes**

<span id="page-23-5"></span>**7.10.1 Wakeup notification**

specification.

<span id="page-23-1"></span>There are no production errors.

**7.7.5 Extended Production Errors**

There are no extended production errors.

<span id="page-23-3"></span>For details refer to the chapters 7.3 "Error Detection" in *SWS\_BSWGeneral.*

**[SWS\_LinNm\_00034]** ⌈If development error detection is enabled and the input arguments to LinNm API services are invalid then the LinNm module shall report respective errors to Default Error Tracer and return without any

**[SWS\_LinNm\_00037]** ⌈If development error detection is enabled and the LinNm module is not initialized then all the LinNm API services (except

LINNM\_E\_UNINIT to Default Error Tracer and return without any action.⌋ ( )

**[SWS\_LinNm\_00038]** ⌈If development error detection is enabled and the input argument nmChannelHandle has an invalid value then the network handle services shall report an error **LINNM\_E\_INVALID\_CHANNEL** to Default

Note: The network handle is invalid if it is different from allowed configured

LinNm\_Init and LinNm\_GetVersionInfo) shall report an error

Error Tracer and return without any action.

24 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

Wakeup notification is defined in detail in the ECU State Manager

<span id="page-24-0"></span>**7.10.2 Coordination of coupled networks**

**[SWS\_LinNm\_00141]** ⌈LinNm shall make a callout to

functionality of the algorithm is described in the Nm module.

<span id="page-24-2"></span>LinNmCoordinatorSyncSupport is set to TRUE.⌋ ().

<span id="page-24-1"></span>**7.10.3 Coordinator Synchronization Support**

(configuration parameter). ⌋ ( )

shall be always disabled. ⌋ ( )

into Normal Operation Mode). ⌋ ( )

**7.10.4 Debugging Concept**

( )

**[SWS\_LinNm\_00041]** ⌈Support of bus synchronization on demand shall be statically

**[SWS\_LinNm\_00042]** ⌈If **LinNm\_RequestBusSynchronization** is called in Bus-Sleep Mode, the LinNm module shall not execute the service and shall return **E\_OK**. ⌋

**[SWS\_LinNm\_00140]** ⌈The parameter LINNM\_SYNCHRONIZATIONPOINT\_ENABLED

Nm\_RemoteSleepIndication(channel) after wakeup of Network.(i.e., after entering

When having more than one coordinator connected to the same bus a special bit in the Control Bit Vector (CBV), the *NmCoordinatorSleepReady* bit is used to indicate that the main coordinator requests to start shutdown sequence. The main

[**SWS\_LinNm\_00169]** ⌈ The API LinNm\_SetSleepReadyBit() and the feature "Coordinated Bus Shutdown" shall only be available if

For details refer to the chapter 7.1.17 "Debugging support" in *SWS\_BSWGeneral.*

Note: LinNm shall never make callouts to Nm\_SynchronizationPoint(channel).

configurable with use of the **LINNM\_BUS\_SYNCHRONIZATION\_ENABLED** switch

25 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

**[SWS\_LinNm\_00047]** ⌈The LinNm module shall provide parameter value check only

**[SWS\_LinNm\_00048]** ⌈The LinNm module shall reject the execution of a service

AUTOSAR LinNm API consists of services, which are LIN specific and can be called whenever they are required; each service apart from **LinNm\_Init** refers to one NM

called with an invalid parameter and shall inform the DET. ⌋ (SRS\_BSW\_00323)

In this chapter all types included from the following files are listed:

<span id="page-25-0"></span>**8 API specification**

<span id="page-25-1"></span>channel only.

<span id="page-25-2"></span>⌋ ()

<span id="page-25-4"></span>⌋ ()

**8.1 Imported Types**

**[SWS\_LinNm\_00078]** ⌈

*Module Imported Type* ComStack\_Types NetworkHandleType

Nm Nm\_ModeType

Std\_Types Std\_ReturnType

**8.2 Type Definitions**

<span id="page-25-3"></span>**8.2.1 LinNm\_ConfigType**

*Type:* Structure

**8.3 Function Definitions**

<span id="page-25-5"></span>**8.3.1 LinNm\_Init**

**[SWS\_LinNm\_00054]** ⌈

*Name:* LinNm\_ConfigType

*Range:* implementation

specific

module.

**[SWS\_LinNm\_00172]** ⌈

PduIdType PduInfoType

Nm\_StateType

Std\_VersionInfoType

in "development mode".⌋ (SRS\_BSW\_00323)

26 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

*Description:* A pointer to an instance of this structure will be used in the initialization of LinNm

The outline of the structure is defined in chapter 10 Configuration Specification.

--

E\_NOT\_OK: Passive startup of network management has

*Service name:* LinNm\_Init

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.2 LinNm\_PassiveStartUp** 

*Service name:* LinNm\_PassiveStartUp

)

None

*Sync/Async:* Asynchronous

*Service ID[hex]:* 0x00

*Parameters (out):* None *Return value:* None

**[SWS\_LinNm\_00063]** ⌈

*Service ID[hex]:* 0x01

*Parameters (out):* None

<span id="page-26-1"></span>initialized correctly. ⌋ ( )

**[SWS\_LinNm\_00055]** ⌈

*Service ID[hex]:* 0x02

**8.3.3 LinNm\_NetworkRequest** 

*Service name:* LinNm\_NetworkRequest

)

*Sync/Async:* Asynchronous

*Parameters (inout):*

*Return value:*

returned. ⌋ ( )

⌋ ()

*Parameters (inout):*

<span id="page-26-0"></span>⌋ ()

*Syntax:* void LinNm\_Init(

)

None

*Description:* Initialize the complete LinNm module.

*Syntax:* Std\_ReturnType LinNm\_PassiveStartUp(

*Reentrancy:* Reentrant (but not for the same NM-Channel) *Parameters (in):* nmChannelHandle Identification of the NM-channel

*Description:* Passive startup of the AUTOSAR LIN NM.

*Syntax:* Std\_ReturnType LinNm\_NetworkRequest(

Std\_ReturnType E\_OK: No error

failed

**[SWS\_LinNm\_00064]** ⌈If the current state is not equal to Bus-Sleep Mode, then the function LinNm\_PassiveStartUp shall have no effect except that E\_NOT\_OK is

**[SWS\_LinNm\_00065]** ⌈Caveats of LinNm\_PassiveStartUp: The LinNm module is

const LinNm\_ConfigType\* ConfigPtr

NetworkHandleType nmChannelHandle

*Parameters (in):* ConfigPtr Pointer to a selected configuration structure

27 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

NetworkHandleType nmChannelHandle

E\_NOT\_OK: Requesting of network has failed

E\_NOT\_OK: Releasing of network has failed

*Reentrancy:* Reentrant (but not for the same NM-channel)

*Return value:* Std\_ReturnType E\_OK: No error

None

*Parameters (inout):*

⌋ ()

*Parameters (out):* None

initialized correctly. ⌋ ( )

**[SWS\_LinNm\_00056]** ⌈

*Service ID[hex]:* 0x03

*Parameters (out):* None

initialized correctly. ⌋ ( )

**[SWS\_LinNm\_00106]** ⌈

*Service ID[hex]:* 0xf1

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.3.5 LinNm\_GetVersionInfo**

*Service name:* LinNm\_GetVersionInfo

)

*Syntax:* void LinNm\_GetVersionInfo(

*Parameters (inout):*

⌋ ()

**8.3.4 LinNm\_NetworkRelease**

*Service name:* LinNm\_NetworkRelease

)

None

*Sync/Async:* Asynchronous

*Parameters (in):* nmChannelHandle Identification of the NM-channel

*Description:* Request the network, since ECU needs to communicate on the bus.

<span id="page-27-0"></span>only available if LINNM\_PASSIVE\_MODE\_ENABLED is set to FALSE. ⌋ ( )

NetworkHandleType nmChannelHandle

*Description:* Release the network, since ECU doesn't have to communicate on the bus.

**[SWS\_LinNm\_00058]** ⌈Caveats of LinNm\_NetworkRelease: The LinNm module is

**[SWS\_LinNm\_00159]** ⌈Configuration of LinNm\_NetworkRelease: This function is

<span id="page-27-1"></span>only available if LINNM\_PASSIVE\_MODE\_ENABLED is set to FALSE. ⌋ ( )

Std\_VersionInfoType\* versioninfo

*Syntax:* Std\_ReturnType LinNm\_NetworkRelease(

*Reentrancy:* Reentrant (but not for the same NM-Channel)

*Return value:* Std\_ReturnType E\_OK: No error

*Parameters (in):* nmChannelHandle Identification of the NM-channel

**[SWS\_LinNm\_00053]** ⌈Caveats of LinNm\_NetworkRequest: The LinNm module is

**[SWS\_LinNm\_00158]** ⌈Configuration of LinNm\_NetworkRequest: This function is

28 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

*Parameters (in):* None

*Return value:* None

<span id="page-28-0"></span>without any action.⌋ ( )

**[SWS\_LinNm\_00089]** ⌈

*Service ID[hex]:* 0xc0

*Parameters (out):* None

*Parameters (inout):*

⌋ ()

None

**8.3.6 LinNm\_RequestBusSynchronization**

*Service name:* LinNm\_RequestBusSynchronization

)

None

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

an empty implementation. ⌋ ( )

module is initialized correctly. ⌋ ( )

**[SWS\_LinNm\_00092]** ⌈

*Parameters (out):* versioninfo Pointer to where to store the version information of this module

**[SWS\_LinNm\_00163]** ⌈If development error detection is enabled and the input argument versioninfo has null pointer then the service LinNm\_GetVersionInfo() shall report an error LINNM\_E\_PARAM\_POINTER to Default Error Tracer and return

*Description:* This service returns the version information of this module.

*Syntax:* Std\_ReturnType LinNm\_RequestBusSynchronization( NetworkHandleType nmChannelHandle

*Parameters (in):* nmChannelHandle Identification of the NM-channel

*Description:* Empty function to be complaint with NM specifications. Request bus

**[SWS\_LinNm\_00095]** ⌈Service call **LinNm\_RequestBusSynchronization** shall provide

**[SWS\_LinNm\_00090]** ⌈Caveats of LinNm\_RequestBusSynchronization: The LinNm

**[SWS\_LinNm\_00091]** ⌈Configuration of LinNm\_RequestBusSynchronization: Optional (Only available if LINNM\_BUS\_SYNCHRONIZATION\_ENABLED is defined)

<span id="page-28-1"></span>Rationale: This service is typically used for supporting the NM gateway extensions.

*Return value:* Std\_ReturnType E\_OK : No error

and LINNM\_PASSIVE\_MODE\_ENABLED is not defined. ⌋ ( )

**8.3.7 LinNm\_CheckRemoteSleepIndication** 

*Service name:* LinNm\_CheckRemoteSleepIndication

synchronization.

*Parameters (inout):*

⌋ ()

29 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

*Syntax:* Std\_ReturnType LinNm\_CheckRemoteSleepIndication( NetworkHandleType nmChannelHandle,

boolean\* nmRemoteSleepIndPtr

*Parameters (out):* nmRemoteSleepIndPtr Pointer where check result of remote sleep indication shall be copied to

**[SWS\_LinNm\_00093]** ⌈Service call **LinNm\_CheckRemoteSleepIndication** shall

**[SWS\_LinNm\_00094]** ⌈Caveats of LinNm\_CheckRemoteSleepIndication: The

**[SWS\_LinNm\_00096]** ⌈Configuration of LinNm\_CheckRemoteSleepIndication: Optional (Only available if LINNM\_REMOTE\_SLEEP\_INDICATION\_ENABLED is

*Reentrancy:* Reentrant (but not for the same NM-channel)

*Return value:* Std\_ReturnType E\_OK: No error

*Parameters (in):* nmChannelHandle Identification of the NM-channel

*Description:* Empty function to be complaint with NM specifications.

LinNm module and Nm module shall be initialized correctly. ⌋ ( )

*Syntax:* Std\_ReturnType LinNm\_SetSleepReadyBit(

boolean nmSleepReadyBit

*Parameters (in):* nmChannelHandle Identification of the NM-channel

*Description:* Empty function to be compliant with NM specifications.

only available if LinNmCoordinatorSyncSupport is set to TRUE.⌋ ()

NetworkHandleType nmChannelHandle,

nmSleepReadyBit Value written to ReadySleep Bit in CBV

)

None

provide an empty implementation. ⌋ ( )

**8.3.8 LinNm\_SetSleepReadyBit** 

*Service name:* LinNm\_SetSleepReadyBit

)

None

*Return value:* Std\_ReturnType E\_OK: No error

**[SWS\_LinNm\_00175]** ⌈

*Service ID[hex]:* 0x10

*Parameters (out):* None

empty implementation.⌋ ()

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service ID[hex]:* 0xd0

*Parameters (inout):*

<span id="page-29-0"></span>defined) ⌋ ( )

⌋ ()

*Sync/Async:* Synchronous

30 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

**[SWS\_LinNm\_00177]** ⌈ Service call LinNm\_SetSleepReadyBit shall provide an

**[SWS\_LinNm\_00176]** ⌈ Configuration of LinNm\_SetSleepReadyBit: This function is

<span id="page-30-0"></span>**8.3.9 Communication control services provided by NM Interface**

*Syntax:* Std\_ReturnType LinNm\_DisableCommunication(

*Return value:* Std\_ReturnType E\_OK: No error

*Description:* Empty function to be complaint with NM specifications.

*Syntax:* Std\_ReturnType LinNm\_EnableCommunication(

*Return value:* Std\_ReturnType E\_OK: No error

*Description:* Empty function to be complaint with NM specifications.

NetworkHandleType NetworkHandle

*Reentrancy:* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in):* NetworkHandle Identification of the NM-channel

NetworkHandleType NetworkHandle

*Reentrancy:* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in):* NetworkHandle Identification of the NM-channel

**8.3.9.1 LinNm\_DisableCommunication**

*Service name:* LinNm\_DisableCommunication

)

None

the **Nm** itself are initialized correctly. ⌋ ( )

**8.3.9.2 LinNm\_EnableCommunication**

)

None

the **Nm** itself are initialized correctly. ⌋ ( )

*Sync/Async:* Asynchronous

*Service name:* LinNm\_EnableCommunication

*Sync/Async:* Asynchronous

**[SWS\_LinNm\_00108]** ⌈

*Service ID[hex]:* 0x04

*Parameters (out):* None

**[SWS\_LinNm\_00111]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None

*Parameters (inout):*

⌋ ()

*Parameters (inout):*

⌋ ()

The following services are provided by NM Interface to allow the **Diagnostic** 

**[SWS\_LinNm\_00109]** ⌈Caveats of LinNm\_DisableCommunication: The **LinNm** and

**[SWS\_LinNm\_00110]** ⌈Configuration of LinNm\_DisableCommunication: This function is only available if LINNM\_COM\_CONTROL\_ENABLED is set to TRUE. ⌋ ( )

**Communication Manager** (**DCM**) to control the transmission of NM Messages.

31 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

**[SWS\_LinNm\_00112]** ⌈Caveats of LinNm\_EnableCommunication: The **LinNm** and

**[SWS\_LinNm\_00113]** ⌈Configuration of LinNm\_EnableCommunication: This function is only available if LINNM\_COM\_CONTROL\_ENABLED is set to TRUE. ⌋ ( )

The following services are provided by NM Interface for OEM specific extensions of

NetworkHandleType NetworkHandle,

nmUserDataPtr User data for the next transmitted NM message

**[SWS\_LinNm\_00115]** ⌈Caveats of LinNm\_SetUserData: The **LinNm** and the **Nm** 

**[SWS\_LinNm\_00116]** ⌈Configuration of LinNm\_SetUserData: This function is only available if LINNM\_USER\_DATA\_ENABLED is set to TRUE and

const uint8\* nmUserDataPtr

*Reentrancy:* Non-reentrant for the same NetworkHandle, reentrant otherwise

*Parameters (in):* NetworkHandle Identification of the NM-channel

*Description:* Empty function to be complaint with NM specifications.

LINNM\_PASSIVE\_MODE\_ENABLED is set to FALSE. ⌋ ( )

*Syntax:* Std\_ReturnType LinNm\_GetUserData(

uint8\* nmUserDataPtr

*Parameters (in):* NetworkHandle Identification of the NM-channel

<span id="page-31-0"></span>**8.3.10 Extra services provided by NM Interface**

**8.3.10.1 LinNm\_SetUserData** 

*Service name:* LinNm\_SetUserData

)

None

*Return value:* Std\_ReturnType E\_OK: No error

**[SWS\_LinNm\_00114]** ⌈

*Service ID[hex]:* 0x06

*Parameters (out):* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous

itself are initialized correctly. ⌋ ( )

**8.3.10.2 LinNm\_GetUserData** 

*Service name:* LinNm\_GetUserData

)

None

**[SWS\_LinNm\_00117]** ⌈

*Service ID[hex]:* 0x07

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

the NM stack and are not required by any AUTOSAR module.

*Syntax:* Std\_ReturnType LinNm\_SetUserData(

32 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

*Parameters (out):* nmUserDataPtr Pointer where user data out of the last successfully received NM

NetworkHandleType NetworkHandle,

message shall be copied to

**[SWS\_LinNm\_00118]** ⌈Caveats of LinNm\_GetUserData: The **LinNm** and the **Nm**

**[SWS\_LinNm\_00119]** ⌈Configuration of LinNm\_GetUserData: This function is only

NetworkHandleType NetworkHandle,

*Return value:* Std\_ReturnType E\_OK: No error

itself are initialized correctly. ⌋ ( )

**8.3.10.3 LinNm\_GetPduData**

*Service name:* LinNm\_GetPduData

)

None

*Return value:* Std\_ReturnType E\_OK: No error

**8.3.10.4 LinNm\_RepeatMessageRequest**

*Service name:* LinNm\_RepeatMessageRequest

)

None

*Sync/Async:* Asynchronous

**[SWS\_LinNm\_00120]** ⌈

*Service ID[hex]:* 0x08

*Parameters (inout):*

to TRUE. ⌋ ( )

**[SWS\_LinNm\_00123]** ⌈

*Service ID[hex]:* 0x09

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

itself are initialized correctly. ⌋ ( )

⌋ ()

*Description:* Empty function to be complaint with NM specifications.

available if LINNM\_USER\_DATA\_ENABLED is set to TRUE. ⌋ ( )

*Syntax:* Std\_ReturnType LinNm\_GetPduData(

uint8\* nmPduData

*Parameters (in):* NetworkHandle Identification of the NM-channel

*Description:* Empty function to be complaint with NM specifications.

*Syntax:* Std\_ReturnType LinNm\_RepeatMessageRequest(

NetworkHandleType NetworkHandle

*Reentrancy:* Non-reentrant for the same NetworkHandle, reentrant otherwise *Parameters (in):* NetworkHandle Identification of the NM-channel

*Parameters (out):* nmPduData Pointer where NM PDU shall be copied to.

**[SWS\_LinNm\_00121]** ⌈Caveats of LinNm\_GetPduData: The **LinNm** and the **Nm**

**[SWS\_LinNm\_00122]** ⌈Configuration of LinNm\_GetPduData: This function is only available if LINNM\_NODE\_ID\_ENABLED or LINNM\_USER\_DATA\_ENABLED is set

33 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

*Parameters (out):* None

**[SWS\_LinNm\_00126]** ⌈

*Service ID[hex]:* 0x0a

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous

**Nm** itself are initialized correctly. ⌋ ( )

**8.3.10.5 LinNm\_GetNodeIdentifier**

*Service name:* LinNm\_GetNodeIdentifier

)

None

**Nm** itself are initialized correctly. ⌋ ( )

**[SWS\_LinNm\_00129]** ⌈

*Service ID[hex]:* 0x0b

*Parameters (inout):*

*Sync/Async:* Synchronous

*Return value:* Std\_ReturnType E\_OK: No error

**8.3.10.6 LinNm\_GetLocalNodeIdentifier**

*Service name:* LinNm\_GetLocalNodeIdentifier

)

None

⌋ ()

*Return value:* Std\_ReturnType E\_OK: No error

*Description:* Empty function to be complaint with NM specifications.

*Syntax:* Std\_ReturnType LinNm\_GetNodeIdentifier(

uint8\* nmNodeIdPtr

*Parameters (in):* NetworkHandle Identification of the NM-channel

*Description:* Empty function to be complaint with NM specifications.

only available if LINNM\_NODE\_ID\_ENABLED is set to TRUE. ⌋ ( )

*Syntax:* Std\_ReturnType LinNm\_GetLocalNodeIdentifier(

*Reentrancy:* Non-reentrant for the same NetworkHandle, reentrant otherwise

uint8\* nmNodeIdPtr

*Parameters (in):* NetworkHandle Identification of the NM-channel

NetworkHandleType NetworkHandle,

**[SWS\_LinNm\_00124]** ⌈Caveats of LinNm\_RepeatMessageRequest: **LinNm** and

**[SWS\_LinNm\_00125]** ⌈Configuration of LinNm\_RepeatMessageRequest: This

*Parameters (out):* nmNodeIdPtr Pointer where node identifier out of the last successfully received NM-message shall be copied to

**[SWS\_LinNm\_00127]** ⌈Caveats of LinNm\_GetNodeIdentifier: The **LinNm** and the

**[SWS\_LinNm\_00128]** ⌈Configuration of LinNm\_GetNodeIdentifier: This function is

function is only available if LINNM\_NODE\_DETECTION\_ENABLED is TRUE. ⌋ ( )

NetworkHandleType NetworkHandle,

*Reentrancy:* Non-reentrant for the same NetworkHandle, reentrant otherwise

34 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

*Parameters (out):* nmNodeIdPtr Pointer where node identifier of the local node shall be copied to

**[SWS\_LinNm\_00130]** ⌈Caveats of LinNm\_GetLocalNodeIdentifier: The **LinNm** and

**[SWS\_LinNm\_00131]** ⌈Configuration of LinNm\_GetLocalNodeIdentifier: This

function is only available if LINNM\_NODE\_ID\_ENABLED is set to TRUE. ⌋ ( )

NetworkHandleType nmNetworkHandle,

copied to

*Description:* Returns the state of the network management.The function LinNm\_GetState shall

**[SWS\_LinNm\_00136]** ⌈Caveats of LinNm\_GetState: The **LinNm** and the **Nm** itself

nmStatePtr Pointer where state of the network management shall be

be called (e.g. LinNm\_GetState function is called if channel is configured as LIN).

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

nmModePtr Pointer to the location where the mode of the network management shall be copied to

 Nm\_StateType\* nmStatePtr, Nm\_ModeType\* nmModePtr

*Parameters (in):* nmNetworkHandle Identification of the NM-channel

*Return value:* Std\_ReturnType E\_OK: No error

the **Nm** itself are initialized correctly. ⌋ ( )

**8.3.10.7 LinNm\_GetState** 

*Service name:* LinNm\_GetState

)

None

*Syntax:* Std\_ReturnType LinNm\_GetState(

*Return value:* Std\_ReturnType E\_OK: No error

*Syntax:* Std\_ReturnType LinNm\_Transmit(

PduIdType TxPduId,

const PduInfoType\* PduInfoPtr

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in):* TxPduId Identifier of the PDU to be transmitted

**[SWS\_LinNm\_00135]** ⌈

*Service ID[hex]:* 0x0e

*Parameters (inout):*

⌋ ()

*Parameters (out):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

are initialized correctly. ⌋ ( )

**[SWS\_LinNm\_00148]** ⌈

*Service ID[hex]:* 0x49

*Parameters* None

*Sync/Async:* Synchronous

**8.3.10.8 LinNm\_Transmit**

*Service name:* LinNm\_Transmit

)

⌋ ()

*Description:* Empty function to be complaint with NM specifications.

35 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

E\_NOT\_OK: Transmit request has not been accepted.

*(inout):*

⌋ ()

*Parameters (out):* None

implementation⌋ ( )

are initialized correctly. ⌋ ( )

**[SWS\_LinNm\_00153]** ⌈

*Service ID[hex]:* 0x40

*Parameters (out):* None *Return value:* None

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous

**8.3.10.9 LinNm\_TxConfirmation**

*Service name:* LinNm\_TxConfirmation

)

None

itself are initialized correctly. ⌋ ( )

*Syntax:* void LinNm\_TxConfirmation(

 PduIdType TxPduId, Std\_ReturnType result

*Return value:* Std\_ReturnType E\_OK: Transmit request has been accepted.

**[SWS\_LinNm\_00149]** ⌈Service call LinNm\_Transmit shall provide an empty

**[SWS\_LinNm\_00150]** ⌈Caveats of LinNm\_Transmit: The **LinNm** and the **Nm** itself

**[SWS\_LinNm\_00151]** ⌈Configuration of LinNm\_Transmit: This function is only

**[SWS\_LinNm\_00178]** ⌈ LinNm\_Transmit shall always return E\_NOT\_OK. ⌋ ()

available if LINNM\_COM\_USER\_DATA\_SUPPORT is set to TRUE. ⌋ ( )

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU, or the failure to transmit a PDU.

**[SWS\_LinNm\_00179]** ⌈ If development error detection is enabled:

development error LINNM\_E\_INVALID\_PARAMETER.⌋ ()

result E\_OK: The PDU was transmitted.

TxPduId ID of the PDU that has been transmitted.

*Description:* The lower layer communication interface module confirms the transmission of a

**[SWS\_LinNm\_00154]** ⌈Caveats of LinNm\_TxConfirmation: The **LinNm** and the **Nm**

The function LinNm\_TxConfirmation shall check the parameter Result for being valid.

If the check for Result fails, the function LinNm\_TxConfirmation shall raise the

E\_NOT\_OK: Transmission of the PDU failed.

*Description:* Requests transmission of a PDU.

36 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

<span id="page-36-0"></span>**8.4 Call-back Notifications**

**8.5 Scheduled Functions**

<span id="page-36-2"></span>**8.5.1 LinNm\_MainFunction**

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

<span id="page-36-5"></span>**8.6.2 Optional Interfaces**

*API function Description*

*API function Description*

Det\_ReportError Service to report development errors.

*Service name:* LinNm\_MainFunction

)

*Syntax:* void LinNm\_MainFunction( void

SWS LinNm.

**[SWS\_LinNm\_00173]** ⌈

*Service ID[hex]:* 0x11

<span id="page-36-3"></span>⌋ ()

the module.

of the module.

<span id="page-36-1"></span>Not applicable

37 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

Nm\_StateChangeNotification Notification that the state of the lower layer <BusNm> has

*Description:* Main function of the LinNm which processes the algorithm described in document

This chapter defines all interfaces which are required to fulfill the core functionality of

Nm\_BusSleepMode Notification that the network management has entered Bus-Sleep Mode. Nm\_NetworkMode Notification that the network management has entered Network Mode.

This chapter defines all interfaces which are required to fulfill an optional functionality

Nm\_CoordReadyToSleepCancellation Cancels an indication, when the NM Coordinator Sleep Ready

Nm\_CoordReadyToSleepIndication Sets an indication, when the NM Coordinator Sleep Ready bit in the Control Bit Vector is set Nm\_RemoteSleepIndication Notification that the network management has detected that all

bit in the Control Bit Vector is set back to 0.

other nodes on the network are ready to enter Bus-Sleep Mode.

<span id="page-36-4"></span>In this chapter all interfaces required from other modules are listed.

changed.

**[SWS\_LinNm\_00069]** ⌈If development error detection is enabled by

validity check of input parameters shall be made.⌋ ( )

LINNM\_DEV\_ERROR\_DETECT (configuration parameter), then for all LinNm API services

**[SWS\_LinNm\_00070]** ⌈Parameter type checking shall be made at compile time; if types do not fit the compilation process shall be stopped and respective compilation

warnings or errors shall be returned as far as supported by the compiler.⌋ ( )

**[SWS\_LinNm\_00071]** ⌈Parameter value check (for parameters of the constant value) shall be made at configuration time; if the value is invalid, the configuration process shall be stopped and respective configuration error shall be reported.⌋ ( )

rejected and the LinNm module shall report respective errors to Default Error

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

**[SWS\_LinNm\_00072]** ⌈Parameter value check (for parameters of the variable value) shall be made at execution time; if the value is invalid, execution of a service shall be

<span id="page-37-0"></span>**8.6.3 Configurable interfaces**

**8.6.4 Job End Notification**

**8.7 Service Interfaces**

**8.8 Parameter check**

<span id="page-37-1"></span>Not applicable

<span id="page-37-2"></span>Not applicable

<span id="page-37-3"></span>Not applicable

<span id="page-37-4"></span>Tracer.⌋ ( )

**8.9 Version check**

38 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

«module» LinNm

Network Released

Bus Sleep Mode

<span id="page-38-1"></span><span id="page-38-0"></span>**9 Sequence diagrams**

«module» EcuM

> LinNm\_Init(const LinNm\_ConfigType\*)

**9.1 LinNm\_Init**

39 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

Figure 9-1 LinNm\_init

«module» LinNm

Transmission Stopped

> Bus Sleep Mode

Network Released

Network Mode

LinNmTimeoutTime

expired

Network Released

Bus Sleep Mode

<span id="page-39-0"></span>**9.2 LinNm\_PassiveStartUp**

«module» Nm

40 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

Figure 9-2 LinNm Passive Startup

LinNm\_PassiveStartUp(nmChannelHandle)

<span id="page-40-0"></span>**9.3 LinNm\_NormalOperation**

«module» Nm

41 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

LinNm\_NetworkRequest(nmChannelHandle)

LinNm\_NetworkRelease(nmChannelHandle)

Figure 9-3 LinNm Normal Operation

AUTOSAR CP Release 4.3.1

«module» LinNm

Network Mode

Normal Operation

Bus sleep mode

<span id="page-41-0"></span>**10 Configuration specification**

**10.1 How to read this chapter**

*SWS\_BSWGeneral.*

LinNm.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification chapter [10.1](#page-41-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave chapter [10.1](#page-41-1) in the specification to guarantee comprehension.

Chapter [10.2](#page-42-0) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

<span id="page-41-1"></span>Chapter [10.3](#page-43-0) specifies published information of the module LinNm.

42 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

<span id="page-42-0"></span>**10.2 Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-16-0) and [8.](#page-25-0)

affect the respective instances of the LinNm.

specific.

specific.

the module. ⌋ ( )

The following chapters summarize all configuration parameters. The detailed

The configuration parameters as defined in this chapter are used to create a data model for an AUTOSAR tool chain. The realization in the code is implementation

The configuration parameters as defined in this chapter are used to create a data model for an AUTOSAR tool chain. The realization in the code is implementation

The configuration parameters are divided in parameters which are used to enable features, parameters which affect all instances of the LinNm and parameters which

**[SWS\_LinNm\_00074]** ⌈All configuration items shall be located outside the kernel of

43 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

<span id="page-43-0"></span>**10.3 Containers and configuration parameters**

*Module Description* Configuration Parameters for the Lin Nm module.

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_LinNm\_00029 :** 

*Module Name LinNm*

*Post-Build Variant Support* false

<span id="page-43-1"></span>configuration.

**10.3.1 LinNm**

*Included Containers* 

LinNm :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-43-2"></span>**10.3.2 LinNmGlobalConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_LinNm\_00001 :**  *Container Name* LinNmGlobalConfig

*SWS Item* **ECUC\_LinNm\_00015 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinNm\_00019 :**  *Name* LinNmComControlEnabled

*Parent Container* LinNmGlobalConfig

*Parent Container* LinNmGlobalConfig

*Name* LinNmBusSynchronizationEnabled

*Value Configuration Class Pre-compile time* X All Variants

This chapter describes the configuration container and parameters used for LinNm

LinNmGlobalConfig 1 This container contains the global configuration parameter of

Figure 10-1 LinNm top level configuration overview

*Description* This container contains the global configuration parameter of the LinNm.

*Description* Pre-processor switch for enabling bus synchronization support of the

*Link time* -- *Post-build time* --

dependency: It must not be enabled if

LINNM\_PASSIVE\_MODE\_ENABLED is enabled.

LinNm. This feature is required for NM Coordinator nodes only.

the LinNm.

LinNmGlobalConfig : +container EcucParamConfContainerDef +subContainer

44 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

LinNmChannelConfig : EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = \*

*Description* Pre-processor switch for enabling the Communication Control support.

*Link time* -- *Post-build time* --

*Description* Enables/disables the coordinator synchronization support.

*Link time* -- *Post-build time* --

LinNmPassiveModeEnabled is set to TRUE.

 true: detection and notification is enabled. false: detection and notification is disabled.

*Description* Switches the development error detection and notification on or off.

dependency: LinNmCoordinatorSyncSupport has to be set to FALSE if

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinNm\_00026 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinNm\_00003 :**  *Name* LinNmDevErrorDetect *Parent Container* LinNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinNm\_00028 :**  *Name* LinNmMainFunctionPeriod *Parent Container* LinNmGlobalConfig

*Type* EcucFloatParamDef

*Parent Container* LinNmGlobalConfig

*Name* LinNmCoordinatorSyncSupport

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Call cycle in seconds of LinNm\_MainFunction.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

45 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME

*SWS Item* **ECUC\_LinNm\_00020 : (Obsolete)**  *Name* LinNmNodeDetectionEnabled

**Tags:**

*SWS Item* **ECUC\_LinNm\_00021 : (Obsolete)** 

**Tags:**

*Description* Pre-processor switch for enabling the Node Detection feature.

*Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling transmission of the source node

identifier in NM messages.

*Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling support of the Passive Mode of the

*Link time* -- *Post-build time* --

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* LinNmGlobalConfig

*Type* EcucBooleanParamDef

*Name* LinNmNodeIdEnabled *Parent Container* LinNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinNm\_00005 :**  *Name* LinNmPassiveModeEnabled

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinNm\_00016 :** 

*Type* EcucBooleanParamDef

*Parent Container* LinNmGlobalConfig

LinNm.

*Name* LinNmRemoteSleepIndicationEnabled

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* LinNmGlobalConfig

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

46 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

*Description* Pre-processor switch for enabling Remote Sleep Indication support. This feature is required for NM Coordinator nodes only.

*Link time* -- *Post-build time* --

dependency: It must not be enabled if

LINNM\_PASSIVE\_MODE\_ENABLED is enabled.

*Description* Pre-processor switch for enabling the Network Management state change

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_LinNm\_00018 :**  *Name* LinNmStateChangeIndEnabled

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinNm\_00022 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinNm\_00017 :**  *Name* LinNmUserDataEnabled *Parent Container* LinNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinNm\_00004 :**  *Name* LinNmVersionInfoApi *Parent Container* LinNmGlobalConfig

*Type* EcucBooleanParamDef

*Parent Container* LinNmGlobalConfig

*Name* LinNmSynchronizationPointEnabled

notification.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Pre-processor switch for enabling User Data support.

*Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling version info API support.

*Value Configuration Class Pre-compile time* X All Variants

feature.

*Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling the Synchronize NM feature.

*Link time* -- *Post-build time* --

dependency: Pre-processor switch for enabling the Synchronize NM

*Parent Container* LinNmGlobalConfig

47 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Scope / Dependency* scope: local

*Included Containers* 

*Link time* -- *Post-build time* --

LinNmChannelConfig 1..\* This container contains the channel specific configuration

**[SWS\_LinNm\_00098]** ⌈The Global Scope specifies configuration parameter that

shall be defined in the module's configuration header file **LinNm\_Cfg.h.** ⌋ ( )

parameter of the LinNm.

48 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

LinNmDevErrorDetect : EcucBooleanParamDef defaultValue = false LinNmVersionInfoApi : EcucBooleanParamDef defaultValue = false

LinNmBusSynchronizationEnabled : EcucBooleanParamDef

LinNmRemoteSleepIndicationEnabled : EcucBooleanParamDef

> LinNmUserDataEnabled : EcucBooleanParamDef

LinNmStateChangeIndEnabled : EcucBooleanParamDef

lowerMultiplicity = 1 upperMultiplicity = \*

LinNmChannelConfig : EcucParamConfContainerDef

LinNmPassiveModeEnabled : EcucBooleanParamDef

LinNmSynchronizationPointEnabled : EcucBooleanParamDef

> LinNmCoordinatorSyncSupport : EcucBooleanParamDef

defaultValue = False

LinNmMainFunctionPeriod : EcucFloatParamDef lowerMultiplicity = 1 upperMultiplicity = 1

> min = 0 max = INF

LinNmNodeDetectionEnabled : EcucBooleanParamDef

> LinNmNodeIdEnabled : EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

LinNmComControlEnabled : EcucBooleanParamDef

LinNmGlobalConfig : EcucParamConfContainerDef

49 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

Figure 10-2 Parameters of LinNm global configuration

*Description* This container contains the channel specific configuration parameter of the

*Description* Pre-processor switch for enabling the Node Detection feature.

*Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling transmission of the source node

identifier in NM messages.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-49-0"></span>**10.3.3 LinNmChannelConfig**

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_LinNm\_00002 :**  *Container Name* LinNmChannelConfig

*SWS Item* **ECUC\_LinNm\_00030 :**  *Name* LinNmNodeDetectionEnabled

*Parent Container* LinNmChannelConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinNm\_00031 :**  *Name* LinNmNodeIdEnabled *Parent Container* LinNmChannelConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinNm\_00027 :**  *Name* LinNmTimeoutTime *Parent Container* LinNmChannelConfig

*Type* EcucFloatParamDef

*Range* [0 .. 65.535]

*Scope / Dependency* scope: ECU

LinNm.

50 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME

*Description* Network Timeout after passive start-up. It denotes the time in seconds how

transition into Bus-Sleep Mode is initiated.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

long the NM shall stay in Network Mode in case of passive start-up before

*SWS Item* **ECUC\_LinNm\_00014 :** 

*Parent Container* LinNmChannelConfig

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

<span id="page-50-0"></span>**10.4 Published parameters**

*Name* LinNmComMNetworkHandleRef

ComMChannelId.

*Type* Symbolic name reference to [ ComMChannel ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This reference points to the unique channel defined by the ComMChannel

**[SWS\_LinNm\_00099]** ⌈The container LinNmChannelConfig specifies configuration parameter that shall be located in a data structure. ⌋ ( )

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

and provides access to the unique channel index value in

*Link time* X VARIANT-LINK-TIME

51 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -

<span id="page-51-0"></span>**11 Not applicable requirements**

SRS\_Nm\_00154, BSW139, SRS\_Nm\_02510, SRS\_Nm\_02512)

**[SWS\_LinNm\_00165]** ⌈ These requirements are not applicable to this

specification.⌋ (SRS\_Lin\_01564, SRS\_Lin\_01515, SRS\_Lin\_01523, SRS\_BSW\_00170,

SRS\_Nm\_00151, SRS\_Nm\_00043, SRS\_Nm\_00046, SRS\_Nm\_00048, SRS\_Nm\_00050, SRS\_Nm\_00051, SRS\_Nm\_00052, SRS\_Nm\_02509, SRS\_Nm\_02503, SRS\_Nm\_02504, SRS\_Nm\_00153, SRS\_Nm\_02508, SRS\_Nm\_02505, SRS\_Nm\_02506, SRS\_Nm\_02511, SRS\_Nm\_00053, SRS\_Nm\_00137, BSW136, BSW140, SRS\_Nm\_00054, SRS\_Nm\_00142, SRS\_Nm\_00143, SRS\_Nm\_00144, SRS\_Nm\_00145, SRS\_Nm\_00146, SRS\_Nm\_00147,

SRS\_BSW\_00387, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00429, SRS\_BSW\_00432, BSW00434, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00417, SRS\_BSW\_00409, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00326, SRS\_BSW\_00160, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00305, SRS\_BSW\_00307, SRS\_BSW\_00335, SRS\_BSW\_00410, SRS\_BSW\_00314, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00377, SRS\_BSW\_00306, SRS\_BSW\_00309, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334,

52 of 52 Document ID 297: AUTOSAR\_SWS\_LINNetworkManagement - AUTOSAR confidential -