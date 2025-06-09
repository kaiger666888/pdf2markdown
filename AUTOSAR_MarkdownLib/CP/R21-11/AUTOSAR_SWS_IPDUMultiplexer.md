Rework of assembly strategy of a ContainerIpdu that contain ContainedIpdus with Last-is-Best se-

 Shortening of IPDUs if possible Avoid possible interpretation of queue bypass for containers

Improved the structure of the Error

Clarified IpduMRxDynamicPart low-

 Introduced BSW Distribution Concept (CONC\_643) as draft

Changed Document Status from Fi-

 Introduce priority for Tx ContainedI-Pdus with LastIsBest collection se-

Limitations on Container PDU with

minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

1 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

**Document Title** Specification of I-PDU

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Management

Release

Release

Release

Release

Management

Management

Management

**Document Identification No** 182

Multiplexer

**Document Change History**

mantic

sections

mantics

MDT

er multiplicity

nal to published

Header File Cleanup

AUTOSAR CP R21-11

 introduced static multiple-PDU-to-Container handling as draft

minor corrections / clarifications /

updated TX-confirmation handling

minor corrections / clarifications /

Added Multiple PDU to Container

Extension of IpduMSelectorField-

Editorial changes and minor correc-

Revised configuration structure of

dynamic and static segments to enforce layout constraints already by

No major functional change

the configuration structure Few bug fixes and clarifications

Removed chapter(s) on change

Reworked according to the new

of post-build configuration Allowing reception of nothing but

SWS\_BSWGeneral, harmonization

Minor bug fixes and editorial chang-

Added configurable JIT-update

Editorial changes

documentation

the static part

es

Mapping

Length

tions

 added support for MetaData Com-Stack API harmonization minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

revised error definitions

2 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

**Document Change History**

**Date Release Changed by Change Description**

Management

Release

Release

Release Management

Release Management

Release Management

Release

Management

Administration

Administration

Management

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

AUTOSAR CP R21-11

Updated: tables for mandatory and

optional interfaces, SWS\_IpduM\_00020, SWS\_IpduM\_00027, SWS\_IpduM\_00028, SWS\_IpduM\_00032, SWS\_IpduM\_00060, SWS\_IpduM\_00068, SWS\_IpduM\_00083, SWS\_IpduM\_00104, ECUC\_IpduM\_00112, IPDUM117\_Conf,

SWS\_IpduM\_00143 and

IPDUM063, IPDUM064,

variant (Chapter 10), ECUC\_IpduM\_00162, ECUC\_IpduM\_00163, ECUC\_IpduM\_00164 and

SWS\_IpduM\_00165

Legal disclaimer revised

Technical Office

FlexRay to 254 bytes

activities

tions

ded

Removed: IPDUM013, IPDUM030,

Added: pre-compile configuration

 Harmonization of FIBEX multiplexing and AUTOSAR multiplexing Many small corrections based on conformance tests and validation

Fixed generated figures and cap-

SWS improvements by AUTOSAR

Defined maximum I-PDU size for

Document meta information exten-

Small layout adaptations made

IPDUM050\_Conf, IPDUM051\_Conf,

IPDUM065, IPDUM072, IPDUM099

IPDUM162

and IPDUM154

3 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

**Document Change History**

**Date Release Changed by Change Description**

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

Administration

Administration

Administration

AUTOSAR CP R21-11

Integrated into BSW Scheduler

Signature for IpduM\_Transmit made

consistent with rest of stack.

 "Advice for users" revised Revision Information" added Legal disclaimer revised

Initial release

 Sequence diagrams clarified Superfluous text removed Maximum IPDU size clarified

header file structure

4 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

AUTOSAR CP R21-11

5 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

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

AUTOSAR CP R21-11

10.2.20 [IpduMContainerTxPdu.........................................................................93](#page-92-0) 10.2.21 IpduMContainedTxPdu [........................................................................96](#page-95-0) 10.2.22 [IpduMMainFunctionRx.......................................................................100](#page-99-0) 10.2.23 IpduMMainFunctionTx [.......................................................................101](#page-100-0) 10.3 [Published Information...............................................................................102](#page-101-0) 10.3.1 IpduMPublishedInformation [...............................................................102](#page-101-1) 10.4 Configuration Rules [..................................................................................104](#page-103-0) 10.4.1 Selector Field [.....................................................................................104](#page-103-1) 10.4.2 [Placement of static and dynamic parts..............................................105](#page-104-0) 10.4.3 [Multiple PDU to Container Mapping](#page-104-1) ..................................................105 10.4.4 Priority [................................................................................................106](#page-105-0)

11 [Not applicable requirements.....................................................................107](#page-106-0)

8 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

AUTOSAR CP R21-11

9 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

<span id="page-8-0"></span>**1 Introduction and functional overview**

the contents of the multiplexed PDUs from each other.

munication system.

the value of the selector field.

AUTOSAR Basic Software module I-PDU Multiplexer IpduM.

This specification describes the functionality, APIs and the configuration of the

PDU multiplexing means using the same PCI (Protocol Control Information) of a PDU (Protocol Data Unit) with more than one unique layout of its SDU (Service Data Unit). A selector field is a piece of the SDU of the multiplexed PDU. It is used to distinguish

Multiplexing of PDUs is currently known from CAN, but is not restricted to this com-

On sender-side, the I-PDU Multiplexer module is responsible to combine appropriate I-PDUs from COM to new, multiplexed I-PDUs and send them back to the PDU Router. On receiver-side, it is responsible to interpret the content of multiplexed I-PDUs and provide COM with its appropriate separated I-PDUs taking into account

AUTOSAR CP R21-11

10 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

<span id="page-9-0"></span>**2 Acronyms and abbreviations**

*Description:*

Container PDU PDU containing I-PDUs and headers

COM I-PDU I-PDU assembled in the COM module out of COM Signals contained I-PDU I-PDU assembled into or extracted from a Container PDU

Instances of the same Container PDU

IpduM I-PDU I-PDU assembled in the IpduM module out of two COM I-PDUs

segment The static or dynamic part may consist of more than one piece. These pieces are called segments. See also Chapter [7.2.1](#page-20-3) and **[Figure 2](#page-21-0)**.

instance of an I-PDU IpduM I-PDU with one specific layout and content

*Abbreviation / Acronym:*

Instances of a Con-

tainer

dynamic part see [\[4\]](#page-10-4)

selector field see [\[4\]](#page-10-4) signal see [\[5\]](#page-10-5) signal group see [\[5\]](#page-10-5) static part see [\[4\]](#page-10-4)

IpduM I-PDU Multiplexer

multiplexed I-PDU see IpduM I-PDU

AUTOSAR CP R21-11

11 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

AUTOSAR provides a General Specification on Basic Software modules [\[6\],](#page-10-6) which is

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-10-0"></span>**3 Related documentation**

<span id="page-10-7"></span>[1] Layered Software Architecture

AUTOSAR\_SWS\_RTE.pdf

<span id="page-10-5"></span>[5] Specification of Communication AUTOSAR\_SWS\_COM.pdf

<span id="page-10-4"></span>[4] Requirements on I-PDU Multiplexer

AUTOSAR\_SRS\_IPDUMultiplexer.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

**3.2 Related standards and norms**

required specification for IPDU Multiplexer.

**3.3 Related specification**

also valid for IPDU Multiplexer.

<span id="page-10-6"></span><span id="page-10-2"></span>[6] General Specification of Basic Software Modules

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] General Requirements on Basic Software Modules

AUTOSAR\_SRS\_BSWGeneral.pdf

<span id="page-10-1"></span>**3.1 Input documents** 

<span id="page-10-8"></span>[3] Specification of RTE

<span id="page-10-3"></span>None

AUTOSAR CP R21-11

12 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

<span id="page-11-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

taken into account. For more details, see [\[5\]](#page-10-5) and [7.2.4.1.](#page-24-1)

**4.3 Applicability to safety related environments**

<span id="page-11-2"></span>ensured if two or more contained PDUs have each MDT configuration.

tems after repeating certain process steps as required in the IEC 61508.

For transmission of multiplexed I-PDUs, minimum delay time observation cannot be

For transmission of container PDUs with static layout, minimum delay time cannot be

This document has been created in absence of a safety case and a safety plan. Thus, the direct results of this document can only be used within safety relevant sys-

<span id="page-11-1"></span>**4.1 Limitations**

<span id="page-11-3"></span>No restrictions.

AUTOSAR CP R21-11

13 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

**Figure 1 I-PDU Multiplexer in the AUTOSAR Architecture**

**[SWS\_IpduM\_00107]** ⌈The IpduM shall not directly access the AUTOSAR OS.⌋

<span id="page-12-0"></span>**5 Dependencies to other modules**

the modules.

AUTOSAR; see [\[1\]](#page-10-7) and **[Figure 1](#page-12-3)**.

<span id="page-12-3"></span><span id="page-12-1"></span>**5.1 AUTOSAR OS**

<span id="page-12-2"></span>(SRS\_BSW\_00429)

**5.2 RTE (BSW Scheduler)**

The RTE includes the BSW-Scheduler (see [\[3\]\)](#page-10-8).

This chapter lists all the features from other modules that are used by the AUTOSAR IpduM and functionalities that are provided by AUTOSAR IpduM to other modules. Because the IpduM module deals with PDUs that are either sourced or sunk by other modules, care must be taken that shared configuration items are consistent between

The IpduM is arranged next to the PDU Router in the layered architecture of

AUTOSAR CP R21-11

14 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

The IpduM module relies on the BSW-scheduler calling IpduM\_MainFunctionRx and IpduM\_MainFunctionTx at a period as configured in IpduMRxTimeBase or IpduMTx-

The following summarizes the functionality IpduM needs from the PDU Router (for

The following list summarizes the functionality provided by the IpduM module for the

indication interface for incoming I-PDUs, which are de-multiplexed and for in-

sending interface for to be multiplexed I-PDUs and I-PDUs, which are to be

The configuration of the PDU Router module (e.g. look-up tables) must be such that the I-PDUs, which belong to multiplexed I-PDUs and represent a static or a dynamic

The configuration of the PDU-Router module (e.g. look-up tables) must be such that

I-PDUs, which belong to multiplexed I-PDUs and represent a static or a dy-

The configuration of the IpduM module relies on a corresponding configuration of the AUTOSAR COM module. For each multiplexed I-PDU, there need to be different I-PDUs for the static part and each layout of the dynamic part. For further information

The IpduM further assumes that the correct selector field values are already contained in the COM's modules I-PDU representing the dynamic parts. See also

The configuration of Container PDUs/ contained I-PDUs does not depend on the

I-PDUs, which consist of static and dynamic parts to be de-multiplexed

I-PDUs, which are to be assembled into a Container PDU

configured in the COM module, see Chapter [7.1](#page-20-1) and especially **[Figure 2](#page-21-0)**.

sending interface for outgoing I-PDUs (Container or Multiplexed PDUs)

indication of incoming multiplexed or contained I-PDUs

coming Container-PDUs, which are to be disassembled

confirmation of I-PDUs which went out

assembled into a Container PDU

confirmation interface for transmitted I-PDUs

the relevant I-PDUs are routed to IpduM. These are:

namic part of a multiplexed I-PDU

<span id="page-13-1"></span>Container PDUs to be disassembled

part of a multiplexed I-PDU, are routed to the IpduM module.

<span id="page-13-0"></span>TimeBase respectively.

more details see Chapter [8.6\)](#page-52-0):

**5.3 PDU Router**

PDU Router module:

**5.4 COM**

SWS\_IpduM\_00098.

COM configuration.

AUTOSAR CP R21-11

15 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

<span id="page-14-0"></span>**5.5 File structure**

<span id="page-14-1"></span>**5.5.1 Code file structure**

This IpduM SWS does not define the code file structure completely.

AUTOSAR CP R21-11

16 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

<span id="page-15-0"></span>**6 Requirements traceability**

SRS\_BSW\_00003 All software modules shall

SRS\_BSW\_00005 Modules of the µC

SRS\_BSW\_00009 All Basic SW Modules

standard.

SRS\_BSW\_00101 The Basic Software Modu-

function

SRS\_BSW\_00162 The AUTOSAR Basic

SRS\_BSW\_00164 The Implementation of

SRS\_BSW\_00168 SW components shall be

SRS\_BSW\_00171 Optional functionality of a

SRS\_BSW\_00314 All internal driver modules

SRS\_BSW\_00323 All AUTOSAR Basic Soft-

validity

kept short

SRS\_BSW\_00325 The runtime of interrupt

the Basis-SW

service routine

**Requirement Description Satisfied by**

SWS\_IpduM\_00037

SWS\_IpduM\_00999

SWS\_IpduM\_00999

SWS\_IpduM\_00999

SWS\_IpduM\_00999

SWS\_IpduM\_00999

SWS\_IpduM\_00999

SWS\_IpduM\_00028

SWS\_IpduM\_00999

SWS\_IpduM\_00104, SWS\_IpduM\_00105

SWS\_IpduM\_00032, SWS\_IpduM\_00033

provide version and identi-

Abstraction Layer (MCAL) may not have hard coded horizontal interfaces

shall be documented according to a common

le shall be able to initialize variables and hardware in a separate initialization

Software shall provide a hardware abstraction layer

interrupt service routines shall be done by the Operating System, complex drivers or modules

tested by a function defined in a common API in

Basic-SW component that is not required in the ECU shall be configurable at pre-compile-time

shall separate the interrupt frame definition from the

ware Modules shall check passed API parameters for

service routines and functions that are running in interrupt context shall be

fication information

AUTOSAR CP R21-11

SWS\_IpduM\_00999

SWS\_IpduM\_00162

SWS\_IpduM\_00999

SWS\_IpduM\_00032

SWS\_IpduM\_00102

SWS\_IpduM\_00999

SWS\_IpduM\_00999

SWS\_IpduM\_00999

SWS\_IpduM\_00032

SWS\_IpduM\_00084

SWS\_IpduM\_00037

SWS\_IpduM\_00999

SWS\_IpduM\_00999

SWS\_IpduM\_00162, SWS\_IpduM\_00174

SWS\_IpduM\_00026, SWS\_IpduM\_00153,

SWS\_IpduM\_00032, SWS\_IpduM\_00037, SWS\_IpduM\_00040, SWS\_IpduM\_00043, SWS\_IpduM\_00044, SWS\_IpduM\_00060

17 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

SRS\_BSW\_00336 Basic SW module shall be

SRS\_BSW\_00337 Classification of develop-

SRS\_BSW\_00339 Reporting of production

SRS\_BSW\_00344 BSW Modules shall sup-

SRS\_BSW\_00357 For success/failure of an

SRS\_BSW\_00369 All AUTOSAR Basic Soft-

API

SRS\_BSW\_00375 Basic Software Modules

SRS\_BSW\_00377 A Basic Software Module

SRS\_BSW\_00386 The BSW shall specify the

an error

SRS\_BSW\_00405 BSW Modules shall sup-

sets

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00414 Init functions shall have a

meter

SRS\_BSW\_00417 Software which is not part

SRS\_BSW\_00422 Pre-de-bouncing of error

reasons

cific types

able to shutdown

relevant error status

port link-time configuration

API call a standard return type shall be defined

ware Modules shall not return specific development error codes via the

shall report wake-up

can return a module spe-

configuration for detecting

port multiple configuration

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

provide a function to read out the version information of a dedicated module

pointer to a configuration structure as single para-

of the SW-C shall report error events only after the DEM is fully operational.

status information is done

SRS\_BSW\_00423 BSW modules with SWS\_IpduM\_00999

within the DEM

implementation

ment errors

AUTOSAR CP R21-11

18 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

AUTOSAR interfaces shall be describable with the means of the SW-C Temp-

defined and documented in the BSW module descripti-

SRS\_BSW\_00429 Access to OS is restricted SWS\_IpduM\_00107

separate main processing functions for read/receive and write/transmit data

are only allowed to be called from task bodies provided by the BSW

provide the possibility to define RAM segments which are not to be initiali-

zed during startup

defined in a structure

selector field shall be

field within the PDU shall

assign a SDU layout to the unused selector field valu-

module shall be designed in a way that it does not produce any additional

static part shall be derived from the COM configurati-

red to send parts of multiplexed I-PDUs to the IPduM on sender side

rent triggering conditions configurable that define

configurable

be configurable

SWS\_IpduM\_00999

SWS\_IpduM\_00999

SWS\_IpduM\_00999

SWS\_IpduM\_00999

SWS\_IpduM\_00159

SWS\_IpduM\_00173

SWS\_IpduM\_00173

SWS\_IpduM\_00011

SWS\_IpduM\_00097

SWS\_IpduM\_00091

SWS\_IpduM\_00067, SWS\_IpduM\_00068, SWS\_IpduM\_00098, SWS\_IpduM\_00143

SWS\_IpduM\_00089, SWS\_IpduM\_00090,

SWS\_IpduM\_00021, SWS\_IpduM\_00168

late SRS\_BSW\_00427 ISR functions shall be

SRS\_BSW\_00432 Modules should have

path

SRS\_BSW\_00433 Main processing functions

SRS\_BSW\_00437 Memory mapping shall

SRS\_BSW\_00438 Configuration data shall be

SRS\_IpduM\_02802 The position of the selector

SRS\_IpduM\_02803 It shall be possible not to

es

SRS\_IpduM\_02807 The I-PDU Multiplexer

runtime

SRS\_IpduM\_02809 The initial values of the

on

SRS\_IpduM\_02810 The PduR shall be configu-

SRS\_IpduM\_02811 There shall be three diffe-

SRS\_IpduM\_02801 The size in bits of the

Scheduler

on template

AUTOSAR CP R21-11

SWS\_IpduM\_00041, SWS\_IpduM\_00042, SWS\_IpduM\_00086, SWS\_IpduM\_00140

SWS\_IpduM\_00087, SWS\_IpduM\_00088,

SWS\_IpduM\_00015, SWS\_IpduM\_00017, SWS\_IpduM\_00169, SWS\_IpduM\_00171, SWS\_IpduM\_00172, SWS\_IpduM\_00223, SWS\_IpduM\_00224, SWS\_IpduM\_00225,

SWS\_IpduM\_00040, SWS\_IpduM\_00224,

SWS\_IpduM\_00180, SWS\_IpduM\_00181, SWS\_IpduM\_00182, SWS\_IpduM\_00183, SWS\_IpduM\_00184, SWS\_IpduM\_00185, SWS\_IpduM\_00186, SWS\_IpduM\_00187, SWS\_IpduM\_00188, SWS\_IpduM\_00189, SWS\_IpduM\_00190, SWS\_IpduM\_00191, SWS\_IpduM\_00192, SWS\_IpduM\_00193, SWS\_IpduM\_00194, SWS\_IpduM\_00195, SWS\_IpduM\_00196, SWS\_IpduM\_00199, SWS\_IpduM\_00200, SWS\_IpduM\_00201, SWS\_IpduM\_00202, SWS\_IpduM\_00203, SWS\_IpduM\_00207, SWS\_IpduM\_00208, SWS\_IpduM\_00210, SWS\_IpduM\_00211, SWS\_IpduM\_00212, SWS\_IpduM\_00213, SWS\_IpduM\_00214, SWS\_IpduM\_00215, SWS\_IpduM\_00216, SWS\_IpduM\_00217, SWS\_IpduM\_00220, SWS\_IpduM\_00228, SWS\_IpduM\_00229, SWS\_IpduM\_00230, SWS\_IpduM\_00231, SWS\_IpduM\_00254, SWS\_IpduM\_00256, SWS\_IpduM\_00257, SWS\_IpduM\_00261, SWS\_IpduM\_00262

SWS\_IpduM\_00209, SWS\_IpduM\_00219, SWS\_IpduM\_00221, SWS\_IpduM\_00222,

SWS\_IpduM\_00022

SWS\_IpduM\_00152

SWS\_IpduM\_00226

SWS\_IpduM\_00227

SWS\_IpduM\_00022

19 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

SWS\_IpduM\_00260

when the combined multiplexed I-PDUs are sent to

red to send multiplexed I-PDUs for de-multiplexing to the IPduM after they were received from the

red to send confirmations related to multiplexed I-PDUs to IPduM after receiving them from the

depend upon selector field

shall combine the static and the appropriate dynamic part within IPduM

IPduM extracts the static and dynamic parts of the multiplexed I-PDU

COM the static part of the multiplexed I-PDU and the

SRS\_IpduM\_02820 Dynamic I-PDU Mapping SWS\_IpduM\_00175, SWS\_IpduM\_00179,

the lower layer

SRS\_IpduM\_02812 The PduR shall be configu-

lower layer

lower layer

SRS\_IpduM\_02814 The confirmation shall

SRS\_IpduM\_02817 On receiver side the

SRS\_IpduM\_02818 The IPduM confirms to

SRS\_IpduM\_02821 The temporal order of I-

PDUs shall be preserved

dynamic part

SRS\_IpduM\_02816 On sender side the IPduM

SRS\_IpduM\_02813 The PduR shall be configu-

AUTOSAR CP R21-11

SWS\_IpduM\_00177

SWS\_IpduM\_00259

SWS\_IpduM\_00247

SWS\_IpduM\_00178, SWS\_IpduM\_00248, SWS\_IpduM\_00249, SWS\_IpduM\_00258,

SWS\_IpduM\_00204, SWS\_IpduM\_00205, SWS\_IpduM\_00206, SWS\_IpduM\_00207, SWS\_IpduM\_00250, SWS\_IpduM\_00251

SWS\_IpduM\_00234, SWS\_IpduM\_00235, SWS\_IpduM\_00236, SWS\_IpduM\_00237, SWS\_IpduM\_00238, SWS\_IpduM\_00240, SWS\_IpduM\_00241, SWS\_IpduM\_00242, SWS\_IpduM\_00245, SWS\_IpduM\_00246,

20 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

SRS\_IpduM\_02822 Two different Header Sizes

dynamic

Container

SRS\_IpduM\_02824 The ID used in the header

SRS\_IpduM\_02823 The position of I-PDUs

shall be supported

inside a Container shall be

shall be independent of the

SRS\_IpduM\_02825 Static I-PDU Mapping SWS\_IpduM\_00232, SWS\_IpduM\_00233,

AUTOSAR CP R21-11

21 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

There are two different approaches of multiplexing several I-PDUs into one resulting

**I-PDU Multiplexing** means using the same I-PDU ID transferred from the PDU Router to the Communication Hardware Abstraction Layer with more than one unique

**Multiple PDU to Container Mapping** means collecting several I-PDUs into one Container PDU. This Container PDU is then transferred via PduR as one (large) I-PDU. This way advantage of the larger frame sizes of newer bus systems can be taken, allowing an efficient usage of the bandwidth in combination with smaller I-PDU sizes

**[SWS\_IpduM\_00097]** ⌈The IpduM shall be implemented so that no other modules depend on it and that it is be possible to build a system without the IpduM module if it

A multiplexed I-PDU consists of a static part and a dynamic part, where the static part consists of zero or more signals or signal groups. The dynamic part consists of

The dynamic part of an I-PDU is comparable with a union of the programming language *C*. Depending on the value of the selector field inside the I-PDU, the actual

The position of the static and the dynamic part are configurable per I-PDU. The static

Only one selector field can be defined for each multiplexed I-PDU. The value of the selector field defines how the content of the dynamic part of the I-PDU will be interpreted. The selector field has a configurable size between 1 and 16 contiguous bits

See Chapter [10.2.1](#page-60-0) for an overview of the IpduM configuration. Chapter [10.4](#page-103-0) defines

Multiplexing of PDUs is originally known from CAN, but it is not restricted to this communication system. The IpduM is layered next to the PDU Router above the interface layer (Communication Hardware Abstraction) in the AUTOSAR layer architec-

the selector field and one or more signals or signal groups; see **[Figure 2](#page-21-0)**.

and its position can be defined by configuration, see [ECUC\\_IpduM\\_00054.](#page-83-1)

and the dynamic part can be subdivided into different segments.

<span id="page-20-0"></span>**7 Functional specification**

PDU being transferred on the bus:

layout of this I-PDU; see also [\[1\].](#page-10-7)

<span id="page-20-2"></span>is not needed.⌋ (SRS\_IpduM\_02807)

**7.2 I-PDU Multiplexing**

<span id="page-20-3"></span>**7.2.1 Definitions and Layout**

layout of the I-PDU is selected.

the configuration rules.

<span id="page-20-1"></span>**7.1 General**

(usually 8 bytes).

AUTOSAR CP R21-11

dynamic segment 1

D 3

D 6

D 9

D 4

static part I-PDU may be shortened

22 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

<span id="page-21-0"></span>**Figure 2 Possible layout of a multiplexed I-PDU with shortened static part**

A segment of the dynamic or static part contains either a single signal or

D 7

signal group or a collection of signals and signal groups.

D 0

D 5

D 0

ture and therefore this feature could be used for all bus systems, which can be han-

dynamic segment 0

size of selector field

The position and size of all static and dynamic segments must be the same for all possible layouts of one multiplexed I-PDU. The Selector Field (SF) is included in one dynamic

dynamic part I-PDU in COM

dynamic part I-PDU in COM

dynamic part I-PDU in COM

D 2

S 3

D 2

0 0

0 1

1 0

D 1

static part I-PDU in COM

segment (here dynamic segment 0).

static segment 1

mulitplexed I-PDU

S F

start of the selector field

static segment 0

S 0

S 1

S 2

dled by the PDU Router, for example FlexRay.

IpduM I-PDU

COM I-PDU static part containing signals S0, S1, S2 and S3

COM I-PDU dynamic part layout 00 containing signals D0, D1, D2, D3 and D4

COM I-PDU dynamic part layout 01 containing signals D2,

COM I-PDU dynamic part layout 10 containing signals D0, D7, D8 and D9

D5 and D6

AUTOSAR CP R21-11

S 3

dynamic part I-PDUs may be shortened

S 1

mulitplexed I-PDU

static part I-PDU in COM

static segment

S 0

23 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

**Figure 3 Possible layout of a multiplexed I-PDU with shortened dynamic parts**

dynamic part I-PDU in COM

dynamic part I-PDU in COM

D 4

D 2

D 1

dynamic segment

D 0

D 3

0 0

0 1

S F

There is one COM I-PDU for the static part and one COM I-PDU for each layout of the dynamic part of one multiplexed IpduM I-PDU, so the IpduM combines at most

**[SWS\_IpduM\_00098]** ⌈The IpduM module shall not set the selector field.⌋

The IpduM module relies on the configuration of the COM module. For each dynamic layout, an I-PDU needs to be configured in COM. Such I-PDUs already have to contain the correct selector field value. The selector field values in COM can be initialized by configuring them as signals that are initialized with an init value but are never

**[SWS\_IpduM\_00173]** ⌈The IpduM shall respect the IpduMByteOrder when interpret-

For a detailed description of the transmission and reception of a multiplexed I-PDU

**[SWS\_IpduM\_00140]** ⌈It shall be allowed to optimize the Rx- and Tx-Confirmation path from the IpduM module via the PDU Router module to the COM layer to call the COM API directly from the IpduM module without including the PDU Router. This

ing the selector field value.⌋ (SRS\_IpduM\_02801, SRS\_IpduM\_02802)

<span id="page-22-0"></span>**7.2.2 General**

two I-PDUs of COM.

IpduM I-PDU

COM I-PDU static part containing signals S0, S1 and S3

COM I-PDU dynamic part layout 00 containing signals D0,

COM I-PDU dynamic part layout 01 containing signals D3

D1 and D2

and D4

(SRS\_IpduM\_02809)

written after initialization.

see Chapter [7.2.4](#page-24-0) and [7.2.5.](#page-27-0)

AUTOSAR CP R21-11

24 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

shall be indicated by setting the published parameter IpduMRxDirectComInvocation

In case of the COM invocation, optimization as defined above IpduM.c needs to in-

The IpduM module provides an initialization function IpduM\_Init defined in SWS\_IpduM\_00032. This function initializes all internal global variables and the buff-

The environment of the IpduM shall call IpduM\_Init before calling any other function

The implementer has to ensure that IPDUM\_E\_UNINIT is returned in development mode in case an API function (except IpduM\_MainFunctionTx, IpduM\_MainFunctionRx and IpduM\_GetVersionInfo) is called before the module is

For the I-PDU data transmission pathway through the IpduM module, a buffer is allocated inside the IpduM module. This buffer needs to be initialized because it might be transmitted before it has been fully populated with data by the COM module. The initialization data of this buffer is derived from the initial values of the COM module's

1) **[SWS\_IpduM\_00067]** ⌈The IpduM shall initialize its internal transmit buffers with the configured pattern IpduMIPduUnusedAreasDefault.⌋

2) **[SWS\_IpduM\_00068]** ⌈The initial signal values of the initial dynamic part shall be set according to initial values of the referenced COM I-PDU (IpduMInitialDynamicPart -> IpduMTxDynamicPart -> IpduMTxDynamicPduRef).⌋

3) **[SWS\_IpduM\_00143]** ⌈The initial signal values of the static part shall be set according to the intial values of the referenced COM I-PDU (IpduMTxStat-

The selector field is contained within one segment of the intial dynamic part and

For optimization, the initial bit pattern for the buffer can be worked out at configura-

icPart -> IpduMTxStaticPduRef)⌋ (SRS\_IpduM\_02809)

to TRUE, see ECUC\_IpduM\_00142. ⌋ (SRS\_IpduM\_02812)

ers of the IpduM I-PDUs. For more details, see Chapter [8.3.1.](#page-46-0)

<span id="page-23-0"></span>clude Com.h.

**7.2.3 Initialization**

of the IpduM module.

configuration as follows:

(SRS\_IpduM\_02809)

(SRS\_IpduM\_02809)

therefore is initialized implicitly.

tion-time and then copied at run-time.

initialized.

AUTOSAR CP R21-11

25 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Inside COM, there are separated I-PDUs for the static part and one for each dynamic

The static part and the dynamic parts are treated in COM as separate I-PDUs with

**[SWS\_IpduM\_00015]** ⌈For a multiplexed I-PDU IpduM shall merge the corresponding two COM I-PDUs representing the associated static part and the last received dynamic part into one single IpduM I-PDU with a new unique I-PDU ID. IpduM shall send out this new IpduM I-PDU to the PDU Router module, see also **[Figure 1](#page-12-3)**.⌋

All control functionalities like deadline monitoring of the COM I-PDUs and update-bit evaluation are out of the scope of the IpduM and have to be done by the COM layer. For details about the timing-behavior of the new combined I-PDU see Chapter

The IpduM module provides an IpduM\_Transmit function so that the PDU Router is

**[SWS\_IpduM\_00017]** ⌈The function IpduM\_Transmit shall assemble the multiplexed I-PDU, using the related static and dynamic part, and transmit it according to the trigger conditions/ modes as defined in SWS\_IpduM\_00021 and

As defined in Chapter [7.2.3,](#page-23-0) each outgoing I-PDU has an initial value so that, should an I-PDU be transmitted by the IpduM module before both static and dynamic parts have been sent from COM to the IpduM, a value defined by the configuration is

**[SWS\_IpduM\_00152]** ⌈As long as no transmission confirmation for the IpduM I-PDU is received (regardless of the result), the function IpduM\_Transmit shall return E\_NOT\_OK for any new transmission request from the upper layer with a COM

The IpduM module relies here on a configured transmission configuration in the lower

In case a multiplexed I-PDU is only triggered for sending by either updating the dynamic or static part, the non-triggering part might be overwritten if updated multiple

For details about the trigger of the transmission, see Chapter [7.2.4.2.](#page-25-0)

able to initiate the transmission of an I-PDU; see SWS\_IpduM\_00043.

I-PDU belonging to the same IpduM I-PDU.⌋ (SRS\_IpduM\_02814)

<span id="page-24-0"></span>**7.2.4 Transmission**

their own I-PDU IDs.

(SRS\_IpduM\_02816)

**7.2.4.1 Transmission request**

times between two transmissions.

ECUC\_IpduM\_00125.⌋ (SRS\_IpduM\_02816)

<span id="page-24-1"></span>[7.2.4.2.](#page-25-0)

transmitted.

layer.

part of a multiplexed I-PDU.

AUTOSAR CP R21-11

26 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

**[SWS\_IpduM\_00168]** ⌈In case the transmission of a multiplexed I-PDU is triggered by the update of one part and IpduMJitUpdate is configured to true for the second part, the IpduM module shall update the second part via

The IpduM module receives the static and the dynamic part of a multiplexed I-PDU by separated two transmission requests as two single COM I-PDUs from the PDU

**[SWS\_IpduM\_00021]** ⌈The IpduM module shall be configurable to send a transmission request for the new multiplexed I-PDU to the PDU Router because of the follow-

does not trigger transmission because of receiving anything of this I-PDU

The four trigger conditions/ modes defined by SWS\_IpduM\_00021 allow controlling the transmission mode of the new assembled I-PDU by the transmission modes of

Not all of four trigger conditions/ modes defined by SWS\_IpduM\_00021 guarantee the minimum delay time between consecutive transmissions of different instances of multiplexed I-PDUs, because if the transmission is triggered by static and dynamic part or only by the dynamic part, COM does not take care for the minimum delay time. COM treats the static part and the different dynamic parts as unrelated stand-

The configuration "does not trigger transmission because of receiving anything" is needed if an I-PDU is only sent out because of a TriggerTransmit of a lower layer. With the API IpduM\_TriggerTransmit it is possible for lower layers to trigger a send

In case the IpduMTxTriggerMode is None and the lower layer triggers the transmission via IpduM\_TriggerTransmit, the IpduMTxConfirmationPduId needs to be configured since this ID is also used for resolving the I-PDU in case of

Sometimes it may be unwanted that the IpduM module not just sends out the locally stored parts, since these parts may contain outdated information e.g. update-bits. Therefore, the IpduM supports a per part configurable just-in-time update mecha-

(IpduMTxTriggerMode None) in case of TriggerTransmit

For configuration, see [ECUC\\_IpduM\\_00052.](#page-68-1)⌋ (SRS\_IpduM\_02811)

<span id="page-25-0"></span>**7.2.4.2 Transmission trigger**

ing trigger conditions/ modes:

 receiving a static part receiving a dynamic part

receiving a static or a dynamic part

the single I-PDUs sent by COM, see also [\[5\].](#page-10-5)

IpduM\_TriggerTransmit, see also ECUC\_IpduM\_00158.

**7.2.4.3 Just-In-Time update of parts**

Router module.

alone I-PDUs.

out of an I-PDU.

nism.

AUTOSAR CP R21-11

27 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

PduR\_IpduMTriggerTransmit before the multiplexed I-PDU is sent out via

**[SWS\_IpduM\_00169]** ⌈In case the contents of a multiplexed I-PDU is requested via IpduM\_TriggerTransmit, the IpduM module shall update all parts which have IpduMJitUpdate configured to *true* before returning the contents of the multiplexed

**[SWS\_IpduM\_00223]** ⌈In case the IpduM shall update the dynamic part just-in-time, the latest dynamic part sent by the upper layer shall be updated or the dynamic part referenced by IpduMInitialDynamicPart if no dynamic part was sent before.⌋

**[SWS\_IpduM\_00171]** ⌈In case the transmission of a multiplexed I-PDU is triggered by the update of one part and IpduMJitUpdate is configured to *true* for the second part, the multiplexed I-PDU shall not be send if the JIT-update request via

**[SWS\_IpduM\_00172]** ⌈In case the contents of a multiplexed I-PDU is requested via IpduM\_TriggerTransmit and IpduMJitUpdate is configured to *true* for any multiplexed part, IpduM\_TriggerTransmit shall return E\_NOT\_OK if any of the JIT-update requests via PduR\_IpduMTriggerTransmit return E\_NOT\_OK.⌋ (SRS\_IpduM\_02816)

Transmission confirmations are given to the IpduM module by the PDU Router ac-

**[SWS\_IpduM\_00022]** ⌈If the IpduM receives a TxConfirmation for a specific IpduM I-PDU, it shall translate this confirmation into the corresponding confirmations for the COM I-PDUs, which were contained in the last sent out multiplexed IpduM I-PDU.⌋

Depending on the configuration of IpduMTxDynamicConfirmation (ECUC\_IpduM\_00163) and IpduMTxStaticConfirmation (ECUC\_IpduM\_00164), the IpduM will pass zero, one or two confirmations towards COM for one send request. The number of confirmations given to the upper layer does not depend on the

a) If neither IpduMTxDynamicConfirmation nor IpduMTxStaticConfirmation for the corresponding IpduMTxRequest is configured to true, no COM confirmation is

b) If IpduMTxStaticConfirmation is configured to true but and IpduMTxDynamic-Confirmation is configured to false (or vice versa), then only one COM confirma-

c) If both IpduMTxStaticConfirmation and IpduMTxDynamicConfirmation is configured to true, then two COM confirmations are generated; to the I-PDU represent-

ing the static part and the I-PDU representing the dynamic part.

PduR\_IpduMTriggerTransmit returns E\_NOT\_OK.⌋ (SRS\_IpduM\_02816)

cording to the configuration of the I-PDUs in the PDU Router.

PduR\_IpduMTransmit.⌋ (SRS\_IpduM\_02811)

I-PDU.⌋ (SRS\_IpduM\_02816)

**7.2.4.4 Transmission confirmation**

(SRS\_IpduM\_02813, SRS\_IpduM\_02818)

IpduMTxTriggerMode.

**Examples:**

generated.

tion is generated.

(SRS\_IpduM\_02816)

AUTOSAR CP R21-11

28 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

IpduM supports a mapping of several I-PDUs to one Container PDU. Both contained and Container PDUs are *regular* PDUs from PduR's point of view. The Container layout can either be dynamically defined using headers in front of the contained I-PDUs or statically without headers but defined static positions for contained I-PDUs.

In case two transmission confirmatios are generated, they are obviously equal, since

Every I-PDU which is received by the Communication Hardware Abstraction (CAN Interface, Lin Interface, FlexRay Interface) is given to the PDU Router. The PDU Router routes multiplexed I-PDUs to the IpduM module. The IpduM module separately routes the static and dynamic parts of the multiplexed I-PDU to their destinations.

It is known at configuration-time which incoming I-PDU IDs correspond to multiplexed I-PDUs with a static part configured. The I-PDU ID is all that is necessary to work out

There are no requirements to handle or notify wrongly configured parts. Hence, if the received I-PDU contains segments not configured for reception on this ECU, they will be ignored silently. Furthermore, if an I-PDU is configured with a PduLength of 0, it

This situation might occur in a gateway setting, if a multiplexed I-PDU is always routed onto another bus by the PDU Router, but contains a signal in one dynamic part that must be passed to the application. In this case, the multiplexed PDU would have

The requirements of this section only apply if IpduMMetaDataSupport is configured to

**[SWS\_IpduM\_00225]** ⌈If IpduMTxTriggerMode is configured to a different value than *NONE*, the IpduM shall use the MetaData of the triggering part for sending of the

**[SWS\_IpduM\_00226]** ⌈If IpduMTxTriggerMode is configured to *NONE*, the IpduM shall use the MetaData of the last updated part for sending of the multiplexed I-PDU.⌋

**[SWS\_IpduM\_00227]** ⌈On receiver side the IpduM shall forward the received

<span id="page-27-2"></span>MetaData along with all demultiplexed parts.⌋ (SRS\_IpduM\_02817)

will also be ignored silently, since no meaningful processing can be configured.

<span id="page-27-0"></span>they are derived from the same I-PDUM transmission confirmation.

**7.2.5 Reception**

if there is a static part present.

<span id="page-27-1"></span>to be routed to the IpduM as well.

multiplexed I-PDU.⌋ (SRS\_IpduM\_02816)

**7.3 Multiple-PDU-to-Container handling**

**7.2.6 Metadata handling**

(SRS\_IpduM\_02816)

*true*.

AUTOSAR CP R21-11

29 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

The IpduM supports two different header sizes for dynamic Container PDUs (see

 IPDUM\_HEADERTYPE\_SHORT with 24 bit ID and 8 bit length IPDUM\_HEADERTYPE\_LONG with 32 bit ID and 32 bit length

IpduM relies on PduR beeing configured to forward send-PDUs mapped to a Con-

**Figure 4 Layout of a dynamic Container**

<span id="page-28-1"></span>**DRAFT: [SWS\_IpduM\_00175]** ⌈Inside a dynamic Container PDU IpduM shall place the header of a contained I-PDU in front of the contained I-PDU.⌋

For dynamic Container PDUs, there is no configuration of the positions of contained I-PDUs inside the Container PDU, thus the position of an arbitrary contained I-PDU is determined by the length of payload (DLC) and headers of the preceding (added

The number of I-PDUs contained in a Container PDU is limited by the maximum size

The following approaches regarding the order inside the Container I-PDU are possi-

 retained order (See SWS\_IpduM\_00179 and SWS\_IpduM\_00209): the order of the contained I-PDUs inside the Container PDU will be retained. This way all contained I-PDUs are extracted in the same order as they have been put

order by priority: the order of the contained I-PDUs inside the Container PDU

<span id="page-28-0"></span>tainer-PDU and received Container-PDUs to IpduM.

See also **[Figure 4](#page-28-1)**: Layout of a dynamic Container PDU.

of the Container PDU (PDULength of ECUC-PDU).

into the Container PDU.

is based on the configured priority

[ECUC\\_IpduM\\_00183:](#page-85-1) IpduMContainerHeaderSize):

**7.3.1 Dynamic Container Layout**

(SRS\_IpduM\_02820)

before) contained I-PDUs.

ble:

AUTOSAR CP R21-11

30 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

The header sizes are configured per Container PDU via IpduMContainerHeaderSize. Thus, it is valid for the whole Container PDU. Mixing of header sizes inside one Con-

**[SWS\_IpduM\_00177]** ⌈Each I-PDU header shall consist of ID field and length field in

**DRAFT: [SWS\_IpduM\_00178]** ⌈Placing of headers and payloads of contained I-PDUs inside a dynamic Container PDU shall be contiguous without any gap.⌋

Rationale: This allows iterating over a Container PDU by considering the header size

This has to be ensured by the implementation of the container collection algorithm, since contained I-PDUs have no dedicated (configured) position inside a Container

To enable the static container layout, the IpduMContainerHeaderSize of the Contain-

**DRAFT: [SWS\_IpduM\_00232]** ⌈If the IpduMContainerHeaderSize is set to *IPDUM\_- HEADERTYPE\_NONE*, the IpduM module shall statically place the contained I-PDUs within the Container PDU according to their configured IpduMContainedTxPduOffset⌋

For the Static Container Layout only contained I-PDUs with IpduMContainedTxPduCollectionSemantics set to *IPDUM\_COLLECT\_LAST\_IS\_BEST* is sup-

The requirements within this chapter and its subchapters apply to the transmission

IpduM collect transmission requests for contained I-PDUs from the upper layers per Container PDU. Along with a transmission request the IpduM has to provide a buffer

 In case the Container PDU has IpduMContainedTxPduCollectionSemantics set to IPDUM\_COLLECT\_QUEUED, the IpduM store the corresponding con-

 In case the Container PDU has IpduMContainedTxPduCollectionSemantics set to IPDUM\_COLLECT\_LAST\_IS\_BEST, the IpduM has to store transmission requests. If a Container PDU is transmitted, the IpduM fetching the data

for the corresponding contained I-PDUs based on the configuration:

er PDU has to be configured to *IPDUM\_HEADERTYPE\_NONE*.

the byte order determined by IpduMHeaderByteOrder.⌋ (SRS\_IpduM\_02822)

tainer PDU is not supported.

(SRS\_IpduM\_02823)

(SRS\_IpduM\_02825)

**7.3.3 Transmission**

<span id="page-29-0"></span>PDU.

and payload lengths (DLC from header).

**7.3.2 Static Container Layout**

<span id="page-29-1"></span>ported (see ECUC\_IpduM\_00198).

**7.3.3.1 Transmission request**

tained I-PDU internally

for Dynamic Containers and Static Containers.

AUTOSAR CP R21-11

of the contained I-PDUs according to the transmission requests from the I-

Independ of the buffer strategy, if a transmission request for a Contained I-PDU is indicated, the specification use the term that a "transmission request of a contained I-

The trigger condition for a transmission of a Container PDU is influenced by several

**[SWS\_IpduM\_00181]** ⌈ When assigning a transmission request of a contained I-PDU to a Container PDU which has not been triggered yet, and if IpduMContainedTxPduTrigger is set to *IPDUM\_TRIGGER\_ALWAYS*, the Container PDU shall

**[SWS\_IpduM\_00201]** ⌈ When assigning a transmission request of a contained I-PDU to a Container PDU with the parameter IpduMContainerTxFirstContainedPduTrigger set to TRUE, the Container PDU shall be queued for tranmission.⌋

**[SWS\_IpduM\_00184]** ⌈ When assigning the first transmission request of a contained I-PDU to a Container PDU and either IpduMContainerTxSendTimeout of the Container PDU or IpduMContainedTxPduSendTimeout of the contained I-PDU is configured greater than zero, the IpduM module shall start the transmission timer of the Container PDU. The timer shall be initialized with the smaller non zero value of IpduMContainerTxSendTimeout and IpduMContainedTxPduSendTimeout.⌋

**[SWS\_IpduM\_00185]** ⌈ When a transmission request of a contained I-PDU is assigned to a Container PDU, the transmission timer of the Container PDU shall be updated with the contained I-PDU's timeout (IpduMContainedTxPduSendTimeout) if

**[SWS\_IpduM\_00186]** ⌈When the transmission timer of the Container PDU defined by SWS\_IpduM\_00184 has elapsed, the Container PDU shall be triggered.⌋

it is less than the remaining time of the Container PDU.⌋ (SRS\_IpduM\_02820)

Rationale: This way a transmission is requested for a time-triggered bus.

IpduMContainedTxPduTrigger*: IPDUM\_TRIGGER\_ALWAYS,* 

PDU buffer of the corresponding upper layer.

PDU is assigned to a Container PDU".

configurable transmission trigger:

(SRS\_IpduM\_02820)

(SRS\_IpduM\_02820)

(SRS\_IpduM\_02820)

**7.3.3.2 Transmission trigger condition**

*IPDUM\_TRIGGER\_NEVER*

 IpduMContainerTxSendTimeout IpduMContainedTxPduSendTimeout IpduMContainerTxSizeThreshold

IpduMContainerTxFirstContainedPduTrigger

Exceed maximum size of the Container PDU

be triggered immediately.⌋ (SRS\_IpduM\_02820)

31 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Note: If neither the IpduMContainedTxPduSendTimeout nor the IpduMContainerTx-SendTimeout is provided to the Container PDU and its Contained PDUs, the IpduM

AUTOSAR CP R21-11

32 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

module will not trigger the Container PDU by the transmission timer of the Container

**[SWS\_IpduM\_00180]** ⌈ When assigning a transmission request of a contained I-PDU to a Container PDU that has not been triggered yet, and if the resulting payload of this Container PDU is bigger than IpduMContainerTxSizeThreshold, then the Con-

Note: The transmission trigger condition if exceeding the maxium size of the Con-

Please note, "assembly of a Container PDU" is a generic phrase to describes the delivery of a Container PDU to the lower layer. If queueing is used (see chapter [7.3.3.5\)](#page-33-0), then the phrase denote to fetch a instance of a Container PDU from the internal queue. If last is best collection semantic is used (see 7.3.3.6), then the

According to the evaluated trigger conditions, a Container PDU is triggered for

In case IpduMContainerTxTriggerMode is set to IPDUM\_DIRECT, the Con-

tainer PDU is assembled when the trigger condition result in a transmission of

IPDUM\_TRIGGERTRANSMIT, the Container PDU is assembled when the lower layer indicate via IpduM\_TriggerTransmission the readiness of the

Independent how the Container PDU is conveyed to the transmission hardware buff-

**[SWS\_IpduM\_00188]** ⌈ When a Container PDU is triggered and IpduMContainerTx-TriggerMode is set to IPDUM\_DIRECT, IpduM shall assemble the Container PDU and handle the transmission process with respect to the configuration for the transmission queue (please refer to SWS\_IpduM\_00261 and SWS\_IpduM\_00262).⌋

**[SWS\_IpduM\_00254]** ⌈When a Container PDU is triggered and IpduMContainerTx-TriggerMode is set to IPDUM\_TRIGGERTRANSMIT, IpduM shall invoke PduR\_IpduMTransmit with SduDataPtr set to NULL and SduLength according the

 For static Container PDUs the SduLength shall be calculated with respect to IpduMUpdateBitPosition (see [SWS\_IpduM\_00241]), IpduMContainedTxPduOffset (see [SWS\_IpduM\_00242]) and length of last contained I-PDU, if having dynamic PDU length configured (see [SWS\_IpduM\_00246])

er, the trigger of a Container PDU result in a call of PduR\_IpduMTransmit.

tainer PDU is specified in **SWS\_IpduM\_00182, SWS\_IpduM\_00183** and

phrase denote to fetch the data from the according upper layer

(IPDUM\_DIRECT or IPDUM\_TRIGGERTRANSMIT):

In case IpduMContainerTxTriggerMode is set to

hardware to transmit the Container PDU

transmission. The tranmission process depends on the configuration

PDU (no timeout-based triggering for the Container PDU).

tainer PDU shall be triggered.⌋ (SRS\_IpduM\_02820)

**7.3.3.3 Assembly of Container PDUs**

the Container PDU

(SRS\_IpduM\_02820)

following preconditions:

**SWS\_IpduM\_00231**

AUTOSAR CP R21-11

For dynamic Container PDUs the SduLength shall be calculated as specified

**[SWS\_IpduM\_00256]** ⌈When a Container PDU has been triggered and IpduMContainerTxTriggerMode is set to IPDUM\_TRIGGERTRANSMIT, IpduM shall assemble the Container PDU in the context of the API call IpduM\_TriggerTransmit. ⌋ (

SWS\_IpduM\_00189 has to be considered for the transmission process

 Container PDUs with IpduMContainerTxTriggerMode set to IPDUM\_TRIGGERTRANSMIT are assembled in the context of IpduM\_TriggerTransmit. Therefore the IpduM has to consider the following

 Container PDUs with IpduMContainerTxTriggerMode set to IPDUM\_TRIGGERTRANSMIT, transmission requests are continuously col-

o For contained I-PDUs where IpduMContainedTxPduCollectionSemantics set to IPDUM\_COLLECT\_QUEUED: Contained I-PDUs could be added to Container PDUs until the Container PDU is fetched (see [SWS\\_IpduM\\_00194\)](#page-34-0) or unless maximum size of the Container PDU is

o For contained I-PDUs where IpduMContainedTxPduCollectionSemantics is set to IPDUM\_COLLECT\_LAST\_IS\_BEST: transmission requests or updates of contained PDUs are considered until the

o The calculated minimum requested SduLength of a Container PDU within the call of PduR\_IpduMTransmit (requested SduLength) could be different from the calculated SduLength of a Container PDU, when the Container PDU is assembled within the call of IpduM\_TriggerTransmit

 If using IpduMContainedTxPduCollectionSemantics set to IPDUM\_COLLECT\_QUEUED, actual SduLength could be equal

 If using IpduMContainedTxPduCollectionSemantics set to IPDUM\_COLLECT\_LAST\_IS\_BEST, actual SduLength could be equal, greater or shorter as the requested SduLength. A shorter length is possible, if a contained I-PDU with dynamic PDU length was updated to a shorter length after PduR\_IpduMTransmit was

Container PDU is fetched (see SWS\_IpduM\_00256)

or greater as the requested SduLength

o The SduDataPtr has to be set to NULL, to indicate that the Container

o The SduLength has to be set to the length with respect to the current available transmission requests. This is the minimum requested length to be considered by the lower layer. In the subsequential corresponding IpudM\_TriggerTransmit call, the lower layer has to provide an available buffer length which is equal or greater than the minmum requested

in [SWS\_IpduM\_00187].⌋ (SRS\_IpduM\_02820)

points for call of PduR\_IpduMTransmit:

PDU is not assembled yet

lected, even after a call of PduR\_IpduMTransmit:

length.

not exceeded

(actual SduLength):

SRS\_IpduM\_02820)

Note:

33 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

AUTOSAR CP R21-11

called and before the corresponding call of

IpduM\_TriggerTransmit

the next instance of that Container PDU.⌋ (SRS\_IpduM\_02820)

more contained I-PDUs can be added to this instance.

tained I-PDU is visible on the wire.

queue.⌋(SRS\_IpduM\_02820)

PduR\_IpduMTransmit.⌋(SRS\_IpduM\_02820)

**[SWS\_IpduM\_00189]** ⌈ The IpduM shall wait for the transmission confirmation (regardless of the result) of a Container PDU before invoking PduR\_IpduMTransmit for

Note: The IpduM module relies here on a configured transmission confirmation for

**[SWS\_IpduM\_00196]** ⌈ If the IpduM receives a transmission confirmation for a specific Container PDU, it shall translate this confirmation into the corresponding confirmations for those contained I-PDUs having IpduMContainedTxPduConfirmation set to *TRUE* and were contained in the last transmission of this specific Container PDU. This shall result in multiple TxConfirmations, if the same contained I-PDU was present more than once in this transmitted specific Container PDU.⌋

For contained I-PDUs where the IpduMContainedTxPduCollectionSemantics set to IPDUM\_COLLECT\_QUEUED a queueing of Container PDUs can be used (see [SWS\_IpduM\_00260]). In this case more than one instance of a Container PDU has to be kept by the IpduM, up to IpduMContainerQueueSize instances can be stored in addition to the current instance. The current instance is one instance of the Container PDU that currently contained I-PDUs are being added to. After this instance has either been queued or copied to the lower layer, i.e. after a TriggerTransmit or Transmit API call depending on the configuration of IpduMContainerTxTriggerMode, no

Note: Queued collection semantics guarantees that every instance/ value of the con-

[**SWS\_IpduM\_00261**] ⌈If a PDU Container is queued for transmission, and

**[SWS\_IpduM\_00262]** ⌈If a PDU Container is queued for transmission, and

IpduMContainerQueueSize is >1, IpduM shall call store the Container PDU in a

IpduMContainerQueueSize is not set (or set to 1), IpduM shall call

**7.3.3.4 Transmission confirmation**

that Container PDU in the lower layer.

(SRS\_IpduM\_02820)

<span id="page-33-0"></span>**7.3.3.5 Queueing**

34 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

**[SWS\_IpduM\_00195]** ⌈If PduR\_IpduMTransmit has returned *E\_NOT\_OK*, the same transmit request shall be repeated during the next call to IpduM\_MainFunctionTx.

AUTOSAR CP R21-11

35 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

The instance of that Container PDU is queued in the meantime.⌋

**[SWS\_IpduM\_00190]** ⌈In case the transmission confirmation for that Container PDU was received, the IpduM shall invoke PduR\_IpduMTransmit for the next oldest instance of that Container PDU during the next call to IpduM\_MainFunctionTx at the

**[SWS\_IpduM\_00191]** ⌈In case IpduMContainerTxTriggerMode is set to *IPDUM\_DIRECT*, and PduR\_IpduMTransmit returns *E\_OK* for that Container PDU,

In this case instances of a Container-PDU can be lost, if a queue inside CanIf is used since a newer instance could overwrite a previous one. Such last-is-best behavior

**[SWS\_IpduM\_00199]** ⌈If creating a new instance of a Container PDU would exceed IpduMContainerQueueSize the oldest instance shall be discarded. If IpduMContainerQueueSize is not configured the local instance shall be discarded. In both cases IPDUM\_E\_QUEUEOVFL shall be reported to DET via Det\_ReportRuntimeError.⌋

**[SWS\_IpduM\_00200]** ⌈ If IpduMContainerTxTriggerMode is set to *IPDUM\_- TRIGGERTRANSMIT*, a Container PDU instance shall be dropped from the queue if

**[SWS\_IpduM\_00193]** ⌈ If IpduMContainerTxTriggerMode is set to *IPDUM\_- TRIGGERTRANSMIT*, IpduM shall keep and provide buffered data until it is fetched

<span id="page-34-0"></span>**[SWS\_IpduM\_00194]** ⌈ If IpduMContainerTxTriggerMode is set to *IPDUM\_- TRIGGERTRANSMIT*, IpduM\_TriggerTransmit shall copy the oldest Conainer PDU instance in the queue. If the queue is empty/ non-existent, the current instance of the Container PDU is copied. If the current instance of the Container PDU is empty/ nonexistent as well, *E\_NOT\_OK* is returned by IpduM\_TriggerTransmit.⌋

For Container PDUs where the IpduMContainedTxPduCollectionSemantics is set to IPDUM\_COLLECT\_LAST\_IS\_BEST a queueing of Container PDUs is not supported

Note: As soon as a contained I-PDU is configured to use last-is-best semantics, the

 not necessarily all instances / values of this contained I-PDU are visible on the wire. This behaviour get worse if using FlexRay bus systems and the application scheduling is not synchronized with the FlexRay cycle. This could impact

IpduM shall remove that instance from the queue.⌋ (SRS\_IpduM\_02820)

it is fetched by IpduM\_TriggerTransmit.⌋ (SRS\_IpduM\_02820)

by a call to IpduM\_TriggerTransmit.⌋ (SRS\_IpduM\_02820)

**7.3.3.6 Last-is-Best collection semantics**

(SRS\_IpduM\_02820)

See also SWS\_IpduM\_00199.

latest.⌋ (SRS\_IpduM\_02820)

might not be desired in this case.

(SRS\_IpduM\_02820)

(SRS\_IpduM\_02820)

(see [SWS\_IpduM\_00260]).

following point have to be considered:

AUTOSAR CP R21-11

communication where sequence counter are used (e.g. E2E protected com-

 Extended interrupt runtime has to be considered, if e.g. CAN to CAN routing is used and the routing is performed in the context of the receive interrupt, since this would include at least reception, forwarding of a PDU and assembly of a

**[SWS\_IpduM\_00220]** ⌈For contained I-PDUs, with IpduMContainedTxPduCollectionSemantics set to IPDUM\_COLLECT\_LAST\_IS\_BEST, IpduM shall use PduR\_IpduMTriggerTransmit to fetch the PDU data from its upper layer immediately

While it seems natural to use IpduMContainedTxPduCollectionSemantics IPDUM\_COLLECT\_LAST\_IS\_BEST in combination with IpduMContainerTxTrigger-Mode IPDUM\_TRIGGERTRANSMIT, it may also be used in combination with

The requirements within this chapter and its subchapters complement the transmis-

**[SWS\_IpduM\_00187]** ⌈ If a Container PDU is assembled (see [SWS\_IpduM\_00188] and [SWS\_IpduM\_00256]), IpduM shall calculate the overall size of the Container PDU. The total size builds up by the total of all payloads of the contained I-PDUs plus the total length of the corresponding headers. The result shall be the payload size of

**[SWS\_IpduM\_00192]** ⌈ If a Container PDU has IpduMContainerTxTriggerMode set to IPDUM\_DIRECT and this Container PDU has been assembled and is passed to PduR, the Parameter PduInfoPtr shall contain a pointer to the assembled Container PDU in SduDataPtr and the total length (according to SWS\_IpduM\_00187) in

**[SWS\_IpduM\_00257]** ⌈If a Container PDU has IpduMContainerTxTriggerMode set to IPDUM\_TRIGGERTRANSMIT and this Container PDU has been assembled in the context of the IpduM\_TriggerTransmit call, the Parameter PduInfoPtr shall be updated with the total length (according to SWS\_IpduM\_00187) in SduLength. ⌋ (

sion for Dynamic Containers and do not apply to Static Containers.

before it transfers the container I-PDU to the lower layer.⌋ (SRS\_IpduM\_02820)

munication)

Container PDU

**7.3.4 Transmission of Dynamic Containers**

the Container PDU.⌋ (SRS\_IpduM\_02820)

SduLength.⌋ (SRS\_IpduM\_02820)

**7.3.4.1 Queued collection semantics**

lectionSemantics set to IPDUM\_COLLECT\_QUEUED.

SRS\_IpduM\_02820)

<span id="page-35-0"></span>IPDUM\_DIRECT.

36 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

The order regarding the transmission request of the contained I-PDU is retained within the resulting Container PDU, if the Container PDU has IpduMContainedTxPduCol-

AUTOSAR CP R21-11

37 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Due to the following requirements IpduM will make sure that instances of a contained I-PDU (same PDU-ID) are transmitted (passed to PduR inside their Container PDUs)

**[SWS\_IpduM\_00179]** ⌈When a contained I-PDU with IpduMContainedTxPduCollectionSemantics set to *IPDUM\_COLLECT\_QUEUED* (see [ECUC\\_IpduM\\_00198\)](#page-96-0) is passed to IpduM via IpduM\_Transmit, IpduM shall identify the associated Container PDU and append the contained I-PDU to its payload even if a previous instance of the contained I-PDU is already present in that Container PDU.⌋ (SRS\_IpduM\_02820)

This way a Container PDU can include more than one instance of the same I-PDU. The resulting behavior is FIFO-like in order to preserve the order of I-PDU instances being transmitted. Thus, the upper layer(s) of the receiving IpduM can implement

**[SWS\_IpduM\_00182]** ⌈ If a contained I-PDU has IpduMContainedTxPduCollectionSemantics set to *IPDUM\_COLLECT\_QUEUED* (see [ECUC\\_IpduM\\_00198\)](#page-96-0), the IpduMContainerTxTriggerMode is set to *IPDUM\_DIRECT* and adding this contained I-PDU would exceed the maximum size of the Container I-PDU, first the Container PDU shall be triggered. The contained I-PDU shall be added to a new instance of the

**[SWS\_IpduM\_00183]** ⌈ If a contained I-PDU has IpduMContainedTxPduCollectionSemantics set to *IPDUM\_COLLECT\_QUEUED* (see [ECUC\\_IpduM\\_00198\)](#page-96-0), the IpduMContainerTxTriggerMode is set to *IPDUM\_TRIGGER\_TRANSMIT* and adding this contained I-PDU would exceed maximum size of the Container PDU, first the Container PDU shall be queued. Then the contained I-PDU shall be added to a new

In case of contained I-PDUs with IpduMContainedTxPduCollectionSemantics set to *IPDUM\_COLLECT\_LAST\_IS\_BEST*, the IpduM collect and store the transmission

**[SWS\_IpduM\_00231]** ⌈ If a contained I-PDU has IpduMContainedTxPduCollectionSemantics set to IPDUM\_COLLECT\_LAST\_IS\_BEST, the transmission request is updated and the total length of the payloads plus the corresponding headers of all contained I-PDUs which are requested for transmission would exceed the maximum size of the Container PDU, then the Container PDU shall be triggered.⌋

Note: the overall size of the updated I-PDUs could fluctuating, if contained I-PDUs have dynamic size configured. Exceeding maximum size of the Container PDU lead to trigger the Container PDU. In case the Container PDU is assembled in the context of the IpduM\_TriggerTransmission, then the length of contained I-PDU configured with dynamic length could be updated as long as the call of the

in exactly the same order as they are passed to IpduM.

either last-is-best or FIFO semantics.

Container PDU.⌋ (SRS\_IpduM\_02820)

requests for the contained I-PDUs.

(SRS\_IpduM\_02820)

instance of the Container PDU.⌋ (SRS\_IpduM\_02820)

**7.3.4.2 Triggered Transmission and Last-is-Best semantics**

IpduM\_TriggerTransmit is pending. This could lead to 2 scenarios:

AUTOSAR CP R21-11

1. If current length < updated length of the Container I-PDU with dynamic length, then may be not all contained I-PDUs could be added to the next transmission

2. If current length > updated length of the Container I-PDU with dynamic length, then may be the primal trigger condition "exceeding the maximum size of the

In both cases, the Container PDU is assembled and transmitted with the latest available contained I-PDU with respect to maximum size of the Container I-PDU (see

**[SWS\_IpduM\_00222]** ⌈ If a contained I-PDU has IpduMContainedTxPduCollectionSemantics set to IPDUM\_COLLECT\_LAST\_IS\_BEST, the Container PDU is assembled and if a PduR\_IpduMTriggerTransmit returns *E\_NOT\_OK* for a contained I-PDU, IpduM shall omit this contained I-PDU silently and proceed with the assembly

Note: The associated Container PDU has be transmitted anyway without the omitted

The order regarding the transmission request of the contained I-PDU is either re-

**[SWS\_IpduM\_00221]** ⌈ When a transmission request of a contained I-PDU is assigned to a Container PDU, the contained I-PDU has IpduMContainedTxPduCollectionSemantics set to IPDUM\_COLLECT\_LAST\_IS\_BEST and IpduMContainedTxPduPriorityHandling is set to FALSE, the IpduM shall retain the order in which the transmission requests are passed to IpduM. That is, the contained I-PDU of the first passed transmission request is placed at the beginning at the container and so on. If a transmission request of the same contained I-PDU is passed multiple times, the IpduM shall store it only once at the position matching its first oc-

Note: Multiple triggers of the same contained I-PDU during collection of one Container PDU will result in a Container PDU which contain exactly one instance of this contained I-PDU, in case IpduMContainedTxPduCollectionSemantics is set to

 In case the priority for contained I-PDU (see IpduMContainedTxPduPriorityHandling) is disabled, then the IpduM retain the order of the contained I-PDUs according to the passed transmission requests for the first occurrence. In case the priority for contained I-PDU (see IpduMContainedTxPduPriorityHandling) is enabled then the IpduM re-sort the order of the contained I-

of the Container PDU

[SWS\_IpduM\_00259])

contained I-PDU.

7.3.4.2.1 **Order and re-sorting**

currence.⌋ (SRS\_IpduM\_02821)

IPDUM\_COLLECT\_LAST\_IS\_BEST.

Container PDU" is not valid anymore

of the Container PDU.⌋ (SRS\_IpduM\_02821)

tained or re-sorted within the resulting Container PDU:

PDUs according the configured priorty.

38 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

**[SWS\_IpduM\_00249]**⌈ When transmission requests of contained I-PDUs are assigned to a Container PDU, the contained I-PDUs with IpduMContainedTxPduCollectionSemantics are set to IPDUM\_COLLECT\_LAST\_IS\_BEST and IpduMContainedTxPduPriorityHandling is set to TRUE, the IpduM shall collect the

AUTOSAR CP R21-11

39 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

This allows the IpduM to handle contained I-PDUs with dynamic length also within static containers. However, the receiving IpduM is not able to detect if the SWC or

transmission request in respect to the IpduMContainedTxPduPriority (highest priority first and so on). Transmission requests of contained I-PDUs with the same IpduMContainedTxPduPriority shall be collected in the order the transmission re-

**[SWS\_IpduM\_00258]** ⌈If a container PDU is assembled and the contained PDUs have IpduMContainedTxPduCollectionSemantics set to IPDUM\_COLLECT\_LAST\_IS\_BEST, the IpduM shall place the contained I-PDUs in the container I-PDU with respect to the configuration and resulting order according to

**[SWS\_IpduM\_00259]** ⌈If a container PDU is assembled, the contained PDUs have IpduMContainedTxPduCollectionSemantics set to IPDUM\_COLLECT\_LAST\_IS\_BEST and placing a contained I-PDU would exceed maximum size of the Container PDU, the IpduM shall finish the assembly process and keep the remaining transmission requests for the next transmission. ⌋ (

The requirements within this chapter and its subchatpers complement the transmis-

**DRAFT: [SWS\_IpduM\_00234]** ⌈For Container PDUs with static container layout and IpduMContainerTxTriggerMode is set to IPDUM\_DIRECT, the IpduM shall trigger the Container PDU when all contained I-PDUs were updated by the upper layer.⌋

Since, Static Container might include not updated contained I-PDUs, there are means to detect the currentness of contained I-PDUs on receiver side. Either updatebits for contained I-PDUs or an unsed area default pattern might be configured. For

**DRAFT: [SWS\_IpduM\_00235]** ⌈In case a contained I-PDU has a configured Ipdu-MUpdateBitPosition, the IpduM shall ensure that the update bit of this contained I-PDU is set if and only if the contained I-PDU was successfully updated.⌋

**DRAFT: [SWS\_IpduM\_00233]** ⌈In case a Static Container has a configured IpduM-UnusedAreasDefault, the IpduM shall ensure that all not updated areas of the Container are set to the value of IpduMUnusedAreasDefault before the Container PDU is

sion for Static Containers and do not apply to Dynamic Containers.

the concrete configuration and configuration rules, see Chapter [10.](#page-59-0)

[SWS\_IpduM\_00221] and [SWS\_IpduM\_00249].⌋( SRS\_IpduM\_02823)

quest occurred.⌋( SRS\_IpduM\_02823)

**7.3.5 Transmission of Static Containers**

<span id="page-38-0"></span>SRS\_IpduM\_02823)

(SRS\_IpduM\_02825)

(SRS\_IpduM\_02825)

sent.⌋ (SRS\_IpduM\_02825)

AUTOSAR CP R21-11

40 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

**[SWS\_IpduM\_00250]** ⌈ For an IpduMContainerRxPdu with IpduMContainerRxAcceptContainedPdu=IPDUM\_ACCEPT\_CONFIGURED and IpduMContainerHeader-

the sending IpduM set the IpduMUnusedAreasDefault-value. Hence, always the

It must be observed, that some bus-systems (eg. CAN-FD and FlexRay) cannot transfer PDUs of arbitrary length and might fill up the sent I-PDU to the next possible length with their own default value. Hence, the configuration of the IpduM-UnusedAreasDefault value and the bus-specifc padding-pattern should be aligned.

**[SWS\_IpduM\_00253]** ⌈ When sending a Static Container PDU, the IpduM shall reduce the size of the Container PDU by omitting not updated data behind the last up-

Caveat: By reducing the size of a Container PDU and applying a padding by the underlying bus, it is possible that on receiver side a contained PDU with the padding pattern of the bus is received. If this is not acceptable, it should be considered using update-bits for the contained PDUs or the system designer has to cope with this by

There exist two possible ways how the reception of a received Container PDU can be

**[SWS\_IpduM\_00202]** ⌈If IpduMContainerPduProcessing is set to *IPDUM\_PROCES-SING\_IMMEDIATE*, the processing of the received Container PDUs shall be executed in the context of IpduM\_RxIndication. Otherwise, it is deferred to the next call to IpduM\_MainFunctionRx. All deferred Container PDUs shall be processed in the order

**[SWS\_IpduM\_00203]** ⌈If by a call of IpduM\_RxIndication a Container PDU is re-

**[SWS\_IpduM\_00205]** ⌈If for the received Container PDU the configuration parameter IpduMContainerRxAcceptContainedPdu is set to IPDUM\_ACCEPT\_CONFIGURED, IpduM shall expect and match only contained I-PDUs (IpduMContainedRxPdu) that reference the IpduMContainerRxPdu in IpduMContainedRxInContainerPduRef.⌋

Note that it is well possible to define several IpduMContainedRxPdus with the same IpduMContainedRxPdu(Short/Long)HeaderId as long as the IpduMContainedRxPdus are assigned to different IpduMContainerRxPdus (via IpduMContainedRxInContainerPduRef) with each IpduMContainerRxPdu having IpduMContainerRxAcceptCon-

accept all (only for IPDUM\_HEADERTYPE\_LONG and

ceived, the contained I-PDUs shall be extracted.⌋ (SRS\_IpduM\_02820)

IPDUM\_HEADERTYPE\_SHORT)

of their reception.⌋ (SRS\_IpduM\_02820)

tainedPdu=IPDUM\_ACCEPT\_CONFIGURED.

complete, thus eventually filled up contained I-PDU, will be received.

dated PDU and the last update bit.⌋()

<span id="page-39-0"></span>other means.

**7.3.6 Reception**

processed by the IpduM: accept configured

(SRS\_IpduM\_02824)

AUTOSAR CP R21-11

41 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

**[SWS\_IpduM\_00251]** ⌈ All IpduMContainedRxPdus with no IpduMContainedRxIn-ContainerPduRef and a defined IpduMContainedRxPduLongHeaderId or IpduMCon-

**[SWS\_IpduM\_00206]** ⌈ For a received Container PDU with IpduMContainerRxAcceptContainedPdu=IPDUM\_ACCEPT\_ALL, IpduM shall expect and match only IpduMContainedRxPdus which do not have an IpduMContainedRxInContain-

Size=IPDUM\_HEADERTYPE\_LONG or IPDUM\_HEADERTYPE\_SHORT the follow-

**[SWS\_IpduM\_00209]** ⌈Each contained I-PDU shall be notified to PduR via PduR\_IpduMRxIndication. IpduM shall indicate the contained I-PDUs in the same order as the I-PDUs are located inside the Container PDU.⌋ (SRS\_IpduM\_02821)

**[SWS\_IpduM\_00211]** ⌈If a Container PDU is received and IpduMContainerPduProcessing is set to *IPDUM\_PROCESSING\_DEFERRED*, the Container PDU shall be

**[SWS\_IpduM\_00212]** ⌈If receiving a new instance of a Container PDU would exceed IpduMContainerQueueSize the oldest instance shall be discarded and *IPDUM\_E\_QUEUEOVFL* shall be reported to DET via Det\_ReportRuntimeError.⌋

The requirements within this chapter and its subchatpers complement the reception

**[SWS\_IpduM\_00204]** ⌈ For each contained I-PDU of a received Container PDU where the IpduMContainerRxPdu has IpduMContainerRxAcceptContainedPdu=IPDUM\_ACCEPT\_ALL the ID from the PDU header shall be used to iden-

 If the received Container PDU uses long or short header (IpduMContainer-HeaderSize = IPDUM\_HEADERTYPE\_LONG or IPDUM\_HEADERTYPE\_SHORT, respectively) the ID shall be compared with the IpduMContainedRxPduLongHeaderId or IpduMContainedRxPduShortHeaderId, respectively, in the set of IpduMContainedRxPdus which do not have an IpduMContainedRxInContainerPduRef

in the context of that IpduMContainerRxPdu.

 IpduMContainedRxPdus with an IpduMContainedRxInContainerPduRef to that specific IpduMContainerRxPdu shall have unique IpduMContainedRxPdu-LongHeaderId or IpduMContainedRxPduShortHeaderId, respectively, defined

ing constraint applies:

⌋( SRS\_IpduM\_02824)

**7.3.6.1 Queueing**

<span id="page-40-0"></span>(SRS\_IpduM\_02820)

defined. ⌋ (SRS\_IpduM\_02824)

queued.⌋ (SRS\_IpduM\_02820)

**7.3.7 Reception of Dynamic Containers**

tify the corresponding contained I-PDU:

erPduRef defined.⌋ (SRS\_IpduM\_02824)

of Dynamic Containers and do not apply to Static Containers.

AUTOSAR CP R21-11

42 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

tainedRxPduShortHeaderId, shall have a unique IpduMContainedRxPduLong-HeaderId or IpduMContainedRxPduShortHeaderId, respectively. ⌋

Note that due to [SWS\_IpduM\_00206] it is NOT allowed to define several IpduMContainedRxPdus with the same IpduMContainedRxPduShortHeaderId / IpduMContainedRxPduLongHeaderId and no assignment to IpduMContainerRxPdu (no

Note that it is well possible to have two IpduMContainedRxPdus with no assignment to IpduMContainerRxPdu (no IpduMContainedRxInContainerPduRef defined) which have the same header id value defined, as long as one IpduMContainedRxPdu has an IpduMContainedRxPduShortHeaderId defined and the other IpduMCon-

Note that due to two ways how IpduMContainedRxPdus can interact with IpduMContainerRxPdu (IPDUM\_ACCEPT\_CONFIGURED and IPDUM\_ACCEPT\_ALL definition at the IpduMContainerRxPdu) it is well possible that IpduMContainedRxPdus with the same IpduMContainedRxPduShortHeaderId / IpduMContainedRxPduLong-HeaderId exist as long as the constraints defined in [SWS\_IpduM\_00250],

**[SWS\_IpduM\_00207]** ⌈ If a contained I-PDU of a received IpduMContainerRxPdu with IpduMContainerRxAcceptContainedPdu=IPDUM\_ACCEPT\_ALL can not be matched according to [SWS\_IpduM\_00206] then this contained I-PDU shall be dis-

**[SWS\_IpduM\_00208]** ⌈For each contained I-PDU the length given in its header shall

**[SWS\_IpduM\_00210]** ⌈When processing a received Container PDU and detecting a header containing the ID 0 the processing for this Container PDU shall be stopped

Rationale: A header ID of 0 means that Container PDU has been filled with padding

SWS\_IpduM\_00210 does not mean that always a 0 has to be expected at the end of

The requirements within this chapter and its subchatpers complement the reception

In order for the receiving IpduM module to be able to determine which of the PDUs in a received Static Container have actually been updated on the transmitter side, additional update information, so called PDU update bits within the Container Pdu, can be

be used as the length of the corresponding I-PDU.⌋ (SRS\_IpduM\_02820)

tainedRxPdu has an IpduMContainedRxPduLongHeaderId defined.

carded silently.⌋ (SRS\_IpduM\_02820, SRS\_IpduM\_02824)

and the remaining bytes shall be ignored.⌋ (SRS\_IpduM\_02820)

of Static Containers and do not apply to Dynamic Containers.

configured per contained I-PDU (see ECUC\_IpduM\_00207).

(SRS\_IpduM\_02824)

IpduMContainedRxInContainerPduRef defined).

[SWS\_IpduM\_00251] are fulfilled.

bytes and no further data is contained.

**7.3.8 Reception of Static Containers**

<span id="page-41-0"></span>the payload.

AUTOSAR CP R21-11

43 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

The requirements of this section only apply if IpduMMetaDataSupport is configured to

**DRAFT: [SWS\_IpduM\_00236]** ⌈In case a received contained I-PDU has a configured update bit, the IpduM module shall only process and indicate it to the upper

The above requirement results in silently ignoring contained I-PDUs with configured

With respect to SWS\_IpduM\_00236 expected contained I-PDUs without a configured update-bit are always processed and indicated to the upper layer. They are assumed

There are bus systems where it is not possible to set an arbitrary size for the transmitted L-PDU (e.g. CanFD). The valid payload length of a Container PDU can be derived from the contained headers. Therefore, the difference to the actual length of

Assumption is that underlying bus modules are configured such that the padded val-

**[SWS\_IpduM\_00213]** ⌈When processing a received Container PDU and detecting a header where the payload length exceeds the remaining bytes of the container the processing for this Container PDU shall be stopped and the remaining bytes shall be ignored. Furthermore, *IPDUM\_E\_HEADER* shall be reported to DET via

A header with a payload length greater than the remaining byte is invalid. No further

**[SWS\_IpduM\_00214]** ⌈If the remaining bytes in a Container PDU are less than the configured IpduMContainerHeaderSize [\(ECUC\\_IpduM\\_00183\)](#page-85-1) the remaining bytes

**DRAFT: [SWS\_IpduM\_00237]** ⌈When processing a received Container PDU with IpduMContainerHeaderSize set to IPDUM\_HEADERTYPE\_NONE, the IpduM shall ignore all contained PDUs that are according to their configuration not or not completely contained in the received Container PDU. Such contained I-PDUs shall not be indicated to the upper layer. If Development Error Detection is configured [\(ECUC\\_IpduM\\_00132\)](#page-63-1) *IPDUM\_E\_CONTAINER* shall be reported to DET via

layer if its received update-bit is set.⌋ (SRS\_IpduM\_02825)

the Container PDU can be considered padding.

Det\_ReportRuntimeError.⌋ (SRS\_IpduM\_02820)

ues do not build up a valid header.

header is to be expected behind it.

shall be ignored.⌋ (SRS\_IpduM\_02820)

<span id="page-42-1"></span>Det\_ReportError.⌋ (SRS\_IpduM\_02825)

**7.3.10 Metadata handling**

*true*.

but not set update bits.

**7.3.9 Errorhandling**

<span id="page-42-0"></span>allways valid.

AUTOSAR CP R21-11

44 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

**[SWS\_IpduM\_00228]** ⌈In case a Container PDU supports MetaData, the IpduM shall use the MetaData last collected from the contained I-PDUs when sending the Con-

**[SWS\_IpduM\_00229]** ⌈In case the IpduM receives a Container PDU with MetaData, the IpduM shall forward the MetaData of the Container PDU along with all contained

The IpduM does not rearrange MetaData. Thus, it only supports contained I-PDUs assigned to the same Container PDUs, which have no MetaData or have the same

In order to provide a load distribution amongst different partitions (cores), the different parts of the Com-Stack shall be allocated to the different partitions. Hereby it shall be supported that such a partitioning happens on a per-network-type basis, i.e., the FlexRay, CAN, and Ethernet part of the Com-Stack shall be locatable onto differ-

In order to support such a flexible allocation with reducing the amount of crosspartition communication (and thus (potentially blocking) synchronization) the main threads of execution in the IpduM module (namely the respective MainFunctions) can be split into different MainFunctions (at least one per partition). This way the flow of reception / transmission stays within the scope of a single network (and thus within a single partition) and therefore does not require special multi- partition capable com-

In order to manage different timing requirements each MainFunction instance defines

**DRAFT: [SWS\_IpduM\_00252]**⌈ IpduM Container Pdus shall be processed within the MainFunction, which is referenced by the Container Pdu configuration parame-

<span id="page-43-1"></span>ters (i.e.IpduMContainerRxPdu and IpduMContainerTxPdu).⌋()

**[SWS\_IpduM\_00026]** ⌈API service called with wrong parameter:

tainer PDU.⌋ (SRS\_IpduM\_02820)

<span id="page-43-0"></span>MetaDataType, see [SWS\\_IpduM\\_00230.](#page-104-2)

**7.4 Basic Software Distribution**

munication and synchronization primitives.

error code: IPDUM\_E\_PARAM

**[SWS\_IpduM\_00162]** ⌈NULL pointer checking

error code: IPDUM\_E\_PARAM\_POINTER

ent distinct partitions (cores).

its time base individually.

**7.5 Error classification**

<span id="page-43-2"></span>**7.5.1 Development Errors**

value [hex]: 0x10

⌋ (SRS\_BSW\_00337)

I-PDU that support MetaData.⌋ (SRS\_IpduM\_02820)

AUTOSAR CP R21-11

45 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

value [hex]: 0x11

value [hex]: 0x20

value [hex]: 0x21

value [hex]: 0x30

value [hex]: 0x31

value [hex]: 0x32

<span id="page-44-2"></span>There are no transient faults.

**7.5.4 Production Errors**

<span id="page-44-3"></span>There are no production errors.

**7.5.5 Extended Production Errors**

There are no extended production errors.

⌋ (SRS\_BSW\_00337)

<span id="page-44-0"></span>⌋ (SRS\_BSW\_00414)

**7.5.2 Runtime Errors**

⌋ (SRS\_IpduM\_02820)

⌋ (SRS\_IpduM\_02820)

<span id="page-44-1"></span>⌋ (SRS\_IpduM\_02825)

**7.5.3 Transient Faults**

tion

⌋ (SRS\_BSW\_00337, SRS\_BSW\_00414)

error code: IPDUM\_E\_UNINIT

**[SWS\_IpduM\_00174]** ⌈Invalid configuration set selection

error code: IPDUM\_E\_INIT\_FAILED

**[SWS\_IpduM\_00215]** ⌈Erroneous header detected

**[SWS\_IpduM\_00216]** ⌈Container Queue overflow error code: IPDUM\_E\_QUEUEOVFL

error code: IPDUM\_E\_CONTAINER

**[SWS\_IpduM\_00247]** ⌈Partly or erroneous container received

error code: IPDUM\_E\_HEADER

**[SWS\_IpduM\_00153]** ⌈API service (except IpduM\_MainFunctionTx,

IpduM\_MainFunctionRx and IpduM\_GetVersionInfo) used without module initializa-

AUTOSAR CP R21-11

46 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

This is a list of functions provided for upper layer modules.

*Description* This is the type of the data structure containing the initialization data for the I-PDU

**[SWS\_IpduM\_00028]** ⌈If IpduMDevErrorDetect is configured to TRUE, all IpduM APIs shall check their input parameters and report detected errors to DET via Det\_ReportError. IPDUM\_E\_PARAM shall be reported for normal parameters and

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

<span id="page-45-1"></span>IPDUM\_E\_PARAM\_POINTER for pointer parameters.⌋ (SRS\_BSW\_00323)

This chapter lists all imported types and the corresponding modules.

*Module Header File Imported Type*

<span id="page-45-0"></span>**8 API specification**

**8.1 Imported types**

**[SWS\_IpduM\_00102]**⌈

ComStack\_Types

<span id="page-45-2"></span>⌋(SRS\_BSW\_00357)

**8.2 Type definitions**

<span id="page-45-3"></span>**8.2.1 IpduM\_ConfigType**

*Name* IpduM\_ConfigType

**8.3 Function definitions**

multiplexer.

**[SWS\_IpduM\_00159]**⌈

*Kind* Structure

*via* IpduM.h

<span id="page-45-4"></span>⌋(SRS\_BSW\_00438)

*Available* 

Std

AUTOSAR CP R21-11

47 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

void IpduM\_GetVersionInfo (

Std\_VersionInfoType\* versioninfo

<span id="page-46-0"></span>**8.3.1 IpduM\_Init**

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

**[SWS\_IpduM\_00032]**⌈ *Service Name* IpduM\_Init

*[hex]* 0x00

*(inout)* None

*(out)* None

*Return value* None

*Available via* IpduM.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

void IpduM\_Init (

Initializes the I-PDU Multiplexer.

per partition.

global variables.⌋ (SRS\_BSW\_00101)

**8.3.2 IpduM\_GetVersionInfo**

**[SWS\_IpduM\_00037]**⌈

*Service ID [hex]* 0x01

*Sync/Async* Synchronous

*Syntax*

<span id="page-46-1"></span>IpduM\_Init is made.⌋ (SRS\_BSW\_00406)

*Service Name* IpduM\_GetVersionInfo

)

const IpduM\_ConfigType\* config

*(in)* config Implementation specific structure with configuration parameters.

⌋(SRS\_BSW\_00344, SRS\_BSW\_00405, SRS\_BSW\_00101, SRS\_BSW\_00369)

**[SWS\_IpduM\_00033]** ⌈The function IpduM\_Init shall initialize all module-related

**[SWS\_IpduM\_00084]** ⌈The behavior of the IpduM is unspecified until a correct call to

In configurations, in which IpduM is assigned to more than one partition (i.e. Ipdu M\_MainFunctions are mapped to partitions), IpduM may provide one init function

AUTOSAR CP R21-11

48 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

*Description* Service returns the version information of this module.

Std\_ReturnType IpduM\_Transmit (

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Data.

TxPduId Identifier of the PDU to be transmitted

PduInfoPtr Length of and pointer to the PDU data and pointer to Meta

E\_OK: Transmit request has been accepted.

E\_NOT\_OK: Transmit request has not been accepted.

<span id="page-47-0"></span>⌋(SRS\_BSW\_00407, SRS\_BSW\_00369, SRS\_BSW\_00003)

PduIdType TxPduId,

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* IpduM.h

**8.3.3 IpduM\_Transmit**

**[SWS\_IpduM\_00043]**⌈

*Service ID [hex]* 0x49

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* IpduM.h

⌋(SRS\_BSW\_00369)

Type

*Description* Requests transmission of a PDU.

For a detailed description read Chapter [7.2.4.1.](#page-24-1)

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Syntax*

*Service Name* IpduM\_Transmit

)

AUTOSAR CP R21-11

49 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

*Description* Indication of a received PDU from a lower layer communication interface module.

**[SWS\_IpduM\_00041]** ⌈If there is a static part configured in a multiplexed SDU received from the PDU Router, the function IpduM\_RxIndication transforms the incoming I-PDU ID into the correct I-PDU ID for the static part's destination and then forwards the SDU via the PDU Router, see PduR\_IpduMRxIndication in the PDU

**[SWS\_IpduM\_00042]** ⌈When a multiplexed I-PDU is received from the PDU Router the function IpduM\_RxIndication uses the incoming I-PDU ID and the selector field to find out the correct I-PDU ID for the dynamic part's destination and then forwards the I-PDU via the PDU Router, see PduR\_IpduMRxIndication in the PDU Router SWS.⌋

<span id="page-48-0"></span>**8.4 Call-back notifications**

*Service Name* IpduM\_RxIndication

)

RxPdu

Pdu InfoPtr

⌋(SRS\_BSW\_00369, SRS\_IpduM\_02817)

Router SWS.⌋ (SRS\_IpduM\_02812)

void IpduM\_RxIndication ( PduIdType RxPduId,

Id ID of the received PDU.

PDU.

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Contains the length (SduLength) of the received PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this

<span id="page-48-1"></span>**8.4.1 IpduM\_RxIndication**

**[SWS\_IpduM\_00040]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* IpduM.h

(SRS\_IpduM\_02812)

*(in)*

*[hex]* 0x42

*Sync/Async* Synchronous

AUTOSAR CP R21-11

50 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

**[SWS\_IpduM\_00087]** ⌈The function IpduM\_TxConfirmation shall be callable in inter-

**[SWS\_IpduM\_00217]** ⌈When a Container PDU is received from the PDU Router, the function IpduM\_RxIndication forwards the contained I-PDUs via the PDU Router, using PduR\_IpduMRxIndication (see SWS\_IpduM\_00105) .⌋ (SRS\_IpduM\_02820)

**[SWS\_IpduM\_00086]** ⌈The function IpduM\_RxIndication shall be callable in interrupt

<span id="page-49-0"></span>context, e.g. from receive interrupt. ⌋ (SRS\_IpduM\_02812)

void IpduM\_TxConfirmation ( PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU failed.

PDU, or the failure to transmit a PDU.

rupt context, e.g. from a transmit interrupt. ⌋ (SRS\_IpduM\_02814)

TxPduId ID of the PDU that has been transmitted.

*Description* The lower layer communication interface module confirms the transmission of a

**[SWS\_IpduM\_00088]** ⌈The function IpduM\_TxConfirmation shall translate the confirmation received from the PDU Router into confirmations for the I-PDUs which where contained in the sent multiplexed I-PDU or Container PDU.⌋

These confirmations are given again to the PDU Router that has to route them to

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

**8.4.2 IpduM\_TxConfirmation**

*Service Name* IpduM\_TxConfirmation

)

**[SWS\_IpduM\_00044]**⌈

*Service ID [hex]* 0x40

*(inout)* None

*(out)* None

*Return value* None

*Available via* IpduM.h

⌋(SRS\_BSW\_00369)

(SRS\_IpduM\_02814)

COM.

*Parameters (in)*

*Parameters* 

*Parameters* 

*Sync/Async* Synchronous

*Syntax*

AUTOSAR CP R21-11

51 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

This function is also used by the FlexRay Interface for requesting PDUs to be sent in

**[SWS\_IpduM\_00090]** ⌈Within the function IpduM\_TriggerTransmit, the IpduM shall copy the contents of its I-PDU transmit buffer to the PDU buffer given by Pdu-InfoPtr->SduDataPtr and update PduInfoPtr->SduLength with length of the copied

**[SWS\_IpduM\_00091]** ⌈The IpduM shall take care about the data consistency during

**Use case:** This function is used e.g. by the LIN Master for sending out a LIN frame. In this case, the trigger transmit can be initiated by the Master schedule table itself or

<span id="page-50-0"></span>**8.4.3 IpduM\_TriggerTransmit**

*Name* IpduM\_TriggerTransmit

)

*Sync/Async* Synchronous

*(inout)* PduInfoPtr

Std\_- Return-Type

data accordingly.⌋ (SRS\_IpduM\_02810)

providing the data. ⌋ (SRS\_IpduM\_02810)

static part (synchronous to the FlexRay global time).

*(out)* None

Std\_ReturnType IpduM\_TriggerTransmit (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*(in)* TxPduId ID of the SDU that is requested to be transmitted.

copied bytes.

NOT\_OK without changing PduInfoPtr.

Contains a pointer to a buffer (SduDataPtr) to where the SDU data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU data in SduLength.

E\_OK: SDU has been copied and SduLength indicates the number of

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid data.

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_

PduIdType TxPduId, PduInfoType\* PduInfoPtr

**[SWS\_IpduM\_00060]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

*Available via* IpduM.h

⌋(SRS\_BSW\_00369)

a received LIN header.

*[hex]* 0x41

AUTOSAR CP R21-11

52 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

This function performs the processing of the transmission activities that are not

MMainFunctionTx configuration container in the ECU configuration.

Per configured IpduMMainFunctionTx instance one IpduM\_MainFunctionTx\_<short Name> shall be implemented. Hereby <shortName> is the short name of the Ipdu

**[SWS\_IpduM\_00089]** ⌈The function IpduM\_TriggerTransmit shall be callable in

Many of the functions of the IpduM module are called synchronous in the context of the upper layer (for transmission) and in the context of the lower layer (for reception). However, some functionality is excuted deferred. Therefore, it is performed in either IpduM\_MainFunctionTx or IpduM\_MainFunctionRx, dependent on the respective

functionality is associated to the sender or receiver side respectively.

*Reentrancy* Reentrant for different instances. Non reentrant for the same instance.

directly handled within the calls from PduR.

void IpduM\_MainFunctionRx (

void IpduM\_MainFunctionTx (

<span id="page-51-0"></span>interrupt context. ⌋ (SRS\_IpduM\_02810)

**8.5 Scheduled functions**

*Service Name* IpduM\_MainFunctionTx

)

*Sync/Async* Synchronous

void

**[SWS\_IpduM\_91002]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*Syntax*

*[hex]* 0x12

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* IpduM\_SchM.h

*Service Name* IpduM\_MainFunctionRx

)

void

**[SWS\_IpduM\_91001]**⌈

AUTOSAR CP R21-11

53 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

This chapter defines all interfaces that are required to fulfill an optional functionality of

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

the module.

Det\_Report-

the module.

<span id="page-52-0"></span>⌋()

*[hex]* 0x11

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* IpduM\_SchM.h

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

**[SWS\_IpduM\_00104]**⌈

<span id="page-52-2"></span>⌋(SRS\_BSW\_00009)

**8.6.2 Optional Interfaces**

**[SWS\_IpduM\_00105]**⌈

*API Function Header* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant for different instances. Non reentrant for the same instance.

handled within the calls from PduR.

<span id="page-52-1"></span>In this chapter, all interfaces required from other modules are listed.

*File Description*

This function performs the processing of the reception activities that are not directly

Per configured IpduMMainFunctionRx instance one IpduM\_MainFunctionRx\_<short Name> shall be implemented. Hereby <shortName> is the short name of the Ipdu

MMainFunctionRx configuration container in the ECU configuration.

This chapter defines all interfaces that are required to fulfill the core functionality of

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then this callout shall be called.

AUTOSAR CP R21-11

Indication of a received PDU from a lower layer communication interface

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfo Ptr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data

in PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without

The lower layer communication interface module confirms the transmission of a PDU, or the failure to transmit a PDU.

54 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

*API Function Header* 

Det\_Report-

PduR\_IpduM-RxIndication

PduR\_IpduM-Transmit

PduR\_IpduM-Trigger-Transmit

PduR\_IpduM-TxConfirmation

Not applicable

<span id="page-53-0"></span>⌋(SRS\_BSW\_00009)

*File Description*

PduR\_ IpduM.h

PduR\_

PduR\_ IpduM.h

PduR\_ IpduM.h

**8.6.3 Configurable interfaces**

Error Det.h Service to report development errors.

module.

IpduM.h Requests transmission of a PDU.

changing PduInfoPtr.

AUTOSAR CP R21-11

55 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

<span id="page-54-1"></span>**9.1 Transmission of a multiplexed I-PDU and Transmit confirmation**

The following sequence chart shows a transmit request initiated by the COM layer. The transmit request is for an I-PDU which has to be transmitted within a multiplexed I-PDU. In the IpduM module is configured that this transmitted I-PDU triggers the

<span id="page-54-0"></span>**9 Sequence diagrams**

sending of the multiplexed I-PDU.

AUTOSAR CP R21-11

«module» CanIf

> copy data from IPduM buffer()

Note:

start timeout for TxConfirmation observation()

Assemble PDU ()

«module» IpduM

«module» Com

Std\_ReturnType

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*):

alt TxConfirmation [expected TxConfirmation]

[unexpected TxConfirmation]

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

Com\_TxConfirmation()

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_ComTransmit()

Com\_TxConfirmation()

«module» PduR

> CanIf is a placeholder for one of the HwInterfaces (CanIf, FrIf, LinIf)

56 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

PduR\_IpduMTxConfirmation()

PduR\_IpduMTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_IpduMTxConfirmation()

IpduM\_TxConfirmation()

IpduM\_TxConfirmation(PduIdType, Std\_ReturnType)

IpduM\_TxConfirmation()

PduR\_IpduMTxConfirmation(PduIdType, Std\_ReturnType)

IpduM\_TxConfirmation(PduIdType, Std\_ReturnType)

IpduM\_Transmit()

PduR\_IpduMTransmit()

PduR\_IpduMTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*): Std\_ReturnType

IpduM\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_CanIfTxConfirmation(PduIdType, Std\_ReturnType)

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

CanIf\_Transmit()

PduR\_CanIfTxConfirmation()

PduR\_CanIfTxConfirmation()

PduR\_CanIfTxConfirmation(PduIdType, Std\_ReturnType)

Unexpected TxConfirmations are silently discarded

evaluate I-PDU ID to confirm the correct COM I-PDUs()

This is the TxConfirmation for the COM I-PDU representing the dynamic part of the multiplexed I-PDU

This is the TxConfirmation for the COM I-PDU representing the static part of the multiplexed I-PDU

evaluate I-PDU ID to confirm the correct COM I-PDUs()

AUTOSAR CP R21-11

57 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

**Figure 5 Transmission and confirmation of multiplexed I-PDU with triggering**

The following sequence chart shows a transmit request initiated by the COM layer. Because of the configuration of the IpduM, no transmit request for the IpduM I-PDU

> «module» PduR

**Figure 6 Transmission of a multiplexed I-PDU without triggering**

The following sequence chart shows a reception of a multiplexed I-PDU. The I-PDU contains a static and a dynamic part and both are configured to create an RxIndica-

Comment:

with the static part)

No transmit request takes place to the PDUR because of the configuration. (Configuration: trigger transmit request

IpduM\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

IpduM\_Transmit()

<span id="page-56-0"></span>**9.2 Transmission of a multiplexed I-PDU without Trigger**

takes place. For configuration see ECUC\_IpudM\_00052.

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*):

PduR\_ComTransmit()

<span id="page-56-1"></span>**9.3 Reception of the multiplexed I-PDU**

tion to the PDU Router module.

«module» Com

Std\_ReturnType

AUTOSAR CP R21-11

«module» IpduM

> Assemble PDU ()

Note:

It is configurable for what part (static/dynamic) a RxIndication is given to the PDUR. In this case both parts are indicated to the PDUR

Assemble the one or two COM I-PDUs out of the IPduM I-PDU()

evaluate Selector Field Value and look for IDs of the COM I-PDUs()

«module» IpduM

PduR\_CanIfRxIndication(PduIdType, const uint8\*)

58 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

RxIndication for the COM I-PDU ID of the static part of the multiplexed I-PDU.

PduR\_IpduMRxIndication(PduIdType,

const uint8\*)

PduR\_IpduMRxIndication()

IpduM\_RxIndication(PduIdType, const

PduInfoType\*)

RxIndication for the COM I-PDU ID of the dynamic part of the multiplexed I-PDU.

PduR\_IpduMRxIndication(PduIdType, const uint8\*)

PduR\_IpduMRxIndication()

IpduM\_RxIndication()

**Figure 7 Reception of a multiplexed I-PDU**

PduR\_CanIfRxIndication()

«module» Com

Com\_RxIndication(PduIdType,

Com\_RxIndication(PduIdType,

Com\_RxIndication()

Com\_RxIndication()

PduInfoType\*)

PduInfoType\*)

«module» PduR

AUTOSAR CP R21-11

«module» CanIf

CanIf is a placeholder for one of the HwInterfaces (CanIf, FrIf, LinIf)

The IpduM transmitts the last sent out instance of the requested I-PDU.

Note:

FrIf, LinIf)

«module» IpduM

59 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

The following sequence chart shows a Trigger Transmit request from an interface

PduR\_FrIfTriggerTransmit(uint8, PduIdType, uint8\*)

PduR\_FrIfTriggerTransmit()

IpduM\_TriggerTransmit()

**Figure 8 Trigger Transmit request from interface layer** 

IpduM\_TriggerTransmit(Std\_ReturnType, PduIdType,

PduInfoType\*)

<span id="page-58-0"></span>**9.4 Trigger Transmit**

«module» PduR

layer.

«module» Com

AUTOSAR CP R21-11

«module» FrIf

FrIf is a placeholder for one of the HwInterfaces (CanIf,

60 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

<span id="page-59-0"></span>**10 Configuration specification**

**10.1 How to read this chapter**

containers.

<span id="page-59-2"></span>SWS\_BSWGeneral.

IpduM.

In general, this chapter defines configuration parameters and their clustering into

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details, refer to the chapter 10.1 Introduction to configuration specification in

The following chapters summarize all configuration parameters. The detailed mean-

<span id="page-59-1"></span>Chapter 10.3 specifies published information of the module IpduM.

**10.2Containers and configuration parameters**

ings of the parameters describe Chapters [7](#page-20-0) and Chapter [8.](#page-45-0)

AUTOSAR CP R21-11

IpduMSelectorField: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

IpduMRxIndication: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer +subContainer

+subContainer

IpduMRxStaticPart: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

IpduMRxStaticSegment: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

IpduMRxDynamicPart: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

This container contains the sub containers of the IpduM module.

The IpduMTxPathway subcontainer includes informati-

+subContainer

+subContainer

IpduMRxDynamicSegment: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

IpduMRxPathway: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

IpduMMainTxPartitionRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

61 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

on about sent I-PDUs.

Supported Config Variants VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

**Figure 9 IpduM Configuration Overview (for I-PDU Multiplexing)**

IpduMConfig: EcucParamConfContainerDef

IpduMTxStaticSegment: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

Module Description Configuration of the IpduM (Ipdu Multiplexer) module.

IpduMTxDynamicSegment: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

IpduMMainRxPartitionRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

+destination

IpduMMainFunctionTx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference

IpduMMainTxTimeBase: EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

EcucPartition: EcucParamConfContainerDef

+destination

IpduMTxPathway: EcucParamConfContainerDef

+subContainer

+subContainer

+subContainer

IpduMMainFunctionRx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference

+subContainer +subContainer

IpduMMainRxTimeBase: EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

IpduMTxStaticPart: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

upperMultiplicity = \* lowerMultiplicity = 0

IpduMTxRequest: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

SWS Item **ECUC\_IpduM\_00204 :** 

Container Name Multiplicity Scope / Dependency

+subContainer

+container

<span id="page-60-0"></span>**10.2.1 Configuration overview**

IpduMGeneral: EcucParamConfContainerDef

+container

IpduM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

> IpduMTxDynamicPart: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

<span id="page-60-1"></span>**10.2.2 IpduM**

Included Containers

Module Name **IpduM**

Post-Build Variant Support true

IpduMConfig 1

AUTOSAR CP R21-11

The IpduMRxPathway includes information about recei-

 The IpduMContainerTxPdu and IpduMContainedTxPdu include information about the sending of Contai-

 The IpduMContainerRxPdu and IpduMContainedRxPdu include information about the reception of Contai-

CommonPublishedInformation container. Note that these parameters do not have any configuration class setting, since they

ved I-PDUs.

nerPdus.

nerPdus.

are published information.

upperMultiplicity = \* +container

+subContainer

+subContainer +parameter

+subContainer +parameter

Additional published parameters not covered by

IpduMConfig: EcucParamConfContainerDef

IpduMMainFunctionRx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

This container contains the sub containers of the IpduM module.

The IpduMTxPathway subcontainer includes information about

The IpduMContainerTxPdu and IpduMContainedTxPdu include in-

The IpduMRxPathway includes information about received I-

IpduMMaxTxPathwayCnt: EcucIntegerParamDef

> IpduMContainerRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer +subContainer +subContainer

IpduMGeneral 1 Contains the general configuration parameters of IpduM.

IpduMGeneral: EcucParamConfContainerDef

> IpduMRxPathway: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

> > IpduMContainedTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10 IpduM**

IpduMPublishedInformation 1

IpduMTxPathway: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

<span id="page-61-0"></span>**10.2.3 IpduMConfig**

+container

IpduMContainerTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SWS Item **ECUC\_IpduM\_00059 :** 

Container Name IpduMConfig

Parent Container IpduM

Description

+subContainer

IpduM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+module

AUTOSARParameterDefinition: EcucDefinitionCollection

62 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

sent I-PDUs.

PDUs.

AUTOSAR CP R21-11

IpduMMaxTxBufferSize: EcucIntegerParamDef

> IpduMContainedRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

IpduMMainFunctionTx: EcucParamConfContainerDef lowerMultiplicity = 0

+subContainer

formation about the sending of ContainerPdus.

formation about the reception of ContainerPdus.

of post-build loadable implementation using static memory allocation.

Pre-compile time X VARIANT-PRE-COMPILE

Link time X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME, VARIANT-POST-BUILD

case of post-build loadable implementation using static memory allocation.

Link time X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Pre-compile time X VARIANT-PRE-COMPILE

Description Maximum total size of all Tx buffers. This parameter is needed only in case

Post-build time -- Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Post-build time --

Post-build time -- Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Post-build time --

IpduMContainedRxPdu 0..\* Configuration of a received contained Pdu. IpduMContainedTxPdu 0..\* Configuration of a sender ContainedPdu.

IpduMContainerTxPdu 0..\* Configuration of a transmitted container Pdu.

Description Maximum number of transmitted IPdus. This parameter is needed only in

Configuration Parameters

SWS Item **ECUC\_IpduM\_00166 :**  Name IpduMMaxTxBufferSize

Type EcucIntegerParamDef

Parent Container IpduMConfig

Range 0 .. 65535

Scope / Dependency scope: local

Parent Container IpduMConfig

Range 0 .. 65535

Scope / Dependency scope: local

Container Name Multiplicity Scope / Dependency

Multiplicity 0..1

Default value -- Post-Build Variant Multiplicity false Post-Build Variant Value false

Multiplicity Configuration

Included Containers

Class

SWS Item **ECUC\_IpduM\_00165 :**  Name IpduMMaxTxPathwayCnt

Type EcucIntegerParamDef

Multiplicity 0..1

Default value -- Post-Build Variant Multiplicity false Post-Build Variant Value false

Multiplicity Configuration

Class

The IpduMContainerRxPdu and IpduMContainedRxPdu include in-

63 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

IpduMContainerRxPdu 0..\* Configuration of a receiver ContainerPdu which may collect several ContainedPdus.

AUTOSAR CP R21-11

Each element of this container defines one instance

Each element of this container defines one instance

active (mutual exclusive to ComTimeBase).

active.

IpduMRxPathway 0..\* includes information about received I-PDUs IpduMTxPathway 0..\* includes information about sent I-PDUs

Description Contains the general configuration parameters of IpduM.

IPDUM\_LAST\_IS\_BEST.

Description This parameter enables/disables handling of priority for IpduMContai-

Pre-compile time X All Variants

Link time -- Post-build time --

<span id="page-63-1"></span>Link time -- Post-build time --

Description Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

nedTxPdu's with IpduMContainedTxPduCollectionSemantics

IpduM\_MainFunctionRx, in case multi-core distribution feature is

IpduM\_MainFunctionTx, in case multi-core distribution feature is

64 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

IpduMMainFunctionRx 0..\*

IpduMMainFunctionTx 0..\*

<span id="page-63-0"></span>**10.2.4 IpduMGeneral**

Parent Container IpduM

Multiplicity 0..1

Default value false Post-Build Variant Multiplicity false Post-Build Variant Value false

Scope / Dependency scope: ECU

Parent Container IpduMGeneral

Multiplicity 1

Default value false Post-Build Variant Value false

Multiplicity Configuration

Class

Configuration Parameters

SWS Item **ECUC\_IpduM\_00130 :** 

SWS Item **ECUC\_IpduM\_00209 :** 

Type EcucBooleanParamDef

SWS Item **ECUC\_IpduM\_00132 :**  Name IpduMDevErrorDetect

Type EcucBooleanParamDef

Name IpduMContainedTxPduPriorityHandling

true: enabled

false: disabled

Value Configuration Class Pre-compile time X All Variants

Container Name IpduMGeneral

Parent Container IpduMGeneral

AUTOSAR CP R21-11

be ordered big endian.

be ordered little endian.

65 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Description This is to allow optimizations in the case the IpduM will never be used with

be possible to add static parts after compilation.

Note that this is a pre-compile option. If this is set to False then it will not

Value Configuration Class Pre-compile time X All Variants

Scope / Dependency scope: local

Parent Container IpduMGeneral

Multiplicity 0..1

Post-Build Variant Value false

Value Configuration

Scope / Depen-

Class

dency

Class

SWS Item **ECUC\_IpduM\_00197 :**  Name IpduMHeaderByteOrder

Type EcucEnumerationParamDef

scope: local

SWS Item **ECUC\_IpduM\_00205 :**  Name IpduMMetaDataSupport

Type EcucBooleanParamDef

SWS Item **ECUC\_IpduM\_00133 :**  Name IpduMStaticPartExists

Type EcucBooleanParamDef

Parent Container IpduMGeneral

Multiplicity 0..1

Default value false Post-Build Variant Multiplicity false Post-Build Variant Value false

Scope / Dependency scope: ECU

Parent Container IpduMGeneral

Multiplicity 1

Multiplicity Configuration

Link time -- Post-build time --

Description This parameter defines the ByteOrder of the headers inside a Container I-PDU.

Range IPDUM\_BIG\_ENDIAN Headers inside a Container I-PDU shall

Pre-compile time X All Variants

Description This parameter enables/disables the support of meta-data feature.

Link time -- Post-build time --

Link time -- Post-build time --

True: A static part may exist. False: A static part will never exist.

Pre-compile time X All Variants

Link time -- Post-build time --

> true: enabled false: disabled

Value Configuration Class Pre-compile time X All Variants

a static part.

IPDUM\_LITTLE\_ENDIAN Headers inside a Container I-PDU shall

AUTOSAR CP R21-11

66 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Default value -- Post-Build Variant Value false

Multiplicity 1

No Included Containers

IpduM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

IpduMGeneral: EcucParamConfContainerDef

+container

Default value false Post-Build Variant Value false

Scope / Dependency scope: local

Scope / Dependency scope: local

SWS Item **ECUC\_IpduM\_00134 :**  Name IpduMVersionInfoApi Parent Container IpduMGeneral

Type EcucBooleanParamDef

Value Configuration Class Pre-compile time X All Variants

Description Active/Deactivate the version information API.

Value Configuration Class Pre-compile time X All Variants

Link time -- Post-build time --

true: version information activated false: version information deactivated

Link time -- Post-build time --

> IpduMDevErrorDetect: EcucBooleanParamDef

> IpduMStaticPartExists: EcucBooleanParamDef

IpduMHeaderByteOrder: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

IpduMMetaDataSupport: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false IpduMVersionInfoApi:

+literal

+literal

+parameter

+parameter

EcucBooleanParamDef defaultValue = false

IpduMContainedTxPduPriorityHandling: EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

IPDUM\_LITTLE\_ENDIAN: EcucEnumerationLiteralDef

IPDUM\_BIG\_ENDIAN: EcucEnumerationLiteralDef

AUTOSAR CP R21-11

67 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

**Figure 11 IpduMGeneral**

Description Contains the configuration parameters transmitted I-PDUs by the IpduM

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

<span id="page-66-0"></span>**10.2.5 IpduMTxPathway**

Post-Build Variant Multiplicity true

Multiplicity Configuration

Configuration Parameters

Included Containers

Class

SWS Item **ECUC\_IpduM\_00070 :**  Container Name IpduMTxPathway Parent Container IpduMConfig

module.

Container Name Multiplicity Scope / Dependency

IpduMTxRequest 1 configuration for a TxRequest

AUTOSAR CP R21-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

IpduMTxDynamicPduRef: EcucReferenceDef

IpduMTxDynamicConfirmation: EcucBooleanParamDef

NONE: EcucEnumerationLiteralDef

+reference

+parameter

STATIC\_OR\_DYNAMIC\_PART\_TRIGGER: EcucEnumerationLiteralDef

+destination

+destination

68 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

IpduMSegmentLength: EcucIntegerParamDef min = 1 max = 2032 lowerMultiplicity = 1 upperMultiplicity = 1

IpduMSegmentPosition: EcucIntegerParamDef min = 0 max = 2031 lowerMultiplicity = 1 upperMultiplicity = 1

IpduMTxPathway: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

IpduMTxRequest: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

IpduMOutgoingPduRef: EcucReferenceDef

+parameter

+literal

+literal

STATIC\_PART\_TRIGGER: EcucEnumerationLiteralDef

IpduMTxConfirmationPduId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 max = 65535 min = 0 symbolicNameValue = true

DYNAMIC\_PART\_TRIGGER: EcucEnumerationLiteralDef

+parameter

+parameter

+parameter

+parameter

+reference

IpduMTxDynamicHandleId: EcucIntegerParamDef symbolicNameValue = true min = 0 max = 65535

+literal

+literal

IpduMTxStaticHandleId: EcucIntegerParamDef symbolicNameValue = true min = 0 max = 65535

IpduMSelectorFieldPosition: EcucIntegerParamDef min = 0 max = 2031

EcucEnumerationLiteralDef BIG\_ENDIAN: EcucEnumerationLiteralDef

+parameter

+parameter

+parameter

+parameter

IpduMSelectorFieldLength: EcucIntegerParamDef min = 1 max = 16

IpduMTxStaticPduRef: EcucReferenceDef

IpduMTxStaticConfirmation: EcucBooleanParamDef

IpduMJitUpdate: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

IpduMTxTriggerMode: EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 1

+parameter

+reference

+parameter

+reference

+subContainer

IpduMTxDynamicPart: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination

IpduMInitialDynamicPart: EcucReferenceDef

IpduMTxStaticPart: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

IpduMSelectorField: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

+parameter

+subContainer

+subContainer

+subContainer

IpduMByteOrder:

IpduMTxStaticSegment: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

IpduMTxDynamicSegment: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

EcucEnumerationParamDef LITTLE\_ENDIAN:

+parameter

+parameter

+parameter

+literal

+literal

IpduMIPduUnusedAreasDefault: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 max = 255 min = 0

AUTOSAR CP R21-11

69 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Description IpduM module fills not used areas of an I-PDU with this bit-pattern

**Figure 12 IpduMTxPathwayRequest**

Description This parameter defines the ByteOrder for all segments (static and dynamic part)

and for the selectorField within the MultiplexedPdu.

definition of the ByteOrder parameter:

most significant bit in an IPDU.

Range BIG\_ENDIAN --

the least significant bit in an IPDU.

LITTLE\_ENDIAN --

<span id="page-68-1"></span>This container is used to specify the configuration for Transmit requests. There will be one instance of this container for each I-PDU that can be

requested for transmission (the outgoing I-PDUs) by the IpduM.

The absolute position of a segment in the MultiplexedIPdu is determined by the

If BIG\_ENDIAN is specified, the SegmentPosition indicates the bit position of the

If LITTLE\_ENDIAN is specified, the SegmentPosition indicates the bit position of

If this attribute is omitted the IpduM module does not fill the I-PDU.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

<span id="page-68-0"></span>**10.2.6 IpduMTxRequest**

Description

Configuration Parameters

Multiplicity 1

Post-Build Variant Value true Value Configuration

Scope / Depen-

Class

dency

Class

SWS Item **ECUC\_IpduM\_00052 :**  Container Name IpduMTxRequest Parent Container IpduMTxPathway

SWS Item **ECUC\_IpduM\_00162 :** 

Type EcucEnumerationParamDef

scope: local

SWS Item **ECUC\_IpduM\_00121 :** 

Type EcucIntegerParamDef

Parent Container IpduMTxRequest

Multiplicity 0..1

Multiplicity Configuration

Range 0 .. 255 Default value -- Post-Build Variant Multiplicity true Post-Build Variant Value true

Name IpduMIPduUnusedAreasDefault

Name IpduMByteOrder Parent Container IpduMTxRequest AUTOSAR CP R21-11

mic part does trigger a sending of the I-

but not send is triggered, used for IpduM I-PDUs which are requested by Trigger-

Writing the I-PDU representing the static or the dynamic part does trigger a sending

part does trigger a sending of the I-PDU.

Post-build time X VARIANT-POST-BUILD

actually find a symbolicNameValue for the OutgoingPdu.

The existence of this parameter is essential for the PduR generation tool to

Description Handle Id used by the PduR for confirmation (IpduM\_TxConfirmation) and for TriggerTransmit (IpduM\_TriggerTransmit).

Type EcucIntegerParamDef (Symbolic Name generated for this parameter)

Link time -- Post-build time --

Link time -- Post-build time --

Value Configuration Class Pre-compile time X All Variants

STATIC\_OR\_DYNAMIC\_PART\_-

xed TX-I-PDU.

Pre-compile time X All Variants

Description Selects whether to send the multiplexed I-PDU immediately or at some later date.

Range DYNAMIC\_PART\_TRIGGER Writing the I-PDU representing the dyna-

PDU.

Transmit.

of the I-PDU.

NONE Only the buffer in the IpduM are written

STATIC\_PART\_TRIGGER Writing the I-PDU representing the static

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Scope / Dependency scope: local

Multiplicity 0..1

Default value -- Post-Build Variant Multiplicity false Post-Build Variant Value false

Multiplicity Configuration

Multiplicity 1

Post-Build Variant Value true Value Configuration

Scope / Depen-

Class

dency

Class

Range 0 .. 65535

Scope / Dependency scope: local

SWS Item **ECUC\_IpduM\_00125 :**  Name IpduMTxTriggerMode Parent Container IpduMTxRequest

Type EcucEnumerationParamDef

TRIGGER

scope: local

SWS Item **ECUC\_IpduM\_00157 :**  Name IpduMInitialDynamicPart

Parent Container IpduMTxRequest

SWS Item **ECUC\_IpduM\_00158 :**  Name IpduMTxConfirmationPduId

Parent Container IpduMTxRequest

70 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Description Reference to the dynamic part that shall be used to initialize this multiple-

AUTOSAR CP R21-11

71 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Multiplicity 1

Multiplicity 1

Included Containers

Post-Build Variant Value true

Scope / Dependency scope: ECU

IpduMTxDynamicSegment 1..\*

IpduMTxStaticSegment 0..\*

Post-Build Variant Value true

Scope / Dependency scope: local

SWS Item **ECUC\_IpduM\_00120 :**  Name IpduMOutgoingPduRef Parent Container IpduMTxRequest

Type Reference to [ Pdu ]

Container Name Multiplicity Scope / Dependency

Type Reference to [ IpduMTxDynamicPart ]

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

IpduM I-PDU ID of the assembled I-PDU.

IpduMSelectorField 1 Specifies the position of the selector field in the outgoing I-PDU. IpduMTxDynamicPart 1..\* This (These) included container(s) must exist for each unique

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

ments.

segment.

ments.

ment.

is always identical. IpduMTxStaticPart 0..1 This included container configures the static part, if present.

Description Reference to the PDU defining the outgoing I-PDU.

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

When the outgoing I-PDU is sent this is the I-PDU ID to give it. It is the

selector field value for this outgoing IpduM I-PDU.

The dynamic part of the multiplexed outgoing I-Pdu (referenced by IpduMOutgoingPduRef) can be separated into several seg-

For each segment one IpduMTxDynamicSegment container shall be created that contains the location and the length of the

Please note that each configured segment will be copied out of the source I-Pdu that is referenced in the IpduMTxDynamicPart container and will be copied to the same location in the multiplexed outgoing I-Pdu. The segment layout for all dynamic Parts

The static part of the multiplexed outgoing I-Pdu (referenced by IpduMOutgoingPduRef) can be separated into several seg-

For each segment one IpduMTxStaticSegment container shall be created that contains the location and the length of the seg-

Please note that each segment in the source I-Pdu that is referenced in the IpduMTxStaticPart container will be copied to the

same location in the multiplexed outgoing I-Pdu.

AUTOSAR CP R21-11

Configuration parameters for an instance of a TxRequest call into the IpduM. When a Tx Request with the IpduMTxDynamicHandleId is received by the IpduM, all segments (defined in the IpduMDynamicSegment container) are copied from the incoming I-PDU into the outgoing I-PDU buffer and then the send mode honored. This container is used by the dynamic part of a TxRequest configuration. Therefore, for each outgoing I-PDU there will be one instance of this container for the dynamic part.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

set to true a confirmation of the I-PDU in COM representing the dynamic

Description A transmit request can be confirmed by the lower layer. If this parameter is

Description If configured to true fetch the data of this part Just-In-Time via the trigger-

Transmit API of the PduR.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

part is generated.

72 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Description This defines an incoming handle id. When the handle of an incoming Tx

<span id="page-71-0"></span>**10.2.7 IpduMTxDynamicPart**

Post-Build Variant Multiplicity true

Multiplicity 0..1

Default value false Post-Build Variant Multiplicity true Post-Build Variant Value true

Scope / Dependency scope: local

Multiplicity 1

Default value -- Post-Build Variant Value true

Scope / Dependency scope: local

Multiplicity Configuration

Multiplicity Configuration

Configuration Parameters

Description

Class

Class

SWS Item **ECUC\_IpduM\_00056 :**  Container Name IpduMTxDynamicPart Parent Container IpduMTxRequest

SWS Item **ECUC\_IpduM\_00167 :** 

Type EcucBooleanParamDef

SWS Item **ECUC\_IpduM\_00163 :**  Name IpduMTxDynamicConfirmation

Parent Container IpduMTxDynamicPart

Type EcucBooleanParamDef

SWS Item **ECUC\_IpduM\_00127 :**  Name IpduMTxDynamicHandleId Parent Container IpduMTxDynamicPart

Name IpduMJitUpdate Parent Container IpduMTxDynamicPart AUTOSAR CP R21-11

Request matches this id, the configured dynamic segments are copied and

the IpduMTxTriggerMode is honored.

Link time -- Post-build time --

exchange file to be transmitted.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Value Configuration Class Pre-compile time X All Variants

Type EcucIntegerParamDef (Symbolic Name generated for this parameter)

Description Reference to the Pdu representation in the ECU Configuration Description

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

The dynamic part of the multiplexed outgoing I-Pdu (referenced by IpduMOutgoingPduRef) can be separated into several segments.

ted that contains the location and the length of the segment.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

ment layout for all dynamic Parts is always identical.

For each segment one IpduMTxDynamicSegment container shall be crea-

Please note that each configured segment will be copied out of the source I-Pdu that is referenced in the IpduMTxDynamicPart container and will be copied to the same location in the multiplexed outgoing I-Pdu. The seg-

Multiplicity 1

Default value -- Post-Build Variant Value false

Multiplicity 1

No Included Containers

Description

Class

Post-Build Variant Value true

Scope / Dependency scope: ECU

Range 0 .. 65535

Scope / Dependency scope: ECU

SWS Item **ECUC\_IpduM\_00126 :**  Name IpduMTxDynamicPduRef Parent Container IpduMTxDynamicPart

Type Reference to [ Pdu ]

<span id="page-72-0"></span>**10.2.8 IpduMTxDynamicSegment**

Parent Container IpduMTxRequest

Post-Build Variant Multiplicity true

Multiplicity Configuration

Configuration Parameters

Multiplicity 1

SWS Item **ECUC\_IpduM\_00168 :**  Container Name IpduMTxDynamicSegment

SWS Item **ECUC\_IpduM\_00114 :**  Name IpduMSegmentLength Parent Container IpduMTxDynamicSegment Description Length of the segment in bits.

73 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

AUTOSAR CP R21-11

74 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Description If configured to true fetch the data of this part Just-In-Time via the trigger-

Transmit API of the PduR.

Type EcucIntegerParamDef

SWS Item **ECUC\_IpduM\_00159 :**  Name IpduMSegmentPosition Parent Container IpduMTxDynamicSegment

Type EcucIntegerParamDef

Description Segments bit position in the multiplexed Pdu.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Configuration parameters for an instance of a Tx\_Request call into the IpduM. When a Tx Request with the IpduMTxStaticHandleId is received by the IpduM, all segments (defined in the IpduMStaticSegment container) are copied from the incoming I-PDU into the outgoing I-PDU buffer and then the send mode honored. This container is used for the static part of a TxRequest configuration. Therefore, for each outgoing I-PDU there will be

one instance of this container for the static part if it exists.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Range 1 .. 2032

Scope / Dependency scope: local

Default value -- Post-Build Variant Value true

Multiplicity 1

Default value -- Post-Build Variant Value true

No Included Containers

Description

Class

Range 0 .. 2031

Scope / Dependency scope: local

<span id="page-73-0"></span>**10.2.9 IpduMTxStaticPart**

Post-Build Variant Multiplicity true

Multiplicity 0..1

Default value false Post-Build Variant Multiplicity true

Multiplicity Configuration

Configuration Parameters

SWS Item **ECUC\_IpduM\_00082 :**  Container Name IpduMTxStaticPart Parent Container IpduMTxRequest

SWS Item **ECUC\_IpduM\_00167 :** 

Type EcucBooleanParamDef

Name IpduMJitUpdate Parent Container IpduMTxStaticPart AUTOSAR CP R21-11

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

set to true a confirmation of the I-PDU in COM representing the static part

Request matches this id, the configured static segments are copied and

Description A transmit request can be confirmed by the lower layer. If this parameter is

Description This defines an incoming handle id. When the handle of an incoming Tx

the IpduMTxTriggerMode is honored.

Link time -- Post-build time --

exchange file to be transmitted.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Value Configuration Class Pre-compile time X All Variants

Type EcucIntegerParamDef (Symbolic Name generated for this parameter)

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

75 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Description Reference to the Pdu representation in the ECU Configuration Description

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Post-Build Variant Value true

Scope / Dependency scope: local

Multiplicity 1

Default value -- Post-Build Variant Value true

Multiplicity 1

Default value -- Post-Build Variant Value false

Multiplicity 1

No Included Containers

Post-Build Variant Value true

Scope / Dependency scope: ECU

Range 0 .. 65535

Scope / Dependency scope: ECU

SWS Item **ECUC\_IpduM\_00128 :**  Name IpduMTxStaticPduRef Parent Container IpduMTxStaticPart

Type Reference to [ Pdu ]

Scope / Dependency scope: local

SWS Item **ECUC\_IpduM\_00164 :**  Name IpduMTxStaticConfirmation

Type EcucBooleanParamDef

SWS Item **ECUC\_IpduM\_00129 :**  Name IpduMTxStaticHandleId Parent Container IpduMTxStaticPart

is generated.

Parent Container IpduMTxStaticPart

Multiplicity Configuration

Class

AUTOSAR CP R21-11

The static part of the multiplexed outgoing I-Pdu (referenced by IpduMOut-

For each segment one IpduMTxStaticSegment container shall be created

Please note that each segment in the source I-Pdu that is referenced in the IpduMTxStaticPart container will be copied to the same location in the

goingPduRef) can be separated into several segments.

that contains the location and the length of the segment.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

multiplexed outgoing I-Pdu.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

76 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

<span id="page-75-0"></span>**10.2.10 IpduMTxStaticSegment**

Post-Build Variant Multiplicity true

Multiplicity Configuration

Configuration Parameters

Multiplicity 1

Default value -- Post-Build Variant Value true

Multiplicity 1

Default value -- Post-Build Variant Value true

No Included Containers

Range 0 .. 2031

Scope / Dependency scope: local

Range 1 .. 2032

Scope / Dependency scope: local

Description

Class

SWS Item **ECUC\_IpduM\_00171 :**  Container Name IpduMTxStaticSegment Parent Container IpduMTxRequest

SWS Item **ECUC\_IpduM\_00114 :**  Name IpduMSegmentLength Parent Container IpduMTxStaticSegment Description Length of the segment in bits.

Type EcucIntegerParamDef

SWS Item **ECUC\_IpduM\_00159 :**  Name IpduMSegmentPosition Parent Container IpduMTxStaticSegment

Type EcucIntegerParamDef

Description Segments bit position in the multiplexed Pdu.

AUTOSAR CP R21-11

77 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

<span id="page-76-0"></span>**10.2.11 IpduMRxPathway**

Post-Build Variant Multiplicity true

Multiplicity Configuration

Configuration Parameters

Included Containers

Class

SWS Item **ECUC\_IpduM\_00071 :**  Container Name IpduMRxPathway Parent Container IpduMConfig

module.

Container Name Multiplicity Scope / Dependency

IpduMRxIndication 1 configuration for RxIndication

Description Contains the configuration parameters received I-PDUs by the IpduM

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

AUTOSAR CP R21-11

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

IpduMOutgoingStaticPduRef: EcucReferenceDef

IpduMSegmentLength: EcucIntegerParamDef

min = 1 max = 2032 lowerMultiplicity = 1 upperMultiplicity = 1

IpduMSegmentPosition: EcucIntegerParamDef

min = 0 max = 2031 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

IpduMOutgoingDynamicPduRef: EcucReferenceDef

> IpduMRxSelectorValue: EcucIntegerParamDef max = 65535 min = 0

IpduMSelectorFieldPosition: EcucIntegerParamDef

LITTLE\_ENDIAN: EcucEnumerationLiteralDef

BIG\_ENDIAN: EcucEnumerationLiteralDef

IpduMSelectorFieldLength: EcucIntegerParamDef

> min = 0 max = 2031

+parameter

+parameter

+literal

+literal

min = 1 max = 16

+reference

78 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

IpduMRxIndication: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

IpduMRxPathway: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

> IpduMRxHandleId: EcucIntegerParamDef symbolicNameValue = true

IpduMRxDynamicPart: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

IpduMSelectorField: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

IpduMByteOrder: EcucEnumerationParamDef

IpduMRxStaticSegment: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

IpduMRxDynamicSegment: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

IpduMRxStaticPart: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

IpduMRxIndicationPduRef:

EcucReferenceDef Pdu:

+reference

+parameter

+destination

+destination

min = 0 max = 65535

+subContainer

+subContainer

+subContainer

+parameter

+subContainer

+parameter

+reference

AUTOSAR CP R21-11

79 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

**Figure 13 IpduMRxPathwayIndication**

Description This parameter defines the ByteOrder for all segments (static and dynamic part)

The absolute position of a segment in the MultiplexedIPdu is determined by the

If BIG\_ENDIAN is specified, the SegmentPosition indicates the bit position of the

If LITTLE\_ENDIAN is specified, the SegmentPosition indicates the bit position of

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Description This is the I-PDU ID of the incoming I-PDU. If an incoming RxIndication's I-

Type EcucIntegerParamDef (Symbolic Name generated for this parameter)

Link time -- Post-build time --

PDU ID matches this value then it is unpacked according to the specificati-

and for the selectorField within the MultiplexedPdu.

definition of the ByteOrder parameter:

most significant bit in an IPDU.

Range BIG\_ENDIAN --

the least significant bit in an IPDU.

LITTLE\_ENDIAN --

on in this container.

Value Configuration Class Pre-compile time X All Variants

Description Contains the configuration for incoming RxIndication calls.

<span id="page-78-0"></span>**10.2.12 IpduMRxIndication**

SWS Item **ECUC\_IpduM\_00162 :** 

Type EcucEnumerationParamDef

scope: local

SWS Item **ECUC\_IpduM\_00109 :**  Name IpduMRxHandleId Parent Container IpduMRxIndication

Name IpduMByteOrder Parent Container IpduMRxIndication

Configuration Parameters

Multiplicity 1

Post-Build Variant Value true Value Configuration

Scope / Depen-

Multiplicity 1

Default value -- Post-Build Variant Value false

Range 0 .. 65535

Scope / Dependency scope: ECU

SWS Item **ECUC\_IpduM\_00108 :**  Name IpduMRxIndicationPduRef

Class

dency

SWS Item **ECUC\_IpduM\_00047 :**  Container Name IpduMRxIndication Parent Container IpduMRxPathway

AUTOSAR CP R21-11

80 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Parent Container IpduMRxIndication

Type Reference to [ Pdu ]

Container Name Multiplicity Scope / Dependency

Multiplicity 1

Included Containers

Post-Build Variant Value true

Scope / Dependency scope: ECU

IpduMRxDynamicSegment 0..\*

IpduMRxStaticPart 0..1

IpduMRxStaticSegment 0..\*

<span id="page-79-0"></span>**10.2.13 IpduMRxDynamicPart**

Description

SWS Item **ECUC\_IpduM\_00048 :**  Container Name IpduMRxDynamicPart Parent Container IpduMRxIndication

Description Reference to the received Pdu representation in the ECU Configuration

IpduMRxDynamicPart 0..\* Each of these containers contains the configuration for one

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

dynamic Parts is always identical.

the multiplexed incoming I-Pdu.

IpduMSelectorField 1 This contains the location of the selector field. At run-time, the

value of the selector field for the incoming I-PDU's dynamic part.

The dynamic part of the multiplexed incoming I-Pdu (referenced by IpduMRxIndicationPduRef) can be separated into several

For each segment one IpduMRxDynamicSegment container shall be created that contains the location and the length of the

Please note that each configured segment will be copied into the destination I-Pdu that is referenced in the IpduMRxDynamicPart container and will be copied from the same location in the multiplexed incoming I-Pdu. The segment layout for all

This contains the configuration for the incoming I-PDU's static

The static part of the multiplexed incoming I-Pdu (referenced by IpduMRxIndicationPduRef) can be separated into several seg-

For each segment one IpduMRxStaticSegment container shall be created that contains the location and the length of the seg-

Please note that each configured segment will be copied into the destination I-Pdu that is referenced in the IpduMRxStaticPart container and will be copied from the same location in

selector field is used to select which dynamic part is unpacked.

This container contains the configuration for the dynamic part of incoming RxIndication calls. When an incoming received I-PDU's selector field matches the IpduMRxSelectorValue, the new outgoing I-PDU for the dynamic

If the incoming I-PDU has no static part then this is omitted.

Description exchange file.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

segments.

segment.

part.

ments.

ment.

AUTOSAR CP R21-11

part is constructed as defined by the segments (defined in the IpduMDynamicSegment container) and sent out with the I-PDU ID referenced by

In case no dynamic part shall be extracted from this received I-PDU this container does not exist. This use-case can occur in case a MultiplexedIPdu is received by an ECU which is only interested in the static part of

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

the sent PDU representation in the ECU Configuration Description

The dynamic part of the multiplexed incoming I-Pdu (referenced by IpduMRxIndicationPduRef) can be separated into several segments. For each segment one IpduMRxDynamicSegment container shall be crea-

ted that contains the location and the length of the segment.

Description When the new I-PDU is sent out it is sent with this I-PDU ID. Reference to

IpduMOutgoingDynamicPduRef.

the MultiplexedIPdu.

Description This is the selector value that this container refers to.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Post-Build Variant Multiplicity true

SWS Item **ECUC\_IpduM\_00113 :**  Name IpduMRxSelectorValue Parent Container IpduMRxDynamicPart

Type EcucIntegerParamDef

SWS Item **ECUC\_IpduM\_00112 :** 

Parent Container IpduMRxDynamicPart

Type Reference to [ Pdu ]

<span id="page-80-0"></span>**10.2.14 IpduMRxDynamicSegment**

Parent Container IpduMRxIndication

SWS Item **ECUC\_IpduM\_00170 :**  Container Name IpduMRxDynamicSegment

Name IpduMOutgoingDynamicPduRef

exchange file.

Multiplicity Configuration

Configuration Parameters

Multiplicity 1

Default value -- Post-Build Variant Value true

Multiplicity 1

No Included Containers

Description

Post-Build Variant Value true

Scope / Dependency scope: ECU

Range 0 .. 65535

Scope / Dependency scope: local

Class

81 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

AUTOSAR CP R21-11

Please note that each configured segment will be copied into the destination I-Pdu that is referenced in the IpduMRxDynamicPart container and will be copied from the same location in the multiplexed incoming I-Pdu. The

segment layout for all dynamic Parts is always identical.

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

This container contains the configuration for the static part of incoming RxIndication calls. On reception, the new outgoing I-PDU for the static part is constructed as defined by the segments (defined in the IpduMStaticSegment container) and sent out with the I-PDU ID referenced by

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Post-Build Variant Multiplicity true

SWS Item **ECUC\_IpduM\_00114 :**  Name IpduMSegmentLength Parent Container IpduMRxDynamicSegment Description Length of the segment in bits.

Type EcucIntegerParamDef

SWS Item **ECUC\_IpduM\_00159 :**  Name IpduMSegmentPosition Parent Container IpduMRxDynamicSegment

Type EcucIntegerParamDef

Description Segments bit position in the multiplexed Pdu.

Multiplicity Configuration

Configuration Parameters

Multiplicity 1

Default value -- Post-Build Variant Value true

Multiplicity 1

Default value -- Post-Build Variant Value true

No Included Containers

Description

Range 0 .. 2031

Scope / Dependency scope: local

<span id="page-81-0"></span>**10.2.15 IpduMRxStaticPart**

Post-Build Variant Multiplicity true

SWS Item **ECUC\_IpduM\_00049 :**  Container Name IpduMRxStaticPart Parent Container IpduMRxIndication

Range 1 .. 2032

Scope / Dependency scope: local

Class

82 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

IpduMOutgoingStaticPduRef.

AUTOSAR CP R21-11

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

the sent Pdu representation in the ECU Configuration Description exchan-

The static part of the multiplexed incoming I-Pdu (referenced by IpduMR-

For each segment one IpduMRxStaticSegment container shall be created

Please note that each configured segment will be copied into the destination I-Pdu that is referenced in the IpduMRxStaticPart container and will be

xIndicationPduRef) can be separated into several segments.

copied from the same location in the multiplexed incoming I-Pdu.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

that contains the location and the length of the segment.

Description When the new I-PDU is sent out it is sent with this I-PDU ID. Reference to

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

83 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Multiplicity Configuration

Configuration Parameters

Multiplicity 1

No Included Containers

Description

Class

Post-Build Variant Value true

Scope / Dependency scope: ECU

<span id="page-82-0"></span>**10.2.16 IpduMRxStaticSegment**

Post-Build Variant Multiplicity true

Multiplicity Configuration

Configuration Parameters

Multiplicity 1

Default value -- Post-Build Variant Value true

Range 1 .. 2032

SWS Item **ECUC\_IpduM\_00169 :**  Container Name IpduMRxStaticSegment Parent Container IpduMRxIndication

SWS Item **ECUC\_IpduM\_00114 :**  Name IpduMSegmentLength Parent Container IpduMRxStaticSegment Description Length of the segment in bits.

Type EcucIntegerParamDef

SWS Item **ECUC\_IpduM\_00115 :**  Name IpduMOutgoingStaticPduRef

ge file.

Parent Container IpduMRxStaticPart

Type Reference to [ Pdu ]

Class

AUTOSAR CP R21-11

84 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Range: 0..63 for CAN/ LIN I-PDUs,

0..511 for CAN FD I-PDUs, 0..2031 for FlexRay I-PDUs.

Scope / Dependency scope: local

Multiplicity 1

Default value -- Post-Build Variant Value true

No Included Containers

Configuration Parameters

Multiplicity 1

Multiplicity 1

Default value --

Range 0 .. 2031

Range 1 .. 16 Default value -- Post-Build Variant Value true

Scope / Dependency scope: local

Range 0 .. 2031

Scope / Dependency scope: local

<span id="page-83-0"></span>**10.2.17 IpduMSelectorField**

<span id="page-83-1"></span>SWS Item **ECUC\_IpduM\_00054 :**  Container Name IpduMSelectorField

SWS Item **ECUC\_IpduM\_00160 :**  Name IpduMSelectorFieldLength Parent Container IpduMSelectorField

Type EcucIntegerParamDef

SWS Item **ECUC\_IpduM\_00161 :**  Name IpduMSelectorFieldPosition

Parent Container IpduMSelectorField

Type EcucIntegerParamDef

Parent Container IpduMRxIndication, IpduMTxRequest

Description Length of the selector field in bits.

SWS Item **ECUC\_IpduM\_00159 :**  Name IpduMSegmentPosition Parent Container IpduMRxStaticSegment

Type EcucIntegerParamDef

Description Segments bit position in the multiplexed Pdu.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Description This contains the location and the length of the selector field.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Description Selector field bit position in the multiplexed Pdu.

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

AUTOSAR CP R21-11

85 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Post-Build Variant Value true

No Included Containers

IpduMContainerRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> IpduMConfig: EcucParamConfContainerDef

+subContainer

IpduMMainFunctionRx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

IpduMMainFunctionRxRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+destination

Scope / Dependency scope: local

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

IpduMContainerRxPduRef: EcucReferenceDef IpduMContainerRxHandleId: EcucIntegerParamDef

IpduMContainerHeaderSize: EcucEnumerationParamDef

IpduMContainerQueueSize: EcucIntegerParamDef

IpduMContainerPduProcessing: EcucEnumerationParamDef

IpduMContainerRxAcceptContainedPdu: EcucEnumerationParamDef

min = 0 max = 65535 symbolicNameValue = true

min = 1 max = 255 defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+destination

+parameter

+parameter

+subContainer

IpduMContainedRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

+reference +destination

+literal

+literal

+literal

+literal

+literal

IPDUM\_HEADERTYPE\_LONG: EcucEnumerationLiteralDef IPDUM\_HEADERTYPE\_SHORT: EcucEnumerationLiteralDef

IPDUM\_HEADERTYPE\_NONE: EcucEnumerationLiteralDef

IPDUM\_PROCESSING\_DEFERRED: EcucEnumerationLiteralDef IPDUM\_PROCESSING\_IMMEDIATE: EcucEnumerationLiteralDef

> IPDUM\_ACCEPT\_CONFIGURED: EcucEnumerationLiteralDef IPDUM\_ACCEPT\_ALL: EcucEnumerationLiteralDef

IpduMContainedRxInContainerPduRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> IpduMContainedRxPduRef: EcucReferenceDef

IpduMContainedRxPduShortHeaderId: EcucIntegerParamDef

IpduMContainedRxPduLongHeaderId: EcucIntegerParamDef

> IpduMContainedPduOffset: EcucIntegerParamDef

IpduMPduUpdateBitPosition: EcucIntegerParamDef

min = 1 max = 16777215 lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+literal

+parameter

+parameter

+parameter

+parameter

+reference

+reference

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP R21-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

PduLength: EcucIntegerParamDef min = 0 max = 4294967295

+parameter

+destination

86 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Description Defines whether the handling of this ContainerPdu shall be done in the context of

IPDUM\_PROCESSING\_IMMEDIATE --

**Figure 14 Configuration Overview RxContainer**

Description Configuration of a receiver ContainerPdu which may collect several Con-

IPDUM\_HEADERTYPE\_NONE Static Container Layout

IPDUM\_HEADERTYPE\_SHORT Header size is 32 bit:

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

the caller (IMMEDIATE) or in the next call to IpduM\_MainFunctionRx (DEFERRED).

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Description Defines the layout of the header information (header id and length).

Range IPDUM\_HEADERTYPE\_LONG Header size is 64 bit:

<span id="page-85-1"></span>Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

> \* Header Id 32 bit \* Dlc 32 bit

atp.Status=draft

\* Header Id 24 bit

**Tags:**

\* Dlc 8 bit

<span id="page-85-0"></span>**10.2.18 IpduMContainerRxPdu**

Parent Container IpduMConfig

SWS Item **ECUC\_IpduM\_00183 :**  Name IpduMContainerHeaderSize Parent Container IpduMContainerRxPdu

Type EcucEnumerationParamDef

scope: local

Name IpduMContainerPduProcessing

Type EcucEnumerationParamDef

Range IPDUM\_PROCESSING\_DEFERRED --

SWS Item **ECUC\_IpduM\_00184 :** 

Parent Container IpduMContainerRxPdu

Post-Build Variant Multiplicity true

Multiplicity Configuration

Configuration Parameters

Multiplicity 1

Post-Build Variant Value true Value Configuration

Scope / Depen-

Multiplicity 1

Post-Build Variant Value true Value Configuration

Scope / Depen- scope: local

Class

Class

dency

Class

SWS Item **ECUC\_IpduM\_00188 :**  Container Name IpduMContainerRxPdu

tainedPdus.

AUTOSAR CP R21-11

referencing this IpduMContainerRxPdu are

nerRxPdu, but there may also occur other Pdus inside this IpduMContainerRxPdu as well. This also supports the case where no IpduMContainedRxPdu references the

are referencing this IpduMContainerRxPdu are expected inside this IpduMContai-

expected inside this IpduMContai-

IpduMContainerRxPdu.

87 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Type EcucIntegerParamDef (Symbolic Name generated for this parameter)

dency

Class

SWS Item **ECUC\_IpduM\_00185 :**  Name IpduMContainerQueueSize Parent Container IpduMContainerRxPdu

Type EcucIntegerParamDef

Multiplicity 0..1

Multiplicity Configuration

Multiplicity 1

Post-Build Variant Value true

Value Configurati-

Scope / Depen-

Multiplicity 1

on Class

dency

Range 1 .. 255 Default value 1 Post-Build Variant Multiplicity true Post-Build Variant Value true

Scope / Dependency scope: local

SWS Item **ECUC\_IpduM\_00186 :** 

Parent Container IpduMContainerRxPdu

closed set.

scope: local

SWS Item **ECUC\_IpduM\_00187 :**  Name IpduMContainerRxHandleId Parent Container IpduMContainerRxPdu

Description Handle Id used by the PduR for RxIndication.

Type EcucEnumerationParamDef

Name IpduMContainerRxAcceptContainedPdu

Description Defines a local queue for handling of each ContainerPdu.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Description Defines for the received IpduMContainerRxPdu whether the list of referencing

Range IPDUM\_ACCEPT\_ALL The IpduMContainedRxPdus which are

Defined in number of instances of this ContainerPdu.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

IpduMContainedRxPdus (via the reference IpduMContainedPduContainerRefRx) is a

IPDUM\_ACCEPT\_CONFIGURED Only the IpduMContainedRxPdus which

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

nerRxPdu.

AUTOSAR CP R21-11

88 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Range 0 .. 65535

Scope / Dependency scope: ECU

SWS Item **ECUC\_IpduM\_00189 :**  Name IpduMContainerRxPduRef Parent Container IpduMContainerRxPdu

Type Reference to [ Pdu ]

SWS Item **ECUC\_IpduM\_00212 :**  Name IpduMMainFunctionRxRef Parent Container IpduMContainerRxPdu

ception.

belongs to.

Type Reference to [ IpduMMainFunctionRx ]

Value Configuration Class Pre-compile time X All Variants

Description Configuration of a received contained Pdu.

Value Configuration Class Pre-compile time X All Variants

Link time -- Post-build time --

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Description Reference to the Pdu which represents the container and is used for re-

Description Reference to the IpduM\_MainFunctionRx instance this container PDU

Pre-compile time X All Variants

Link time -- Post-build time --

Link time -- Post-build time --

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Mandatory, if more than one IpduM\_MainFunctionRx is defined.

Default value -- Post-Build Variant Value false

Multiplicity 1

Post-Build Variant Value true

Multiplicity 0..1

Post-Build Variant Multiplicity true Post-Build Variant Value true

Scope / Dependency scope: local

<span id="page-87-0"></span>**10.2.19 IpduMContainedRxPdu**

Parent Container IpduMConfig

Post-Build Variant Multiplicity true

Multiplicity Configuration

Class

SWS Item **ECUC\_IpduM\_00174 :**  Container Name IpduMContainedRxPdu

Multiplicity Configuration

No Included Containers

Class

Scope / Dependency scope: ECU

AUTOSAR CP R21-11

89 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Multiplicity Configuration Pre-compile time X VARIANT-PRE-COMPILE

Description ShortHeader Id which is part of the ContainerPdu when this ContainedPdu

Configuration Parameters

Multiplicity 0..1

Default value -- Post-Build Variant Value true

Multiplicity 0..1

Default value -- Post-Build Variant Multiplicity true Post-Build Variant Value true

Scope / Dependency scope: local

Multiplicity 0..1

Default value -- Post-Build Variant Multiplicity true Post-Build Variant Value true

SWS Item **ECUC\_IpduM\_00202 :** 

Parent Container IpduMContainedRxPdu

Type EcucIntegerParamDef

Range 1 .. 16777215

Name IpduMContainedRxPduShortHeaderId

is inside.

Multiplicity Configuration

Class

Scope / Dependency scope: ECU

SWS Item **ECUC\_IpduM\_00206 :**  Name IpduMContainedPduOffset Parent Container IpduMContainedRxPdu

Type EcucIntegerParamDef Range 0 .. 4294967295

SWS Item **ECUC\_IpduM\_00203 :** 

Parent Container IpduMContainedRxPdu

Type EcucIntegerParamDef Range 1 .. 4294967295

Name IpduMContainedRxPduLongHeaderId

is inside.

Description Static offset (in bytes) of the ContainedPdu.

atp.Status=draft

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

IPDUM\_HEADERTYPE\_NONE.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

IPDUM\_HEADERTYPE\_LONG

Description LongHeader Id which is part of the ContainerPdu when this ContainedPdu

have variable length.

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

dependency: - only valid if IpduMContainerHeaderSize is set to

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

dependency: Only valid if IpduMContainerHeaderSize is set to

- only the ContainedPdu with the highest offset within a ContainerPdu may

**Tags:**

AUTOSAR CP R21-11

90 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Class Link time X VARIANT-LINK-TIME

Scope / Dependency scope: local

Multiplicity 0..1

Default value -- Post-Build Variant Value true

Multiplicity 0..1

Scope / Dependency scope: local

Post-Build Variant Multiplicity true Post-Build Variant Value true

Multiplicity Configuration

Class

Scope / Dependency scope: local

SWS Item **ECUC\_IpduM\_00207 :**  Name IpduMPduUpdateBitPosition Parent Container IpduMContainedRxPdu

Type EcucIntegerParamDef Range 0 .. 4294967295

SWS Item **ECUC\_IpduM\_00173 :** 

Parent Container IpduMContainedRxPdu

Name IpduMContainedRxInContainerPduRef

Type Reference to [ IpduMContainerRxPdu ]

**Tags:**

atp.Status=draft

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

IPDUM\_HEADERTYPE\_SHORT

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

IPDUM\_HEADERTYPE\_NONE.

Description Optional reference to an IpduMContainerRxPdu this IpduMContainedRxPdu may be received in.

nedPdu=IPDUM\_ACCEPT\_ALL

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

tainerRxPdu with IpduMContainerRxAcceptContainedPdu=IPDUM\_ACCEPT\_CONFIGURED then the IpduMContainedRxInContainerPduRef shall be defined.

nerRxPdu with IpduMContainerRxAcceptContai-

Description This value specifies where the PDU's Update-Bit is stored in the Container

Post-build time X VARIANT-POST-BUILD

dependency: Only valid if IpduMContainerHeaderSize is set to

PDU (bit location of PDU's Update-Bit in the Container PDU).

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

dependency: - only valid if IpduMContainerHeaderSize is set to

If this IpduMContainedRxPdu shall be received in exactly one IpduMCon-

If this IpduMContainedRxPdu can be received in any IpduMContai-

then the IpduMContainedRxInContainerPduRef shall NOT be defined.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

AUTOSAR CP R21-11

91 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

SWS Item **ECUC\_IpduM\_00175 :**  Name IpduMContainedRxPduRef Parent Container IpduMContainedRxPdu

Type Reference to [ Pdu ]

Multiplicity 1

No Included Containers

Post-Build Variant Value true

Scope / Dependency scope: ECU

Description Reference to the Pdu which represents this ContainedPdu and is used for

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

reception indication.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

AUTOSAR CP R21-11

+destination

92 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

**Figure 15 Configuration Overview TxContainer**

+parameter

+parameter

IpduMContainerTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

IpduMConfig: EcucParamConfContainerDef

> min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

IpduMContainedPduOffset: EcucIntegerParamDef

IpduMPduUpdateBitPosition: EcucIntegerParamDef

IpduMContainerTxPduRef: EcucReferenceDef

IpduMMainFunctionTxRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

IpduMContainerTxHandleId: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 symbolicNameValue = true IpduMContainerHeaderSize: EcucEnumerationParamDef

IpduMContainerTxTriggerMode: EcucEnumerationParamDef

IpduMUnusedAreasDefault: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

IpduMContainerTxSendTimeout: EcucFloatParamDef

> IpduMContainedTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+destination

+subContainer

+parameter

+parameter

+reference

+parameter

+reference

IPDUM\_HEADERTYPE\_LONG: EcucEnumerationLiteralDef IPDUM\_HEADERTYPE\_SHORT:

+destination

IPDUM\_HEADERTYPE\_NONE: EcucEnumerationLiteralDef

> IPDUM\_DIRECT: EcucEnumerationLiteralDef IPDUM\_TRIGGERTRANSMIT: EcucEnumerationLiteralDef

IpduMContainedTxInContainerPduRef: EcucReferenceDef

IpduMContainedTxPduRef: EcucReferenceDef IpduMContainedTxPduHandleId: EcucIntegerParamDef

IpduMContainedTxPduSendTimeout: EcucFloatParamDef

IpduMContainedTxPduTrigger: EcucEnumerationParamDef

IpduMContainedTxPduCollectionSemantics: EcucEnumerationParamDef

+literal

+literal

+parameter

+literal

+literal

IpduMContainedTxPduPriority: EcucIntegerParamDef

min = 0 max = 255 defaultValue = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 symbolicNameValue = true IpduMContainedPduHeaderId: EcucIntegerParamDef

+reference

+reference

+literal

+literal

+literal

+literal

+literal

+parameter

+parameter

+parameter

+parameter

+parameter

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

EcucEnumerationLiteralDef IpduMContainerTxSizeThreshold:

+parameter

+parameter

IpduMContainerTxFirstContainedPduTrigger: EcucBooleanParamDef

IpduMMainFunctionTx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucIntegerParamDef

IpduMContainerQueueSize: EcucIntegerParamDef min = 1 max = 255 defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1

> IpduMContainedTxPduConfirmation: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

+destination

PduLength: EcucIntegerParamDef min = 0 max = 4294967295

+parameter

IPDUM\_TRIGGER\_NEVER: EcucEnumerationLiteralDef IPDUM\_TRIGGER\_ALWAYS: EcucEnumerationLiteralDef

> IPDUM\_COLLECT\_QUEUED: EcucEnumerationLiteralDef IPDUM\_COLLECT\_LAST\_IS\_BEST: EcucEnumerationLiteralDef

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R21-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

93 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

<span id="page-92-0"></span>**10.2.20 IpduMContainerTxPdu**

Parent Container IpduMConfig

SWS Item **ECUC\_IpduM\_00183 :**  Name IpduMContainerHeaderSize Parent Container IpduMContainerTxPdu

Type EcucEnumerationParamDef

scope: local

SWS Item **ECUC\_IpduM\_00185 :**  Name IpduMContainerQueueSize Parent Container IpduMContainerTxPdu

Type EcucIntegerParamDef

Multiplicity 0..1

Multiplicity Configuration

Range 1 .. 255 Default value 1 Post-Build Variant Multiplicity true Post-Build Variant Value true

Post-Build Variant Multiplicity true

Multiplicity Configuration

Configuration Parameters

Multiplicity 1

Post-Build Variant Value true Value Configuration

Scope / Depen-

Class

dency

Class

Class

SWS Item **ECUC\_IpduM\_00192 :**  Container Name IpduMContainerTxPdu

Description Configuration of a transmitted container Pdu.

Description Defines the layout of the header information (header id and length).

IPDUM\_HEADERTYPE\_NONE Static Container Layout

IPDUM\_HEADERTYPE\_SHORT Header size is 32 bit:

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Defined in number of instances of this ContainerPdu.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Range IPDUM\_HEADERTYPE\_LONG Header size is 64 bit:

Description Defines a local queue for handling of each ContainerPdu.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

> \* Header Id 32 bit \* Dlc 32 bit

atp.Status=draft

\* Header Id 24 bit

**Tags:**

\* Dlc 8 bit

AUTOSAR CP R21-11

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

ted right after the first IpduMContainedTxPdu was put into it.

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Description Defines if the transmission of this IpduMContainerTxPdu shall be reques-

Description Handle Id used by the PduR for TxConfirmation and for TriggerTransmit of

Pre-compile time X All Variants

Description When this timeout expires the ContainerPdu is triggered for sending. The

respective timer is started when the first Pdu is put into the ContainerPdu.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME

Type EcucIntegerParamDef (Symbolic Name generated for this parameter)

Link time -- Post-build time --

Link time -- Post-build time --

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Scope / Dependency scope: local

Scope / Dependency scope: local

Multiplicity 1

Default value -- Post-Build Variant Value true

Multiplicity 0..1

Default value -- Post-Build Variant Multiplicity false Post-Build Variant Value false

Multiplicity Configuration

Class

Range 0 .. 65535

Scope / Dependency scope: ECU

Multiplicity 0..1

Default value -- Post-Build Variant Multiplicity true Post-Build Variant Value true

Multiplicity Configuration

Class

SWS Item **ECUC\_IpduM\_00194 :** 

Parent Container IpduMContainerTxPdu

Type EcucFloatParamDef

Range [0 .. 65.535]

Name IpduMContainerTxSendTimeout

SWS Item **ECUC\_IpduM\_00199 :** 

Parent Container IpduMContainerTxPdu

Type EcucBooleanParamDef

SWS Item **ECUC\_IpduM\_00191 :**  Name IpduMContainerTxHandleId Parent Container IpduMContainerTxPdu

Name IpduMContainerTxFirstContainedPduTrigger

the ContainerPdu.

Value Configuration Class Pre-compile time X All Variants

Defined in seconds.

94 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

AUTOSAR CP R21-11

when this ContainerPdu is triggered.

IpduM and fetched via trigger transmit.

Post-build time X VARIANT-POST-BUILD

sending of the ContainerPdu although the maxium Pdu size (PduLength

Description Defines the size threshold in bytes which, when exceeded, triggers the

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Description Defines whether this ContainerPdu is fetched via trigger transmit.

Range IPDUM\_DIRECT The IpduM sends this ContainerPdu

parameter of Pdu object) has not been reached yet.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

dependency: only valid if IpduMContainerHeaderSize is set to IPDUM\_HEADERTYPE\_SHORT or IPDUM\_HEADERTYPE\_LONG

IPDUM\_TRIGGERTRANSMIT This ContainerPdu is stored in the

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Scope / Dependency scope: local

Multiplicity 0..1

Default value -- Post-Build Variant Multiplicity true Post-Build Variant Value true

Scope / Dependency scope: local

SWS Item **ECUC\_IpduM\_00196 :** 

Parent Container IpduMContainerTxPdu

Name IpduMContainerTxTriggerMode

Type EcucEnumerationParamDef

scope: local

SWS Item **ECUC\_IpduM\_00208 :**  Name IpduMUnusedAreasDefault Parent Container IpduMContainerTxPdu

Type EcucIntegerParamDef

Multiplicity 0..1

Range 0 .. 255 Default value -- Post-Build Variant Multiplicity false Post-Build Variant Value true

**Tags:**

atp.Status=draft

Multiplicity Configuration

Multiplicity 1

Post-Build Variant Value true Value Configuration

Scope / Depen-

Class

dency

Class

SWS Item **ECUC\_IpduM\_00195 :** 

Parent Container IpduMContainerTxPdu

Type EcucIntegerParamDef Range 0 .. 4294967295

Name IpduMContainerTxSizeThreshold

95 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Description IpduM fills not updated areas of the Container PDU with this byte-pattern.

AUTOSAR CP R21-11

96 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Description Reference to the Pdu which represents the container and is used for

Description Reference to the IpduM\_MainFunctionTx instance this container PDU

Pre-compile time X All Variants

Link time -- Post-build time --

Link time -- Post-build time --

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

value if available.

transmission.

belongs to.

Type Reference to [ IpduMMainFunctionTx ]

Value Configuration Class Pre-compile time X All Variants

Scope / Dependency scope: ECU

Multiplicity 1

Post-Build Variant Value true

Multiplicity 0..1

Post-Build Variant Multiplicity true Post-Build Variant Value true

Scope / Dependency scope: local

<span id="page-95-0"></span>**10.2.21 IpduMContainedTxPdu**

Parent Container IpduMConfig

Post-Build Variant Multiplicity true

Multiplicity Configuration

Class

SWS Item **ECUC\_IpduM\_00177 :**  Container Name IpduMContainedTxPdu

Description Configuration of a sender ContainedPdu.

Multiplicity Configuration

No Included Containers

Class

Scope / Dependency scope: ECU

SWS Item **ECUC\_IpduM\_00193 :**  Name IpduMContainerTxPduRef Parent Container IpduMContainerTxPdu

Type Reference to [ Pdu ]

SWS Item **ECUC\_IpduM\_00214 :**  Name IpduMMainFunctionTxRef Parent Container IpduMContainerTxPdu

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Mandatory, if more than one IpduM\_MainFunctionTx is defined.

dependency: Only valid if IpduMContainerHeaderSize is set to

IPDUM\_HEADERTYPE\_NONE / should be aligned to bus-specific padding

AUTOSAR CP R21-11

97 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Description Defines whether this IpduMContainedTxPdu shall be collected using a last-is-best or

Range IPDUM\_COLLECT\_LAST\_IS\_BEST The IpduMContainedTxPdu data will be

Configuration Parameters

Multiplicity 0..1

Default value -- Post-Build Variant Value true

Multiplicity 0..1

Default value -- Post-Build Variant Value true

Scope / Dependency scope: ECU

SWS Item **ECUC\_IpduM\_00198 :** 

Parent Container IpduMContainedTxPdu

Type EcucEnumerationParamDef

Multiplicity 1

Post-Build Variant Value true

Scope / Dependency scope: local

SWS Item **ECUC\_IpduM\_00172 :**  Name IpduMContainedPduHeaderId Parent Container IpduMContainedTxPdu

Type EcucIntegerParamDef Range 1 .. 4294967295

SWS Item **ECUC\_IpduM\_00206 :**  Name IpduMContainedPduOffset Parent Container IpduMContainedTxPdu

Type EcucIntegerParamDef Range 0 .. 4294967295

Description Static offset (in bytes) of the ContainedPdu.

atp.Status=draft

**Tags:**

inside.

Description Header Id which is part of the ContainerPdu when this ContainedPdu is

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

dependency: - only valid if IpduMContainerHeaderSize is set to

IPDUM\_COLLECT\_QUEUED The IpduMContainedTxPdu data will in-

API.

- only the ContainedPdu with the highest offset within a ContainerPdu may

fetched via TriggerTransmit just before the

stantly be stored to the IpduMContainerTxPdu in the context of the Transmit

transmission executes.

dependency: only valid if IpduMContainerHeaderSize is set to IPDUM\_HEADERTYPE\_SHORT or IPDUM\_HEADERTYPE\_LONG.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

IPDUM\_HEADERTYPE\_NONE.

have variable length.

Name IpduMContainedTxPduCollectionSemantics

<span id="page-96-0"></span>queued semantics.

AUTOSAR CP R21-11

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

> mation shall be provided. If set to TRUE a TxConfirmation is issued. It is not used when an I-PDU is requested using the trigger transmit API.

If this Parameter is omitted, the default value shall be used.

Description This Parameter determines whether for this contained I-PDU a TxConfir-

Pre-compile time X All Variants

Link time -- Post-build time --

Link time -- Post-build time --

Type EcucIntegerParamDef (Symbolic Name generated for this parameter)

Link time -- Post-build time --

Value Configuration Class Pre-compile time X All Variants

Value Configuration Class Pre-compile time X All Variants

98 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Description Defines a priority of a ContainedTxPdu. 255 represents the lowest priority

and 0 represent the highest priority.

Value Configurati-

Scope / Depen-

scope: local

SWS Item **ECUC\_IpduM\_00178 :** 

Parent Container IpduMContainedTxPdu

Type EcucBooleanParamDef

SWS Item **ECUC\_IpduM\_00179 :** 

Parent Container IpduMContainedTxPdu

Name IpduMContainedTxPduHandleId

Description Handle Id of the ContainedPdu.

Multiplicity 0..1

Default value false Post-Build Variant Multiplicity false Post-Build Variant Value false

Scope / Dependency scope: local

Range 0 .. 65535

Scope / Dependency scope: ECU

SWS Item **ECUC\_IpduM\_00210 :**  Name IpduMContainedTxPduPriority Parent Container IpduMContainedTxPdu

Type EcucIntegerParamDef

Multiplicity 1

Default value -- Post-Build Variant Value false

Multiplicity 0..1

Multiplicity Configuration

Class

Range 0 .. 255 Default value 255 Post-Build Variant Multiplicity true Post-Build Variant Value true

Multiplicity Configuration

Name IpduMContainedTxPduConfirmation

on Class

dency

Class

AUTOSAR CP R21-11

99 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Description This value specifies where the PDU's Update-Bit is stored in the Container

PDU (bit location of PDU's Update-Bit in the Container PDU).

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Scope / Dependency scope: local

Multiplicity 0..1

Default value -- Post-Build Variant Multiplicity true Post-Build Variant Value true

Multiplicity Configuration

Multiplicity 1

Post-Build Variant Value true Value Configuration

Scope / Depen-

Class

dency

Class

SWS Item **ECUC\_IpduM\_00181 :** 

Parent Container IpduMContainedTxPdu

Type EcucFloatParamDef

Range [0 .. 65.535]

Scope / Dependency scope: local

SWS Item **ECUC\_IpduM\_00182 :**  Name IpduMContainedTxPduTrigger

Parent Container IpduMContainedTxPdu

Type EcucEnumerationParamDef

scope: local

SWS Item **ECUC\_IpduM\_00207 :**  Name IpduMPduUpdateBitPosition Parent Container IpduMContainedTxPdu

**Tags:**

Name IpduMContainedTxPduSendTimeout

nerPdu.

Defined in seconds.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Description Defines whether this Pdu triggers the sending of the ContainerPdu.

Range IPDUM\_TRIGGER\_ALWAYS This Pdu directly triggers the sending of

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

IpduMContainedTxPduPriorityHandling is set to TRUE.

Description Defines a ContainedPdu specific sender timeout which can reduce the

dependency: The IpduMContainedTxPduPriority shall only be considered if

ContainerPdu timer when this ContainedPdu is put inside the Contai-

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

the ContainerPdu.

the ContainerPdu (other trigger criteria might still trigger sending of the Contai-

IPDUM\_TRIGGER\_NEVER This Pdu does not triggers the sending of

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

nerPdu).

AUTOSAR CP R21-11

100 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Link time -- Post-build time --

Pre-compile time X All Variants

atp.Status=draft

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

IPDUM\_HEADERTYPE\_NONE.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Description Each element of this container defines one instance

Description Reference to the container Pdu which this contained Pdu shall be collected

Description Reference to the Pdu which represents this ContainedPdu and is used for

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

IpduM\_MainFunctionRx, in case multi-core distribution feature is active.

dependency: - only valid if IpduMContainerHeaderSize is set to

Multiplicity 0..1

Default value -- Post-Build Variant Value true

Multiplicity 1

Multiplicity 1

No Included Containers

Post-Build Variant Value true

Scope / Dependency scope: ECU

<span id="page-99-0"></span>**10.2.22 IpduMMainFunctionRx**

Parent Container IpduMConfig

Post-Build Variant Multiplicity true

Multiplicity Configuration

Class

SWS Item **ECUC\_IpduM\_00211 :**  Container Name IpduMMainFunctionRx

Post-Build Variant Value true

Scope / Dependency scope: local

Scope / Dependency scope: local

Type EcucIntegerParamDef Range 0 .. 4294967295

SWS Item **ECUC\_IpduM\_00176 :** 

Parent Container IpduMContainedTxPdu

SWS Item **ECUC\_IpduM\_00180 :**  Name IpduMContainedTxPduRef Parent Container IpduMContainedTxPdu

Type Reference to [ Pdu ]

Name IpduMContainedTxInContainerPduRef

Type Reference to [ IpduMContainerTxPdu ]

transmission.

in.

AUTOSAR CP R21-11

101 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Pre-compile time X All Variants

(mutual exclusive to ComTimeBase).

Link time -- Post-build time --

Each element of this container defines one instance

IpduM\_MainFunctionTx, in case multi-core distribution feature is active

Configuration Parameters

Multiplicity 1

Default value -- Post-Build Variant Value false

Multiplicity 1

No Included Containers

Description

Class

Post-Build Variant Value false

Scope / Dependency scope: local

<span id="page-100-0"></span>**10.2.23 IpduMMainFunctionTx**

Parent Container IpduMConfig

Post-Build Variant Multiplicity true

Multiplicity Configuration

Configuration Parameters

SWS Item **ECUC\_IpduM\_00213 :**  Container Name IpduMMainFunctionTx

Range ]0 .. INF[

Scope / Dependency scope: local

SWS Item **ECUC\_IpduM\_00216 :**  Name IpduMMainRxTimeBase Parent Container IpduMMainFunctionRx

here.

Value Configuration Class Pre-compile time X All Variants

instance is assigned to.

Link time -- Post-build time --

Value Configuration Class Pre-compile time X All Variants

Type EcucFloatParamDef

SWS Item **ECUC\_IpduM\_00215 :**  Name IpduMMainRxPartitionRef Parent Container IpduMMainFunctionRx

Type Reference to [ EcucPartition ]

Description The period between successive calls to according instance of

ling is implementation specific.

Link time -- Post-build time --

Description Reference to EcucPartition, where the according IpduM\_MainFunction

IpduM\_MainFunctionRx in seconds. This parameter may be used by the IpduM generator to transform the values of the reception related timing configuration parameters of the IpduM module to internal implementation specific counter or tick values. The IpduM module's internal timing hand-

IpduM\_MainFunctionRx is scheduled according to the value configured

The IpduM module (generator) may rely on the fact that

AUTOSAR CP R21-11

102 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Additional published parameters not covered by

CommonPublishedInformation container. Note that these parameters do not have any configuration class setting, since they are published informa-

SWS Item **ECUC\_IpduM\_00218 :**  Name IpduMMainTxTimeBase Parent Container IpduMMainFunctionTx

here.

Value Configuration Class Pre-compile time X All Variants

instance is assigned to.

Link time -- Post-build time --

<span id="page-101-1"></span>For details refer to the Chapter 10.3 Published Information in SWS\_BSWGeneral.

Value Configuration Class Pre-compile time X All Variants

Link time -- Post-build time --

Description Reference to EcucPartition, where the according IpduM\_MainFunction

Type EcucFloatParamDef

SWS Item **ECUC\_IpduM\_00217 :**  Name IpduMMainTxPartitionRef Parent Container IpduMMainFunctionTx

Type Reference to [ EcucPartition ]

Multiplicity 1

Default value -- Post-Build Variant Value false

Multiplicity 1

No Included Containers

Post-Build Variant Value false

Scope / Dependency scope: local

<span id="page-101-0"></span>**10.3Published Information**

Parent Container IpduM

Description

**10.3.1 IpduMPublishedInformation**

SWS Item **ECUC\_IpduM\_00141 :**  Container Name IpduMPublishedInformation

tion.

Range ]0 .. INF[

Scope / Dependency scope: local

Description The period between successive calls to IpduM\_MainFunctionTx in se-

The IpduM module (generator) may rely on the fact that

conds. This parameter may be used by the IpduM generator to transform the values of the reception related timing configuration parameters of the IpduM module to internal implementation specific counter or tick values. The IpduM module's internal timing handling is implementation specific.

IpduM\_MainFunctionTx is scheduled according to the value configured

AUTOSAR CP R21-11

103 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

Configuration Parameters

Multiplicity 1

Default value -- Post-Build Variant Value false

No Included Containers

Scope / Dependency scope: local

SWS Item **ECUC\_IpduM\_00142 :**  Name IpduMRxDirectComInvocation Parent Container IpduMPublishedInformation

Type EcucBooleanParamDef

Description If set to TRUE the COM invocation optimization as defined in

IPDUM140 is implemented.

Value Configuration Class Published Information X All Variants

AUTOSAR CP R21-11

104 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

**[SWS\_IpduM\_00011]** ⌈The number of values used of the selector field, i.e. values used to distinguish between different I-PDU layouts, does not have to be the whole

IpduM: EcucModuleDef

IpduMPublishedInformation: EcucParamConfContainerDef

IpduMRxDirectComInvocation: EcucBooleanParamDef

**Figure 16 IpduMPublishedInformation**

+parameter

<span id="page-103-0"></span>**10.4Configuration Rules**

range of possible values.⌋ (SRS\_IpduM\_02803)

<span id="page-103-1"></span>**10.4.1 Selector Field**

upperMultiplicity = 1 lowerMultiplicity = 0

+container

AUTOSAR CP R21-11

105 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

**Example:** The size of a selector field with 3 bits leads to 2³ possible selector field values; it shall be allowed to use only an arbitrary subset of these values. The used

**[SWS\_IpduM\_00224]** ⌈All static and dynamic parts shall be configured to allocate exactly the same bits in the multiplexed and the de-multiplexed I-PDUs.⌋

The above requirement assures that the IpduM does not need to shift or swap any bits or bytes but is able to construct the (de-) multiplexed I-PDUs by masking and copying operations. The IpduM handles all segments as opaque data and performs

**[SWS\_IpduM\_00219]** ⌈IpduM shall reject configurations in which the transmit properties (see [ECUC\\_IpduM\\_00198:](#page-96-0) IpduMContainedTxPduCollectionSemantics) of the contained I-PDUs which are assigned to a specific Container PDU are mixed. A Container PDU shall contain either solely I-PDUs with IPDUM\_COLLECT\_- LAST\_IS\_BEST or solely I-PDUs with IPDUM\_COLLECT\_QUEUED semantic.⌋

Container PDUs that have only I-PDUs assigned with IPDUM\_COLLECT\_LAST\_-

**[SWS\_IpduM\_00260]** ⌈IpduM shall reject configurations in which contained I-PDUs have IpduMContainedTxPduCollectionSemantics set to IPDUM\_COLLECT\_LAST\_IS\_BEST and the according Container PDU has queue

<span id="page-104-2"></span>**[SWS\_IpduM\_00230]** ⌈IpduM shall reject configurations in which contained I-PDU supporting MetaData have a different MetaDataType from the MetaDataType of the

The above requirement implies that multiple contained I-PDUs supporting MetaData

**DRAFT: [SWS\_IpduM\_00238]** ⌈For a Container PDU with IpduMContainerHeader-Size set to IPDUM\_HEADERTYPE\_NONE, all contained I-PDUs shall have IpduMContainedTxPduCollectionSemantics set to IPDUM\_COLLECT\_-

(IpduMContainerQueueSize is available) configured.⌋(SRS\_IpduM\_02821)

assigned to the same Container PDU have the same MetaDataType.

<span id="page-104-0"></span>subset needs no to be contiguous.

**10.4.2 Placement of static and dynamic parts**

<span id="page-104-1"></span>no endianness or sign conversion of the copied data.

IS\_BEST semantic to can be realized buffer efficiently.

(SRS\_IpduM\_02816, SRS\_IpduM\_02817)

**10.4.3 Multiple PDU to Container Mapping**

(SRS\_IpduM\_02821)

Container PDU.⌋ (SRS\_IpduM\_02820)

LAST\_IS\_BEST.⌋ (SRS\_IpduM\_02825)

AUTOSAR CP R21-11

106 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

**DRAFT: [SWS\_IpduM\_00241]** ⌈For a Container PDU with IpduMContainerHeader-Size set to IPDUM\_HEADERTYPE\_NONE, all contained I-PDUs shall have a config-

**DRAFT: [SWS\_IpduM\_00242]** ⌈For a Container PDU with IpduMContainerHeader-Size set to IPDUM\_HEADERTYPE\_NONE and IpduMUnusedAreasDefault not set, all contained I-PDUs shall have a configured IpduMPduUpdateBitPosition.⌋

**DRAFT: [SWS\_IpduM\_00240]** ⌈Contained I-PDUs with a configured IpduMPduUpdateBitPosition shall only be assigned to Container PDUs with IpduMContain-

**DRAFT: [SWS\_IpduM\_00246]** ⌈Only the last contained IPdu (according to IpduMContainedPduOffset) of a ContainerIPdu with static container layout (i.e. IpduMContainerHeaderSize set to *IPDUM\_HEADERTYPE\_NONE*) may be a dynamic length PDU (i.e, a PDU that at runtime may exhibit a length different from the one statically configured via Pdu.length of the respective Pdu). All other contained PDUs of a ContainerIPdu with static container layout have to be static length PDUs.⌋

This constraint is in line with similar constraints in Com (SWS\_Com\_00754 and

**DRAFT: [SWS\_IpduM\_00245]** ⌈All IpduMPduUpdateBitPositions shall be configured

**[SWS\_IpduM\_00248]** ⌈ All contained I-Pdus with Collection Semantic IPDUM\_COLLECT\_LAST\_IS\_BEST and IpduMContainedTxPduPriorityHandling is set to TRUE, shall have an IpduMContainedTxPduPriority. If the IpduMContainedTxPduPriority is not configured, the IpduMContainedTxPduPriority shall be set

<span id="page-105-0"></span>to their own not otherwise occupied bit position.⌋ (SRS\_IpduM\_02825)

to default value 255 (lowest available priority).⌋(SRS\_IpduM\_02823)

erHeaderSize set to IPDUM\_HEADERTYPE\_NONE.⌋ (SRS\_IpduM\_02825)

ured IpduMContainedTxPduOffset.⌋ (SRS\_IpduM\_02825)

SWS\_Com\_00755) and in the FrIf (SWS\_FrIf\_05092).

(SRS\_IpduM\_02825)

(SRS\_IpduM\_02825)

**10.4.4 Priority**

AUTOSAR CP R21-11

107 of 107 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer

<span id="page-106-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00325, SRS\_BSW\_00314, SRS\_BSW\_00377)

**[SWS\_IpduM\_00999]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00171, SRS\_BSW\_00375, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00427, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00386, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00164,

AUTOSAR CP R21-11