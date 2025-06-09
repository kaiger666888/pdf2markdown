Reworked handling of EcuM API for

BswMEcuMGoDownHaltPoll) Removed dependency to EcuM-

BswM\_NvM\_CurrentJobMode,

 Rework of BswM-Com interaction for Pdu group switching and

 BswMNmIfCarWakeUpIndication reclassified as event request port Added new dedicated actions for

BswM\_ModeType, BswM\_UserType

deadline monitoring control. BswMinternal group vectors no longer

shutdown (e.g.

and Det error codes

fixed Changes to

used

Rte Start/Stop Editorial changes

1 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Basic Software

Mode Manager

**Date Release Changed by Change Description**

Release Management

Release Management

2018-10-31 4.4.0 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 313

**Document Status** Final

**Part of Standard Release** 4.4.0

2017-12-08 4.3.1 AUTOSAR

 Added some actions/indications to allow for more BswM interaction with following BSW Modules: EthIf,

 Waiting functionality added using the BswMTimer mode request

Some mode requests are now

BswMModeRequestPort Editorial changes, increased

> changes to configuration containers/parameters

New API and configuration

 Addition of new container for defining mode values:

invoking FrSM\_AllSlots

Deadline Monitoring

BswMCompuScaleModeValue New Action BswMFrSMAllSlots for

New requirements for: Action list

(SWS\_BswM\_00224,00225)

execution (SWS\_BswM\_00223) and

for Multi Core

containers to support EcuM Fixed

Improved specification of service

 Additional functional requirements for BswMPduGroupSwitch action

BswMNmIfCarWakeUpIndication as a new BswMModeRequestSource Deprecated some spec. elements (marked with "obsolete"), editorial changes, increased requirement traceability and minor changes to configuration containers/parameters

BswMEventRequestPort, instead of

requirement traceability and minor

**Document Change History**

EcuM

source

interfaces

Added

modeled using

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

 Removal of several unnecessary parameter range checks in APIs J1939 fix: added missing action, missing included header files Corrections in Figures 1, 2, 3, 5 and

Removal of several requirements

Addition of new configuration

Addition of new BswM Mode

BswMCanSMIcomIndication Addition of new BswM Action: BswMRteModeRequest

 Extended to support Pretended Networking mode handling Adaption of BswM to concept Enhanced BSW Allocation Extended to support Heavy Duty

Support of Mode Machine Instances

 Include of user defined header files Possibility to provide an initial value for a BswMModeRequestPort

from Pretended Networking chapter

parameters to several Sd related

**Document Change History**

6

Editorial changes

Bswm Actions

Editorial changes

Vehicles and J1939

assigned to the SchM

Request:

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

Administration

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

3 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

Include file BswMUserCallout.h

functions.

Functions

Initial release

checks added

Information added for each

of the RTE on slave cores

added. This user defined header file contains declarations of the call out

 Requirement that the BswM module shall perform inter module version

configurable action which API to call

BswM\_TriggerSlaveRTEStop and BswM\_TriggerStartUpPhase2 added to control the start and stop

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

4 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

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

5 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

10.2.10 [BswMModeRequestPort....................................................................](#page-82-0) 83 10.2.11 [BswMModeInitValue..........................................................................](#page-83-0) 84 10.2.12 BswMCompuScaleModeValue [..........................................................](#page-83-1) 84 10.2.13 BswMEventRequestSource [...............................................................](#page-84-0) 85 10.2.14 BswMModeRequestSource [...............................................................](#page-85-0) 86 10.2.15 BswMBswModeNotification [...............................................................](#page-87-0) 88 10.2.16 [BswMCanSMIcomIndication..............................................................](#page-87-1) 88 10.2.17 [BswMCanSMIndication......................................................................](#page-88-0) 89 10.2.18 [BswMComMIndication.......................................................................](#page-89-0) 90 10.2.19 BswMComMInitiateReset [..................................................................](#page-89-1) 90 10.2.20 [BswMComMPncRequest...................................................................](#page-89-2) 90 10.2.21 [BswMDcmApplicationUpdatedIndication](#page-90-0) ........................................... 91 10.2.22 [BswMDcmComModeRequest............................................................](#page-90-1) 91 10.2.23 BswMEcuMIndication [........................................................................](#page-91-0) 92 10.2.24 [BswMEcuMRUNRequestIndication](#page-91-1) ................................................... 92 10.2.25 BswMEcuMWakeupSource [...............................................................](#page-91-2) 92 10.2.26 [BswMEthIfPortGroupLinkStateChg](#page-92-0) ................................................... 93 10.2.27 [BswMEthSMIndication.......................................................................](#page-92-1) 93 10.2.28 [BswMFrSMIndication.........................................................................](#page-93-0) 94 10.2.29 [BswMGenericRequest.......................................................................](#page-93-1) 94 10.2.30 [BswMJ1939DcmBroadcastStatus](#page-94-0) ..................................................... 95 10.2.31 BswMJ1939NmIndication [..................................................................](#page-94-1) 95 10.2.32 BswMLinSMIndication [.......................................................................](#page-95-0) 96 10.2.33 [BswMLinScheduleIndication..............................................................](#page-96-0) 97 10.2.34 [BswMLinTpModeRequest..................................................................](#page-96-1) 97 10.2.35 BswMModeSwitchErrorEvent [............................................................](#page-97-0) 98 10.2.36 BswMNmCarWakeUpIndication [........................................................](#page-98-0) 99 10.2.37 BswMNvMJobModeIndication [...........................................................](#page-98-1) 99 10.2.38 BswMNvMRequest [..........................................................................](#page-99-0) 100 10.2.39 BswMPartitionRestarted [..................................................................](#page-100-0) 101 10.2.40 [BswMSdClientServiceCurrentState](#page-100-1) ................................................. 101 10.2.41 [BswMSdConsumedEventGroupCurrentState..................................](#page-100-2) 101 10.2.42 [BswMSdEventHandlerCurrentState](#page-101-0) ................................................ 102 10.2.43 BswMSwcModeNotification [.............................................................](#page-101-1) 102 10.2.44 [BswMSwcModeRequest..................................................................](#page-102-0) 103 10.2.45 [BswMTimer......................................................................................](#page-102-1) 103 10.2.46 [BswMWdgMRequestPartitionReset.................................................](#page-103-0) 104 10.2.47 BswMRule [.......................................................................................](#page-103-1) 104 10.2.48 BswMDataTypeMappingSets [..........................................................](#page-105-0) 106 10.2.49 BswMModeControl [..........................................................................](#page-106-0) 107 10.2.50 [BswMAction.....................................................................................](#page-106-1) 107 10.2.51 [BswMAvailableActions.....................................................................](#page-107-0) 108 10.2.52 [BswMClearEventRequest................................................................](#page-109-0) 110 10.2.53 BswMComMAllowCom [....................................................................](#page-109-1) 110 10.2.54 BswMComMModeLimitation [............................................................](#page-110-0) 111 10.2.55 [BswMComMModeSwitch.................................................................](#page-111-0) 112 10.2.56 [BswMCoreHaltMode........................................................................](#page-112-0) 113 10.2.57 [BswMDeadlineMonitoringControl](#page-113-0) .................................................... 114 10.2.58 BswMEcuMDriverInitListBswM [........................................................](#page-114-0) 115 10.2.59 BswMEcuMGoDownHaltPoll [...........................................................](#page-115-0) 116

9 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

10.2.60 [BswMEcuMSelectShutdownTarget](#page-115-1) ................................................. 116 10.2.61 [BswMEcuMStateSwitch...................................................................](#page-117-0) 118 10.2.62 [BswMEthIfSwitchPortGroupRequestMode](#page-117-1) ...................................... 118 10.2.63 BswMFrSMAllSlots [..........................................................................](#page-118-0) 119 10.2.64 [BswMJ1939DcmStateSwitch...........................................................](#page-119-0) 120 10.2.65 [BswMJ1939RmStateSwitch.............................................................](#page-120-0) 121 10.2.66 [BswMLinScheduleSwitch.................................................................](#page-121-0) 122 10.2.67 [BswMNMControl..............................................................................](#page-121-1) 122 10.2.68 [BswMPduGroupSwitch....................................................................](#page-122-0) 123 10.2.69 BswMPduRouterControl [..................................................................](#page-124-0) 125 10.2.70 [BswMRteModeRequest...................................................................](#page-125-0) 126 10.2.71 [BswMRteStart..................................................................................](#page-126-0) 127 10.2.72 [BswMRteStop..................................................................................](#page-126-1) 127 10.2.73 [BswMRteSwitch...............................................................................](#page-127-0) 128 10.2.74 BswMSchMSwitch [...........................................................................](#page-127-1) 128 10.2.75 [BswMSdClientServiceModeRequest](#page-128-0) ............................................... 129 10.2.76 [BswMSdConsumedEventGroupModeRequest................................](#page-129-0) 130 10.2.77 [BswMSdServerServiceModeRequest..............................................](#page-130-0) 131 10.2.78 [BswMSwitchIPduMode....................................................................](#page-131-0) 132 10.2.79 BswMTimerControl [..........................................................................](#page-132-0) 133 10.2.80 [BswMTriggerIPduSend....................................................................](#page-133-0) 134 10.2.81 BswMUserCallout [............................................................................](#page-133-1) 134 10.2.82 BswMActionList [...............................................................................](#page-134-0) 135 10.2.83 BswMActionListItem [........................................................................](#page-135-0) 136 10.2.84 BswMRteModeRequestPort [............................................................](#page-136-0) 137 10.2.85 [BswMSwitchPort..............................................................................](#page-137-0) 138 10.2.86 BswMGeneral [..................................................................................](#page-138-0) 139 10.2.87 BswMUserIncludeFiles [....................................................................](#page-144-0) 145

10 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

10.3 [Published Information................................................................................](#page-144-1) 145

11 Not applicable requirements [........................................................................](#page-146-0) 147

<span id="page-10-0"></span>**1 Introduction and functional overview**

result.

This specification specifies the functionality, API and the configuration of the

The BSW Mode Manager is the module that implements the part of the Vehicle Mode Management and Application Mode Management concept that resides in the BSW. Its responsibility is to arbitrate mode requests from application layer SW-Cs or other BSW modules based on simple rules, and perform actions based on the arbitration

AUTOSAR Basic Software module BSW Mode Manager (BswM).

11 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

<span id="page-11-0"></span>**2 Acronyms and abbreviations**

*Description:*

BSWMD Basic Software Module Description

ICOM Intelligent Communication Controller

SWCD Software Component Description

Dem Diagnostic Event Manager

BSW Basic Software BswM BSW Mode Manager

CDD Complex Driver

Det Default Error Tracer ECU Electronic Control Unit

RTE Real Time Environment SWC / SW-C Software Component

*Abbreviation / Acronym:*

12 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

**Table 1: Table of acronyms and abbreviations**

<span id="page-12-0"></span>**3 Related documentation**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

[5] Specification of Communication

AUTOSAR\_SWS\_COM.pdf

[7] Specification of PDU Router AUTOSAR\_SWS\_PDURouter.pdf

[8] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[9] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

<span id="page-12-2"></span>[10] Specification of RTE Software

[12] Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager.pdf

[13] Specification of LIN State Manager AUTOSAR\_SWS\_LINStateManager.pdf

[14] Specification of CAN State Manager AUTOSAR\_SWS\_CANStateManager.pdf

[11] Specification of Diagnostic Communication Manager AUTOSAR\_SWS\_DiagnosticCommunicationManager.pdf

[15] Specification of Generic Network Management Interface

AUTOSAR\_SWS\_NetworkManagementInterface.pdf

AUTOSAR\_SWS\_RTE.pdf

[4] Requirements on Mode Management AUTOSAR\_SRS\_ModeManagement.pdf

[6] Specification of FlexRay State Manager AUTOSAR\_SWS\_FlexRayStateManager.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf.pdf

[3] General Requirements on Basic Software Modules

<span id="page-12-1"></span>**3.1 Input documents** 

13 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

[16] Specification of Communication Manager

[17] Specification of Ethernet State Manager AUTOSAR\_SWS\_EthernetStateManager.pdf

<span id="page-13-2"></span>[18] General Specification of Basic Software Modules

BSW General), which is also valid for BSW Mode Manager.

required specification for BSW Mode Manager.

AUTOSAR\_SWS\_COMManager.pdf

<span id="page-13-0"></span>AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-13-1"></span>**3.3 Related specification**

None.

**3.2 Related standards and norms**

14 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[18\]](#page-13-2) (SWS

Thus, the specification SWS BSW General shall be considered as an additional and

Information regarding the configuration and usage of the BSW Mode Manager is found in the auxillary document: AUTOSAR\_EXP\_ModemanagementGuide.pdf

<span id="page-14-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

The BSW Mode Manager is applicable to all car domains.

<span id="page-14-2"></span>Maximum one instance of the BSW Mode Manager may be used within a partition.

<span id="page-14-1"></span>**4.1 Limitations**

15 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

<span id="page-15-0"></span>**5 Dependencies to other modules**

are used based on the needs of each ECU.

<span id="page-15-1"></span>**5.1 RTE**

**5.2 EcuM - Flex**

**5.3 WdgM** 

<span id="page-15-4"></span>request source.

**5.4 ComM**

<span id="page-15-5"></span>ComMUsers.

**5.5 COM**

propagation to the SW-Cs.

corresponding initialization values.

BswM can also trigger transmission of an I-PDU.

The BSW Mode Manager has interfaces to many of the BSW Modules in the

AUTOSAR architecture. The majority of these interfaces are however optional and

The dependencies listed in this chapter are intended to give an overview of some possible interactions between the BswM and other modules. The interactions and modules listed herein should not be considered an exhaustive list of all possibilities.

The BswM receives mode requests from the SW-Cs via the RTE. Mode Switch

EcuM Flex can indicate the state of its wakeup sources to BswM. When ECU Mode Handling is used, BswM can set the state of EcuM – Flex and receives status of

[BswM\\_WdgM\\_RequestPartitionReset](#page-65-0) API. The configuration for the WdgM partition reset request is accomplished via the BswMWdgMRequestPartitionReset mode

Mode Switch Indications originating from the ComM go through the BswM for further

The handling of I-PDU Groups in COM is performed by the BswM. As a part of I-PDU

BswM handles the enabling and disabling of deadline monitoring of signals in COM.

group start/stop, it is possible to have the included signal values reset to their

The BswM can request communication modes at the ComM by means of

The WdgM may request partition reset related actions from the BswM via the

<span id="page-15-2"></span>Notifications are also propagated to the SW-Cs via the RTE.

<span id="page-15-3"></span>certain modes based on the RUN Request Protocol.

16 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

The BswM can enable and disable routing groups of I-PDUs in the PDU

Mode Switch Indications originating from the CanSM go through the BswM for further

BswM coordinates switching of LIN Schedule Tables in the LinSM with starting and

Mode Switch Indications originating from the LinSM go through the BswM for further

The LIN Transport Protocol that is a part of LinIf requests modes from BswM to make

Mode Switch Indications originating from the FrSM go through the BswM for further

The usage of "Single Slot Mode" on FlexRay is controlled by the FrSM by request of BswM. The send capability of the FlexRay stack can be controlled by the BswM via

Mode Switch Indications originating from the EthSM go through the BswM for further

The DCM performs mode requests to the BswM based on the diagnostic requests it

Example: DCM can request "Disable Normal Communication". During this mode

BswM will turn off the corresponding I-PDU groups and NM PDUs.

<span id="page-16-4"></span>sure that the correct LIN Schedule Table is active during LinTp operation.

stopping of the corresponding I-PDU groups in COM.

<span id="page-16-0"></span>**5.6 PduR**

**5.7 CanSM**

**5.8 LinSM**

**5.9 LinTp**

**5.10FrSM**

**5.11EthSM**

**5.12DCM**

receives.

<span id="page-16-2"></span>propagation to the SW-Cs.

<span id="page-16-3"></span>propagation to the SW-Cs.

propagation to the SW-Cs.

<span id="page-16-6"></span>propagation to the SW-Cs.

<span id="page-16-5"></span>FrSM by calling the API FrSM\_SetEcuPassive.

<span id="page-16-1"></span>router.

17 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

The J1939Dcm reports communication state changes to the BswM for further

BswM will use the Nm\_EnableCommunication and Nm\_DisableCommunication to

The NvM module reports the state of its blocks to the BswM via "integration code" registered as NvM callbacks. BswM has actions causing the NvM to read and write

<span id="page-17-6"></span>The features of OS that are required by BswM, are implementation specific.

The BswM receives status indications from Sd via several exported APIs (see chapter 8.3 for examples). These status indications from Sd can be configured as

<span id="page-17-4"></span>The Nm uses BswM\_Nm\_CarWakeUpIndication to indicate a CarWakeup.

Example: In "Disable Normal Communication" mode, the BswM needs to disable NM

propagation to the SW-Cs. BswM changes states of J1939Dcm via

<span id="page-17-3"></span>BswM changes states of J1939Rm via J1939Rm\_SetState.

control the NM communication based on the current mode.

communication on the corresponding NM channel.

<span id="page-17-5"></span>all blocks during startup and shutdown.

BswMModeRequestSources.

<span id="page-17-0"></span>**5.13J1939Dcm**

<span id="page-17-1"></span>J1939Dcm\_SetState.

The J1939Nm provides a state indication via BswM\_J1939Nm\_StateChangeNotification.

**5.14J1939Nm**

<span id="page-17-2"></span>**5.15J1939Rm**

**5.16NM Interface**

**5.17NvM**

**5.18OS**

**5.19Sd**

18 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

<span id="page-18-0"></span>**5.20File structure**

defined within this specification.

19 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

The BswM may use interfaces in AUTOSAR BSW modules that are not explicitly

SWS\_BswM\_00002, SWS\_BswM\_00043, SWS\_BswM\_00044, SWS\_BswM\_00261

SWS\_BswM\_00240, SWS\_BswM\_00242, SWS\_BswM\_00243, SWS\_BswM\_00256,

SWS\_BswM\_00001, SWS\_BswM\_00237

SWS\_BswM\_00045, SWS\_BswM\_00089, SWS\_BswM\_00090, SWS\_BswM\_00091, SWS\_BswM\_00093, SWS\_BswM\_00095, SWS\_BswM\_00097, SWS\_BswM\_00099, SWS\_BswM\_00101, SWS\_BswM\_00103, SWS\_BswM\_00110, SWS\_BswM\_00113, SWS\_BswM\_00133, SWS\_BswM\_00150, SWS\_BswM\_00154, SWS\_BswM\_00206, SWS\_BswM\_00209, SWS\_BswM\_00212, SWS\_BswM\_00228, SWS\_BswM\_00229,

SWS\_BswM\_00119, SWS\_BswM\_00120,

SWS\_BswM\_CONSTR\_00001, SWS\_BswM\_CONSTR\_00002

SWS\_BswM\_09999

SWS\_BswM\_00041

SWS\_BswM\_00268

SWS\_BswM\_09999

SWS\_BswM\_09999

SWS\_BswM\_00002

SWS\_BswM\_00002

<span id="page-19-0"></span>**6 Requirements traceability**

SRS\_BSW\_00003 All software modules

SRS\_BSW\_00101 The Basic Software

SRS\_BSW\_00167 All AUTOSAR Basic

SRS\_BSW\_00170 The AUTOSAR SW

SRS\_BSW\_00301 All AUTOSAR Basic

SRS\_BSW\_00305 Data types naming

SRS\_BSW\_00323 All AUTOSAR Basic

SRS\_BSW\_00336 Basic SW module shall

SRS\_BSW\_00339 Reporting of production

SRS\_BSW\_00344 BSW Modules shall

SRS\_BSW\_00358 The return type of init()

checks

**Requirement Description Satisfied by**

SWS\_BswM\_00003

shall provide version and identification information

Module shall be able to initialize variables and hardware in a separate initialization function

Software Modules shall provide configuration rules and constraints to enable plausibility

Components shall provide information about their dependency from faults, signal qualities, driver demands

Software Modules shall

Software Modules shall check passed API parameters for validity

be able to shutdown

relevant error status

functions implemented

support link-time configuration

only import the necessary information

convention

20 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

SWS\_BswM\_00007, SWS\_BswM\_00008

SWS\_BswM\_00002, SWS\_BswM\_00042,

SWS\_BswM\_00002, SWS\_BswM\_09999

SWS\_BswM\_00076, SWS\_BswM\_00077, SWS\_BswM\_00078, SWS\_BswM\_00079, SWS\_BswM\_00080, SWS\_BswM\_00081, SWS\_BswM\_00082, SWS\_BswM\_00083, SWS\_BswM\_00084, SWS\_BswM\_00086, SWS\_BswM\_00109, SWS\_BswM\_00112, SWS\_BswM\_00132, SWS\_BswM\_00134, SWS\_BswM\_00149, SWS\_BswM\_00153, SWS\_BswM\_00159, SWS\_BswM\_00205, SWS\_BswM\_00208, SWS\_BswM\_00211, SWS\_BswM\_00227, SWS\_BswM\_00266,

SWS\_BswM\_00230

SWS\_BswM\_09999

SWS\_BswM\_09999

SWS\_BswM\_00213

SWS\_BswM\_00267

SWS\_BswM\_00003

SWS\_BswM\_09999

SWS\_BswM\_00002

by AUTOSAR Basic Software Modules shall

Module specifications shall specify at least in the description which other modules they

located in a separate segment and shall be loaded after the code

selected from multiple sets of parameters after code has been loaded

support post-build configuration

support multiple configuration sets

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

shall provide a function to read out the version information of a dedicated module implementation

error ID symbols are defined by the Dem module and shall be retrieved by the other BSW modules from Dem configuration

a pointer to a

configuration structure as single parameter

be void

require

notifications

and started

SRS\_BSW\_00384 The Basic Software

SRS\_BSW\_00385 List possible error

SRS\_BSW\_00400 Parameter shall be

SRS\_BSW\_00404 BSW Modules shall

SRS\_BSW\_00405 BSW Modules shall

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00407 Each BSW module

SRS\_BSW\_00409 All production code

SRS\_BSW\_00414 Init functions shall have

SRS\_BSW\_00399 Parameter-sets shall be

21 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

SWS\_BswM\_00213, SWS\_BswM\_00214,

SWS\_BswM\_00238, SWS\_BswM\_00239

SWS\_BswM\_00010, SWS\_BswM\_00012, SWS\_BswM\_00015, SWS\_BswM\_00016, SWS\_BswM\_00062, SWS\_BswM\_00067, SWS\_BswM\_00223, SWS\_BswM\_00252, SWS\_BswM\_00253, SWS\_BswM\_00256

SWS\_BswM\_00017, SWS\_BswM\_00018, SWS\_BswM\_00019, SWS\_BswM\_00037, SWS\_BswM\_00054, SWS\_BswM\_00055, SWS\_BswM\_00062, SWS\_BswM\_00067, SWS\_BswM\_00147, SWS\_BswM\_00223, SWS\_BswM\_00271, SWS\_BswM\_00272,

SWS\_BswM\_00046, SWS\_BswM\_00064, SWS\_BswM\_00201, SWS\_BswM\_00203,

SWS\_BswM\_00009, SWS\_BswM\_00011, SWS\_BswM\_00013, SWS\_BswM\_00014, SWS\_BswM\_00023, SWS\_BswM\_00035, SWS\_BswM\_00059, SWS\_BswM\_00060, SWS\_BswM\_00061, SWS\_BswM\_00064, SWS\_BswM\_00066, SWS\_BswM\_00068, SWS\_BswM\_00069, SWS\_BswM\_00075,

SWS\_BswM\_CONSTR\_00001

SWS\_BswM\_00236

SWS\_BswM\_00053

SWS\_BswM\_00216

SWS\_BswM\_00076

SWS\_BswM\_00118

SWS\_BswM\_00226

SWS\_BswM\_00038

SWS\_BswM\_00038

SRS\_BSW\_00425 The BSW module

SRS\_BSW\_00441 Naming convention for

SRS\_BSW\_00450 A Main function of a un-

SRS\_BSW\_00467 The init / deinit services

SRS\_BSW\_00452 Classification of

SRS\_ModeMgm\_09116 Requesting and

SRS\_ModeMgm\_09174 The BSW Mode

SRS\_ModeMgm\_09175 A configurable Set of

SRS\_ModeMgm\_09177 The rules of the mode

SRS\_ModeMgm\_09178 The lists of mode

SRS\_ModeMgm\_09179 The BSW Mode

SRS\_ModeMgm\_09180 The BSW Mode

C's

requests

description template shall provide means to model the defined trigger conditions of schedulable objects

type, macro and

runtime errors

BswM or EcuM

releasing the RUN state shall be provided

Mode dependent enabled and

supported

configurable

configurable

transition specific actions shall be precompile and post-build

Manager shall provide an Interface to allow Mode Requests of SW-

Manager shall evaluate the current mode

concomitant disabled IPDU groups shall be

arbitration shall be precompile and post-build

Manager shall support the 'disable normal Communication'

initialized module shall return immediately

shall only be called by

function

22 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

SWS\_BswM\_00115, SWS\_BswM\_00116, SWS\_BswM\_00117, SWS\_BswM\_00189, SWS\_BswM\_00200, SWS\_BswM\_00203, SWS\_BswM\_00241, SWS\_BswM\_00244, SWS\_BswM\_00245, SWS\_BswM\_00246, SWS\_BswM\_00247, SWS\_BswM\_00248, SWS\_BswM\_00252, SWS\_BswM\_00253, SWS\_BswM\_00254, SWS\_BswM\_00255, SWS\_BswM\_00257, SWS\_BswM\_00258, SWS\_BswM\_00262, SWS\_BswM\_00263, SWS\_BswM\_00264, SWS\_BswM\_00265,

SWS\_BswM\_00038, SWS\_BswM\_00202, SWS\_BswM\_00219, SWS\_BswM\_00259

SWS\_BswM\_00046, SWS\_BswM\_00047, SWS\_BswM\_00048, SWS\_BswM\_00049, SWS\_BswM\_00050, SWS\_BswM\_00051, SWS\_BswM\_00052, SWS\_BswM\_00056, SWS\_BswM\_00058, SWS\_BswM\_00064, SWS\_BswM\_00104, SWS\_BswM\_00131, SWS\_BswM\_00148, SWS\_BswM\_00152, SWS\_BswM\_00156, SWS\_BswM\_00157, SWS\_BswM\_00158, SWS\_BswM\_00164, SWS\_BswM\_00165, SWS\_BswM\_00166, SWS\_BswM\_00193, SWS\_BswM\_00194, SWS\_BswM\_00203, SWS\_BswM\_00204, SWS\_BswM\_00207, SWS\_BswM\_00210, SWS\_BswM\_00214, SWS\_BswM\_00216, SWS\_BswM\_00217, SWS\_BswM\_00226, SWS\_BswM\_00235, SWS\_BswM\_00249, SWS\_BswM\_00250, SWS\_BswM\_91001

SWS\_BswM\_00039, SWS\_BswM\_00040

SWS\_BswM\_00011, SWS\_BswM\_00023, SWS\_BswM\_00066, SWS\_BswM\_00260

SWS\_BswM\_00269

SWS\_BswM\_00251

SWS\_BswM\_00038

SRS\_ModeMgm\_09182 The BSW Mode

SRS\_ModeMgm\_09183 Configurable Mode

SRS\_ModeMgm\_09184 The mode manager

SRS\_ModeMgm\_09228 The BSW Mode

SRS\_ModeMgm\_09229 The mode manager

SRS\_ModeMgm\_09230 All actions shall only be

SRS\_ModeMgm\_09240 ComM shall notify

Manager shall

propagate a performed mode change to all local SW-Cs

Activation initiated Reset of Signals to Initial Values shall be

shall be able to use a COM interface to activate, respectively deactivate, I-PDU

Manager shall provide an Interface to allow Mode Requests of BSW Modules

shall be able to make generic, configured callouts of void

functions to other BSW

performed on mode

BswM of any PNC

modules

change

supported

groups

23 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

SWS\_BswM\_00148

communication state

change

24 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

<span id="page-24-0"></span>**7 Functional specification**

encoded configuration at run time.

**7.1 Mode Arbitration**

**7.1.1 Arbitration Rules**

<span id="page-24-3"></span>mode control Action List.

Manager module.

<span id="page-24-2"></span>document.

BSW modules.

different tasks: Mode Arbitration and Mode Control.

behavior is completely defined by its configuration.

thus expected to have a low runtime impact.

**7.1.2 Mode Conditions and Logical Expressions.**

containing mode switch operations of other BSW modules.

This chapter specifies the functional behavior of the BSW Mode Manager. The operation of the BSW Mode Manager basic functionality can be described as two

arbitration of mode requests and mode indications received from SW-Cs or other

The Mode Control part performs the mode switches by execution of action lists

The BswM should be seen as a mode management framework module in which

There may be different ways of implementing the BswM, such as generation of the complete BswM based on the configuration, or as a rule interpreter that parses an

However, this specification does not intend to specify any implementation details of the BSW Mode Manager. Hence, any examples stated in this document describing

The Mode Arbitration performed by the BswM is simple and rule-based. The rules used for mode arbitration are specified in the configuration of the BSW Mode

The rules are composed of trivial Boolean expressions and the mode arbitration is

In order to know what action lists to execute, the BswM is required to detect changes in mode arbitration results from previous rule evaluation. How this is done, and the memory needed to store results, is implementation specific and not described in this

A rule is a logical expression that is composed of a set of mode request conditions. The rules are evaluated when the input mode requests and mode indications are changed, or during the execution of the BswM main function. The result of the evaluation (True or False) is used to decide about execution of the corresponding

The logical expression that comprises a mode arbitration rule can use different operators such as AND, OR, XOR, NOT and NAND. Each term in the expression corresponds to a mode request condition. If the mode condition references a

BswMEventRequestPort events requests differ from mode requests in that the

EQUAL or NOT\_EQUAL to a certain mode. If the condition references a

<span id="page-24-1"></span>design details should be treated as explanatory text and not as requirements.

The Mode Arbitration part initiates mode switches resulting from rule-based

25 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

BswMEventRequestPort, the condition will verify if the request port is SET or CLEAR.

BswMModeRequestPort, the condition will verify if a requested or indicated mode is

requester sends no requested mode/value to the BswM and as such, there is no mode condition for the BswM to evaluate. Rather, there is only the reception of the event for the BswM to evaluate. When the requester sends/calls the event, then the BswMEventRequestPort will be in a SET state. The BswM can then later place the

BswMClearEventRequest action. An example rule with two conditions is shown in [Figure 1.](#page-25-0) The rules and the set of available logical operations are defined as a part of

BswMEventRequestPort into a CLEAR state by executing a

the ECU configuration described in chapter [10.2.](#page-74-0)

[SWS\_BswM\_00252] ⌈

[SWS\_BswM\_00253] ⌈

BswMEventRequestPort:

and references a BswMEventRequestPort:

shall evaluate to TRUE

When a BswMModeCondition has

shall evaluate to FALSE

26 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

if the BswMEventRequestPort is in a SET state, then the BswMModeCondition

<span id="page-25-0"></span>Figure 1: Pseudocode representation of an example rule with two conditions.

if the BswMEventRequestPort is in a CLEAR state, then the

BswMConditionType=BSWM\_EVENT\_IS\_CLEARED and references a

BswMModeCondition shall evaluate to FALSE

⌋ (SRS\_ModeMgm\_09180, SRS\_ModeMgm\_09177)

When a BswMModeCondition has BswMConditionType=BSWM\_EVENT\_IS\_SET

if the BswMEventRequestPort is in a SET state, then the BswMModeCondition

if the BswMEventRequestPort is in a CLEAR state, then the

When the BswM receives an event on a configured BswMEventRequestPort (e.g. BswM\_ComM\_InitiateReset() is called by the ComM), the BswMEventRequestPort

When a BswMClearEventRequest action is executed on a BswMEventRequestPort,

As mentioned above, the BswM accepts mode requests and mode indications as input for the mode arbitration. Mode requests normally originate from the application SW-Cs but may also originate from other BSW modules such as the DCM. Mode indications are always issued by other BSW modules, such as the different bus specific State Managers, the EcuM and the WdgM. In this document, the generic term *mode arbitration request* corresponds either to a mode indication or to a mode

The BswM shall perform mode arbitration based on incoming mode requests.⌋

The BswM shall perform mode arbitration based on incoming mode indications. ⌋

Note: All mode arbitration requests (requests and indications) are handled in the same way by the BswM. They are configured by selection of the corresponding mode

The mode arbitration rules shall be configurable using the module configuration

condition type in the BswMModeRequestSource configuration container.

The BswM shall perform mode arbitration using configured rules.⌋

parameters described in chapter [10.2.](#page-74-0)⌋ (SRS\_ModeMgm\_09177)

the logical expressions.⌋ (SRS\_ModeMgm\_09180)

BswMModeCondition shall evaluate to TRUE

shall be placed in a SET state.⌋ (SRS\_ModeMgm\_09180)

the BswMEventRequestPort shall be placed in a CLEAR state.⌋

⌋ (SRS\_ModeMgm\_09180, SRS\_ModeMgm\_09177)

[SWS\_BswM\_00254] ⌈

[SWS\_BswM\_00255] ⌈

<span id="page-26-0"></span>(SRS\_ModeMgm\_09180)

request.

[SWS\_BswM\_00009] ⌈

[SWS\_BswM\_00035] ⌈

[SWS\_BswM\_00010] ⌈

[SWS\_BswM\_00012] ⌈

[SWS\_BswM\_00117] ⌈

(SRS\_ModeMgm\_09177)

(SRS\_ModeMgm\_09180)

(SRS\_ModeMgm\_09180)

**7.1.3 Requirements of Mode Arbitration**

27 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

BswM is not allowed to use results of previous arbitration rule evaluations as input for

Note: Requirement SWS\_BswM\_00117 exists to prohibit using the results of rule evaluations as the input to other rule evaluations. It is largely satisfied by the existing structure of the BswM Configuration containers, because the configurable inputs for

The action(s) invoked as a result of evaluating a BswM arbitration rule may be called

There are two different ways to schedule the processing of the mode arbitration. It is either done immediately within the context of a mode request/indication, or deferred

An 'immediate' request is executed in the context of the caller. It is the responsibility of the system integrator to ensure that execution of the action list does not jeopardize

The difference between immediate and deferred operation is shown in the sequence

A mode arbitration rule may contain any combination of immediate and deferred

It shall be possible to configure the BswM to execute the mode arbitration immediately upon a mode arbitration request. This is configured by setting the

Especially, if the caller runs (or may run) in interrupt context, the restrictions

concerning usage of system functions in interrupt context apply.

mode arbitration requests.⌋ (SRS\_ModeMgm\_09180)

BSWM\_DEFERRED.⌋ (SRS\_ModeMgm\_09180)

BswMRequestProcessing configuration parameter (within the BswMModeRequestPort container) to BSWM\_IMMEDIATE.⌋

logical expressions excludes the results of previous rule evaluations.

The BswM shall perform mode arbitration based on incoming mode switch

only in the context of an action list.⌋ (SRS\_ModeMgm\_09178)

[SWS\_BswM\_00147] ⌈

[SWS\_BswM\_00189] ⌈

notifications. ⌋ (SRS\_ModeMgm\_09180)

**7.1.3.1 Immediate and Deferred Operation**

(cyclically) to the main function of the BswM.

system performance or consistency.

diagrams in section [9.1a](#page-71-1)nd [9.2.](#page-71-2)

[SWS\_BswM\_00061] ⌈

[SWS\_BswM\_00013] ⌈

(SRS\_ModeMgm\_09180)

(SRS\_ModeMgm\_09180)

[SWS\_BswM\_00014] ⌈

[SWS\_BswM\_00059] ⌈

28 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

It shall (also) be possible to defer the mode arbitration until the execution of the main function of the BswM. This is configured by setting the BswMRequestProcessing

configuration parameter (within the BswMModeRequestPort container) to

Only the mode arbitration rules that use a specific immediate mode condition shall be evaluated by the BswM within the context of that specific mode request/indication.⌋

[SWS\_BswM\_00257] ⌈

(SRS\_ModeMgm\_09180)

[SWS\_BswM\_00258] ⌈

[SWS\_BswM\_00060] ⌈

[SWS\_BswM\_00068] ⌈

[SWS\_BswM\_00069] ⌈

[SWS\_BswM\_00064] ⌈

[SWS\_BswM\_00241] ⌈

function.⌋ (SRS\_ModeMgm\_09180)

It shall be possible to configure the BswM to execute the mode arbitration

configuration parameter (within the BswMEventRequestPort container) to

every execution of the main function of BswM. ⌋ (SRS\_ModeMgm\_09180)

processed directly before the BswM main function exits. Any such postponed DEFERRED requests shall be processed in the next subsequent BswM main

Any such postponed DEFERRED requests shall be processed in the next

subsequent BswM main function.⌋ (SRS\_ModeMgm\_09180)

<span id="page-28-0"></span>**7.1.4 Arbitration Behavior after Initialization**

for each BswMModeRequestPort in the configuration.

SRS\_ModeMgm\_09228, SRS\_ModeMgm\_09180)

All rules that use at least one deferred mode condition shall be evaluated during

BswM shall postpone mode arbitration requests received during the processing of its main function until it is finished. Any such postponed IMMEDIATE requests shall be

BswM shall postpone mode arbitration requests received during the processing of an IMMEDIATE request until it is finished. Any such postponed IMMEDIATE requests shall be processed directly after the processing of the original IMMEDIATE request.

The behavior of the mode arbitration of BswM after initialization is controlled by the configuration container BswMModeInitValue. This parameter may be configured once

If the container BswMModeInitValue does not exist or the ModeRequest does not already have an initial value, the BswM shall treat the corresponding mode condition

as undefined and not use it for mode arbitration until the corresponding mode arbitration request has been updated for the first time.⌋ (SRS\_ModeMgm\_09179,

BSWM\_DEFERRED.⌋ (SRS\_ModeMgm\_09180)

It shall (also) be possible to defer the mode arbitration until the execution of the main function of the BswM. This is configured by setting the BswMRequestProcessing

immediately when an event is set. This is configured by setting the BswMRequestProcessing configuration parameter (within the BswMEventRequestPort container) to BSWM\_IMMEDIATE.⌋

29 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

BswM shall only arbitrate rules that do not contain any undefined mode conditions

The initial value of each BswMModeRequestPort after initialization may be controlled

In case BswMModeInitValue is defined the BswM shall initialize the corresponding

BswMCompuScaleModeValue while the BswM is initialized. The BswM shall reject

BswMCompuScaleModeValue for a single BswMModeInitValue. This initialization value shall be used for the arbitration rule until the corresponding mode arbitration request has been updated e.g. each call of BswM\_RequestMode shall update the GenericRequest mode.⌋ (SRS\_ModeMgm\_09179, SRS\_ModeMgm\_09228,

Note: the Rte and SchM modes always have an intial value (see [SRS\_Rte\_00116])

Upon initialization of the BswM, all BswMEventRequestPorts shall be initialized to a

The Mode Control part of BswM performs all required actions based on the results of the mode arbitration. This is done using Action Lists. An Action List is an ordered list

1. Calls to other BSW modules or the RTE. A set of pre-defined actions are

action list is executed. In this way, a hierarchy of rules is obtained.

on its performed actions. Due to this, the different state managers in the BSW

The BswM is not required to store or react on any BSW module specific return values

indicate their current state to the BswM to be used as input for the mode arbitration. However, if an error (E\_NOT\_OK) is returned, the BswM can issue a Det Runtime

3. Mode arbitration rules. These rules will be evaluated when the corresponding

of actions that the BswM executes when triggered by the Mode Arbitration.

2. Links to other action lists to be included in the execution.

BswMModeRequestSource with either the BswMBswModeInitValue or the

configurations which contain both a BswMBswModeInitValue and a

within its logical expressions.⌋ (SRS\_ModeMgm\_09180)

by the configuration container BswMModeInitValue.

[SWS\_BswM\_00203] ⌈

SRS\_ModeMgm\_09180)

[SWS\_BswM\_00251] ⌈

<span id="page-29-0"></span>**7.2 Mode Control**

listed in [7.2.4.](#page-34-0)

CLEAR state.⌋ (SRS\_ModeMgm\_09183)

The actions in an Action List can be of three types:

Error and/or cancel the currently executing action list.

30 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

31 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

the arbitration result. Any SW-C, especially the mode requester can

As shown in [Figure 2,](#page-30-1) the BswM may contain multiple Action Lists, and a single Action List can hold multiple actions. To reduce the overall number of action lists, it shall be possible to cascade them. An element of an action list can either be a

the way a list with concrete actions and the way a list with references or even a

[Figure 3](#page-31-1) shows the minimal processing cycle for a Mode Request:

register to receive the mode switch indications.

concrete action or a reference to another action list, or as stated above, a rule to be executed by the mode arbitration. There shall be a flag connected to every action list entry that states its type (action/reference/rule). There shall be no difference between

1 The Mode Requester SW-C requests mode A through its Sender Port. The

2 The BswM evaluates its rules either as a result of a received mode

3 The corresponding Action List is executed according to the selected

RTE distributes the request and the BswM receives it through its Receiver

arbitration request, or cyclically during the execution of the BswM main

execution method (see section "Triggered and Conditional action lists"). 4 When executing the Action List, the BswM may issue one or several calls

to the RTE Switch API [\[10\]](#page-12-2) as actions to inform the affected SW-Cs about

<span id="page-30-1"></span>Figure 2: Example showing two action lists

<span id="page-30-0"></span>mixed list, is activated.

Port.

function.

**7.2.1 Mode Processing Cycle**

Mode using SWC

Note that the mode requester can only receive the mode switch indications from the local BswM; this is true also for requests that originate from a

RteSwitch(mode A)

RteSwitch(mode X)

…

…

…

Mode Control

local mode handling

**Action list** 

different ECU that is made by a local proxy SW-C.

BswM

2: Launch action lists based on rule evaluation

RTE

1: request mode A

mode request distribution

The rules

affected by mode A

are evaluated.

[SWS\_BswM\_00016] ⌈

[SWS\_BswM\_00015] ⌈

Mode requesting

Mode Arbitration

<span id="page-31-1"></span><span id="page-31-0"></span>**7.2.2 Requirements on Mode Control**

SWC

32 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

The BswM shall perform mode control by means of action lists that are executed as a

result of rule evaluation in the mode arbitration.⌋ (SRS\_ModeMgm\_09177)

**Figure 3: Mode Processing Cycle**

AUTOSAR CP Release 4.4.0

3: Execute BSW actions and …

RTE Switches

For each rule of the mode arbitration, BswM shall be able to execute different action lists based on if the rule evaluates to True or False. ⌋ (SRS\_ModeMgm\_09177)

An action list comprises a set of actions that BswM shall execute in an ordered

An action list may contain links to other action lists that BswM shall include in the

An action list may also include links to mode arbitration rules that BswM shall

[SWS\_BswM\_00067] ⌈ If a rule is included in an action list as specified in

executed by BswM before it continues to execute the original action list. ⌋

the action list structure may contain up to seven (7) hierarchic levels.

arbitration, and not be deferred to the main function execution.

result in a single trigger to execute the action list during mode control.⌋

(SRS\_ModeMgm\_09177, SRS\_ModeMgm\_09178)

(SRS\_ModeMgm\_09177, SRS\_ModeMgm\_09178)

[\[SWS\\_BswM\\_00019,](#page-32-0) any action list execution resulting from that evaluation shall be

If cascaded action lists are used (i.e. using references to other rules or action lists)

Note: The purpose of this limit is to make testing of BswM implementations and

Action lists associated with rules evaluated in the context of the mode arbitration request shall be executed by BswM immediately when triggered by the mode

Rationale: This allows very short latencies on mode requests when necessary. ⌋

If a top-level action list is triggered by multiple rules during mode arbitration, this shall

A top-level action list is an action list which is directly executed by a top-level rule (i.e.

a rule which is not nested within an action list), and which is not nested within another action list. SWS\_BswM\_00223 only applies to top-level action lists. SWS\_BswM\_00223 does not apply to nested rules and nested action lists, since their order within the parent action list is user-defined and should be respected.

generator tools possible. The limit must be checked by the generator tool.⌋

evaluate within the scope of the execution of the current action list.⌋

(SRS\_ModeMgm\_09177, SRS\_ModeMgm\_09178)

[SWS\_BswM\_00017] ⌈

[SWS\_BswM\_00018] ⌈

<span id="page-32-0"></span>[SWS\_BswM\_00019] ⌈

(SRS\_ModeMgm\_09178)

[SWS\_BswM\_00037] ⌈

(SRS\_ModeMgm\_09178)

[SWS\_BswM\_00062] ⌈

[SWS\_BswM\_00223] ⌈

[SWS\_BswM\_CONSTR\_00001] ⌈

manner. ⌋ (SRS\_ModeMgm\_09178)

execution.⌋ (SRS\_ModeMgm\_09178)

33 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

The BswM shall reject configurations where a BswMActionList contains BswMActionListItems with same-valued BswMActionListItemIndexes. ⌋

BswMActionListItem that has the lowest-valued BswMActionListItemIndex. Subsequent BswMActionListItems shall be executed in increasing order of their

have "gaps" (i.e. are not contiguous), these gaps will simply be ignored. Because the action list is an ordered list, it is not allowed to configure

Within an action list, the configured BswMActionListItemIndexes do not necessarily need to be contiguous or zero-based. The BswM will start execution of the action list item with the lowest index, and continue to the one with the highest. If the indexes

BswMActionListItemIndexes of the same value within the context of an action list.

There are two ways that an action list may be executed based on evaluation of rules. Either it is executed every time the rule is evaluated with the corresponding result, or

only when the evaluation result has changed from the previous evaluation. The execution method for an action list is configured using the BswMActionListExecution

However, for a nested action list which is not directly referenced by rules, the

by rules) is accordingly executed whenever its parent action list is executed.

it when the evaluation of the corresponding rule changes from False to True.⌋

BSWM\_TRIGGER) has no meaning, and will have no effect on the way that the nested action list is executed. Such a nested action list (i.e. not directly referenced

If a True action list is configured for triggered execution, the BswM shall only execute

If a False action list is configured for triggered execution the BswM shall only execute

If a True action list is configured for conditional execution, the BswM shall execute it every time the corresponding rule is evaluated to True.⌋ (SRS\_ModeMgm\_09180)

it when the evaluation of the corresponding rule changes from True to False.⌋ (

BswMActionListExecution parameter (e.g. BSWM\_CONDITION or

When executing a BswMActionList: the BswM shall start with the

BswMActionListItemIndex.⌋ (SRS\_ModeMgm\_09230)

<span id="page-33-0"></span>**7.2.3 Triggered and Conditional action lists**

parameter (within the BswMActionList container).

(SRS\_ModeMgm\_09180, SRS\_ModeMgm\_09230)

SRS\_ModeMgm\_09180, SRS\_ModeMgm\_09230)

(SRS\_ModeMgm\_09178, SRS\_BSW\_00167)

[SWS\_BswM\_00260] ⌈

[SWS\_BswM\_00011] ⌈

[SWS\_BswM\_00023] ⌈

[SWS\_BswM\_00115] ⌈

[SWS\_BswM\_00116] ⌈

34 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

If a False action list is configured for conditional execution, the BswM shall execute it every time the corresponding rule is evaluated to False.⌋ (SRS\_ModeMgm\_09180)

The BswM shall abort the execution of an action list if an action returns E\_NOT\_OK and the corresponding BswMAbortOnFail configuration parameter is set to "true".⌋

The set of actions that are available to use in an action list is predefined. The reason for this is to ease ECU configuration and generation of BswM configuration code.

The BswM shall be able to call any function in the AUTOSAR BSW even though it is

The BswM shall be able to call user defined functions.⌋ (SRS\_ModeMgm\_09229)

The parameters of the user defined functions, and their values, shall be defined at

The behavior of the Mode Control after initialization of the BswM is configured by the

"previous evaluation result" to be used when deciding on what action list to execute after the first evaluation of a rule after initialization. The configuration parameter BswMActionListExecution (within the BswMActionList container) also affects the

The BswM shall act according to what is stated in [Table 2](#page-35-1) when a rule is evaluated

*BswMRuleInitState BswMActionListExecution Rule evaluated* 

BswMRuleInitState parameter (within the BswMRule container). It defines the

ECU configuration time using the BswMUserCallout configuration container.⌋

BswM shall be able to execute the predefined actions defined by configuration

SRS\_ModeMgm\_09174, SRS\_ModeMgm\_09182, SRS\_ModeMgm\_09184)

not among the standardized actions defined in BswMAvailableActions.⌋

container BswMAvailableActions.⌋ (SRS\_ModeMgm\_09175,

**7.2.5 Behavior of Mode Control after Initialization**

action list execution after initialization.

for the first time after initialization.

[SWS\_BswM\_00055] ⌈

<span id="page-34-0"></span>(SRS\_ModeMgm\_09178)

**7.2.4 Available Actions**

[SWS\_BswM\_00038] ⌈

[SWS\_BswM\_00039] ⌈

(SRS\_ModeMgm\_09229)

[SWS\_BswM\_00040] ⌈

[SWS\_BswM\_00054] ⌈

<span id="page-34-1"></span>(SRS\_ModeMgm\_09178)

[SWS\_BswM\_00066] ⌈

35 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*to true*

*Rule evaluated* 

*to false*

action list

action list

action list

action list

action list

BSWM\_UNDEFINED BSWM\_TRIGGER Execute "true"

BSWM\_FALSE BSWM\_TRIGGER Execute "true"

BSWM\_UNDEFINED BSWM\_CONDITION Execute "true"

BSWM\_TRUE BSWM\_CONDITION Execute "true"

BSWM\_FALSE BSWM\_CONDITION Execute "true"

<span id="page-35-1"></span>Note: The "true" and "false" action lists are optional for each rule.

<span id="page-35-0"></span>⌋ (SRS\_ModeMgm\_09180, SRS\_ModeMgm\_09230)

For this reason a Timer handling was added to the BswM.

**7.3 Waiting Functionality**

[SWS\_BswM\_00261] ⌈

⌋ ( SRS\_BSW\_00101)

[SWS\_BswM\_00262] ⌈

possible).

⌋ ( SRS\_ModeMgm\_09180)

**Table 2: Usage of the BswMRuleInitState configuration parameter**

Sometimes it is necessary to delay specific actions or wait for further mode controls.

corresponding actions (see BswMTimerControl) controlling this BswMTimer i.e. the

BSWM\_TIMER\_STOPPED, BSWM\_TIMER\_STARTED, BSWM\_TIMER\_EXPIRED) can be evaluated by other rules configured in the BswM, in order to trigger action

Each BswMTimer shall be stopped (BSWM\_TIMER\_STOPPED) during initialization.

The action BswMTimerAction BSWM\_TIMER\_START shall reload the referenced

BswMTimerValue) and change the mode of the timer to BSWM\_TIMER\_STARTED.

BswMTimer (via BswMTimerRef) with the corresponding timer value (refer

A Timer consists always of a BswMTimer as BswMModeRequestSource and

timer can only be controlled in the context of the action BswMTimerControl -> BswMModeRequestSource/BswMTimer. The value of the BswMTimer (e.g.

lists. There is no external interface to control or manipulate the timer.

BSWM\_TRUE BSWM\_TRIGGER Do nothing Execute

36 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

Note: The timer can only reload by the BswMTimerAction action (no automatic reload

AUTOSAR CP Release 4.4.0

Execute "false" action

"false" action

Do nothing

Execute "false" action

Execute "false" action

Execute "false" action

list

list

list

list

list

Each BswMTimer in mode BSWM\_TIMER\_STARTED shall decrement the timer during the BswM\_MainFunction (by the cycle time of the BswM\_MainFunction).⌋ (

the accuracy of the BswMTimer depends on the accuracy of the

Note: The BswMTimer resolution is a multiple of the BswM\_Mainfunction cycle. Also,

In case a BswMTimer which is in mode BSWM\_TIMER\_STARTED expires, its mode shall be changed to BSWM\_TIMER\_EXPIRED, and then the BswMTimer mode shall be arbitrated in the same BswM\_MainFunction cycle.⌋ ( SRS\_ModeMgm\_09180)

The action BswMTimerAction BSWM\_TIMER\_STOP shall stop the referenced

For multiple BswM instances, each BswM instance will generate its own separate service component description based on its own config set. The integrator will need

<span id="page-36-1"></span>to allocate these separate service components to the corresponding partition.

Section 7.x "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

This chapter shall list all Development Errors that can be detected within this

*Type or error Related error code Value* 

software module. For each error, a value shall be defined.

[SWS\_BswM\_00230] Development Error Types

Based on this foundation, the following section specifies particular errors arranged in

BswMTimer (via BswMTimerRef) immediately and change its' mode to

BSWM\_TIMER\_STOPPED.⌋ ( SRS\_ModeMgm\_09180)

[SWS\_BswM\_00263] ⌈

SRS\_ModeMgm\_09180)

BswM\_MainFunction.

[SWS\_BswM\_00264] ⌈

[SWS\_BswM\_00265] ⌈

<span id="page-36-0"></span>**7.4 Multi Partition Support**

**7.5 Error classification**

may occur in BSW modules.

<span id="page-36-2"></span>**7.5.1 Development Errors**

⌈

the respective subsections below

37 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

*[hex]*

BSWM\_E\_UNINIT 0x01

BSWM\_E\_NULL\_POINTER 0x02

BSWM\_E\_PARAM\_INVALID 0x03

BSWM\_E\_REQ\_USER\_OUT\_OF\_RANGE 0x04

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE 0x05

BSWM\_E\_PARAM\_CONFIG 0x06

BSWM\_E\_PARAM\_POINTER 0x07

BSWM\_E\_INIT\_FAILED 0x08

**Table 3: Development Error Types**

An action returned E\_NOT\_OK BSWM\_E\_ACTION\_FAILED 0x80..0xFF (as configured in

If BswMReportFailRuntimeErrorId is configured for a BswMActionListItem, then the BswM shall report a BSWM\_E\_ACTION\_FAILED Runtime Error to Det if the action returns E\_NOT\_OK. The ErrorId reported in the BSWM\_E\_ACTION\_FAILED Runtime Error is given by the value configured in BswMReportFailRuntimeErrorId.

Since the calling context of the action depends on the configuration (e.g. DEFERRED or IMMEDIATE), the ApiId reported in the BSWM\_E\_ACTION\_FAILED Runtime Error

The BSWM\_E\_ACTION\_FAILED Runtime Error represents a range of ErrorId values. The range of values is restricted to the values given in the table for Runtime Error

The BswM shall reject configurations where a BswMReportFailRuntimeErrorId does

not lie within the range of values given for BSWM\_E\_ACTION\_FAILED in the

*Type of error Related error code Value [hex]*

is not defined in this specification and may be implementation specific.

A service was called prior to

A null pointer was passed as

A requesting user was out of

A requested mode was out of

The provided configuration is

A parameter pointer was

Invalid configuration set

⌋ (SRS\_BSW\_00385)

<span id="page-37-0"></span>**7.5.2 Runtime Errors**

⌋ (SRS\_BSW\_00452)

[SWS\_BswM\_00239] ⌈

⌋(SRS\_BSW\_00452)

[SWS\_BswM\_00240] ⌈

Runtime Error Types table. ⌋(SRS\_BSW\_00167)

Types.

[SWS\_BswM\_00238] Runtime Error Types

A parameter was invalid

initialization

an argument

(unspecific)

inconsistent

range

range

invalid

⌈

selection

38 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

BswMReportFailRuntimeErrorId)

<span id="page-38-0"></span>**7.5.3 Transient Faults**

<span id="page-38-1"></span>There are no transient faults.

**7.5.4 Production Errors**

symbols.

Group).

<span id="page-38-2"></span>There are no production errors.

**7.5.5 Extended Production Errors**

<span id="page-38-3"></span>There are no extended production errors.

**7.6 BswM Interfaces and Ports**

description of Mode Switch Ports.

39 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

This chapter specifies the AUTOSAR Interfaces and Ports that are provided by the

required: The SW-C description of the Basic Software Mode Manager services will define the ports below the RTE. Each AUTOSAR SW-C, which uses the services, must contain service ports in its own SW-C description. These ports are typed with the same interfaces and have to be connected to the ports of the Basic Software Mode Manager, so that the RTE can generate the appropriate IDs and the required

SW-Cs request modes from the BSW Mode Manager. To that end, they provide a Sender Port that has a special Sender/Receiver Interface (Mode Request Interface) with one data element. The corresponding Receiver Port at the BSW Mode Manager is described in Chapter [7.6.1.](#page-41-0) The data element's type has the same values as the Mode Declarations in the Mode Declaration Group of the corresponding mode (since the ImplementationDataType of the data element is mapped to the ModeDeclaration

The same SW-C that requests a mode may also be a mode user because it may also need to know the arbitration result of the BSW Mode Manager. The SW-C has a Mode Switch Port, which is a R-Port with a Mode Switch Interface with one data element. This data element's type is then the Mode Declaration Group itself. In addition, other SW-Cs that do not request modes, but depend on them, have such a Mode Switch Port. See Chapter [7.6.3](#page-41-2) for a detailed description of the interface to mode users. Note that the BSW Mode Manager also needs a Mode Switch R-Port if it

needs to know the current mode in addition to the requested one in its decisions.

Switch Port that the SW-Cs can connect to. See Chapter [7.6.2](#page-41-1) for a detailed

Mode Notifications are dispatched by the RTE when a Mode Manager switches the corresponding mode. To do that, the BSW Mode Manager has a Provided type Mode

Basic Software Mode Manager. Note that ports on both sides of the RTE are

In the context of the requesting SW-C, a Mode Request Port (Sender/Receiver) is defined. The configuration of BSW Mode Manager references this port definition. Let

corresponding AppModeRequestType and an AppModeTypeMap that maps the two

AppModeRequestInterface of Sender/Receiver type where the SW-C is sender, and the AppModeInterface of Mode Switch type where the SW-C can have P-

[Figure 4](#page-40-0) shows how the ports of the application SW-Cs connect to the service ports of the BSW Mode Manager. The Application Mode Manager SW-C has a Mode Request Port and a Mode Switch R-port (named modeNotificationPort to

distinguish it from the Mode Switch P-ports). The first port is to request changes in its application mode, the latter to receive notifications when the BswM has performed

the mode change. The Mode Request Port of the Application Mode Manager (modeRequestPort0) connects to the corresponding Mode Request Port of the BSW Mode Manager. Since this is normal Sender/Receiver communication, the Application Mode Manager may connect to multiple BSW Mode Managers even on

us assume that the SW-C defines an Application Mode AppModeType, a

types to each other:

 lowerLimit = 0; upperLimit = 2;

remote ECUs.

};

};

};

ModeDeclarationGroup AppModeType {

ModeRequestTypeMap AppModeTypeMap {

initialMode = APP\_MODE\_A;

modeGroup = AppModeType;

{ APP\_MODE\_A, APP\_MODE\_B, APP\_MODE\_C }

ImplementationDataType AppModeRequestType {

implementationDataType = AppModeRequestType;

Ports and R-Ports depending upon the usage:

In the context of the SW-C, two Interfaces are defined: the

40 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

<span id="page-40-0"></span>**Figure 4: Connections between Application Mode Manager, Application Parts and the BSW Mode Manager** In order to switch the application mode, the BSW Mode Manager has a Mode Switch

Port (modeSwitchPort\_{Name}) that is implemented by the local RTE.

All of these connections are also local.

the figure) for this application mode.

ARPackage AUTOSAR\_BswM/BswModuleDescription

When the RTE performs the mode switch, it informs all connected entities (BSW Modules or SW-Cs) that are connected via Mode Switch R-Ports to the providing port. The following example presents the Application Mode Manager, the other mode-dependent Application Part and the BSW Mode Manager itself (Note that it's named modeNotificationPort\_{Name} but the port type is Mode Switch Port).

41 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

Note that the pseudocode presented in this chapter is not exact, but provides a hint

<span id="page-40-1"></span>**Figure 5: Connections between SW-C based Application Mode Manager, Application Parts and the BSW Mode Manager** 

[Figure 5](#page-40-1) shows that SW-C based Application Mode Managers (as used in AUTOSAR R3.1 and earlier) switch the application mode directly and do not request it from the BSW Mode Manager. Therefore, they directly connect a Mode Switch Port to the local RTE. This implies that the application mode needs to be local to that ECU and that no arbitration in the BSW Mode Manager is possible. Nevertheless, the BSW Mode Manager may use the current application mode as an input for its rules

because it can have a Mode Switch R-Port (named modeNotificationPort0 in

*Note*: To configure the BswM, knowledge of what mode request ports and ECU resources are needed/available for a specific ECU is needed. Therefore, the SW-C description of the BswM can only be completed during ECU configuration time.

From now on, all following interface definitions are interpreted to be in:

of how the corresponding model elements need to be defined.

The BSW Mode Manager must declare a Receiver Port with the interface defined in

RequirePort AppModeRequestInterface modeRequestPort\_{ArbName}\_{ReqName};

To read the currently requested mode, the BSW Mode Manager implementation must

<span id="page-41-1"></span>Rte\_Read\_modeRequestPort\_{ArbName}\_{ReqName}\_requestedMode( &<variable> );

As with Mode Requests, the BSW Mode Manager only references the mode switch interfaces defined in the context of the corresponding SW-C Description in its Provide Ports for mode switches. For the above example the declaration for a mode switch is:

ProvidePort AppModeInterface modeSwitchPort\_{ModConName}\_{SwitchName};

The configuration parameter BswMModeSwitchInterfaceRef references this

To switch the currently active mode, the BSW Mode Manager implementation must

SchM\_Switch\_modeSwitchPort\_{ModConName}\_{SwitchName}\_currentMode(

via a Mode Switch Port. For the above example the declaration for a mode

Note: In order to make it easier to distinguish between a RequirePort and ProvidePort of the ModeSwitchPort type, the RequirePorts are named mode

RequirePort AppModeInterface modeNotificationPort\_{ArbName}\_{ModeName};

Rte\_Switch\_modeSwitchPort\_{ModConName}\_{SwitchName}\_currentMode( <new\_mode>

In addition to mode requests, the currently active modes can also be used as inputs to mode arbitration. For Application and Vehicle Modes, the BSW Mode Manager needs to register as a mode user. It then receives notifications about changed modes

<span id="page-41-0"></span>**7.6.1 Mode Request Ports**

the context of the SW-C:

**7.6.2 Mode Switch Ports**

Mode Switch interface.

insert one of the following calls into its actions list:

**7.6.3 Notifications of Mode Switches**

notification port for the following example.

one of the following functions:

call:

);

<span id="page-41-2"></span><new\_mode> );

notification is:

42 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

To read the currently active mode, the BSW Mode Manager implementation must call

Rte\_Mode\_modeNotificationPort\_{ArbName}\_{ModeName}\_currentMode( &<variable>

SchM\_Mode\_modeNotificationPort\_{ArbName}\_{ModeName}\_currentMode(

Rte\_Mode\_modeNotificationPort\_{ArbName}\_{ModeName}\_currentMode(

SchM\_Mode\_modeNotificationPort\_{ArbName}\_{ModeName}\_currentMode(

Manager implementation must call one of the following functions:

&<variable>, &<previousmode>, &<nextmode> );

<span id="page-42-0"></span>&<variable>, &<previosmode>, &<nextmode> );

**7.6.4 Component Type and Internal Behavior**

ServiceComponentType BswM {

InternalBehavior {

the above-mentioned ports, and some Internal Behavior.

declaration in the Internal Behavior of the BSW Mode Manager:

RunnableEntity ModeArbitrationRunnable { symbol = <mode\_arbitration\_function>; canBeInvokedConcurrently = TRUE;

DataReceiveEvent AppModeRequestEvent {

startOnEvent = ModeArbitrationRunnable;

 port = modeRequestPort0; dataElement = requestedMode;

In case the enhanced Rte\_Mode or SchM\_Mode is configured, the BSW Mode

The BSW Mode Manager is a Service Component that serves Mode Requests local to the ECU. The ServiceComponentType for the BSW Mode Manager declares all of

The internal behavior depends on the parameter BswMRequestProcessing for the corresponding Mode Request Port. For BSWM\_DEFERRED, the RTE must not perform any special actions, as the BSWM Mode Manager reads the request

cyclically in its BswM\_MainFunction. By contrast, for BSWM\_IMMEDIATE the RTE must trigger mode arbitration immediately. Therefore, the BSW Mode Manager needs to register a trigger function that triggers mode arbitration. For the above example, an immediate processing of the mode request would need the following

);

…

};

};

 … }; };

&<variable> );

43 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Note:* To deal with Mode Requests that originate from other ECUs, another kind of service component is needed. On the VFB level it looks like one global Service Component, but actually it is instantiated as one Service Component that resides above the RTE for each ECU. To support that, the SW-C Template offers the ServiceProxyComponentType instead of the normal ServiceComponentType.

The specification of the Mode Management Service Proxy Component is not

The current version of the BswM SWS supports Pretended Networking only for the

The AUTOSAR\_EXP\_ModemanagementGuide document contains guidelines for the

Can bus through the API BswM\_CanSM\_CurrentIcomConfiguration and the

<span id="page-43-0"></span>described within this document since it is user specific.

configuration container BswMCanSMIcomIndication.

BswM configuration regarding Pretended Networking.

**7.7 Pretended Networking**

44 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

<span id="page-44-0"></span>**8 API specification**

<span id="page-44-1"></span>**8.1 Imported types** 

**[SWS\_BswM\_00001]** ⌈

45 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

Sd.h Sd\_EventHandlerCurrentStateType

Sd.h Sd\_ConsumedEventGroupCurrentStateType

EcuM\_StateType implementation\_specific

[SWS\_BswM\_00237] ⌈ The BSW Mode Manager shall use only the imported types

which are listed in SWS\_BswM\_00001.⌋ (SRS\_BSW\_00301)

Com Com.h Com\_IpduGroupIdType ComM ComM.h ComM\_InitStatusType

CanSM CanSM.h CanSM\_BswMCurrentStateType

ComM.h ComM\_PncModeType Rte\_ComM\_Type.h ComM\_InhibitionStatusType

ComStackTypes.h IcomSwitch\_ErrorType ComStackTypes.h NetworkHandleType ComStackTypes.h PNCHandleType ComStackTypes.h PduIdType Dcm Dcm.h Dcm\_CommunicationModeType EcuM EcuM.h EcuM\_WakeupSourceType

EcuM.h EcuM\_WakeupStatusType

Rte\_EcuM\_Type.h EcuM\_ShutdownTargetType

Rte\_ComM\_Type.h ComM\_ModeType Rte\_ComM\_Type.h ComM\_UserHandleType

*Module Header File Imported Type*

ComStack\_Types ComStackTypes.h IcomConfigIdType

EcuM\_flex EcuM.h EcuM\_RunStatusType

Eth\_GeneralTypes Eth\_GeneralTypes.h EthTrcv\_LinkStateType FrSm FrSm.h FrSM\_BswM\_StateType J1939Dcm J1939Dcm.h J1939Dcm\_StateType J1939Rm J1939Rm.h J1939Rm\_StateType LinIf LinIf.h LinIf\_SchHandleType

LinSM LinSM.h LinSM\_ModeType McOs Os.h CoreIdType Nm NmStack\_types.h Nm\_StateType

Os Os.h ApplicationType

Std\_Types StandardTypes.h Std\_ReturnType

UNDEFINED TYPES

⌋ (SRS\_BSW\_00301)

EthIf EthIf.h EthIf\_SwitchPortGroupIdxType EthSM EthSM.h EthSM\_NetworkModeStateType

LinIf.h LinTp\_Mode

NvM NvM.h NvM\_MultiBlockRequestType

Rte\_NvM\_Type.h NvM\_BlockIdType

StandardTypes.h Std\_VersionInfoType

Os.h IdleModeType Os.h StatusType Sd Sd.h Sd\_ClientServiceCurrentStateType

Rte\_NvM\_Type.h NvM\_RequestResultType

[SWS\_BswM\_00041] ⌈ The following Data Types shall be used for the functions

*Range:* - The contents of this structure depends on the configuration

*Description:* This structure contains all post-build configurable parameters of the BSW Mode

[SWS\_BswM\_00042] ⌈ The structure BswM\_ConfigType shall contain all post-build

configurable parameters of the BSW Mode Manager. The exact content of this structure depends on the selected configuration variant⌋ (SRS\_BSW\_00404)

Manager. A pointer to this structure is passed to the BSW Mode Manager

variant.

initialization function for configuration.

*Range:* 0-65535 -- --

*Range:* 0-65535 -- --

*Description:* This type identifies a BswM User that makes mode requests to the BswM.

*Description:* This type identifies the modes that can be requested by BswM Users.

<span id="page-45-0"></span>**8.2 Type definitions**

**8.2.1 BswM\_ConfigType**

*Type:* Structure

*Available via:* BswM.h

<span id="page-45-2"></span>**8.2.2 BswM\_ModeType**

*Type:* uint16

*Available via:* BswM.h

**8.2.3 BswM\_UserType**

**[SWS\_BswM\_00216]** ⌈

*Type:* uint16

*Available via:* BswM.h

**[SWS\_BswM\_00193]** ⌈

**8.3 Function definitions**

*Name:* BswM\_ModeType

*Name:* BswM\_UserType

<span id="page-45-3"></span>⌋ (SRS\_ModeMgm\_09228, SRS\_BSW\_00441)

<span id="page-45-4"></span>⌋ (SRS\_ModeMgm\_09228, SRS\_BSW\_00441)

<span id="page-45-5"></span>**8.3.1 BswM\_BswMPartitionRestarted**

*Service name:* BswM\_BswMPartitionRestarted

**[SWS\_BswM\_00214]** ⌈

*Name:* BswM\_ConfigType

⌋ (SRS\_BSW\_00404, SRS\_BSW\_00441)

**[SWS\_BswM\_00213]** ⌈

<span id="page-45-1"></span>defined in this specification.⌋ (SRS\_BSW\_00305)

46 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Syntax:* void BswM\_BswMPartitionRestarted(

*Description:* Function called by Restart Task if the partition containing the BswM has been

<span id="page-46-0"></span>The corresponding configuration container for this API is BswMPartitionRestarted.

void

)

None

restarted.

**8.3.2 BswM\_CanSM\_CurrentIcomConfiguration**

*Service name:* BswM\_CanSM\_CurrentIcomConfiguration

*Syntax:* void BswM\_CanSM\_CurrentIcomConfiguration(

NetworkHandleType Network,

IcomSwitch\_ErrorType Error

IcomConfigIdType ActiveConfiguration,

Network The CAN channel the requested state corresponds to.

Configuration failed. Severe Error.

ICOM\_SWITCH\_E\_FAILED: Switch to requested

ActiveConfiguration The configuration Id of the Icom configuration.

Error ICOM\_SWITCH\_E\_OK: No Error

*Description:* Function to inform BswM about the switch of Icom Configuration.

The corresponding configuration container for this API is

*Service ID[hex]:* 0x1e

*Parameters (out):* None *Return value:* None

*Available via:* BswM.h ⌋ (SRS\_ModeMgm\_09228)

**[SWS\_BswM\_00164]** ⌈

*Service ID[hex]:* 0x1a

*Parameters (out):* None *Return value:* None

*Available via:* BswM\_CanSM.h ⌋ (SRS\_ModeMgm\_09228)

BswMCanSMIcomIndication.

[SWS\_BswM\_00166] ⌈

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

)

None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

47 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

The interface BswM\_CanSM\_CurrentIcomConfiguration shall be used by the CanSM to inform the BswM about the activation of a new ICOM configuration for a given channel. The BswM shall match the Network and Error parameters to a configured BswMCanSMIcomIndication and utilize the ActiveConfiguration parameter as the value that gets evaluated in the arbitration rules.⌋ ( SRS\_ModeMgm\_09228)

<span id="page-47-0"></span>**8.3.3 BswM\_CanSM\_CurrentState**

)

None

BSWM\_E\_UNINIT.⌋ (SRS\_BSW\_00406)

<span id="page-47-1"></span>**8.3.4 BswM\_ComM\_CurrentMode**

)

*Service name:* BswM\_ComM\_CurrentMode

*Syntax:* void BswM\_ComM\_CurrentMode(

*Service name:* BswM\_CanSM\_CurrentState

*Syntax:* void BswM\_CanSM\_CurrentState(

NetworkHandleType Network,

*Parameters (in):* Network The CAN channel that the indicated state corresponds to. CurrentState The current state of the CAN channel.

The corresponding configuration container for this API is BswMCanSMIndication.

If the BswMDevErrorDetect switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer with the error code

If the BswMDevErrorDetect switch is enabled, the parameter CurrentState shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer with the value

*Description:* Function called by CanSM to indicate its current state.

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.⌋ (SRS\_BSW\_00323)

NetworkHandleType Network, ComM\_ModeType RequestedMode

CanSM\_BswMCurrentStateType CurrentState

**[SWS\_BswM\_00049]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None *Return value:* None

[SWS\_BswM\_00080] ⌈

[SWS\_BswM\_00095] ⌈

**[SWS\_BswM\_00047]** ⌈

*Service ID[hex]:* 0x0e

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* BswM\_CanSM.h ⌋ (SRS\_ModeMgm\_09228)

48 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Parameters (in):* Network The ComM communication channel that the indicated state corresponds to.

RequestedMode The current state of the ComM communication channel

*Description:* Function called by ComM to indicate the current communication mode of a ComM

The corresponding configuration container for this API is BswMComMIndication.

If the BswMDevErrorDetect switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode

If the BswMDevErrorDetect switch is enabled, the parameter RequestedMode shall be checked for being in the allowed range. In case of an error, the BswM shall ignore

the mode request and report the error to the Default Error Tracer with the value

ComM\_PncModeType CurrentPncMode

CurrentPncMode The current mode of the PNC.

*Description:* Function called by ComM to indicate the current mode of the PNC.

*Parameters (in):* PNC The handle of the PNC for which the current state is reported.

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE. ⌋ (SRS\_BSW\_00323)

PNCHandleType PNC,

request and report the error to the Default Error Tracer with the error code

*Parameters (inout):*

*Parameters (out):* None *Return value:* None

[SWS\_BswM\_00078] ⌈

[SWS\_BswM\_00091] ⌈

**[SWS\_BswM\_00148]** ⌈

*Service ID[hex]:* 0x15

*Parameters (out):* None *Return value:* None

[SWS\_BswM\_00149] ⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* BswM\_ComM.h

*Available via:* BswM\_ComM.h ⌋ (SRS\_ModeMgm\_09228)

None

channel.

BSWM\_E\_UNINIT.⌋ (SRS\_BSW\_00406)

<span id="page-48-0"></span>**8.3.5 BswM\_ComM\_CurrentPNCMode**

)

None

*Service name:* BswM\_ComM\_CurrentPNCMode

*Syntax:* void BswM\_ComM\_CurrentPNCMode(

⌋ (SRS\_ModeMgm\_09228, SRS\_ModeMgm\_09240)

49 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

The corresponding configuration container for this API is BswMComMPncRequest.

If the BswMDevErrorDetect switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode

request and report the error to the Default Error Tracer with the error code

If the BswMDevErrorDetect switch is enabled, the parameter CurrentPncMode shall be checked for being in the allowed range. In case of an error, the BswM shall ignore

the mode request and report the error to the Default Error Tracer with the value

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE. ⌋ (SRS\_BSW\_00323)

BSWM\_E\_UNINIT.⌋ (SRS\_BSW\_00406)

<span id="page-49-0"></span>**8.3.6 BswM\_ComM\_InitiateReset**

)

None

<span id="page-49-1"></span>**8.3.7 BswM\_Dcm\_ApplicationUpdated**

)

None

*Service name:* BswM\_Dcm\_ApplicationUpdated

void

*Syntax:* void BswM\_Dcm\_ApplicationUpdated(

*Service name:* BswM\_ComM\_InitiateReset

*Syntax:* void BswM\_ComM\_InitiateReset( void

*Description:* Function called by ComM to signal a shutdown.

[SWS\_BswM\_00150] ⌈

**[SWS\_BswM\_00217]** ⌈

*Service ID[hex]:* 0x22

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

**[SWS\_BswM\_00158]** ⌈

*Service ID[hex]:* 0x14

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

*Available via:* BswM\_Dcm.h ⌋ (SRS\_ModeMgm\_09228)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* BswM\_ComM.h ⌋ (SRS\_ModeMgm\_09228)

50 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description:* This function is called by the DCM in order to report an updated application.

The corresponding configuration container for this API is BswMComMInitiateReset.

The corresponding configuration container for this API is

<span id="page-50-0"></span>**8.3.8 BswM\_Dcm\_CommunicationMode\_CurrentState**

*Service name:* BswM\_Dcm\_CommunicationMode\_CurrentState

*Syntax:* void BswM\_Dcm\_CommunicationMode\_CurrentState( NetworkHandleType Network,

If the BswMDevErrorDetect switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode

Dcm\_CommunicationModeType RequestedMode

corresponds to.

*Description:* Function called by DCM to inform the BswM about the current state of the

The behavior of this function shall be configured using the configuration container

BswMDcmComMChannelRef correlates to the argument Network of this function.

If the BswMDevErrorDetect switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode

If the BswMDevErrorDetect switch is enabled, the parameter RequestedMode shall be checked for being in the allowed range. In case of an error, the BswM shall ignore

the mode request and report the error to the Default Error Tracer with the value

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.⌋ (SRS\_BSW\_00323)

CDD Implementation Hint: All AUTOSAR BSW modules that may trigger

request and report the error to the Default Error Tracer with the error code

BswMDcmComModeRequest, wherein the configuration parameter

Network The communication channel that the diagnostic mode

RequestedMode The requested diagnostic communication mode.

request and report the error to the Default Error Tracer with the error code

BswMDcmApplicationUpdatedIndication.

BSWM\_E\_UNINIT.⌋ (SRS\_BSW\_00406)

)

None

BSWM\_E\_UNINIT.⌋ (SRS\_BSW\_00406)

communication mode.

[SWS\_BswM\_00159] ⌈

**[SWS\_BswM\_00048]** ⌈

*Service ID[hex]:* 0x06

*Parameters (out):* None *Return value:* None

[SWS\_BswM\_00079] ⌈

[SWS\_BswM\_00093] ⌈

*Available via:* BswM\_Dcm.h ⌋ (SRS\_ModeMgm\_09228)

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

51 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

transmission of PDUs provide an API to enable/disable it. To e.g. disable the whole

communication in a corresponding diagnostic request, it makes sense if CDD

<span id="page-51-0"></span>**8.3.9 BswM\_Deinit**

**[SWS\_BswM\_00119]** ⌈

*Service ID[hex]:* 0x04

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Available via:* BswM.h ⌋ (SRS\_BSW\_00336) [SWS\_BswM\_00120] ⌈

(SRS\_BSW\_00336)

**[SWS\_BswM\_00056]** ⌈

*Service ID[hex]:* 0x0f

*Parameters (out):* None *Return value:* None

[SWS\_BswM\_00084] ⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* BswM\_EcuM.h ⌋ (SRS\_ModeMgm\_09228)

*Parameters (inout):*

*Service name:* BswM\_Deinit

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void BswM\_Deinit(

)

None

<span id="page-51-1"></span>**8.3.10 BswM\_EcuM\_CurrentState**

*Service name:* BswM\_EcuM\_CurrentState

)

None

*Syntax:* void BswM\_EcuM\_CurrentState(

void

*Description:* Deinitializes the BSW Mode Manager.

modules (which use communication protocols) provides such an API as well. These functions may be called in the configured action list which is linked to this function.

After a call of BswM\_Deinit no mode processing shall be performed by BswM even if

any mode requests are made or the BswM main function is called. ⌋

EcuM\_StateType CurrentState

*Description:* Function called by EcuM to indicate the current ECU Operation Mode.

The corresponding configuration container for this API is BswMEcuMIndication.

*Parameters (in):* CurrentState The requested ECU Operation Mode

52 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

If the BswMDevErrorDetect switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode

If the BswMDevErrorDetect switch is enabled, the parameter CurrentState shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the value

> EcuM\_WakeupSourceType source, EcuM\_WakeupStatusType state

state The new state of the wakeup source(s)

*Description:* Function called by EcuM to indicate the current state of a wakeup source.

The corresponding configuration container for this API is BswMEcuMWakeupSource.

If the BswMDevErrorDetect switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode

If the BswMDevErrorDetect switch is enabled, the parameter state shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode

request and report the error to the Default Error Tracer with the error code

request and report the error to the Default Error Tracer with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.⌋ (SRS\_BSW\_00323)

request and report the error to the Default Error Tracer with the error code

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.⌋ (SRS\_BSW\_00323)

BSWM\_E\_UNINIT.⌋ (SRS\_BSW\_00406)

<span id="page-52-0"></span>**8.3.11 BswM\_EcuM\_CurrentWakeup**

)

None

BSWM\_E\_UNINIT.⌋ (SRS\_BSW\_00406)

*Service name:* BswM\_EcuM\_CurrentWakeup

*Syntax:* void BswM\_EcuM\_CurrentWakeup(

*Parameters (in):* source Wakeup source(s) that changed state.

[SWS\_BswM\_00103] ⌈

**[SWS\_BswM\_00131]** ⌈

*Service ID[hex]:* 0x10

*Parameters (out):* None *Return value:* None

[SWS\_BswM\_00132] ⌈

[SWS\_BswM\_00133] ⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* BswM\_EcuM.h ⌋ (SRS\_ModeMgm\_09228)

53 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

<span id="page-53-0"></span>**8.3.12 BswM\_EcuM\_RequestedState**

)

None

Protocol.

BSWM\_E\_UNINIT. ⌋ (SRS\_BSW\_00406)

<span id="page-53-1"></span>**8.3.13 BswM\_EthIf\_PortGroupLinkStateChg**

*Service name:* BswM\_EthIf\_PortGroupLinkStateChg

)

*Syntax:* void BswM\_EthIf\_PortGroupLinkStateChg(

⌋ (SRS\_ModeMgm\_09116, SRS\_ModeMgm\_09228) The corresponding configuration container for this API is

*Service name:* BswM\_EcuM\_RequestedState

*Syntax:* void BswM\_EcuM\_RequestedState(

EcuM\_StateType State,

*Parameters (in):* State The requested state by EcuMFlex.

EcuM\_RunStatusType CurrentStatus

CurrentStatus Result of the Run Request Protocol.

*Description:* Function called by EcuM to notify about current Status of the Run Request

If the BswMDevErrorDetect switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode

If the BswMDevErrorDetect switch is enabled, the parameter State shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode

If the BswMDevErrorDetect switch is enabled, the parameter CurrentStatus shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the value

request and report the error to the Default Error Tracer with the error code

request and report the error to the Default Error Tracer with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE. ⌋ (SRS\_BSW\_00323)

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE. ⌋ (SRS\_BSW\_00323)

**[SWS\_BswM\_00226]** ⌈

*Service ID[hex]:* 0x23

*Parameters (out):* None *Return value:* None

[SWS\_BswM\_00227] ⌈

[SWS\_BswM\_00228] ⌈

[SWS\_BswM\_00229] ⌈

**[SWS\_BswM\_91001]** ⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* BswM\_EcuM.h

BswMEcuMRUNRequestIndication.

54 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

EthTrcv\_LinkStateType PortGroupState

EthIf\_SwitchPortGroupIdxType PortGroupIdx,

ETHTRCV\_LINK\_STATE\_DOWN == Port group has link down. ETHTRCV\_LINK\_STATE\_ACTIVE == Port group has link up.

PortGroupIdx The port group index in the context of the Ethernet Interface PortGroupState The state of the port group. State is derived from the physical link

of the Ethernet Transceiver:

*Description:* Function called by EthIf to indicate the link state change of a certain Ethernet

BswM\_EthIf\_PortGroupLinkStateChg routine shall check if the BSW Mode Manager is initialized. In case the BswM is not initialized, the BswM shall ignore the mode request and report to the Default Error Tracer with the error code BSWM\_E\_UNINIT.

BswM\_EthIf\_PortGroupLinkStateChg parameters shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.⌋ (SRS\_BSW\_00323)

NetworkHandleType Network,

*Description:* Function called by EthSM to indicate its current state.

*Service ID[hex]:* 0x26

*Parameters (out):* None *Return value:* None

[SWS\_BswM\_00267] ⌈

⌋ (SRS\_BSW\_00406)

[SWS\_BswM\_00268] ⌈

**[SWS\_BswM\_00050]** ⌈

*Service ID[hex]:* 0x0d

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* BswM\_EthIf.h ⌋ (SRS\_ModeMgm\_09228)

BswMEthIfPortGroupLinkStateChg.

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

None

switch port group.

If the BswMDevErrorDetect switch is enabled, the

If the BswMDevErrorDetect switch is enabled, the

report to the Default Error Tracer with the value

<span id="page-54-0"></span>**8.3.14 BswM\_EthSM\_CurrentState**

)

None

*Service name:* BswM\_EthSM\_CurrentState

*Syntax:* void BswM\_EthSM\_CurrentState(

The corresponding configuration container for this API is

55 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Parameters (in):* Network The Ethernet channel that the indicated state corresponds to. CurrentState The current state of the Ethernet channel.

EthSM\_NetworkModeStateType CurrentState

The corresponding configuration container for this API is BswMEthSMIndication.

If the BswMDevErrorDetect switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer with the error code

If the BswMDevErrorDetect switch is enabled, the parameter CurrentState shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer with the value

<span id="page-55-0"></span>BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.⌋ (SRS\_BSW\_00323)

NetworkHandleType Network,

*Description:* Function called by FrSM to indicate its current state.

FrSM\_BswM\_StateType CurrentState

*Parameters (in):* Network The FlexRay cluster that the indicated state corresponds to. CurrentState The corrent state of the FlexRay cluster.

The corresponding configuration container for this API is BswMFrSMIndication.

If the BswMDevErrorDetect switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer with the error code

*Available via:* BswM\_EthSM.h ⌋ (SRS\_ModeMgm\_09228)

BSWM\_E\_UNINIT.⌋ (SRS\_BSW\_00406)

**8.3.15 BswM\_FrSM\_CurrentState**

*Service name:* BswM\_FrSM\_CurrentState

)

None

BSWM\_E\_UNINIT.⌋ (SRS\_BSW\_00406)

*Syntax:* void BswM\_FrSM\_CurrentState(

[SWS\_BswM\_00081] ⌈

[SWS\_BswM\_00097] ⌈

**[SWS\_BswM\_00051]** ⌈

*Service ID[hex]:* 0x0c

*Parameters (out):* None *Return value:* None

[SWS\_BswM\_00082] ⌈

[SWS\_BswM\_00099] ⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* BswM\_FrSM.h ⌋ (SRS\_ModeMgm\_09228)

56 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

If the BswMDevErrorDetect switch is enabled, the parameter CurrentState shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer with the value

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.⌋ (SRS\_BSW\_00323)

<span id="page-56-0"></span>**8.3.16 BswM\_GetVersionInfo**

*Service name:* BswM\_GetVersionInfo

)

None

<span id="page-56-1"></span>⌋ (SRS\_BSW\_00407, SRS\_BSW\_00003)

*Syntax:* void BswM\_Init(

)

*Reentrancy:* Conditionally Reentrant

None

SRS\_BSW\_00358, SRS\_BSW\_00414)

BSW Mode Manager.⌋ (SRS\_BSW\_00101)

requests. ⌋ (SRS\_BSW\_00101)

*Description:* Initializes the BSW Mode Manager.

*Description:* Returns the version information of this module.

*Parameters (in):* ConfigPtr Pointer to post-build configuration data

*Syntax:* void BswM\_GetVersionInfo(

Std\_VersionInfoType\* VersionInfo

*Parameters (out):* VersionInfo Pointer to where to store the version information of the module.

const BswM\_ConfigType \* ConfigPtr

⌋ (SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00101,

of implementations where the BswM is instantiated in multiple partitions (e.g. in single core systems using multiple BSW partitions OR in multi-core systems.

[SWS\_BswM\_00043] ⌈ This routine initializes the BSW Mode Manager. After

The Reentrancy for the BswM\_Init() API is set to "Conditionally reentrant" for support

execution of this routine the BSW Mode Manager is ready to arbitrate incoming mode

**[SWS\_BswM\_00003]** ⌈

*Service ID[hex]:* 0x01

*Return value:* None

**8.3.17 BswM\_Init**

**[SWS\_BswM\_00002]** ⌈ *Service name:* BswM\_Init

*Service ID[hex]:* 0x00

*Parameters (out):* None *Return value:* None

*Available via:* BswM.h

*Parameters (inout):*

*Sync/Async:* Synchronous

*Available via:* BswM.h

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

57 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

[SWS\_BswM\_00044] ⌈ This routine shall initialize all module global variables of the

[SWS\_BswM\_00118] ⌈ BswM\_Init shall only require the OS and the SchM to be

[SWS\_BswM\_00045] ⌈ If the BswMDevErrorDetect switch is enabled, the contents

boundaries. If an error is detected the initialization of the BSW Mode Manager shall not be executed and the error shall be reported to the Default Error Tracer with the

enabled, 0: Network disabled.

*Description:* This API tells the BswM the desired communication status of the available

The BswM\_J1939DcmBroadcastStatus parameter NetworkMask is a bitmask where

referenced by the BswMJ1939DcmBroadcastStatus.BswMJ1939DcmChannelRef parameter. For rule processing, the BswM shall use the value in NetworkMask of the

the bit position corresponds to the ComMChannel.ComMChannelId which is

bit (0 or 1) which lies in the position configured by the referenced ComMChannel.ComMChannelId.⌋ ( SRS\_ModeMgm\_09228)

NetworkMask Mask containing one bit for each available network. The bit position

networks. The status will typically be activated via COM I-PDU group switches.

for the communication channel (so ComMChannelID 0 is represented by bit 0). The meaning for each bit is: 1: Network

within this mask corresponds to the ComMChannel.ComMChannelId

Note: only the first 16 communication channel IDs can be supported

of the given configuration set shall be checked for being within the allowed

initialized before it can be called.⌋ (SRS\_BSW\_00467)

value BSWM\_E\_PARAM\_CONFIG.⌋ (SRS\_BSW\_00323)

*Syntax:* void BswM\_J1939DcmBroadcastStatus(

The corresponding configuration container for this API is

<span id="page-57-1"></span>**8.3.19 BswM\_J1939Nm\_StateChangeNotification**

uint16 NetworkMask

by this API.

<span id="page-57-0"></span>**8.3.18 BswM\_J1939DcmBroadcastStatus**

)

None

*Available via:* BswM\_J1939Dcm.h

BswMJ1939DcmBroadcastStatus.

⌋ (SRS\_ModeMgm\_09228)

[SWS\_BswM\_00249] ⌈

**[SWS\_BswM\_00194]** ⌈

*Service name:* BswM\_J1939DcmBroadcastStatus

**[SWS\_BswM\_00165]** ⌈

*Service ID[hex]:* 0x1b

*Parameters (out):* None *Return value:* None

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

58 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Service name:* BswM\_J1939Nm\_StateChangeNotification

)

None

**8.3.20 BswM\_LinSM\_CurrentSchedule**

)

None

BSWM\_E\_UNINIT.⌋ (SRS\_BSW\_00406)

*Service name:* BswM\_LinSM\_CurrentSchedule

*Syntax:* void BswM\_LinSM\_CurrentSchedule(

specific LIN channel.

The corresponding configuration container for this API is

*Available via:* BswM\_J1939Nm.h

⌋ (SRS\_ModeMgm\_09228)

**[SWS\_BswM\_00058]** ⌈

*Service ID[hex]:* 0x0a

*Parameters (out):* None *Return value:* None

*Available via:* BswM\_LinSM.h ⌋ (SRS\_ModeMgm\_09228)

BswMLinScheduleIndication.

[SWS\_BswM\_00086] ⌈

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service ID[hex]:* 0x18

*Parameters (out):* None *Return value:* None

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

uint8 Node,

*Syntax:* void BswM\_J1939Nm\_StateChangeNotification(

Nm\_StateType NmState

*Description:* Notification of current J1939Nm state after state changes.

NetworkHandleType Network,

Network Identification of the J1939 channel Node Identification of the J1939 node NmState Current (new) state of the J1939 node

<span id="page-58-0"></span>The corresponding configuration container for this API is BswMJ1939NmIndication.

LinIf\_SchHandleType CurrentSchedule

*Description:* Function called by LinSM to indicate the currently active schedule table for a

Network The LIN channel that the schedule table switch have occurred

CurrentSchedule The currently active schedule table of the LIN channel.

NetworkHandleType Network,

on.

59 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

If the BswMDevErrorDetect switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error the BswM shall ignore the schedule

indication and report the error to the Default Error Tracer with the error code

<span id="page-59-0"></span>**8.3.21 BswM\_LinSM\_CurrentState**

)

None

BSWM\_E\_UNINIT.⌋ (SRS\_BSW\_00406)

<span id="page-59-1"></span>**8.3.22 BswM\_LinTp\_RequestMode**

)

*Service name:* BswM\_LinTp\_RequestMode

*Syntax:* void BswM\_LinTp\_RequestMode(

*Service name:* BswM\_LinSM\_CurrentState

*Syntax:* void BswM\_LinSM\_CurrentState(

NetworkHandleType Network, LinSM\_ModeType CurrentState

*Parameters (in):* Network The LIN channel that the indicated state corresponds to. CurrentState The current state of the LIN channel.

The corresponding configuration container for this API is BswMLinSMIndication.

If the BswMDevErrorDetect switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer with the error code

If the BswMDevErrorDetect switch is enabled, the parameter CurrentState shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer with the value

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.⌋ (SRS\_BSW\_00323)

NetworkHandleType Network, LinTp\_Mode LinTpRequestedMode

*Description:* Function called by LinSM to indicate its current state.

**[SWS\_BswM\_00052]** ⌈

*Service ID[hex]:* 0x09

*Parameters (out):* None *Return value:* None

[SWS\_BswM\_00083] ⌈

[SWS\_BswM\_00101] ⌈

**[SWS\_BswM\_00156]** ⌈

*Service ID[hex]:* 0x0b

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* BswM\_LinSM.h ⌋ (SRS\_ModeMgm\_09228)

60 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

relates to.

*Parameters (in):* Network The LIN channel that the LinTp mode request

LinTpRequestedMode The requested LIN TP mode.

*Description:* Function called by LinTP to request a mode for the corresponding LIN channel.

The corresponding configuration container for this API is BswMLinTpModeRequest.

If the BswMDevErrorDetect switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode

If the BswMDevErrorDetect switch is enabled, the parameter LinTpRequestedMode shall be checked for being in the allowed range. In case of an error the BswM shall ignore the mode request and report the error, to the Default Error Tracer with the

request and report the error to the Default Error Tracer with the error code

<span id="page-60-0"></span>value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.⌋ (SRS\_BSW\_00323)

NetworkHandleType Network

The LinTp\_Mode correlates to the LIN schedule table that should be used.

*Parameters (inout):*

*Parameters (out):* None *Return value:* None

[SWS\_BswM\_00112] ⌈

[SWS\_BswM\_00113] ⌈

**[SWS\_BswM\_00235]** ⌈

*Service ID[hex]:* 0x24

*Parameters (out):* None *Return value:* None

**[SWS\_BswM\_00104]** ⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* BswM\_Nm.h ⌋ (SRS\_ModeMgm\_09228)

<span id="page-60-1"></span>BswMNmCarWakeUpIndication.

*Available via:* BswM\_LinTp.h ⌋ (SRS\_ModeMgm\_09228)

None

BSWM\_E\_UNINIT.⌋ (SRS\_BSW\_00406)

**8.3.23 BswM\_Nm\_CarWakeUpIndication**

)

None

**8.3.24 BswM\_NvM\_CurrentBlockMode**

*Service name:* BswM\_NvM\_CurrentBlockMode

*Syntax:* void BswM\_NvM\_CurrentBlockMode(

*Service name:* BswM\_Nm\_CarWakeUpIndication

*Syntax:* void BswM\_Nm\_CarWakeUpIndication(

*Parameters (in):* Network Identification of the Nm-Channel

*Description:* Function called by Nm to indicate a CarWakeup.

The corresponding configuration container for this API is

61 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

NvM\_BlockIdType Block,

)

None

BSWM\_E\_UNINIT.⌋ (SRS\_BSW\_00406)

**8.3.25 BswM\_NvM\_CurrentJobMode**

)

None

job.

*Available via:* BswM\_NvM.h ⌋ (SRS\_ModeMgm\_09228)

*Service name:* BswM\_NvM\_CurrentJobMode

*Syntax:* void BswM\_NvM\_CurrentJobMode(

*Service ID[hex]:* 0x16

*Parameters (out):* None *Return value:* None

[SWS\_BswM\_00109] ⌈

[SWS\_BswM\_00110] ⌈

**[SWS\_BswM\_00152]** ⌈

*Service ID[hex]:* 0x17

*Parameters (out):* None *Return value:* None

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* BswM\_NvM.h ⌋ (SRS\_ModeMgm\_09228)

NvM\_RequestResultType CurrentBlockMode

CurrentBlockMode The current block mode of the NvM block.

*Parameters (in):* Block The Block that the new NvM Mode corresponds to.

*Description:* Function called by NvM to indicate the current block mode of an NvM block.

If the BswMDevErrorDetect switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the block mode indication and report the error to the Default Error Tracer with the error code

If the BswMDevErrorDetect switch is enabled, the parameter CurrentBlockMode shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the block mode indication and report the error to the Default Error Tracer with the

NvM\_MultiBlockRequestType MultiBlockRequest,

MultiBlockRequest Indicates which multi block service this callback refers to. CurrentJobMode Current state of the multi block job indicated by parameter

NvM\_RequestResultType CurrentJobMode

MultiBlockRequest

<span id="page-61-0"></span>value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.⌋ (SRS\_BSW\_00323)

The corresponding configuration container for this API is BswMNvMRequest.

62 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description:* Function called by NvM to inform the BswM about the current state of a multi block

The corresponding configuration container for this API is

If the BswMDevErrorDetect switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the job mode

If the BswMDevErrorDetect switch is enabled, the parameter MultiBlockRequest shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the job mode indication and report the error to the Default Error Tracer with the value

indication and report the error to the Default Error Tracer with the error code

BswM\_UserType requesting\_user, BswM\_ModeType requested\_mode

*Parameters (in):* requesting\_user The user that requests the mode

requested\_mode The requested mode.

*Description:* Generic function call to request modes. This function shall only be used by other

The corresponding configuration container for this API is BswMGenericRequest.

If the BswMDevErrorDetect switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode

request and report the error to the Default Error Tracer with the error code

BSW modules that does not have a specific mode request interface.

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.⌋ (SRS\_BSW\_00323)

BswMNvMJobModeIndication.

BSWM\_E\_UNINIT.⌋ (SRS\_BSW\_00406)

[SWS\_BswM\_00153] ⌈

[SWS\_BswM\_00154] ⌈

<span id="page-62-0"></span>**8.3.26 BswM\_RequestMode**

*Service name:* BswM\_RequestMode

)

None

BSWM\_E\_UNINIT.⌋ (SRS\_BSW\_00406)

⌋ (SRS\_ModeMgm\_09179, SRS\_ModeMgm\_09228)

*Syntax:* void BswM\_RequestMode(

**[SWS\_BswM\_00046]** ⌈

*Service ID[hex]:* 0x02

*Parameters (out):* None *Return value:* None

*Available via:* BswM.h

[SWS\_BswM\_00077] ⌈

[SWS\_BswM\_00089] ⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

63 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

If the BswMDevErrorDetect switch is enabled, the parameter requested\_mode shall be checked for being in the allowed range. In case of an error, the BswM shall ignore

the mode request and report the error to the Default Error Tracer with the value

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.⌋ (SRS\_BSW\_00323)

If the BswMDevErrorDetect switch is enabled, the parameter requesting\_user shall be checked for being in the allowed range. In case of an error, the BswM shall ignore

the mode request and report the error to the Default Error Tracer with the value

uint16 SdClientServiceHandleId,

*Parameters (in):* SdClientServiceHandleId HandleId to identify the ClientService

*Description:* Function called by Service Discovery to indicate current state of the Client Service

If the BswMDevErrorDetect switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode

If the BswMDevErrorDetect switch is enabled, the parameter CurrentClientState shall be checked for being in the allowed range. In case of an error the BswM shall ignore the mode request and report the error, to the Default Error Tracer with the value

request and report the error to the Default Error Tracer with the error code

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.⌋ (SRS\_BSW\_00323)

*Syntax:* void BswM\_Sd\_ConsumedEventGroupCurrentState(

<span id="page-63-1"></span>**8.3.28 BswM\_Sd\_ConsumedEventGroupCurrentState**

*Service name:* BswM\_Sd\_ConsumedEventGroupCurrentState

Sd\_ClientServiceCurrentStateType CurrentClientState

CurrentClientState Current state of the ClientService

BSWM\_E\_REQ\_USER\_OUT\_OF\_RANGE.⌋ (SRS\_BSW\_00323)

*Syntax:* void BswM\_Sd\_ClientServiceCurrentState(

<span id="page-63-0"></span>**8.3.27 BswM\_Sd\_ClientServiceCurrentState**

)

None

*Service name:* BswM\_Sd\_ClientServiceCurrentState

(available/down).

The corresponding configuration container for this API is

[SWS\_BswM\_00090] ⌈

**[SWS\_BswM\_00204]** ⌈

*Service ID[hex]:* 0x1f

*Parameters (out):* None *Return value:* None

[SWS\_BswM\_00205] ⌈

[SWS\_BswM\_00206] ⌈

**[SWS\_BswM\_00207]** ⌈

*Available via:* BswM\_Sd.h ⌋ (SRS\_ModeMgm\_09228)

BswMSdClientServiceCurrentState.

BSWM\_E\_UNINIT.⌋ (SRS\_BSW\_00406)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

64 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

Eventgroup

uint16 SdConsumedEventGroupHandleId, Sd\_ConsumedEventGroupCurrentStateType

*Description:* Function called by Service Discovery to indicate current status of the Consumed

If the BswMDevErrorDetect switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode

ConsumedEventGroupState shall be checked for being in the allowed range. In case

of an error the BswM shall ignore the mode request and report the error, to the Default Error Tracer with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.⌋

uint16 SdEventHandlerHandleId,

*Parameters (in):* SdEventHandlerHandleId HandleId to identify the EventHandler

Sd\_EventHandlerCurrentStateType EventHandlerStatus

request and report the error to the Default Error Tracer with the error code

SdConsumedEventGroupHandleId HandleId to identify the Consumed

ConsumedEventGroupState Status of the Consumed Eventgroup

ConsumedEventGroupState

Eventgroup (available/down).

If the BswMDevErrorDetect switch is enabled, the parameter

The corresponding configuration container for this API is

BswMSdConsumedEventGroupCurrentState.

BSWM\_E\_UNINIT.⌋ (SRS\_BSW\_00406)

**8.3.29 BswM\_Sd\_EventHandlerCurrentState**

)

None

*Service name:* BswM\_Sd\_EventHandlerCurrentState

*Syntax:* void BswM\_Sd\_EventHandlerCurrentState(

)

None

*Service ID[hex]:* 0x21

*Parameters (out):* None *Return value:* None

[SWS\_BswM\_00208] ⌈

[SWS\_BswM\_00209] ⌈

<span id="page-64-0"></span>(SRS\_BSW\_00323)

**[SWS\_BswM\_00210]** ⌈

*Service ID[hex]:* 0x20

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* BswM\_Sd.h ⌋ (SRS\_ModeMgm\_09228)

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

65 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

EventHandlerStatus Status of the EventHandler

*Description:* Function called by Service Discovery to indicate current status of the

If the BswMDevErrorDetect switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode

If the BswMDevErrorDetect switch is enabled, the parameter EventHandlerStatus shall be checked for being in the allowed range. In case of an error the BswM shall ignore the mode request and report the error, to the Default Error Tracer with the

request and report the error to the Default Error Tracer with the error code

value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.⌋ (SRS\_BSW\_00323)

ApplicationType Application

EventHandler (requested/released).

The corresponding configuration container for this API is

*Available via:* BswM\_Sd.h ⌋ (SRS\_ModeMgm\_09228)

[SWS\_BswM\_00211] ⌈

[SWS\_BswM\_00212] ⌈

**[SWS\_BswM\_00157]** ⌈

*Service ID[hex]:* 0x11

*Parameters (out):* None *Return value:* None

[SWS\_BswM\_00134] ⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* BswM\_WdgM.h ⌋ (SRS\_ModeMgm\_09228)

BswMWdgMRequestPartitionReset.

BSWM\_E\_UNINIT.⌋ (SRS\_BSW\_00406)

BswMSdEventHandlerCurrentState.

BSWM\_E\_UNINIT.⌋ (SRS\_BSW\_00406)

<span id="page-65-0"></span>**8.3.30 BswM\_WdgM\_RequestPartitionReset**

)

None

*Service name:* BswM\_WdgM\_RequestPartitionReset

*Syntax:* void BswM\_WdgM\_RequestPartitionReset(

*Parameters (in):* Application The identifier of an OS-Application

*Description:* Function called by WdgM to request a partition reset.

The corresponding configuration container for this API is

66 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

If the BswMDevErrorDetect switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode

request and report the error to the Default Error Tracer with the error code

<span id="page-66-0"></span>**8.4 Call-back notifications**

**8.5 Scheduled functions**

**8.5.1 BswM\_MainFunction**

*Service name:* BswM\_MainFunction

)

*Available via:* SchM\_BswM.h

*Description:* Main function of the BswM

*Syntax:* void BswM\_MainFunction( void

**[SWS\_BswM\_00053]** ⌈

*Service ID[hex]:* 0x03

⌋ (SRS\_BSW\_00425) [SWS\_BswM\_00075] ⌈

[SWS\_BswM\_00076] ⌈

**8.6 Expected Interfaces**

<span id="page-66-4"></span>**8.6.1 Mandatory Interfaces**

**[SWS\_BswM\_00007]** ⌈

⌋ (SRS\_BSW\_00384)

the module.

<span id="page-66-2"></span>reentrant.

<span id="page-66-1"></span>There are no call-back notifications in the BswM.

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non-

The BswM\_MainFunction shall perform evaluation of all rules that uses at least one

If the BswMDevErrorDetect switch is enabled, the routine shall check if the BSW Mode Manager is initialized. If the BswM-mainfunction is uninitialized called from the BSW Scheduler, then it shall return immediately without performing any action and

mode request with configuration parameter BswMRequestProcessing set to

In this chapter all external interfaces required from other modules are listed.

<span id="page-66-3"></span>without reporting an error.⌋ (SRS\_BSW\_00406, SRS\_BSW\_00450)

*API function Header File Description*

BSWM\_DEFERRED as input.⌋ (SRS\_ModeMgm\_09180)

67 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

This chapter defines all interfaces that are required to fulfill the core functionality of

PDUs within the given I-PDU group.

PDUs within the given I-PDU group.

signal groups have to be (re-)initialized.

Com\_IpduGroupStop().

PduId to Mode.

effect. ComM\_GetCurrentComMode ComM.h Function to query the current Communication Mode.

ComM\_GetInhibitionStatus ComM.h Returns the inhibition status of a ComM channel.

ComM\_GetStatus ComM.h Returns the initialization status of the AUTOSAR

ComM\_GetVersionInfo ComM.h This function returns the published information (for

ComM\_LimitChannelToNoComMode ComM.h Changes the inhibition status for the channel for

ComM\_GetMaxComMode ComM.h Function to query the maximum allowed

ComM\_GetRequestedComMode ComM.h Function to query the currently requested

SWS\_Com\_00239).

cyclic I-PDUs will be stopped after the call of

transmission mode of the I-PDU referenced by

In case the requested transmission mode was already active for this I-PDU, the call will have no

ComM shall use the corresponding interfaces of the

Communication Mode of the corresponding user.

Communication Mode of the corresponding user.

After a call to ComM\_DeInit() ComM should have status COMM\_UNINIT, and a new call to ComM\_Init needed to make sure ComM restart internal state

changing from COMM\_NO\_COMMUNICATION to a

(See also ComM\_LimitECUToNoComMode, same

mode shall immediately be effective (see

Bus State Managers to get the current Communication Mode of the network. (Call to Bus State Manager API: XXXSM

\_GetCurrentComMode(...))

Communication Manager.

machines to defailt values.

details refer to table 10.3)

higher Communication Mode.

functionality but for all channels)

In case the transmission mode changes, the new

cyclic I-PDUs will be sent out cyclically after the call of Com\_IpduGroupStart(). If Initialize is true all I-PDUs of the I-PDU group shall be (re-)initialized before the I-PDU group is started. That is they shall behave like after a start-up of COM, for example the old\_value of the filter objects and shadow buffers of

According to SWS\_BswM\_00039, the BswM can call any function in the AUTOSAR BSW. The following table contains a list of specific functions which may be useful in

Com\_DisableReceptionDM Com.h Disables the reception deadline monitoring for the I-

Com\_EnableReceptionDM Com.h Enables the reception deadline monitoring for the I-

Com\_IpduGroupStart Com.h Starts a preconfigured I-PDU group. For example,

Com\_IpduGroupStop Com.h Stops a preconfigured I-PDU group. For example,

Com\_SwitchIpduTxMode Com.h The service Com\_SwitchIpduTxMode sets the

<span id="page-67-0"></span>**8.6.2 Optional Interfaces**

**[SWS\_BswM\_00008]** ⌈

implementing BswM functionality.

*API function Header File Description*

68 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

ComM\_LimitECUToNoComMode ComM.h Changes the inhibition status for the ECU (=all

COMM\_NO\_COMMUNICATION to a higher

(See also ComM\_LimitChannelToNoComMode, same functionality but for a specific channels)

COMM\_FULL\_COMMUNICATION user requests.

COMM\_SILENT\_COMMUNICATION is not a valid request for a user, mode used for synchronization at

Valid modes are COMM\_NO\_COMMUNICATION

The communication request could also be released

COMM\_FULL\_COMMUNICATION request Counter.

action which is performed during idle time of the OS (e.g. if no Task/ISR is active). It can be used to implement energy savings. The real idle modes are hardware dependent and not standardized. The default idle mode on each core is IDLE\_NO\_HALT.

initializations to be called by the BSW Mode

a sleep mode, Reset or OFF depending on the

EcuM\_SelectShutdownTarget is part of the ECU

clusters of the ECU to a receive only mode.

offline (only Request for AC supported) or online.

For that purpose <BusNm>\_DisableCommunication shall be called in case NmBusType is not set to

CanNm\_DisableCommunication function is called if

previously selected shutdown target.

Manager Module port interface.

changed on one LIN network.

NM\_BUSNM\_LOCALNM (e.g.

channel is configured as CAN).

and COMM\_FULL\_COMMUNICATION.

due to a ComM communication inhibition.

channels) for changing from

for the corresponding channel.

Communication Mode.

Internally mode

chapter 10.2.2)

Manager.

EcuM\_GoDownHaltPoll EcuM.h Instructs the ECU State Manager module to go into

EcuM\_SelectShutdownTarget EcuM.h EcuM\_SelectShutdownTarget selects the shutdown target.

Switch.

KeySlotOnlyMode.

offline or online.

EcuM\_SetState EcuM.h Function called by BswM to notify about State

FrSm\_SetEcuPassive FrSm.h This API function can be used to set all FlexRay

J1939Dcm\_SetState J1939Dcm.h Changes the communication state of J1939Dcm to

J1939Rm\_SetState J1939Rm.h Changes the communication state of J1939Rm to

LinSM\_ScheduleRequest LinSM.h The upper layer requests a schedule table to be

Nm\_DisableCommunication Nm.h Disables the NM PDU transmission ability.

FrSm\_AllSlots FrSm.h This API function can be used to leave the

shutdown.

ComM\_PreventWakeUp ComM.h Changes the inhibition status COMM\_NO\_WAKEUP

ComM\_ReadInhibitCounter ComM.h This function returns the amount of rejected

ComM\_ResetInhibitCounter ComM.h This function resets the Inhibited

Det\_ReportError Det.h Service to report development errors. EcuM\_AL\_DriverInitBswM\_<x> EcuM.h This callback shall provide BSW module

ComM\_RequestComMode ComM.h Requesting of a Communication Mode by a user. Note:

ComM\_SetECUGroupClassification ComM.h Changes the ECU Group Classification status (see

ControlIdle Os.h This API allows the caller to select the idle mode

69 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

NM\_BUSNM\_LOCALNM. (e.g.

channel is configured as CAN).

For that purpose <BusNm>\_EnableCommunication shall be called in case NmBusType is not set to

CanNm\_EnableCommunication function is called if

Nm\_EnableCommunication Nm.h Enables the NM PDU transmission ability.

This chapter defines the AUTOSAR Interfaces of the Basic Software Mode Manager Service (BswM). The definitions in this section are interpreted to be in ARPackage

{ecuc(BswM/BswMConfig/BswMArbitration/BswMModeRequestPort/

BswMSwcModeNotificationModeDeclarationGroupPrototypeRef)}.parent

ArbName = {ecuc(BswM/BswMConfig/BswMArbitration.SHORT-NAME)}

BswMModeRequestSource/BswMSwcModeNotification.SHORT-NAME)}

If the BswMDevErrorDetect switch is enabled, BswM\_modeNotificationPort shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the notification and report the error to the Default Error Tracer with the error

ModeName = {ecuc(BswM/BswMConfig/BswMArbitration/BswMModeRequestPort/

BswMModeRequestSource/BswMSwcModeNotification.

⌋ (SRS\_BSW\_00384)

<span id="page-69-0"></span>**8.7 Service Interfaces**

<span id="page-69-1"></span>**8.7.1 Scope of this Chapter**

<span id="page-69-2"></span>AUTOSAR/Services/BswM.

**[SWS\_BswM\_00200]** ⌈

Kind RequiredPort

⌋ (SRS\_ModeMgm\_09180)

[SWS\_BswM\_00266] ⌈

**[SWS\_BswM\_00201]** ⌈

Kind RequiredPort

**8.7.2.1 BswM\_modeNotificationPort**

Name modeNotificationPort\_{ArbName}\_{ModeName}

code BSWM\_E\_UNINIT⌋ (SRS\_BSW\_00406)

Name modeRequestPort\_{ArbName}\_{ReqName}

**8.7.2.2 BswM\_modeRequestPort**

**8.7.2 Ports**

Interface-Ref

Variation

Description --

70 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

Interface- {ecuc(BswM/BswMConfig/BswMArbitration/BswMModeRequestPort.

Ref BswMModeRequestSource.BswMSwcModeRequest.

Name modeSwitchPort\_{ModConName}\_{SwitchName}

BswMModeSwitchInterfaceRef)}

SHORT-NAME)}

SHORT-NAME)}

<span id="page-70-1"></span>**8.8.1 <BswMUserCalloutFunction>**

)

*Sync/Async:* configuration dependent *Reentrancy:* configuration dependent

None

*Parameters (in):* - --

*Service name:* <BswMUserCalloutFunction>

*Syntax:* void <BswMUserCalloutFunction>(

*Available via:* not applicable, see ECUC\_BswM\_00954

implementation\_specific -

⌋ (SRS\_ModeMgm\_09179)

**[SWS\_BswM\_00202]** ⌈

Kind ProvidedPort

⌋ (SRS\_ModeMgm\_09182)

<span id="page-70-0"></span>**8.8 Callout Definitions**

**[SWS\_BswM\_00270]** ⌈

*Service ID[hex]:* 0x25

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

**8.7.2.3 BswM\_modeSwitchPort**

Description --

Variation

Interface-Ref

Variation

Description --

BswMSwcModeRequestVariableDataPrototypeRef)}.parent

ArbName = {ecuc(BswM/BswMConfig/BswMArbitration.SHORT-NAME)}

{ecuc(BswM/BswMConfig/BswMModeControl/BswMSwitchPort.

ReqName = {ecuc(BswM/BswMConfig/BswMArbitration/BswMModeRequestPort.

ModConName = {ecuc(BswM/BswMConfig/BswMModeControl.SHORT-NAME)} SwitchName = {ecuc(BswM/BswMConfig/BswMModeControl/BswMSwitchPort.

71 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description:* Function called by the BswM when a BswMUserCallout is executed. The function

configuration parameter. Any return values are ignored by the BswM.

name and all function parameters are defined by the BswMUserCalloutFunction

«module» BswM

BSW Task (OS task or cyclic call)

Rte\_Read\_<p>\_<o>(Rte\_Instance, void) :Std\_ReturnType

Rte\_Switch\_<p>\_<o>(Std\_ReturnType, Rte\_Instance,

BswM\_MainFunction()

<span id="page-71-0"></span>**9 Sequence diagrams**

Rte\_Write\_<p>\_<o>(Std\_ReturnType, Rte\_Instance, void)

<span id="page-71-2"></span>Rte\_Feedback\_<p>\_<o>()

«SW-C» SWC

<span id="page-71-1"></span>**9.1 Deferred operation of BswM**

«module» Rte

loop cyclic task of BswM

Rte\_ModeType\_<M>)

72 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

ModeArbitration() BswActions()

«module» BSW Modules

«module» BswM

ModeArbitration()

BSW\_Actions()

During immediate operation the request from the SWC (data receive event) triggers the mode arbitration

runnable in the BswM.

ModeArbitrationRunnable()

Rte\_Switch\_<p>\_<o>(Std\_ReturnType, Rte\_Instance,

<span id="page-72-0"></span>**9.2 Immediate operation of BswM**

«module» Rte

Rte\_ModeType\_<M>)

«SW-C» SWC

Rte\_Instance, void)

Rte\_Write\_<p>\_<o>(Std\_ReturnType,

73 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

«module» BSW Modules

<span id="page-73-0"></span>**10 Configuration specification**

For details, refer to the related chapter in SWS\_BSWGeneral.

<span id="page-73-1"></span>**10.1How to read this chapter**

74 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

This container contains the configuration parameters and sub containers of the AUTOSAR BswM module. This container

<span id="page-74-0"></span>**10.2 Containers and configuration parameters**

<span id="page-74-1"></span>BswM\_EcuM\_RequestedState().

*Module Name BswM*

*Post-Build Variant Support* true

BswMConfig 1..\*

*Included Containers* 

<span id="page-74-2"></span>**10.2.2 BswMConfig**

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false

*Post-Build Variant* 

*SWS Item* **ECUC\_BswM\_01063 :** 

*SWS Item* **ECUC\_BswM\_00895 :** 

*SWS Item* **ECUC\_BswM\_00984 :**  *Name* BswMPartitionRef *Parent Container* BswMConfig

*Type* Reference to [ EcucPartition ]

*Container Name* BswMConfig

*Container Name Multiplicity Scope / Dependency* 

**10.2.1 BswM**

The following chapters summarize all configuration parameters. More detailed

BswMAvailableActions, a naming convention is used to map certain configuration parameter enumeration values with the underlying function parameter value used in

enumeration label is the same as the mapped function parameter enumeration label, but prefixed with "BSWM\_". For example: the BswMEcuMRUNRequestProtocolPort

the implementation. In this naming convention, the configuration parameter

value BSWM\_ECUM\_STATE\_APP\_POST\_RUN corresponds to the value of ECUM\_STATE\_APP\_POST\_RUN for the CurrentStatus parameter of function

*Module Description* Configuration of the BswM (Basic SW Mode Manager) module.

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

exists once per partition.

BswMGeneral 1 General configuration parameters of the Basic SW Mode Manager.

descriptions of the parameters are found in Chapters [7](#page-24-0) and Chapter [8.](#page-44-0)

Note for implementers: For some BswMModeRequestSources and

75 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description* This references the partition the BswM shall run inside.

*Description* This container contains the configuration parameters and sub containers of

the AUTOSAR BswM module. This container exists once per partition.

This container includes all configuration sub-containers and parameters related to the mode arbitration functionality of the

This container includes all configuration sub-containers and parameters related to the mode control functionality of the

Each instance of this container defines an event which can be sent to the BswM. Basic Software Modules may send these events to the BswM by calling the corresponding BswM C-API

This container describes the logical expressions that can be used for the mode arbitration. The logical expressions are built

Each argument can either be a mode condition or a subexpression to allow definition of more complex logical

There may be an unlimited number of arguments in each

Note that the order of evaluation of the expressions is not

Each instance of this container defines a mode request

There are different types of mode requests:

1. Mode requests from the SW-C:s

This container describes the BswM mode conditions that can be used either by itself to form a rule or as a part of a logical

interface that is used to requests or indicate modes from/to the BswM. These interfaces are implemented as ports or as ordinary C-functions based upon if the request is made by an

(for example: BswM\_ComM\_InitiateReset()).

of a set of arguments and a logical operator.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

BswM. BswMDataTypeMappingSets 0..1 Collection of references to DataTypeMappingSet.

BswM.

*Description* This container includes all configuration sub-containers and parameters

expressions.

defined.

expression.

logical expression.

related to the mode arbitration functionality of the BswM.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

BswMArbitration 1

BswMModeControl 1

<span id="page-75-0"></span>**10.2.3 BswMArbitration**

*Configuration Parameters* 

BswMEventRequestPort 0..\*

BswMLogicalExpression 0..\*

BswMModeCondition 0..\*

BswMModeRequestPort 0..\*

*Included Containers* 

*SWS Item* **ECUC\_BswM\_00801 :**  *Container Name* BswMArbitration

*Container Name Multiplicity Scope / Dependency* 

*Multiplicity Configuration* 

*Included Containers* 

*Class* 

76 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

SW-C or a BSW module.

2. Mode Requests from other BSW modules such as the DCM. 3. State/mode indications from the RTE or other BSW modules

Note that the BswM treats all request and indications in the

Each instance of this container describes a BswM arbitration rule. The rule either consists of a simple mode condition or a more complex logical expression. This container also

references the action lists that shall be invoked when the rule

This container describes the logical expressions that can be used for the mode arbitration. The logical expressions are built of a set of arguments

Each argument can either be a mode condition or a sub-expression to

*Pre-compile time* X VARIANT-PRE-COMPILE, VARIANT-

LINK-TIME, VARIANT-POST-BUILD

There may be an unlimited number of arguments in each logical

Note that the order of evaluation of the expressions is not defined.

such as the bus specific State Managers.

exact same way.

is evaluated to True or False.

allow definition of more complex logical expressions.

BswMRule 0..\*

<span id="page-76-0"></span>**10.2.4 BswMLogicalExpression**

*Description* 

*Class* 

*Post-Build Variant* 

*Multiplicity* false

*SWS Item* **ECUC\_BswM\_00814 :**  *Name* BswMLogicalOperator *Parent Container* BswMLogicalExpression

effect.

*Type* EcucEnumerationParamDef

*Range* BSWM\_AND --

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Class* 

*SWS Item* **ECUC\_BswM\_00808 :**  *Container Name* BswMLogicalExpression

and a logical operator.

*Link time* -- *Post-build time* --

BSWM\_NAND -- BSWM\_NOT -- BSWM\_OR -- BSWM\_XOR --

*Description* This parameter specifies the logical operator to be used in the logical expression. If

the logical operator is set to something other than BSWM\_NOT, and the expression only consists of a single condition, then this parameter will have no

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

POST-BUILD

expression.

77 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

POST-BUILD

*Post-build time* --

*Post-build time* --

*Description* This is a choice reference either to a mode condition or a sub-expression.

BSWM\_NOT only one operand is supported.

*Type* Choice reference to [ BswMLogicalExpression , BswMModeCondition ]

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

The BswM shall reject configurations where a BswMLogicalExpression has a

The BswM shall reject configurations where a BswMLogicalExpression has a

BswMLogicalOperator equal to BSWM\_NOT and its number of BswMArgumentRefs

The BswM shall implement BSWM\_XOR to evaluate to TRUE if an odd number of its arguments is TRUE, and evaluate to FALSE if an even number of its arguments is

BswMLogicalOperator equal to BSWM\_NAND and its number of

BswMArgumentRefs is not two.⌋ (SRS\_BSW\_00167)

BSWM\_NAND only two operands are supported.

scope: local

*SWS Item* **ECUC\_BswM\_00820 :**  *Name* BswMArgumentRef *Parent Container* BswMLogicalExpression

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

[SWS\_BswM\_00242] ⌈

[SWS\_BswM\_00243] ⌈

[SWS\_BswM\_00244] ⌈

[SWS\_BswM\_00245] ⌈

(SRS\_ModeMgm\_09180)

is not one.⌋ (SRS\_BSW\_00167)

TRUE.⌋ (SRS\_ModeMgm\_09180)

*Post-Build Variant* 

*Class* 

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

In case the BswMLogicalExpression.BswMLogicalOperator equals

In case the BswMLogicalExpression.BswMLogicalOperator equals

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Value* 

*Class* 

*Scope / Dependency* 

*Configuration* 

78 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

The BswM shall implement BSWM\_AND to evaluate to TRUE if all of its arguments

are TRUE, and evaluate to FALSE if at least one of its arguments is FALSE.⌋

[SWS\_BswM\_00246] ⌈

[SWS\_BswM\_00247] ⌈

(SRS\_ModeMgm\_09180)

[SWS\_BswM\_00248] ⌈

<span id="page-78-0"></span>**10.2.5 BswMModeCondition**

*Multiplicity* false

*SWS Item* **ECUC\_BswM\_00815 :**  *Name* BswMConditionType *Parent Container* BswMModeCondition

*Type* EcucEnumerationParamDef

the mode condition.

being set or cleared (not-set).

*Range* BSWM\_EQUALS --

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_BswM\_00807 :**  *Container Name* BswMModeCondition

FALSE.⌋ (SRS\_ModeMgm\_09180)

The BswM shall implement BSWM\_NAND to evaluate to FALSE if all of its arguments are TRUE, and evaluate to TRUE if at least one of its arguments is

are FALSE, and evaluate to TRUE if at least one of its arguments is TRUE.⌋

The BswM shall implement BSWM\_OR to evaluate to FALSE if all of its arguments

The BswM shall implement BSWM\_NOT to evaluate to FALSE if its argument is TRUE, and evaluate to TRUE if its argument is FALSE.⌋ (SRS\_ModeMgm\_09180)

*Description* This container describes the BswM mode conditions that can be used

*Description* This parameter specifies what kind of comparison that is made for the evaluation of

For BSWM\_EVENT\_IS\_SET and BSWM\_EVENT\_IS\_CLEARED, the

*Link time* -- *Post-build time* --

BswMConditionValue for equality or not-equality.

BSWM\_EQUALS\_NOT -- BSWM\_EVENT\_IS\_CLEARED -- BSWM\_EVENT\_IS\_SET --

either by itself to form a rule or as a part of a logical expression.

For BSWM\_EQUALS and BSWM\_EQUALS\_NOT, the BswMModeRequestPort port referenced by BswMConditionMode is compared with the value configured in

BswMEventRequestPort port referenced by BswMConditionMode is checked for

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

*Pre-compile time* X VARIANT-PRE-COMPILE, VARIANT-

LINK-TIME, VARIANT-POST-BUILD

79 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

> This container holds the parameters and references necessary to identify the mode type and the value that the mode request

*Class* VARIANT-POST-BUILD *Post-build time* --

*Description* This parameter references either a mode request port or an event request

*Type* Choice reference to [ BswMEventRequestPort , BswMModeRequestPort ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

is compared to.

[SWS\_BswM\_00256] Configuration constraint for mode request comparisons and

BSWM\_EQUALS or BSWM\_EQUALS\_NOT are configured in conjunction with a BswMEventRequestPort port referenced by the BswMConditionMode. The BswM shall reject configurations where BswMConditionType BSWM\_EVENT\_IS\_SET or

⌈ The BswM shall reject configurations where BswMConditionType

BSWM\_EVENT\_IS\_CLEARED are configured in conjunction with a BswMModeRequestPort port referenced by the BswMConditionMode.⌋

*Scope / Dependency*  scope: local

*SWS Item* **ECUC\_BswM\_00821 :**  *Name* BswMConditionMode *Parent Container* BswMModeCondition

*Multiplicity* 1

*Included Containers* 

event request checking

**10.2.6 BswMConditionValue**

BswMBswMode 0..1

BswMModeDeclaration 0..1

*Container Choices* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

BswMConditionValue 0..1

port.

*Container Name Multiplicity Scope / Dependency* 

<span id="page-79-0"></span>(SRS\_BSW\_00167, SRS\_ModeMgm\_09177)

*SWS Item* **ECUC\_BswM\_00816 :**  *Choice container Name* BswMConditionValue

*Container Name Multiplicity Scope / Dependency* 

80 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

Declaration is used.

*Description* This container holds the parameters and references necessary to identify

the mode type and the value that the mode request is compared to.

This container defines the value and type of a mode in the BSW. The mode value is defined by configuring either BswMBswRequestedMode or BswMCompuScaleModeValue.

When the mode corresponds to a mode request or mode indication interface the mode is defined by a mode declaration. The mode declarations are defined in the SW-C Template and

hence a foreign reference to the corresponding Mode

This container defines the value and type of a mode in the BSW. The mode value is defined by configuring either BswMBswRequestedMode or

mode/state that can be requested/indicated by the BSW modules.

0..1 This container contains parameters used to define a mode

When the mode corresponds to a mode request or mode indication interface the mode is defined by a mode declaration. The mode declarations are defined in the SW-C Template and hence a foreign

reference to the corresponding Mode Declaration is used.

BswMCompuScaleModeValue.

*Description* This parameter contains the symbolic name (as a string) of a certain

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

value.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

<span id="page-80-0"></span>**10.2.7 BswMBswMode**

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

BswMCompuScaleModeValu

*Configuration Parameters* 

<span id="page-80-1"></span>**10.2.8 BswMModeDeclaration**

*SWS Item* **ECUC\_BswM\_00868 :**  *Container Name* BswMModeDeclaration

*SWS Item* **ECUC\_BswM\_00864 :** 

*Class* 

e

*Description* 

*Description* 

*SWS Item* **ECUC\_BswM\_00869 :**  *Container Name* BswMBswMode

*SWS Item* **ECUC\_BswM\_00866 :**  *Name* BswMBswRequestedMode

*Type* EcucStringParamDef

*Parent Container* BswMBswMode

81 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Each instance of this container defines an event which can be sent to the BswM. Basic Software Modules may send these events to the BswM by

*Pre-compile time* X VARIANT-PRE-COMPILE, VARIANT-

LINK-TIME, VARIANT-POST-BUILD

POST-BUILD

calling the corresponding BswM C-API (for example:

*Name* BswMModeValueRef *Parent Container* BswMModeDeclaration

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Class* 

*Post-Build Variant* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-81-0"></span>**10.2.9 BswMEventRequestPort**

*Multiplicity* false

*SWS Item* **ECUC\_BswM\_01056 :** 

*Parent Container* BswMEventRequestPort

*Type* EcucEnumerationParamDef

scope: local

*Container Name Multiplicity Scope / Dependency* 

*Range* BSWM\_DEFERRED --

*Name* BswMEventRequestProcessing

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Included Containers* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_BswM\_01052 :**  *Container Name* BswMEventRequestPort

*Description* This is a foreign reference to the Mode Declaration used for the mode requests corresponding to this condition.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

BswM\_ComM\_InitiateReset()).

*Link time* -- *Post-build time* --

*Description* This parameter defines if the processing of the mode arbitration shall be done

processing of the main function of BswM.

BSWM\_IMMEDIATE --

*Post-build time* --

immediately when an event request is received or if it shall be deferred to the

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

*Type* Foreign reference to [ MODE-DECLARATION ]

82 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

request. The sender of the event can be another BSW Module,

This choice container specifies the source of the event

Each instance of this container defines a mode request interface that is used to requests or indicate modes from/to the BswM. These interfaces are implemented as ports or as ordinary C-functions based upon if the

3. State/mode indications from the RTE or other BSW modules such as the

Note that the BswM treats all request and indications in the exact same

*Pre-compile time* X VARIANT-PRE-COMPILE, VARIANT-

LINK-TIME, VARIANT-POST-BUILD

POST-BUILD

This container defines the initial mode value that is used by BswM for the corresponding mode request after initialization.

The initial mode value is defined by configuring either BswMBswModeInitValue or BswMCompuScaleModeValue.

2. Mode Requests from other BSW modules such as the DCM.

such as ComM.

request is made by an SW-C or a BSW module. There are different types of mode requests:

1. Mode requests from the SW-C:s

bus specific State Managers.

*Link time* -- *Post-build time* --

*Description* This parameter defines if the processing of the mode arbitration shall be done

processing of the main function of BswM.

BSWM\_IMMEDIATE --

*Post-build time* --

immediately when a mode request is received or if it shall be deferred to the

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

BswMEventRequestSource 1

*Description* 

*Class* 

*Post-Build Variant* 

*Multiplicity* false

*SWS Item* **ECUC\_BswM\_00822 :**  *Name* BswMRequestProcessing *Parent Container* BswMModeRequestPort

*Type* EcucEnumerationParamDef

scope: local

*Container Name Multiplicity Scope / Dependency* 

*Range* BSWM\_DEFERRED --

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Included Containers* 

BswMModeInitValue 0..1

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

<span id="page-82-0"></span>**10.2.10 BswMModeRequestPort**

*SWS Item* **ECUC\_BswM\_00805 :**  *Container Name* BswMModeRequestPort

way.

83 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

This container is optional.

This choice container specifies the source of the mode request or state/mode indication. The requester of a mode can be both SW-C:s and other BSW Modules, such as the bus specific

This container defines the initial mode value that is used by BswM for the corresponding mode request after initialization. The initial mode value is

0..1 This container contains parameters used to define a mode

defined by configuring either BswMBswModeInitValue or BswMCompuScaleModeValue. This container is optional.

*Description* This parameter defines the initial mode value that is used by BswM for the corresponding mode request after initialization.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

value.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

<span id="page-83-1"></span>**10.2.12 BswMCompuScaleModeValue**

*SWS Item* **ECUC\_BswM\_01039 :** 

*Container Name* BswMCompuScaleModeValue

State Managers.

BswMModeRequestSource 1

<span id="page-83-0"></span>**10.2.11 BswMModeInitValue**

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

BswMCompuScaleModeValu

*Configuration Parameters* 

*Class* 

e

*SWS Item* **ECUC\_BswM\_00928 :**  *Container Name* BswMModeInitValue

*SWS Item* **ECUC\_BswM\_00932 :**  *Name* BswMBswModeInitValue *Parent Container* BswMModeInitValue

*Type* EcucStringParamDef

84 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description* This container contains parameters used to define a mode value.

defined within the referenced CompuMethod (BswMCompuMethodRef). The interval value of the corresponding CompuScale shall be used as the

*Description* The value of this parameter shall match the VT member of a CompuConst

mode request value.

*Value Configuration Class Pre-compile time* X All Variants

*Type* Foreign reference to [ COMPU-METHOD ]

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

by the foreign reference of BswMCompuMethodRef shall be TEXTTABLE.⌋

*Description* This is a foreign reference to the CompuMethod used for mode requests.

[SWS\_BswM\_CONSTR\_00002] ⌈ The value of CompuMethod.category referenced

*Description* This choice container specifies the source of the event request. The

BswMComMInitiateReset 0..1 This is an indication from the ComM to signal a

0..1

shutdown.

sender of the event can be another BSW Module, such as ComM.

This is a request to update application data from the

parameters since there are no further configuration

DCM. This container does not contain any

*SWS Item* **ECUC\_BswM\_01041 :**  *Name* BswMCompuConstText *Parent Container* BswMCompuScaleModeValue

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_BswM\_01040 :**  *Name* BswMCompuMethodRef *Parent Container* BswMCompuScaleModeValue

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

<span id="page-84-0"></span>(SRS\_BSW\_00167)

*Container Choices* 

n

BswMDcmApplicationUpdatedIndicatio

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

**10.2.13 BswMEventRequestSource**

*SWS Item* **ECUC\_BswM\_01053 :**  *Choice container Name* BswMEventRequestSource

85 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

the partition containing mode users of the referenced PPort was restarted by the RTE. Because the Mode Machine Instance holding the current mode can reside on that terminated partition,

the Mode Manager has to be informed about

This is a notification that an error occurred because

This is a notification that an error occured because the partition containing the BswM was restarted by the RTE. The Mode Users may lie in another (still running) partition. So the BswM has to be informed that the start of its partition is no normal startup but a restart of a single partition. This information can be used inside the Rules. This notification has to be used by the Restart Task of the particular partition.

This is a Partition Reset request from from the

BswM\_WdgM\_RequestPartitionReset API.

needed for this type of request.

the loss of this partition.

WdgM. This port

This choice container specifies the source of the mode request or

other BSW Modules, such as the bus specific State Managers.

BswMBswModeNotification 0..1 This is a mode request source emanating from

BswMCanSMIndication 0..1 This is an indication of the current state of the

BswMCanSMIcomIndication 0..1 This is an indication from CanSM of the

BswMDcmComModeRequest 0..1 The source of the mode request is the

state/mode indication. The requester of a mode can be both SW-C:s and

another BSW Module.

CAN State Manager.

Communication Manager.

Communication Manager.

for this type of request.

RUN Request Protocol.

configuration Id of the Icom configuration

This is a request of the current communication mode of a Partial Network Cluster in the

This is a notification of the current operation mode of the ECU State Manager. This container does not contain any parameters since there are no further configuration needed

This is an indication of the current communication mode of a channel in the

Diagnostic Communication Manager.

ECU State Manager wakeup source.

corresponds to a call of the

BswMNmCarWakeUpIndication 0..1 This is an indication of a CarWakeup from the Nm.

BswMModeSwitchErrorEvent 0..1

BswMPartitionRestarted 0..1

BswMWdgMRequestPartitionReset 0..1

<span id="page-85-0"></span>**10.2.14 BswMModeRequestSource**

*Description* 

*Container Choices* 

*SWS Item* **ECUC\_BswM\_00856 :**  *Choice container Name* BswMModeRequestSource

BswMComMIndication 0..1

BswMComMPncRequest 0..1

BswMEcuMIndication 0..1

*Container Name Multiplicity Scope / Dependency* 

86 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

BswMEcuMWakeupSource 0..1 This is a notification of the current state of an

BswMEcuMRUNRequestIndication 0..1 This is an indication of the current State of the

has changed.

managers).

LIN State Manager.

Ethernet State Manager.

FlexRay State Manager.

BswMEthSMIndication 0..1 This is an indication of the current state of the

BswMFrSMIndication 0..1 This is an indication of the current state of the

BswMJ1939DcmBroadcastStatus 0..1 This is a notification of the desired broadcast

BswMJ1939NmIndication 0..1 This is an indication of the current state of the

BswMLinSMIndication 0..1 This is an indication of the current state of the

BswMLinScheduleIndication 0..1 This is an indication of the currently active LIN

This is an indication from the EthIf if the link state of a Ethernet interface switch port group

This mode request originates from a requester that is not among the list of standardized mode

requesters (i.e. the different resource

status per network, triggered via DM13.

Schedule Table for a specific LIN Interface.

This is a LinTp mode request from the LinIf. This port corresponds to a call of the BswM\_LinTp\_RequestMode API.

Indicates the current status of the multiblock job. The job is identified via BswMNvmService. Possible values for this indication are the possible values of NvM\_RequestResultType.

Via this Mode Request Source the NvM indicates the current status of the specified

block. Possible Values are: NvM\_RequestResultType

NVM\_REQ\_INTEGRITY\_FAILED NVM\_REQ\_BLOCK\_SKIPPED NVM\_REQ\_NV\_INVALIDATED NVM\_REQ\_CANCELED

NVM\_REQ\_REDUNDANCY\_FAILED NVM\_REQ\_RESTORED\_FROM\_ROM

current state of the Client Service

status of the EventHandler (requested/released).

status of the EventHandler (requested/released).

with a RTE switch interface.

Used by Service Discovery module to indicate

Used by Service Discovery to indicate current

Used by Service Discovery to indicate current

This is a timer which can be used for time dependent rules. This mode request port can be in one of three modes (depending on the

BSWM\_TIMER\_STOPPED (intial) (The

NVM\_REQ\_OK NVM\_REQ\_NOT\_OK NVM\_REQ\_PENDING

(available/down).

Component.

state of the timer):

J1939 network management module.

BswMEthIfPortGroupLinkStateChg 0..1

BswMGenericRequest 0..1

BswMLinTpModeRequest 0..1

BswMNvMJobModeIndication 0..1

BswMNvMRequest 0..1

BswMSdClientServiceCurrentState 0..1

BswMSdEventHandlerCurrentState 0..1

BswMTimer 0..1

BswMSdConsumedEventGroupCurrentStat

e

87 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

0..1

BswMSwcModeNotification 0..1 This is a mode switch notification associated

BswMSwcModeRequest 0..1 The source of the mode request is a SW

has expired)

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

<span id="page-87-0"></span>**10.2.15 BswMBswModeNotification**

*SWS Item* **ECUC\_BswM\_00926 :**  *Container Name* BswMBswModeNotification

*SWS Item* **ECUC\_BswM\_00927 :** 

*Parent Container* BswMBswModeNotification

*Name* BswMBswModeDeclarationGroupPrototypeRef

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-87-1"></span>**10.2.16 BswMCanSMIcomIndication**

*SWS Item* **ECUC\_BswM\_01018 :**  *Container Name* BswMCanSMIcomIndication

*Name* BswMCanSMIcomIndicationSwitchError

*SWS Item* **ECUC\_BswM\_01020 :** 

*Parent Container* BswMCanSMIcomIndication

*Type* EcucEnumerationParamDef

configuration

mode request corresponds to.

*Description* This is a mode request source emanating from another BSW Module.

*Description* This is a foreign reference to the Mode Declaration Group Prototype.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This is an indication from CanSM of the configuration Id of the Icom

*Description* Identifies the type of indications (error or error-free) from the CanSM which this

*Range* BSWM\_ICOM\_SWITCH\_E\_FAILED For error indications

*Type* Foreign reference to [ MODE-DECLARATION-GROUP-PROTOTYPE ]

88 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

BSWM\_ICOM\_SWITCH\_E\_OK For error-free indications

AUTOSAR CP Release 4.4.0

timer has been stopped by an action) BSWM\_TIMER\_STARTED (The timer has been started by an action) BSWM\_TIMER\_EXPIRED (The timer

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

> *Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

> *Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Post-build time* --

*Description* This is a reference to the CAN channel handle that the mode request

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This is an indication of the current state of the CAN State Manager.

*Description* This is a reference to the CAN channel handle that the mode request

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

corresponds to.

*Type* Symbolic name reference to [ ComMChannel ]

corresponds to.

*Type* Symbolic name reference to [ ComMChannel ]

*Value* 

*Class* 

*Scope / Dependency* 

*Configuration* 

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-88-0"></span>**10.2.17 BswMCanSMIndication**

*SWS Item* **ECUC\_BswM\_00857 :**  *Container Name* BswMCanSMIndication

*SWS Item* **ECUC\_BswM\_00870 :**  *Name* BswMCanSMChannelRef *Parent Container* BswMCanSMIndication

scope: local

*SWS Item* **ECUC\_BswM\_01019 :**  *Name* BswMCanSMChannelRef *Parent Container* BswMCanSMIcomIndication

89 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

*Description* This is an indication of the current communication mode of a channel in the

*Description* This is a reference to the Communication Manager channel handle that the

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Communication Manager.

indication corresponds to.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This is an indication from the ComM to signal a shutdown.

*Type* Symbolic name reference to [ ComMChannel ]

<span id="page-89-0"></span>**10.2.18 BswMComMIndication**

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-89-1"></span>**10.2.19 BswMComMInitiateReset**

<span id="page-89-2"></span>**10.2.20 BswMComMPncRequest**

*SWS Item* **ECUC\_BswM\_00922 :**  *Container Name* BswMComMPncRequest

*SWS Item* **ECUC\_BswM\_00924 :**  *Name* BswMComMPncRef *Parent Container* BswMComMPncRequest

*SWS Item* **ECUC\_BswM\_01014 :**  *Container Name* BswMComMInitiateReset

*SWS Item* **ECUC\_BswM\_00880 :**  *Container Name* BswMComMIndication

*SWS Item* **ECUC\_BswM\_00883 :**  *Name* BswMComMChannelRef *Parent Container* BswMComMIndication

90 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description* This is a reference to the Communication Manager PNC handle of the

Partial Network Cluster that the request corresponds to.

*Description* This is a request of the current communication mode of a Partial Network Cluster in the Communication Manager.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This is a request to update application data from the DCM. This container does not contain any parameters since there are no further configuration

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Type* Symbolic name reference to [ ComMPnc ]

<span id="page-90-0"></span>**10.2.21 BswMDcmApplicationUpdatedIndication**

*Container Name* BswMDcmApplicationUpdatedIndication

*SWS Item* **ECUC\_BswM\_00925 :** 

<span id="page-90-1"></span>**10.2.22 BswMDcmComModeRequest**

*SWS Item* **ECUC\_BswM\_00863 :**  *Container Name* BswMDcmComModeRequest

*SWS Item* **ECUC\_BswM\_00969 :**  *Name* BswMDcmComMChannelRef *Parent Container* BswMDcmComModeRequest

Manager.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

needed for this type of request.

*Description* The source of the mode request is the Diagnostic Communication

indication corresponds to.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Type* Symbolic name reference to [ ComMChannel ]

*Description* This is a reference from DcmModeRequest to the ComM channel that the

*Post-Build Variant Value* false

*No Included Containers* 

*Configuration Parameters* 

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*No Included Containers* 

*Description* 

*Scope / Dependency* scope: local

91 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

EcuM.

VARIANT-POST-BUILD

This is a notification of the current operation mode of the ECU State Manager. This container does not contain any parameters since there are

no further configuration needed for this type of request.

*Description* This is an indication of the current State of the RUN Request Protocol.

*Range* BSWM\_ECUM\_STATE\_APP\_POST\_RUN Port for POST\_RUN State of

*Post-build time* --

BSWM\_ECUM\_STATE\_APP\_RUN Port for RUN State of EcuM.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

*Description* Identifies the EcuM State which is related to the mode request.

<span id="page-91-0"></span>**10.2.23 BswMEcuMIndication**

*Description* 

*Configuration Parameters* 

*Configuration Parameters* 

*Multiplicity* 1

*Variant Value* false

*No Included Containers* 

*Configuration Parameters* 

*Post-Build* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*No Included Containers* 

*SWS Item* **ECUC\_BswM\_00879 :**  *Container Name* BswMEcuMIndication

<span id="page-91-1"></span>**10.2.24 BswMEcuMRUNRequestIndication**

*Container Name* BswMEcuMRUNRequestIndication

*SWS Item* **ECUC\_BswM\_01043 :** 

*Name* BswMEcuMRUNRequestProtocolPort *Parent Container* BswMEcuMRUNRequestIndication

*SWS Item* **ECUC\_BswM\_01042 :** 

*Type* EcucEnumerationParamDef

scope: local

<span id="page-91-2"></span>**10.2.25 BswMEcuMWakeupSource**

*SWS Item* **ECUC\_BswM\_00904 :**  *Container Name* BswMEcuMWakeupSource

*SWS Item* **ECUC\_BswM\_00905 :**  *Name* BswMEcuMWakeupSrcRef *Parent Container* BswMEcuMWakeupSource

source.

92 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description* This is a notification of the current state of an ECU State Manager wakeup

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Description* This is a reference to the ECU State Manager Wakeup Source that the

*Description* This is an indication from the EthIf if the link state of a Ethernet interface

*Description* This is a reference to the Ethernet Interface Switch Port Group that the

switch port group has changed.

indication corresponds to.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Type* Symbolic name reference to [ EthIfSwitchPortGroup ]

indication corresponds to.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Type* Symbolic name reference to [ EcuMWakeupSource ]

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-92-1"></span>**10.2.27 BswMEthSMIndication**

*SWS Item* **ECUC\_BswM\_00860 :**  *Container Name* BswMEthSMIndication

*SWS Item* **ECUC\_BswM\_00873 :**  *Name* BswMEthSMChannelRef *Parent Container* BswMEthSMIndication

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-92-0"></span>**10.2.26 BswMEthIfPortGroupLinkStateChg**

*Container Name* BswMEthIfPortGroupLinkStateChg

*SWS Item* **ECUC\_BswM\_01066 :** 

*SWS Item* **ECUC\_BswM\_01067 :** 

*Name* BswMEthIfSwitchPortGroupRef *Parent Container* BswMEthIfPortGroupLinkStateChg

93 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description* This is an indication of the current state of the Ethernet State Manager.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

standardized mode requesters (i.e. the different resource managers).

*Description* This is a reference to the Ethernet channel handle that the mode request

corresponds to.

*Type* Symbolic name reference to [ ComMChannel ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This is an indication of the current state of the FlexRay State Manager.

*Description* This is a reference to the FlexRay Cluster handle that the mode request

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-93-1"></span>**10.2.29 BswMGenericRequest**

*SWS Item* **ECUC\_BswM\_00861 :**  *Container Name* BswMGenericRequest

*SWS Item* **ECUC\_BswM\_00874 :**  *Name* BswMModeRequesterId *Parent Container* BswMGenericRequest

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-93-0"></span>**10.2.28 BswMFrSMIndication**

*SWS Item* **ECUC\_BswM\_00858 :**  *Container Name* BswMFrSMIndication

*SWS Item* **ECUC\_BswM\_00872 :**  *Name* BswMFrSMChannelRef *Parent Container* BswMFrSMIndication

corresponds to.

*Type* Symbolic name reference to [ ComMChannel ]

94 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description* This mode request originates from a requester that is not among the list of

*Description* This parameters identifies the different users of the generic mode request

*Description* This is a notification of the desired broadcast status per network, triggered

*Description* Reference to the communication channel which is affected by this mode

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

Since NetworkMask (in the BswM\_J1939DcmBroadcastStatus API) is 16 bits wide, the BswM shall reject configurations where the ComMChannel.ComMChannelId referenced by a BswMJ1939DcmBroadcastStatus.BswMJ1939DcmChannelRef

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

interface.

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

[SWS\_BswM\_00250] ⌈

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-94-1"></span>**10.2.31 BswMJ1939NmIndication**

*SWS Item* **ECUC\_BswM\_00966 :** 

*Range* 0 .. 65535

*Scope / Dependency* scope: local

<span id="page-94-0"></span>**10.2.30 BswMJ1939DcmBroadcastStatus**

*Container Name* BswMJ1939DcmBroadcastStatus

via DM13.

request.

parameter is greater than 15.⌋ ( SRS\_ModeMgm\_09228)

*Type* Symbolic name reference to [ ComMChannel ]

*SWS Item* **ECUC\_BswM\_00985 :** 

*SWS Item* **ECUC\_BswM\_00988 :**  *Name* BswMJ1939DcmChannelRef *Parent Container* BswMJ1939DcmBroadcastStatus

95 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Description* This is an indication of the current state of the J1939 network management

*Description* This is a reference to the J1939Nm channel handle that the mode request

*Container Name* BswMJ1939NmIndication

*SWS Item* **ECUC\_BswM\_00967 :**  *Name* BswMJ1939NmChannelRef *Parent Container* BswMJ1939NmIndication

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-95-0"></span>**10.2.32 BswMLinSMIndication**

*SWS Item* **ECUC\_BswM\_00859 :**  *Container Name* BswMLinSMIndication

*SWS Item* **ECUC\_BswM\_00871 :**  *Name* BswMLinSMChannelRef *Parent Container* BswMLinSMIndication

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_BswM\_00997 :**  *Name* BswMJ1939NmNodeRef *Parent Container* BswMJ1939NmIndication

module.

corresponds to.

*Type* Symbolic name reference to [ ComMChannel ]

*Type* Symbolic name reference to [ J1939NmNode ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This is an indication of the current state of the LIN State Manager.

*Description* This is a reference to the LIN channel handle that the mode request

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

corresponds to.

*Type* Symbolic name reference to [ ComMChannel ]

*Description* This is a reference to the node that the mode request corresponds to.

96 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Post-build time* --

*Description* This is an indication of the currently active LIN Schedule Table for a

*Description* This is a reference to the LIN Schedule Table handle that the mode

*Description* This is a reference to the LIN channel handle that the mode request

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

specific LIN Interface.

request corresponds to.

*Type* Symbolic name reference to [ LinSMSchedule ]

corresponds to.

*Type* Symbolic name reference to [ ComMChannel ]

*Scope / Dependency* scope: local

<span id="page-96-0"></span>**10.2.33 BswMLinScheduleIndication**

*SWS Item* **ECUC\_BswM\_00885 :**  *Container Name* BswMLinScheduleIndication

*SWS Item* **ECUC\_BswM\_00886 :**  *Name* BswMLinScheduleRef *Parent Container* BswMLinScheduleIndication

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-96-1"></span>**10.2.34 BswMLinTpModeRequest**

*SWS Item* **ECUC\_BswM\_00914 :**  *Container Name* BswMLinTpModeRequest

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_BswM\_01028 :**  *Name* BswMLinSMChannelRef *Parent Container* BswMLinScheduleIndication

97 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description* This is a LinTp mode request from the LinIf. This port corresponds to a call of the BswM\_LinTp\_RequestMode API.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This is a notification that an error occurred because the partition containing mode users of the referenced PPort was restarted by the RTE. Because the Mode Machine Instance holding the current mode can reside on that terminated partition, the Mode Manager has to be informed about

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

[SWS\_BswM\_00259] ⌈

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-97-0"></span>**10.2.35 BswMModeSwitchErrorEvent**

*SWS Item* **ECUC\_BswM\_00990 :**  *Container Name* BswMModeSwitchErrorEvent

*SWS Item* **ECUC\_BswM\_01030 :**  *Name* BswMRteSwitchPortRef *Parent Container* BswMModeSwitchErrorEvent

*SWS Item* **ECUC\_BswM\_00915 :**  *Name* BswMLinTpChannelRef *Parent Container* BswMLinTpModeRequest

*Description* This is a reference to the LIN Interface Channel that the mode

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

request corresponds to.

the loss of this partition.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This is a reference to the BswMSwitchPort.

*Type* Reference to [ BswMSwitchPort ]

*Type* Symbolic name reference to [ ComMChannel ]

98 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

BswMModeSwitchErrorEvent specifies a SwcModeManagerErrorEvent, which the BswM shall create in its SWCD. The ModeDeclarationGroupPrototype which is referenced by the SwcModeManagerErrorEvent.modeGroup shall correspond to the one used by the ModeSwitchInterface which is referenced by the BswMSwitchPort that is configured by the BswMRteSwitchPortRef in BswMModeSwitchErrorEvent.

The BswM shall create an associated runnable which will arbitrate the

*Description* This is an indication of a CarWakeup from the Nm.

*Type* Symbolic name reference to [ ComMChannel ]

*Description* This is a reference to the channel handle that the indication corresponds

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Indicates the current status of the multiblock job. The job is identified via BswMNvmService. Possible values for this indication are the possible

Nvm\_CancelWriteAll

NvM\_FirstInitAll

Nvm\_ReadAll

Nvm\_ValidateAll

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

values of NvM\_RequestResultType.

*Range* NvmCancelWriteAll corresponds to multi block service

*Description* Identifies the Nvm job which is related to the mode request.

SwcModeManagerErrorEvent.⌋ (SRS\_ModeMgm\_09182)

<span id="page-98-0"></span>**10.2.36 BswMNmCarWakeUpIndication**

*Container Name* BswMNmCarWakeUpIndication

*Parent Container* BswMNmCarWakeUpIndication

to.

*SWS Item* **ECUC\_BswM\_01075 :** 

*SWS Item* **ECUC\_BswM\_01049 :**  *Name* BswMNmChannelRef

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Description* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-98-1"></span>**10.2.37 BswMNvMJobModeIndication**

*SWS Item* **ECUC\_BswM\_00956 :**  *Container Name* BswMNvMJobModeIndication

*SWS Item* **ECUC\_BswM\_00957 :**  *Name* BswMNvmService

*Parent Container* BswMNvMJobModeIndication

*Type* EcucEnumerationParamDef

99 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

NvmFirstInitAll corresponds to multi block service

NvmReadAll corresponds to multi block service

NvmValidateAll corresponds to multi block service

POST-BUILD

Nvm\_WriteAll

Via this Mode Request Source the NvM indicates the current status of the

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

NvmWriteAll corresponds to multi block service

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

*Post-build time* --

specified block. Possible Values are:

NVM\_REQ\_INTEGRITY\_FAILED NVM\_REQ\_BLOCK\_SKIPPED NVM\_REQ\_NV\_INVALIDATED NVM\_REQ\_CANCELED

NVM\_REQ\_REDUNDANCY\_FAILED NVM\_REQ\_RESTORED\_FROM\_ROM

*Description* This is a reference to the NvM Block Descriptor that the request

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

NvM\_RequestResultType

NVM\_REQ\_OK NVM\_REQ\_NOT\_OK NVM\_REQ\_PENDING

corresponds to.

*Type* Symbolic name reference to [ NvMBlockDescriptor ]

scope: local

*SWS Item* **ECUC\_BswM\_00890 :**  *Container Name* BswMNvMRequest

*SWS Item* **ECUC\_BswM\_00891 :**  *Name* BswMNvMBlockRef *Parent Container* BswMNvMRequest

*Post-Build Variant Value* false

*No Included Containers* 

<span id="page-99-0"></span>**10.2.38 BswMNvMRequest**

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

100 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

This is a notification that an error occured because the partition containing the BswM was restarted by the RTE. The Mode Users may lie in another (still running) partition. So the BswM has to be informed that the start of its

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

partition is no normal startup but a restart of a single partition. This information can be used inside the Rules. This notification has to be used

by the Restart Task of the particular partition.

*Description* Used by Service Discovery module to indicate current state of the Client

Service (available/down).

*Description* This is a reference to a client service in the Sd module.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Type* Symbolic name reference to [ SdClientService ]

**10.2.41 BswMSdConsumedEventGroupCurrentState**

*Container Name* BswMSdConsumedEventGroupCurrentState

*Parent Container* BswMSdConsumedEventGroupCurrentState

in the Sd module.

*Type* Symbolic name reference to [ SdConsumedEventGroup ]

(requested/released).

<span id="page-100-0"></span>**10.2.39 BswMPartitionRestarted**

*Description* 

*Configuration Parameters* 

*Configuration Parameters* 

*Multiplicity* 1

<span id="page-100-2"></span>*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_BswM\_01012 :** 

*SWS Item* **ECUC\_BswM\_01010 :** 

*Name* BswMSdConsumedEventGroupRef

<span id="page-100-1"></span>*No Included Containers* 

*SWS Item* **ECUC\_BswM\_00989 :**  *Container Name* BswMPartitionRestarted

**10.2.40 BswMSdClientServiceCurrentState**

*Container Name* BswMSdClientServiceCurrentState

*Parent Container* BswMSdClientServiceCurrentState

*SWS Item* **ECUC\_BswM\_01011 :** 

*SWS Item* **ECUC\_BswM\_01009 :**  *Name* BswMSdClientMethodsRef

101 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description* This is a reference to an eventGroup that is defined within a client service

*Description* Used by Service Discovery to indicate current status of the EventHandler

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Post-Build Variant Value* false

<span id="page-101-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-101-1"></span>**10.2.43 BswMSwcModeNotification**

*SWS Item* **ECUC\_BswM\_00892 :**  *Container Name* BswMSwcModeNotification

*SWS Item* **ECUC\_BswM\_00893 :** 

*Parent Container* BswMSwcModeNotification

*Scope / Dependency* scope: local

**10.2.42 BswMSdEventHandlerCurrentState**

*Container Name* BswMSdEventHandlerCurrentState

*Parent Container* BswMSdEventHandlerCurrentState

(requested/released).

service in the Sd module.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Type* Symbolic name reference to [ SdEventHandler ]

*SWS Item* **ECUC\_BswM\_01013 :** 

*SWS Item* **ECUC\_BswM\_01008 :**  *Name* BswMSdEventHandlerRef

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Used by Service Discovery to indicate current status of the EventHandler

*Description* This is a reference to an event handler that is defined within a server

102 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description* This is a mode switch notification associated with a RTE switch interface.

*Name* BswMSwcModeNotificationModeDeclarationGroupPrototypeRef

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This is a foreign reference to the ModeDeclarationGroupPrototype.

*Type* Foreign reference to [ MODE-DECLARATION-GROUP-PROTOTYPE ]

*Post-build time* --

*Description* The source of the mode request is a SW Component.

*Name* BswMSwcModeRequestVariableDataPrototypeRef

*Description* This is a reference to the VariableDataPrototype.

a SenderReceiverInterface. ⌋ (SRS\_ModeMgm\_09179)

timer):

an action)

action)

*SWS Item* **ECUC\_BswM\_01058 :** 

*Container Name* BswMTimer

*Type* Foreign reference to [ VARIABLE-DATA-PROTOTYPE ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

[SWS\_BswM\_00236]⌈ The BswM shall only accept configurations where the

VariableDataPrototype, which is referenced by a BswMSwcModeRequest, belongs to

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This is a timer which can be used for time dependent rules. This mode request port can be in one of three modes (depending on the state of the

BSWM\_TIMER\_STOPPED (intial) (The timer has been stopped by

BSWM\_TIMER\_STARTED (The timer has been started by an

BSWM\_TIMER\_EXPIRED (The timer has expired)

*Scope / Dependency* scope: local

<span id="page-102-0"></span>**10.2.44 BswMSwcModeRequest**

*SWS Item* **ECUC\_BswM\_00862 :**  *Container Name* BswMSwcModeRequest

*SWS Item* **ECUC\_BswM\_01046 :** 

*Parent Container* BswMSwcModeRequest

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

<span id="page-102-1"></span>**10.2.45 BswMTimer**

*Configuration Parameters* 

*No Included Containers* 

*Description* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

103 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

corresponds to a call of the BswM\_WdgM\_RequestPartitionReset API.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Each instance of this container describes a BswM arbitration rule. The rule either consists of a simple mode condition or a more complex logical expression. This container also references the action lists that shall be

false: an Independent rule, i.e. to be evaluated each time applicable (both as standalone Rule driven by its own BswMModeRequestSource and

true: a Subordinated rule, to be evaluated ONLY as a result of being

invoked when the rule is evaluated to True or False.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

<span id="page-103-0"></span>**10.2.46 BswMWdgMRequestPartitionReset**

*Container Name* BswMWdgMRequestPartitionReset

*Name* BswMWdgMRequestPartitionResetRef *Parent Container* BswMWdgMRequestPartitionReset

*Description* This is a reference to the partition that shall be reset.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This is a Partition Reset request from from the WdgM. This port

*SWS Item* **ECUC\_BswM\_00916 :** 

*SWS Item* **ECUC\_BswM\_00917 :** 

*Type* Reference to [ EcucPartition ]

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

<span id="page-103-1"></span>**10.2.47 BswMRule**

*Description* 

*Class* 

*Post-Build Variant* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Container Name* BswMRule

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false

*SWS Item* **ECUC\_BswM\_00806 :** 

*SWS Item* **ECUC\_BswM\_00935 :**  *Name* BswMNestedExecutionOnly

*Type* EcucBooleanParamDef

*Parent Container* BswMRule

104 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description* This parameter defines for its related Rule if the Rule is an Independent

when referenced by another Rule).

referenced in one or more Action Lists.

rule or a Subordinate rule;

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Action lists are executed when the result of a rule evaluation have changed since the last evaluation. This parameter defines the "previous evaluation result" of a rule

If this parameter is set to BSWM\_UNDEFINED, the evaluation result is always

If this parameter is set to BSWM\_FALSE, the evaluation result is treated as

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

If this parameter is set to BSWM\_TRUE, the evaluation result is treated as changed

treated as changed at the first evaluation of the rule after initialization.

*Post-Build Variant Value* false

*Parent Container* BswMRule

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_BswM\_00888 :** *Name* BswMRuleInitState

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_BswM\_00819 :**  *Name* BswMRuleExpressionRef

*Parent Container* BswMRule

*Scope / Dependency* scope: local

*Parent Container* BswMRule

*Multiplicity* 0..1

*SWS Item* **ECUC\_BswM\_00818 :**  *Name* BswMRuleFalseActionList

*Type* Reference to [ BswMActionList ]

*Multiplicity* 1

*Post-Build Variant Value* false

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This parameter is a part of the reset/initialization behavior of BswM.

to be used after initialization of the BswM.

if the rule is evaluated to false.

*Range* BSWM\_FALSE --

*Type* Reference to [ BswMLogicalExpression ]

evaluated to False

changed if the rule is evaluated to true.

BSWM\_TRUE -- BSWM\_UNDEFINED --

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

105 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description* This is a reference to the action list that shall be executed when the rule is

*Description* This is a reference to the logical expression that is evaluated for each rule.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* This is a reference to the action list that shall be executed when the rule is

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

evaluated to True

*Post-Build Variant* 

*Class* 

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* BswMRule

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

<span id="page-105-0"></span>**10.2.48 BswMDataTypeMappingSets**

*SWS Item* **ECUC\_BswM\_00936 :**  *Container Name* BswMDataTypeMappingSets

*SWS Item* **ECUC\_BswM\_00937 :** 

*Name* BswMDataTypeMappingSetRef *Parent Container* BswMDataTypeMappingSets *Description* Reference to DataTypeMappingSet.

*Description* Collection of references to DataTypeMappingSet.

*Type* Foreign reference to [ DATA-TYPE-MAPPING-SET ]

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_BswM\_00817 :**  *Name* BswMRuleTrueActionList

*Type* Reference to [ BswMActionList ]

106 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Post-build time* --

*Description* This container includes all configuration sub-containers and parameters

BswMAction 0..\* Each container of this type defines an action. These actions

related to the mode control functionality of the BswM.

can be part of one or several action lists.

can also include other action lists.

PPortPrototype in its SWCD.

Each instance of this container defines an action list that is invoked based on the BswM Rules. An action list contains a list of numbered action items to be processed. An action list

This container defines a mode request port which the BswM may utilize to send a mode request to a SW-C which is acting as a mode-manager. If this container is referenced by a BswMRteModeRequest, the BswM shall create a corresponding PPort in its service description.

This container includes a reference to mode switch interface which the BswM must instantiate for the creation of a

*Pre-compile time* X VARIANT-PRE-COMPILE, VARIANT-

LINK-TIME, VARIANT-POST-BUILD

*Scope / Dependency* scope: local

<span id="page-106-0"></span>**10.2.49 BswMModeControl**

BswMActionList 0..\*

BswMRteModeRequestPort 0..\*

BswMSwitchPort 0..\*

<span id="page-106-1"></span>**10.2.50 BswMAction**

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_BswM\_00810 :** 

*Container Name Multiplicity Scope / Dependency* 

*Container Name* BswMAction

*SWS Item* **ECUC\_BswM\_00802 :**  *Container Name* BswMModeControl

*Container Name Multiplicity Scope / Dependency* 

*No Included Containers* 

*Configuration Parameters* 

*Included Containers* 

107 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description* Each container of this type defines an action. These actions can be part of

one or several action lists.

*Link time* -- *Post-build time* --

This container contains a reference to a BswMEventRequestPort which will be cleared (i.e. set to CLEAR state) when this action is

This container includes all parameters for the action to allow or to block communication for a

ComM\_CommunicationAllowed is called when

This container includes all parameters related to a limitation of communication mode for a

ComM\_LimitChannelToNoComMode is called

This container includes all parameters related to a switch of communication mode for a ComM User. ComM\_RequestComMode is called when this action is configured.

to a switch of the activation state of core Halt.

This container includes all parameters related

This container includes all parameters related

The EthIf\_SwitchPortGroupRequestMode API

This container includes all parameter(s) for the

This container includes all parameters related

Communication Managers network state for a

is called when this action is executed.

action to request an exit from Flexray KeySlotOnlyMode. FrSM\_AllSlots is called

to a switch of the J1939 Diagnostic

to enabling and disabling of deadline monitoring for one or several PDUs in COM.

EcuM\_GoDownHaltPoll from BswM.

State of the ECU State Manager.

to requesting a mode for the

when this action is executed.

EthIfSwtPortGroup.

EcuM driver initialization list.

BswMAvailableActions 1 Choice container including the available actions to be used in the action lists.

*Description* Choice container including the available actions to be used in the action

BswMCoreHaltMode 0..1 This container includes all parameters related

BswMEcuMDriverInitListBswM 0..1 This container defines the action to trigger an

BswMEcuMGoDownHaltPoll 0..1 This container defines the action to trigger the

BswMEcuMSelectShutdownTarget 0..1 This container defines the shutdown target. BswMEcuMStateSwitch 0..1 This container defines the action to switch a

executed.

ComM Channel.

ComM Channel.

this action is configured.

when this action is configured.

<span id="page-107-0"></span>**10.2.51 BswMAvailableActions**

*Container Choices* 

*SWS Item* **ECUC\_BswM\_00826 :**  *Choice container Name* BswMAvailableActions

BswMClearEventRequest 0..1

BswMComMAllowCom 0..1

BswMComMModeLimitation 0..1

BswMComMModeSwitch 0..1

BswMDeadlineMonitoringControl 0..1

BswMEthIfSwitchPortGroupRequestMode 0..1

BswMFrSMAllSlots 0..1

BswMJ1939DcmStateSwitch 0..1

lists.

*Container Name Multiplicity Scope / Dependency* 

108 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

when this action is configured.

network state for a J1939 node.

to a switch of LIN schedule table.

can be accessed via the reference

to enabling and disabling of Network

Nm\_EnableCommunication or

Path Groups in the PDU Router.

is configured.

action is configured.

container referenced by BswMLinScheduleRef.

this action is configured.

PduR\_EnableRouting or

this action is configured.

Rte\_Start from BswM.

Rte\_Stop from BswM.

is configured.

action is configured.

action is configured.

action is configured.

BswMPduGroupSwitch 0..1 This container includes references to the PDU

BswMRteStart 0..1 This container defines the action to call the

BswMRteStop 0..1 This container defines the action to call the

BswMJ1939RmStateSwitch 0..1

BswMLinScheduleSwitch 0..1

BswMNMControl 0..1

BswMPduRouterControl 0..1

BswMRteModeRequest 0..1

BswMRteSwitch 0..1

BswMSchMSwitch 0..1

BswMSdClientServiceModeRequest 0..1

<sup>t</sup>0..1

BswMSdConsumedEventGroupModeReques

109 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

BswMSdServerServiceModeRequest 0..1 This container includes all parameters related

AUTOSAR CP Release 4.4.0

J1939 node. J1939Dcm\_SetState is called

This container includes all parameters related to a switch of the J1939 Request Managers

J1939Rm\_SetState is called when this action

This container includes all parameters related

LinSM\_ScheduleRequest is called when this

The configuration for the "network" parameter

LinSMComMNetworkHandleRef contained in the parent container LinSMChannel of the

This container includes all parameters related

Management communication. Disabling of NM communication can be requested by DCM.

Nm\_DisableCommunication is called when

groups that shall be enabled and disabled.

PduR\_DisableRouting is called when this

This container defines a mode switch

This container defines a mode switch

This container includes all parameters related to enabling and disabling of routing of Routing

This container defines a mode request that the BswM may send to a SW-C which is acting as a mode-manager. RTE\_Write is called when

indication that the BswM provides to the SW-C that need to be notified about the mode switch. RTE\_Switch is called when this action

indication that the BswM provides to the SW-C that need to be notified about the mode switch. SchM\_Switch is called when this

This container includes all parameters related to the selection of an client service of Sd. Sd\_ClientServiceSetState is called when this

This container includes all parameters related to the selection of a consumed EventGroup of Sd. Sd\_ConsumedEventGroupSetState is called when this action is configured.

action is configured.

action is configured.

BswMTimerControl 0..1 This container includes all parameters for the

BswMUserCallout 0..1 This container includes all details needed for a

*Description* This container contains a reference to a BswMEventRequestPort which will

*Description* This parameter references the BswMEventRequestPort which will be

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

be cleared (i.e. set to CLEAR state) when this action is executed.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This container includes all parameters for the action to allow or to block communication for a ComM Channel. ComM\_CommunicationAllowed is

PDU to be sent by COM.

this action is configured.

user defined function call.

action to start or to stop a timer.

BswMSwitchIPduMode 0..1

BswMTriggerIPduSend 0..1

<span id="page-109-0"></span>**10.2.52 BswMClearEventRequest**

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Description* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-109-1"></span>**10.2.53 BswMComMAllowCom**

*SWS Item* **ECUC\_BswM\_00909 :**  *Container Name* BswMComMAllowCom

*SWS Item* **ECUC\_BswM\_01054 :**  *Container Name* BswMClearEventRequest

*SWS Item* **ECUC\_BswM\_01055 :** 

*Parent Container* BswMClearEventRequest

*Name* BswMClearEventRequestPortRef

cleared.

*Type* Reference to [ BswMEventRequestPort ]

to the selection of a server service of Sd. Sd\_ServerServiceSetState is called when this

This container includes all parameters related to the selection of the transmission mode an I-

Com\_SwitchIpduTxMode is called when this

This container includes all parameters related to the triggering of an I-PDU to be sent by COM. Com\_TriggerIPDUSend is called when

110 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

called when this action is configured.

*SWS Item* **ECUC\_BswM\_00918 :**  *Name* BswMComAllowed *Parent Container* BswMComMAllowCom

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_BswM\_00912 :**  *Name* BswMComMAllowChannelRef

*Parent Container* BswMComMAllowCom

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Configuration Parameters* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-110-0"></span>**10.2.54 BswMComMModeLimitation**

*SWS Item* **ECUC\_BswM\_00908 :**  *Container Name* BswMComMModeLimitation

*SWS Item* **ECUC\_BswM\_00910 :**  *Name* BswMComMLimitMode *Parent Container* BswMComMModeLimitation

configured.

*Scope / Dependency* scope: local

*Description* The parameter BswMComMAllowChannelRef refers to a channel which

ComM\_CommunicationAllowed().

ComM\_CommunicationAllowed().

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

ComM\_CommunicationAllowed().

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

be allowed or blocked.

*Type* Symbolic name reference to [ ComMChannel ]

*Description* This is a reference to the ComM Channel for which communication shall

will allow or block communication using the function

This parameter corresponds to the parameter "Allowed" of the function

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This reference corresponds to the parameter "Channel" of the function

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This container includes all parameters related to a limitation of

parameter to limit the channel's com mode to no-com mode.

ComM\_LimitChannelToNoComMode is called when this action is

111 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description* The function ComM\_LimitChannelToNoComMode() takes in this boolean

communication mode for a ComM Channel.

This parameter corresponds to the parameter "Status" of the function

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This reference corresponds to the parameter "Channel" of the function

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This container includes all parameters related to a switch of

This parameter corresponds to the parameter "ComMode" of the function

communication mode for a ComM User. ComM\_RequestComMode is

ComM\_LimitChannelToNoComMode.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

mode should be limited.

*Type* Symbolic name reference to [ ComMChannel ]

*Description* This is a reference to the ComM channel for which the communication

ComM\_LimitChannelToNoComMode.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

called when this action is configured.

*Description* This parameter specifies if the requested communication mode.

ComM\_RequestComMode.

*Range* BSWM\_COMM\_FULL\_COMMUNICATION --

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Variant Value* false

*Post-Build* 

*Description* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-111-0"></span>**10.2.55 BswMComMModeSwitch**

*SWS Item* **ECUC\_BswM\_00840 :**  *Name* BswMComMRequestedMode *Parent Container* BswMComMModeSwitch

*Type* EcucEnumerationParamDef

*SWS Item* **ECUC\_BswM\_00831 :**  *Container Name* BswMComMModeSwitch

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_BswM\_00911 :**  *Name* BswMComMLimitChannelRef *Parent Container* BswMComMModeLimitation

112 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Value Pre-compile time* X VARIANT-PRE-COMPILE

BSWM\_COMM\_NO\_COMMUNICATION --

*Link time* X VARIANT-LINK-TIME,

Communication channel for which the communication mode should be

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

the CPU HW. The HALT modes addressed by this parameter are defined as names (strings) in the OS implementation. Different implementation may implement different HALT modes and subsequently different names.

This reference corresponds to the parameter "User" of the function

*Post-build time* --

*Description* This is a reference to the ComM User that is associated to the

ComM\_RequestComMode.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This container includes all parameters related to a switch of the activation

*Description* Different possibilities are offered depending on the OS implementation and

*Configuration* 

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-112-0"></span>**10.2.56 BswMCoreHaltMode**

*SWS Item* **ECUC\_BswM\_00970 :**  *Container Name* BswMCoreHaltMode

*SWS Item* **ECUC\_BswM\_00972 :**  *Name* BswMCoreHaltActivationState

*Parent Container* BswMCoreHaltMode

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

scope: local

*SWS Item* **ECUC\_BswM\_00841 :**  *Name* BswMComMUserRef *Parent Container* BswMComMModeSwitch

requested.

*Type* Symbolic name reference to [ ComMUser ]

state of core Halt.

*Value Configuration Class Pre-compile time* X All Variants

*Class* 

*Scope / Dependency* 

113 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Link time* -- *Post-build time* -- AUTOSAR CP Release 4.4.0

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This reference corresponds to the parameter "IpduGroupId" of the function

This reference corresponds to the parameter "IpduGroupId" of the function

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*SWS Item* **ECUC\_BswM\_00971 :**  *Name* BswMTargetCoreRef *Parent Container* BswMCoreHaltMode

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_BswM\_00851 :** 

*Name* BswMEnabledDMPduGroupRef *Parent Container* BswMDeadlineMonitoringControl

*Post-Build Variant* 

*Class* 

ControlIdle()

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

influenced.

*Type* Reference to [ EcucCoreDefinition ]

<span id="page-113-0"></span>**10.2.57 BswMDeadlineMonitoringControl**

*Container Name* BswMDeadlineMonitoringControl

*Name* BswMDisabledDMPduGroupRef *Parent Container* BswMDeadlineMonitoringControl

should be disabled.

*Type* Symbolic name reference to [ ComIPduGroup ]

should be enabled.

Com\_DisableReceptionDM.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*SWS Item* **ECUC\_BswM\_00830 :** 

*SWS Item* **ECUC\_BswM\_00852 :** 

*Description* This is a reference to the core on which the Core Halt process must be

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

Implementations of this BswM Action are suggested to utilize the OS API:

*Description* This container includes all parameters related to enabling and disabling of

*Description* This is a reference to a PDU Group for which the Deadline Monitoring

deadline monitoring for one or several PDUs in COM.

114 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description* This is a reference to a PDU Group for which the Deadline Monitoring

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Com\_EnableReceptionDM.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

[SWS\_BswM\_CONSTR\_00003] ⌈ The BswM shall reject configurations where a BswMDeadlineMonitoringControl container has a BswMDisabledDMPduGroupRef and a BswMEnabledDMPduGroupRef which reference the same PDU Group.⌋()

[SWS\_BswM\_00274] ⌈When a BswMDeadlineMonitoringControl action is executed,

BswMDisabledDMPduGroupRef. The ordering of these calls to Com is undefined.⌋()

*Description* This container defines the action to trigger an EcuM driver initialization list.

*Description* This is a reference to the EcuM EcuMDriverInitListBswM container which represents the driver init list to be triggered.

> *Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

BswMEnabledDMPduGroupRef, and call Com\_DisableReceptionDM for each

Com\_DisableReceptionDM is required, then this can be achieved by configuring individual actions (BswMDeadlineMonitoringControl, each with just a single

Note: If a strict ordering of the calls to Com\_EnableReceptionDM, or

*Type* Symbolic name reference to [ ComIPduGroup ]

the BswM shall call Com\_EnableReceptionDM for each

BswM\*PduGroupRef) within an ordered action list.

<span id="page-114-0"></span>**10.2.58 BswMEcuMDriverInitListBswM**

*SWS Item* **ECUC\_BswM\_01064 :** 

*SWS Item* **ECUC\_BswM\_01065 :** 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Container Name* BswMEcuMDriverInitListBswM

*Name* BswMEcuMDriverInitListBswMRef *Parent Container* BswMEcuMDriverInitListBswM

*Type* Reference to [ EcuMDriverInitListBswM ]

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*No Included Containers* 

*Post-Build Variant* 

*Class* 

115 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*No Included Containers* 

[SWS\_BswM\_00269] ⌈

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Parent* 

*Multiplicity* 1

*SWS Item* **ECUC\_BswM\_00993 :**  *Name* BswMEcuMShutdownTarget

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

The EcuM (flex) can be configured with driver initialization lists (EcuMDriverInitListBswM) which may then be called by the BswM.

<span id="page-115-0"></span>which is provided by the EcuM.⌋ ( SRS\_ModeMgm\_09180)

from BswM.

*Description* This is a reference to a EcuM UserId.

<span id="page-115-1"></span>**10.2.60 BswMEcuMSelectShutdownTarget**

*Container Name* BswMEcuMSelectShutdownTarget

*Range* BSWM\_ECUM\_SHUTDOWN\_TARGET\_OFF --

*Description* This container defines the shutdown target.

*SWS Item* **ECUC\_BswM\_00961 :** 

*Container* BswMEcuMSelectShutdownTarget

*Type* EcucEnumerationParamDef

*Type* Symbolic name reference to [ EcuMFlexUserConfig ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**10.2.59 BswMEcuMGoDownHaltPoll**

*SWS Item* **ECUC\_BswM\_00963 :**  *Container Name* BswMEcuMGoDownHaltPoll

*SWS Item* **ECUC\_BswM\_00964 :**  *Name* BswMEcuMUserIdRef *Parent Container* BswMEcuMGoDownHaltPoll

When a BswMEcuMDriverInitListBswM action is executed, the BswM shall call the EcuM\_AL\_DriverInitBswM\_<EcuMDriverInitListBswM.shortName>(void) function

*Description* This container defines the action to trigger the EcuM\_GoDownHaltPoll

116 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

BSWM\_ECUM\_SHUTDOWN\_TARGET\_RESETIn case the configuration parameter

BswMEcuMShutdownTarget is set to

*Description* This parameter contains the shutdown target that the BswM selects at the EcuM.

BSWM\_ECUM\_SHUTDOWN\_TARGET\_SLEEP In case the configuration parameter

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Type* Symbolic name reference to [ EcuMResetMode ]

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-

*Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Post-Build* 

*Value Configuratio n Class* 

*Scope / Dependency* 

*Class* 

*Variant Value* false

scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_BswM\_00962 :**  *Name* BswMEcuMSleepModeRef

*Parent Container* BswMEcuMSelectShutdownTarget *Description* This is a reference to a sleep mode.

*Type* Symbolic name reference to [ EcuMSleepMode ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*SWS Item* **ECUC\_BswM\_00994 :** *Name* BswMEcuMResetModeRef

*Parent Container* BswMEcuMSelectShutdownTarget *Description* This is a reference to a reset mode.

the configuration parameter

the configuration parameter

BUILD

117 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

BswMEcuMResetModeRef shall exist and contain a valid reference to a EcuM reset mode.

BswMEcuMSleepModeRef shall exist and contain a valid reference to a EcuM sleep mode.

BswMEcuMShutdownTarget is set to

BSWM\_ECUM\_SHUTDOWN\_TARGET\_RESET

BSWM\_ECUM\_SHUTDOWN\_TARGET\_SLEEP

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Variant Value* false

*No Included Containers* 

*Post-Build* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*SWS Item* **ECUC\_BswM\_01070 :**  *Name* BswMEthTrcvMode

<span id="page-117-0"></span>**10.2.61 BswMEcuMStateSwitch**

*SWS Item* **ECUC\_BswM\_01044 :**  *Name* BswMEcuMState *Parent Container* BswMEcuMStateSwitch

().

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_BswM\_01068 :** 

*SWS Item* **ECUC\_BswM\_01045 :**  *Container Name* BswMEcuMStateSwitch

Manager.

*Range* BSWM\_ECUM\_STATE\_APP\_POST\_RUN --

<span id="page-117-1"></span>**10.2.62 BswMEthIfSwitchPortGroupRequestMode**

*Container Name* BswMEthIfSwitchPortGroupRequestMode

executed.

*Parent Container* BswMEthIfSwitchPortGroupRequestMode

EthIfSwtPortGroup.

*Description* This parameter contains the mode which will be requested.

*Description* This container defines the action to switch a State of the ECU State

*Description* This parameter corresponds to the parameter "State" of the function EcuM\_ SetState

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

This container includes all parameters related to requesting a mode for the

The EthIf\_SwitchPortGroupRequestMode API is called when this action is

BSWM\_ECUM\_STATE\_APP\_RUN -- BSWM\_ECUM\_STATE\_SHUTDOWN -- BSWM\_ECUM\_STATE\_SLEEP -- BSWM\_ECUM\_STATE\_STARTUP --

*Post-build time* --

118 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_BswM\_01069 :** 

*Name* BswMEthIfSwitchPortGroupRef

*Parent Container* BswMEthIfSwitchPortGroupRequestMode

receive the request.

*Type* Symbolic name reference to [ EthIfSwitchPortGroup ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-Build Variant Value* true

*Multiplicity* 1

<span id="page-118-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Description* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

**10.2.63 BswMFrSMAllSlots**

*SWS Item* **ECUC\_BswM\_01037 :**  *Container Name* BswMFrSMAllSlots

*SWS Item* **ECUC\_BswM\_01038 :** 

*Parent Container* BswMFrSMAllSlots

executed.

*Name* BswMFrSMAllSlotsNetworkHandleRef

*Type* Symbolic name reference to [ ComMChannel ]

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Range* BSWM\_ETHTRCV\_MODE\_ACTIVE enable the port group

*Post-build time* --

*Description* This is a reference to the Ethernet Interface Switch Port Group which will

BSWM\_ETHTRCV\_MODE\_DOWN disable the port group

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

> *Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

> This container includes all parameter(s) for the action to request an exit from Flexray KeySlotOnlyMode. FrSM\_AllSlots is called when this action is

> *Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

119 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description* This references the FlexRay cluster. The reference corresponds to the

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

parameter "NetworkHandle" of the function FrSM\_AllSlots.

AUTOSAR CP Release 4.4.0

This container includes all parameters related to a switch of the J1939 Diagnostic Communication Managers network state for a J1939 node.

J1939Dcm\_SetState is called when this action is configured.

Communication Manager and corresponds to the parameter "newState" of the

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

*Description* This parameter describes the communication state of the J1939 Diagnostic

BSWM\_J1939DCM\_STATE\_ONLINE --

*Post-build time* --

*Description* This reference points to the unique channel defined by the ComMChannel

and provides access to the unique channel index value in

This reference corresponds to the parameter "channel" of the function

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

unique J1939NmNodeId.This reference corresponds to the parameter

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-

<span id="page-119-0"></span>**10.2.64 BswMJ1939DcmStateSwitch**

*SWS Item* **ECUC\_BswM\_01032 :**  *Container Name* BswMJ1939DcmStateSwitch

*Name* BswMJ1939DcmRequestedState *Parent Container* BswMJ1939DcmStateSwitch

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_BswM\_01033 :**  *Name* BswMJ1939DcmChannelRef *Parent Container* BswMJ1939DcmStateSwitch

function J1939Dcm\_SetState.

*Range* BSWM\_J1939DCM\_STATE\_OFFLINE --

ComMChannelId.

*Type* Symbolic name reference to [ ComMChannel ]

*Type* Symbolic name reference to [ J1939NmNode ]

J1939Dcm\_SetState.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*SWS Item* **ECUC\_BswM\_01035 :** 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* false

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_BswM\_01034 :**  *Name* BswMJ1939DcmNodeRef *Parent Container* BswMJ1939DcmStateSwitch

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

120 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description* This reference points to a J1939NmNode and provides access to the

"node" of the function J1939Dcm\_SetState.

AUTOSAR CP Release 4.4.0

BUILD

This container includes all parameters related to a switch of the J1939 Request Managers network state for a J1939 node. J1939Rm\_SetState is

and corresponds to the parameter "new state" of the function J1939Rm\_SetState.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

*Post-build time* --

called when this action is configured.

*Description* This parameter describes the communication state of the J1939 Request Manager

BSWM\_J1939RM\_STATE\_ONLINE --

*Post-build time* --

*Description* This reference points to the unique channel defined by the ComMChannel

and provides access to the unique channel index value in

This reference corresponds to the parameter "channel" of the function

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Scope / Dependency* scope: local

**10.2.65 BswMJ1939RmStateSwitch**

*SWS Item* **ECUC\_BswM\_01002 :** 

*Name* BswMJ1939RmRequestedState *Parent Container* BswMJ1939RmStateSwitch

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_BswM\_01000 :**  *Name* BswMJ1939RmChannelRef *Parent Container* BswMJ1939RmStateSwitch

*Range* BSWM\_J1939RM\_STATE\_OFFLINE --

ComMChannelId.

*Type* Symbolic name reference to [ ComMChannel ]

J1939Rm\_SetState.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*SWS Item* **ECUC\_BswM\_00998 :**  *Container Name* BswMJ1939RmStateSwitch

<span id="page-120-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_BswM\_01001 :**  *Name* BswMJ1939RmNodeRef *Parent Container* BswMJ1939RmStateSwitch

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Description* 

121 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description* This reference points to a J1939NmNode and provides access to the

AUTOSAR CP Release 4.4.0

This reference corresponds to the parameter "node" of the function

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This container includes all parameters related to a switch of LIN schedule table. LinSM\_ScheduleRequest is called when this action is configured.

The configuration for the "network" parameter can be accessed via the reference LinSMComMNetworkHandleRef contained in the parent

This reference corresponds to the parameter "schedule" of the function

container LinSMChannel of the container referenced by

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* This is a reference to the LIN schedule table that the LIN SM shall change

unique J1939NmNodeId.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

BswMLinScheduleRef.

LinSM\_ScheduleRequest.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* Symbolic name reference to [ LinSMSchedule ]

J1939Rm\_SetState.

*Type* Symbolic name reference to [ J1939NmNode ]

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-121-1"></span>**10.2.67 BswMNMControl**

*SWS Item* **ECUC\_BswM\_00837 :**  *Container Name* BswMNMControl

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-121-0"></span>**10.2.66 BswMLinScheduleSwitch**

*SWS Item* **ECUC\_BswM\_00827 :**  *Container Name* BswMLinScheduleSwitch

*SWS Item* **ECUC\_BswM\_00842 :**  *Name* BswMLinScheduleRef *Parent Container* BswMLinScheduleSwitch

to.

122 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

POST-BUILD

This container includes all parameters related to enabling and disabling of Network Management communication. Disabling of NM communication

Nm\_EnableCommunication or Nm\_DisableCommunication is called when

can be requested by DCM.

BSWM\_NM\_ENABLE --

*Post-build time* --

*Description* This reference points to the unique channel defined by the ComMChannel

*Description* This parameter specifies if the communication of the corresponding NM channel

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

and provides access to the unique channel index value in

This reference corresponds to the parameter "NetworkHandle" of the function Nm\_EnableCommunication and Nm\_DisableCommunication.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

this action is configured.

should be enabled or disabled.

*Range* BSWM\_NM\_DISABLE --

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_BswM\_00838 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_BswM\_00999 :** 

*Parent Container* BswMNMControl

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-122-0"></span>**10.2.68 BswMPduGroupSwitch**

*SWS Item* **ECUC\_BswM\_00828 :**  *Container Name* BswMPduGroupSwitch

*SWS Item* **ECUC\_BswM\_00913 :** 

*Name* BswMComMNetworkHandleRef

ComMChannelId.

*Type* Symbolic name reference to [ ComMChannel ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Name* BswMNMAction *Parent Container* BswMNMControl

123 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description* This container includes references to the PDU groups that shall be

enabled and disabled.

included signal groups, etc. are reinitialized when a PDU Group is started. This parameter corresponds to the parameter "initialize" of the function

This reference corresponds to the parameter "IpduGroupId" of the function

This reference corresponds to the parameter "IpduGroupId" of the function

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Name* BswMPduGroupSwitchReinit *Parent Container* BswMPduGroupSwitch

*Type* EcucBooleanParamDef

*Multiplicity* 0..1

*Default value* false

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_BswM\_00849 :**  *Name* BswMEnabledPduGroupRef *Parent Container* BswMPduGroupSwitch

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_BswM\_00850 :**  *Name* BswMDisabledPduGroupRef *Parent Container* BswMPduGroupSwitch

*Post-Build Variant* 

*Class* 

*Description* This parameter defines if the data of the I-PDU, the shadow buffers of

Com\_IpduGroupStart.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This is a reference to a PDU Group that should be disabled.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This is a reference to a PDU Group that should be enabled.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

Com\_IpduGroupStart.

*Type* Symbolic name reference to [ ComIPduGroup ]

Com\_IpduGroupStop.

*Type* Symbolic name reference to [ ComIPduGroup ]

124 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Scope / Dependency* scope: local

[SWS\_BswM\_CONSTR\_00004] ⌈The BswM shall reject configurations where a BswMPduGroupSwitch container has a BswMDisabledPduGroupRef and a

shall call Com\_IpduGroupStart for each BswMEnabledPduGroupRef, and call Com\_IpduGroupStop for each BswMDisabledPduGroupRef. The ordering of these

(BswMPduGroupSwitch, each with just a single BswM\*PduGroupRef) within an

[SWS\_BswM\_00273] ⌈When a BswMPduGroupSwitch action is executed, the BswM

Note: If a strict ordering of the calls to Com\_IpduGroupStart, or Com\_IpduGroupStop

*Description* This parameter specifies if the routing of the corresponding PDU should be enabled

BSWM\_PDUR\_ENABLE --

This container includes all parameters related to enabling and disabling of routing of Routing Path Groups in the PDU Router. PduR\_EnableRouting

or PduR\_DisableRouting is called when this action is configured.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

parameter is set to true, then the call to PduR\_DisableRouting will be

invoked with parameter "initialize" set to true, otherwise false.

BswMEnabledPduGroupRef which reference the same PDU Group.⌋()

is required, then this can be achieved by configuring individual actions

*No Included Containers* 

calls to Com is undefined.⌋()

<span id="page-124-0"></span>**10.2.69 BswMPduRouterControl**

*SWS Item* **ECUC\_BswM\_00854 :**  *Name* BswMPduRouterAction *Parent Container* BswMPduRouterControl

*SWS Item* **ECUC\_BswM\_00853 :**  *Container Name* BswMPduRouterControl

or disabled.

scope: local

*SWS Item* **ECUC\_BswM\_01036 :** 

*Parent Container* BswMPduRouterControl

*Multiplicity* 0..1

*Name* BswMPduRouterDisableInitBuffer

*Range* BSWM\_PDUR\_DISABLE --

*Type* EcucEnumerationParamDef

ordered action list.

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

125 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description* When BswPduRouterAction is set to BSWM\_PDUR\_DISABLE and this

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This reference corresponds to the parameter "id" of the function

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This container defines a mode request that the BswM may send to a SW-C which is acting as a mode-manager. RTE\_Write is called when this action

*Description* This is a reference to the PDU Routing Path Group for which the routing in the PDU Router should be enabled or disabled.

PduR\_EnableRouting and PduR\_DisableRouting.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* Symbolic name reference to [ PduRRoutingPathGroup ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* EcucBooleanParamDef

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

<span id="page-125-0"></span>**10.2.70 BswMRteModeRequest**

*SWS Item* **ECUC\_BswM\_01021 :**  *Container Name* BswMRteModeRequest

*SWS Item* **ECUC\_BswM\_01024 :**  *Name* BswMRequestedModeRef *Parent Container* BswMRteModeRequest

is configured.

request

*Type* Foreign reference to [ MODE-DECLARATION ]

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Description* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_BswM\_00855 :** 

*Parent Container* BswMPduRouterControl

*Name* BswMPduRoutingPathGroupRef

*Post-Build Variant* 

*Class* 

126 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This is a foreign reference to the Mode Declaration used for the mode

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This container defines the action to start the Rte from BswM.

<span id="page-126-1"></span>by the BswM when the action is executed. ⌋( SRS\_ModeMgm\_09178)

*Description* This container defines the action to stop the Rte from BswM

by the BswM when the action is executed. ⌋( SRS\_ModeMgm\_09178)

If the action BswMRteStart is configured, the function Rte\_Start(void) shall be called

*Description* This is a reference to a BswMRteModeRequestPort.

*Type* Reference to [ BswMRteModeRequestPort ]

*Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

<span id="page-126-0"></span>**10.2.71 BswMRteStart**

*Configuration Parameters* 

*No Included Containers* 

[SWS\_BswM\_00271] ⌈

**10.2.72 BswMRteStop**

*Configuration Parameters* 

*No Included Containers* 

[SWS\_BswM\_00272] ⌈

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_BswM\_01023 :** 

*Parent Container* BswMRteModeRequest

*SWS Item* **ECUC\_BswM\_01073 :** 

*SWS Item* **ECUC\_BswM\_01074 :** 

*Container Name* BswMRteStop

*Container Name* BswMRteStart

*Name* BswMRteModeRequestPortRef

127 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

If the action BswMRteStop is configured, the function Rte\_Stop(void) shall be called

This container defines a mode switch indication that the BswM provides to the SW-C that need to be notified about the mode switch. RTE\_Switch is

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This container defines a mode switch indication that the BswM provides to the SW-C that need to be notified about the mode switch. SchM\_Switch is

called when this action is configured.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This parameter contains the integer value that corresponds to a certain mode in a Mode Declaration Group.

<span id="page-127-0"></span>**10.2.73 BswMRteSwitch**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Description* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-127-1"></span>**10.2.74 BswMSchMSwitch**

*SWS Item* **ECUC\_BswM\_00899 :**  *Container Name* BswMSchMSwitch

*SWS Item* **ECUC\_BswM\_01031 :**

*Parent Container* BswMSchMSwitch

*Name* BswMSchMModeDeclarationGroupRef

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_BswM\_00896 :**  *Name* BswMSwitchedMode *Parent Container* BswMRteSwitch

*Description* 

*SWS Item* **ECUC\_BswM\_00803 :**  *Container Name* BswMRteSwitch

*SWS Item* **ECUC\_BswM\_00952 :**  *Name* BswMRteSwitchPortRef

*Description* This is a reference to the BswMSwitchPort.

*Type* Foreign reference to [ MODE-DECLARATION ]

*Type* Reference to [ BswMSwitchPort ]

*Parent Container* BswMRteSwitch

128 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

ModeDeclarationGroupPrototype in the role

called when this action is configured.

*Description* This is the reference to a ModeDeclarationGroup to define a

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This container includes all parameters related to the selection of an client service of Sd. Sd\_ClientServiceSetState is called when this action is

released

requested

BswModuleDescription.providedModeGroup.

*Type* Foreign reference to [ MODE-DECLARATION-GROUP ]

*Type* Foreign reference to [ MODE-DECLARATION ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

[SWS\_BswM\_00219]⌈ If a BswMSchMSwitch is configured, then the BswM shall create the BswModuleDescription.providedModeGroup aggregation in its BSWMD.⌋

*Description* This parameter contains the integer value that corresponds to a certain mode in a Mode Declaration Group.

*Multiplicity* 0..1

*Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

(SRS\_ModeMgm\_09182)

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build* false

*SWS Item* **ECUC\_BswM\_01016 :**  *Name* BswMSdClientServiceState

*Description* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-128-0"></span>**10.2.75 BswMSdClientServiceModeRequest**

*Container Name* BswMSdClientServiceModeRequest

configured.

*SWS Item* **ECUC\_BswM\_00974 :** 

*Parent Container* BswMSdClientServiceModeRequest

requested.

*Type* EcucEnumerationParamDef

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_BswM\_00901 :**  *Name* BswMSchMSwitchedMode

*Parent Container* BswMSchMSwitch

129 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

BSWM\_SD\_CLIENT\_SERVICE\_REQUESTED Client service shall be

*Description* This parameter specifies if the corresponding client service shall be released or

*Range* BSWM\_SD\_CLIENT\_SERVICE\_RELEASED Client service shall be

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

> *Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This container includes all parameters related to the selection of a

consumed EventGroup of Sd. Sd\_ConsumedEventGroupSetState is called

released.

requested.

COMPILE

BUILD

VARIANT-POST-

*Post-build time* --

*Description* This is a reference to a client service in the Sd module.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

when this action is configured.

*Description* This parameter specifies if the corresponding consumed event group shall be released

*Range* BSWM\_SD\_CONSUMED\_EVENTGROUP\_RELEASED Event group shall be

BSWM\_SD\_CONSUMED\_EVENTGROUP\_REQUESTED Event group shall be

*Pre-compile time* X VARIANT-PRE-

*Link time* X VARIANT-LINK-TIME,

*Type* Symbolic name reference to [ SdClientService ]

**10.2.76 BswMSdConsumedEventGroupModeRequest**

*Container Name* BswMSdConsumedEventGroupModeRequest

*Variant Value* 

*Configuration* 

*Multiplicity* 1

<span id="page-129-0"></span>*No Included Containers* 

*Configuration Parameters* 

*SWS Item* **ECUC\_BswM\_01017 :** 

*Description* 

*Parent* 

*Multiplicity* 1

*Variant Value* false

*Post-Build* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_BswM\_01004 :** 

*Name* BswMSdConsumedEventGroupState

or requested.

*Type* EcucEnumerationParamDef

scope: local

*Container* BswMSdConsumedEventGroupModeRequest

scope: local

*SWS Item* **ECUC\_BswM\_01009 :**  *Name* BswMSdClientMethodsRef

*Parent Container* BswMSdClientServiceModeRequest

*Value* 

*Class* 

*Scope / Dependency* 

130 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Post-build time* --

AUTOSAR CP Release 4.4.0

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This container includes all parameters related to the selection of a server service of Sd. Sd\_ServerServiceSetState is called when this action is

BSWM\_SD\_SERVER\_SERVICE\_DOWN Server service shall be down.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

> *Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

available.

VARIANT-POST-BUILD

*SWS Item* **ECUC\_BswM\_01010 :** 

*Multiplicity* 1

<span id="page-130-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* false

*Post-Build* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_BswM\_01015 :**  *Name* BswMSdServerServiceState

available.

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_BswM\_01007 :**  *Name* BswMSdServerMethodsRef

*Parent Container* BswMSdServerServiceModeRequest

*Description* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* BswMSdConsumedEventGroupRef

**10.2.77 BswMSdServerServiceModeRequest**

*Container Name* BswMSdServerServiceModeRequest

configured.

*SWS Item* **ECUC\_BswM\_01005 :** 

*Parent Container* BswMSdServerServiceModeRequest

*Parent Container* BswMSdConsumedEventGroupModeRequest

in the Sd module.

*Type* Symbolic name reference to [ SdConsumedEventGroup ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This parameter specifies if the corresponding server service shall be down or

*Range* BSWM\_SD\_SERVER\_SERVICE\_AVAILABLE Server service shall be

*Post-build time* --

*Description* This is a reference to a server service in the Sd module.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* Symbolic name reference to [ SdServerService ]

*Description* This is a reference to an eventGroup that is defined within a client service

131 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

This container includes all parameters related to the selection of the transmission mode an I-PDU to be sent by COM. Com\_SwitchIpduTxMode

This parameter corresponds to the parameter "Mode" of the function

This reference corresponds to the parameter "PduId" of the function

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Post-build time* --

is called when this action is configured.

*Description* This parameter defines which transmission mode shall be selected during

*Description* This is a reference to an I-PDU for which the transmission mode shall be

*Scope / Dependency* scope: local

<span id="page-131-0"></span>**10.2.78 BswMSwitchIPduMode**

*SWS Item* **ECUC\_BswM\_00958 :**  *Container Name* BswMSwitchIPduMode

*SWS Item* **ECUC\_BswM\_00960 :**  *Name* BswMSwitchIPduModeValue *Parent Container* BswMSwitchIPduMode

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_BswM\_00959 :**  *Name* BswMSwitchIPduModeRef *Parent Container* BswMSwitchIPduMode

set.

*Type* Symbolic name reference to [ ComIPdu ]

this call.

Com\_SwitchIpduTxMode.

Com\_SwitchIpduTxMode.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Description* 

132 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

POST-BUILD

<span id="page-132-0"></span>**10.2.79 BswMTimerControl**

*SWS Item* **ECUC\_BswM\_01060 :**  *Name* BswMTimerAction *Parent Container* BswMTimerControl

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_BswM\_01061 :**  *Name* BswMTimerValue *Parent Container* BswMTimerControl

*Type* EcucFloatParamDef

*Default value* BSWM\_TIMER\_START

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Name* BswMTimerRef *Parent Container* BswMTimerControl

*SWS Item* **ECUC\_BswM\_01062 :** 

*Type* Reference to [ BswMTimer ]

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_BswM\_01059 :**  *Container Name* BswMTimerControl

timer.

*Range* BSWM\_TIMER\_START --

*Description* This container includes all parameters for the action to start or to stop a

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

> *Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

> *Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Description* Specify the action for the timer. The timer can be started or stopped.

BSWM\_TIMER\_STOP --

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Specify the Timer for which the timer action shall be executed.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Specify the timer value (in seconds) that is used when the timer is started.

133 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

This container includes all parameters related to the triggering of an I-PDU to be sent by COM. Com\_TriggerIPDUSend is called when this action is

This reference corresponds to the parameter "PduId" of the function

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

<span id="page-133-0"></span>**10.2.80 BswMTriggerIPduSend**

*Description* 

*Configuration Parameters* 

*Multiplicity* 1..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

<span id="page-133-1"></span>**10.2.81 BswMUserCallout**

*SWS Item* **ECUC\_BswM\_00834 :**  *Container Name* BswMUserCallout

*SWS Item* **ECUC\_BswM\_00843 :**  *Name* BswMUserCalloutFunction

*Parent Container* BswMUserCallout

*Type* EcucStringParamDef

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_BswM\_00906 :**  *Container Name* BswMTriggerIPduSend

*SWS Item* **ECUC\_BswM\_00907 :**  *Name* BswMTriggeredIPduRef *Parent Container* BswMTriggerIPduSend

configured.

*Type* Symbolic name reference to [ ComIPdu ]

*Description* This is a reference to an I-PDU that should be triggered for transmission.

Com\_TriggerIPDUSend.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

134 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

Actions to initialize other BSW modules

*Description* This container includes all details needed for a user defined function call.

parameters. The parameters are specified during configuration time, and cannot be changed during run time. Any return values passed by the

*Description* This parameter specifies the complete function call including all

callout will be ignored. Example usage can be:

Action to call NvM\_ReadAll() Action to call NvM\_WriteAll()

Each instance of this container defines an action list that is invoked based on the BswM Rules. An action list contains a list of numbered action items

to be processed. An action list can also include other action lists.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

time the rule is evaluated or only when the result of the evaluation changes. This parameter does not have an effect when this action list is executed within another

BSWM\_TRIGGER Action list shall be executed every time

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

the rule is evaluated.

POST-BUILD

the result of the evaluation changes.

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Description* 

*Class* 

*Post-Build Variant* 

*Scope / Dependency* scope: local

<span id="page-134-0"></span>**10.2.82 BswMActionList**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Included Containers* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_BswM\_00809 :** 

*Container Name* BswMActionList

*SWS Item* **ECUC\_BswM\_00894 :**  *Name* BswMActionListExecution

action list.

scope: local

*Container Name Multiplicity Scope / Dependency* 

*Type* EcucEnumerationParamDef

*Parent Container* BswMActionList

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

135 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Post-build time* --

BswMActionListItem 1..\* This container defines an item in an action list.

*Description* This parameter controls if the corresponding action list shall be executed every

*Range* BSWM\_CONDITION Action list shall be executed every time

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

this specific action returns E\_NOT\_OK. Note that this is only applicable for

*Description* This parameter defines if the execution of the action list shall be aborted if

*Description* This parameter defines the index of the action in the action list. It is used

define in which order the actions shall be performed.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

the BswM will report a Det Runtime Error. The ErrorId reported in the Runtime Error is given by the value configured in this parameter.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

actions that have E\_NOT\_OK as a possible return value.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

<span id="page-135-0"></span>**10.2.83 BswMActionListItem**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Range* 128 .. 255 *Default value* 128

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_BswM\_00823 :**  *Container Name* BswMActionListItem

*SWS Item* **ECUC\_BswM\_00902 :**  *Name* BswMAbortOnFail *Parent Container* BswMActionListItem

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_BswM\_00824 :**  *Name* BswMActionListItemIndex *Parent Container* BswMActionListItem

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_BswM\_01050 :** 

*Parent Container* BswMActionListItem

*Type* EcucIntegerParamDef

*Name* BswMReportFailRuntimeErrorId

*Description* This container defines an item in an action list.

136 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description* If this parameter is configured, and this specific action returns E\_NOT\_OK,

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

create a corresponding PPort in its service description.

This container defines a mode request port which the BswM may utilize to send a mode request to a SW-C which is acting as a mode-manager. If this container is referenced by a BswMRteModeRequest, the BswM shall

*Pre-compile time* X VARIANT-PRE-COMPILE, VARIANT-

LINK-TIME, VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

action list or rule.

*Description* The action item can either be an atomic action or a reference to another

*Type* Choice reference to [ BswMAction , BswMActionList , BswMRule ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* -- *Post-build time* --

*Post-Build Variant* 

*Class* 

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Class* 

*Post-Build Variant* 

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Post-Build Variant Value* false

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-136-0"></span>**10.2.84 BswMRteModeRequestPort**

*SWS Item* **ECUC\_BswM\_01022 :**  *Container Name* BswMRteModeRequestPort

*SWS Item* **ECUC\_BswM\_01025 :** 

*Parent Container* BswMRteModeRequestPort

*Name* BswMRteModeRequestPortInterfaceRef

mode request.

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_BswM\_00825 :**  *Name* BswMActionListItemRef *Parent Container* BswMActionListItem

137 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

COMPONENT-PROTOTYPE\*PORT-PROTOTYPE ]

*Description* This is an instance reference to the variable data prototype used for the

*Type* Instance reference to [ VARIABLE-DATA-PROTOTYPE context: SW-

dependency: BswMRteModeRequestVariableDataPrototypeSRRef ==

dependency: BswMRteModeRequestPortInterfaceRef == NULL

BswM must instantiate for the creation of a PPortPrototype in its SWCD.

*Pre-compile time* X VARIANT-PRE-COMPILE, VARIANT-

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

LINK-TIME, VARIANT-POST-BUILD

*Link time* -- *Post-build time* --

*Description* This is a foreign reference to a VariableDataPrototype used for the mode

*Name* BswMRteModeRequestVariableDataPrototypeSRRef

*Type* Foreign reference to [ VARIABLE-DATA-PROTOTYPE ]

*Link time* -- *Post-build time* --

*Description* This container includes a reference to mode switch interface which the

*Link time* -- *Post-build time* --

*Description* Reference to the ModeSwitchInterface of this BswMModeSwitchPort.

*Type* Foreign reference to [ MODE-SWITCH-INTERFACE ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Post-Build Variant Value* false

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

<span id="page-137-0"></span>**10.2.85 BswMSwitchPort**

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_BswM\_00950 :**  *Container Name* BswMSwitchPort

*SWS Item* **ECUC\_BswM\_00951 :**  *Name* BswMModeSwitchInterfaceRef

*Parent Container* BswMSwitchPort

NULL

request.

*SWS Item* **ECUC\_BswM\_01057 :** 

*Parent Container* BswMRteModeRequestPort

138 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

<span id="page-138-0"></span>**10.2.86 BswMGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* BswMGeneral

*SWS Item* **ECUC\_BswM\_00800 :** 

*SWS Item* **ECUC\_BswM\_00938 :**  *Name* BswMCanSMEnabled

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_BswM\_01029 :**  *Name* BswMCanSMIcomEnabled

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_BswM\_00939 :**  *Name* BswMComMEnabled *Parent Container* BswMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_BswM\_00940 :** 

*Description* General configuration parameters of the Basic SW Mode Manager.

*Description* enable/disable CanSM module related BswM API: true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Description* enable/disable CanSM Icom related BswM API: true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Description* enable/disable ComM module related BswM API: true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Container Name* BswMGeneral

*Parent Container* BswMGeneral

139 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Name* BswMDcmEnabled *Parent Container* BswMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_BswM\_00811 :**  *Name* BswMDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_BswM\_00941 :**  *Name* BswMEcuMEnabled *Parent Container* BswMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_BswM\_01072 :**  *Name* BswMEthIfEnabled *Parent Container* BswMGeneral

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* BswMGeneral

*Description* enable/disable Dcm module related BswM API: true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* enable/disable EcuM module related BswM API: true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Description* enable/disable EthIf module related BswM API: true: Enabled false: Disabled

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

140 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X All Variants

*Description* enable/disable EthSM module related BswM API: true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Description* enable/disable FrSM module related BswM API: true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Description* enable/disable Generic Request related BswM API:

true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enable/disable J1939Dcm module related BswM API:

true: Enabled false: Disabled

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* BswMGeneral

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* BswMGeneral

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_BswM\_00942 :**  *Name* BswMEthSMEnabled *Parent Container* BswMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_BswM\_00943 :**  *Name* BswMFrSMEnabled *Parent Container* BswMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_BswM\_00949 :**  *Name* BswMGenericRequestEnabled

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_BswM\_00987 :**  *Name* BswMJ1939DcmEnabled

*Link time* -- *Post-build time* --

141 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* BswMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_BswM\_00965 :**  *Name* BswMJ1939NmEnabled

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_BswM\_00944 :**  *Name* BswMLinSMEnabled *Parent Container* BswMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_BswM\_00945 :**  *Name* BswMLinTPEnabled *Parent Container* BswMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_BswM\_00813 :**  *Name* BswMMainFunctionPeriod

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enable/disable J1939Nm module related BswM API.

true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Description* enable/disable LinSM module related BswM API: true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Description* enable/disable LinTP module related BswM API: true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

142 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Description* The cycle time of the periodic main function of BswM. Defined in seconds .

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Link time* -- *Post-build time* --

*Description* enable/disable Nm module related BswM API: true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Description* enable/disable NvM module related BswM API: true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Description* enable/disable SchM module related BswM API: true: Enabled false: Disabled

*Link time* -- *Post-build time* --

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Parent Container* BswMGeneral

*Type* EcucFloatParamDef

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_BswM\_01071 :**  *Name* BswMNmEnabled *Parent Container* BswMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_BswM\_00946 :**  *Name* BswMNvMEnabled *Parent Container* BswMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_BswM\_00947 :**  *Name* BswMSchMEnabled *Parent Container* BswMGeneral

143 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_BswM\_01047 :**  *Name* BswMSdEnabled *Parent Container* BswMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_BswM\_00812 :**  *Name* BswMVersionInfoApi *Parent Container* BswMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_BswM\_00948 :**  *Name* BswMWdgMEnabled *Parent Container* BswMGeneral

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Description* enable/disable Sd module related BswM API. true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

BswM\_GetVersionInfo().

*Link time* -- *Post-build time* --

true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Description* enable/disable WdgM module related BswM API: true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Link time* -- *Post-build time* --

*Description* Switches the possibility to read the version information with the service

*Link time* -- *Post-build time* --

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

144 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

BswMUserIncludeFiles 0..1 Collection of header file names which shall be included by the

*Description* Collection of header file names which shall be included by the BswM.

The value of this parameter shall be used as h-char-sequence or q-charsequence according to ISO C90 section 6.10.2 "source file inclusion".

The parameter value MUST NOT represent a path, since ISO C90 does not specify how such a path is treated (i.e., this is implementation defined (and additionally depends on the operating system and the underlying file

*Description* Header file name which shall be included by the BswM.

system)).

BswM.

<span id="page-144-0"></span>**10.2.87 BswMUserIncludeFiles**

*Configuration Parameters* 

*Multiplicity* 1..\*

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-144-1"></span>**10.3Published Information**

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_BswM\_00954 :**  *Container Name* BswMUserIncludeFiles

*SWS Item* **ECUC\_BswM\_00955 :**  *Name* BswMUserIncludeFile *Parent Container* BswMUserIncludeFiles

*Type* EcucStringParamDef

145 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

146 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -

<span id="page-146-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00409)

**[SWS\_BswM\_09999]** ⌈ These requirements are not applicable to this specification. ⌋ (SRS\_BSW\_00405, SRS\_BSW\_00170, SRS\_BSW\_00399, SRS\_BSW\_00400,

147 of 147 Document ID 313: AUTOSAR\_SWS\_BSWModeManager - AUTOSAR confidential -