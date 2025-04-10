Introduce priority for Tx ContainedI-Pdus with LastIsBest collection se-

Limitations on Container PDU with

minor corrections / clarifications /

 introduced static multiple-PDU-to-Container handling as draft

minor corrections / clarifications /

updated TX-confirmation handling

minor corrections / clarifications /

Added Multiple PDU to Container

Extension of IpduMSelectorField-

Mapping

Length

 added support for MetaData Com-Stack API harmonization minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

1 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

**Document Title** Specification of I-PDU

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Management

Release

Release

Release

Release Management

Release Management

Management

Management

**Document Identification No** 182

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

Multiplexer

**Document Change History**

mantics

MDT

Header File Cleanup

revised error definitions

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

2 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

**Document Change History**

tions

**Date Release Changed by Change Description**

Release Management

Release

Management

Administration

Administration

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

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

3 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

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

Integrated into BSW Scheduler

Signature for IpduM\_Transmit made

consistent with rest of stack.

 "Advice for users" revised Revision Information" added Legal disclaimer revised

Initial release

 Sequence diagrams clarified Superfluous text removed Maximum IPDU size clarified

header file structure

4 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

5 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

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

10.3 [Published Information...............................................................................](#page-88-0) 89 10.3.1 [IpduMPublishedInformation...............................................................](#page-88-1) 89 10.4 Configuration [Rules..................................................................................](#page-89-0) 90 10.4.1 [Selector Field.....................................................................................](#page-89-1) 90 10.4.2 [Placement of static and dynamic parts](#page-89-2) .............................................. 90 10.4.3 [Multiple PDU to Container Mapping](#page-89-3) .................................................. 90 10.4.4 Priority [...............................................................................................](#page-90-0) 91

11 [Not applicable requirements.....................................................................](#page-91-0) 92

8 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

9 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

<span id="page-8-0"></span>**1 Introduction and functional overview**

the contents of the multiplexed PDUs from each other.

munication system.

the value of the selector field.

AUTOSAR Basic Software module I-PDU Multiplexer IpduM.

This specification describes the functionality, APIs and the configuration of the

PDU multiplexing means using the same PCI (Protocol Control Information) of a PDU (Protocol Data Unit) with more than one unique layout of its SDU (Service Data Unit). A selector field is a piece of the SDU of the multiplexed PDU. It is used to distinguish

Multiplexing of PDUs is currently known from CAN, but is not restricted to this com-

On sender-side, the I-PDU Multiplexer module is responsible to combine appropriate I-PDUs from COM to new, multiplexed I-PDUs and send them back to the PDU Router. On receiver-side, it is responsible to interpret the content of multiplexed I-PDUs and provide COM with its appropriate separated I-PDUs taking into account

10 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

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

11 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

AUTOSAR provides a General Specification on Basic Software modules [\[6\],](#page-10-6) which is

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-10-0"></span>**3 Related documentation**

<span id="page-10-7"></span>[1] Layered Software Architecture

AUTOSAR\_SWS\_RTE.pdf

<span id="page-10-5"></span>[5] Specification of Communication AUTOSAR\_SWS\_COM.pdf

<span id="page-10-4"></span>[4] Requirements on I-PDU Multiplexer

AUTOSAR\_SRS\_IPDUMultiplexer.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-10-2"></span>**3.2 Related standards and norms**

required specification for IPDU Multiplexer.

**3.3 Related specification**

also valid for IPDU Multiplexer.

<span id="page-10-6"></span>[6] General Specification of Basic Software Modules

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] General Requirements on Basic Software Modules

AUTOSAR\_SRS\_BSWGeneral.pdf

<span id="page-10-1"></span>**3.1 Input documents** 

<span id="page-10-8"></span>[3] Specification of RTE

<span id="page-10-3"></span>None

12 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

<span id="page-11-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

taken into account. For more details, see [\[5\]](#page-10-5) and [7.2.4.1.](#page-24-0)

**4.3 Applicability to safety related environments**

<span id="page-11-2"></span>ensured if two or more contained PDUs have each MDT configuration.

tems after repeating certain process steps as required in the IEC 61508.

For transmission of multiplexed I-PDUs, minimum delay time observation cannot be

For transmission of container PDUs with static layout, minimum delay time cannot be

This document has been created in absence of a safety case and a safety plan. Thus, the direct results of this document can only be used within safety relevant sys-

<span id="page-11-1"></span>**4.1 Limitations**

<span id="page-11-3"></span>No restrictions.

13 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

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

14 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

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

more details see Chapter [8.6\)](#page-46-0):

**5.3 PDU Router**

PDU Router module:

**5.4 COM**

SWS\_IpduM\_00098.

COM configuration.

15 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

<span id="page-14-0"></span>**5.5 File structure**

<span id="page-14-1"></span>**5.5.1 Code file structure**

This IpduM SWS does not define the code file structure completely.

16 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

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

SRS\_BSW\_00336 Basic SW module shall be SWS\_IpduM\_00999

fication information

SWS\_IpduM\_00026, SWS\_IpduM\_00153,

SWS\_IpduM\_00032, SWS\_IpduM\_00037, SWS\_IpduM\_00040, SWS\_IpduM\_00043, SWS\_IpduM\_00044, SWS\_IpduM\_00060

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

SWS\_IpduM\_00999

SWS\_IpduM\_00162, SWS\_IpduM\_00174

17 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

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

AUTOSAR interfaces shall be describable with the

within the DEM

implementation

ment errors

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

SRS\_BSW\_00423 BSW modules with

reasons

cific types

SWS\_IpduM\_00999

SWS\_IpduM\_91002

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

SWS\_IpduM\_00999, SWS\_IpduM\_91001,

18 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

means of the SW-C Temp-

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

rent triggering conditions configurable that define when the combined multiplexed I-PDUs are sent to

the lower layer

configurable

be configurable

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

SWS\_IpduM\_00041, SWS\_IpduM\_00042, SWS\_IpduM\_00086, SWS\_IpduM\_00140

SWS\_IpduM\_00087, SWS\_IpduM\_00088,

SWS\_IpduM\_00015, SWS\_IpduM\_00017, SWS\_IpduM\_00169, SWS\_IpduM\_00171, SWS\_IpduM\_00172, SWS\_IpduM\_00223, SWS\_IpduM\_00224, SWS\_IpduM\_00225,

SWS\_IpduM\_00040, SWS\_IpduM\_00224,

SWS\_IpduM\_00180, SWS\_IpduM\_00181, SWS\_IpduM\_00182, SWS\_IpduM\_00183, SWS\_IpduM\_00184, SWS\_IpduM\_00185, SWS\_IpduM\_00186, SWS\_IpduM\_00187, SWS\_IpduM\_00188, SWS\_IpduM\_00189, SWS\_IpduM\_00190, SWS\_IpduM\_00191, SWS\_IpduM\_00192, SWS\_IpduM\_00193, SWS\_IpduM\_00194, SWS\_IpduM\_00195, SWS\_IpduM\_00196, SWS\_IpduM\_00199, SWS\_IpduM\_00200, SWS\_IpduM\_00201, SWS\_IpduM\_00202, SWS\_IpduM\_00203, SWS\_IpduM\_00207, SWS\_IpduM\_00208, SWS\_IpduM\_00210, SWS\_IpduM\_00211, SWS\_IpduM\_00212, SWS\_IpduM\_00213, SWS\_IpduM\_00214, SWS\_IpduM\_00215, SWS\_IpduM\_00216, SWS\_IpduM\_00217, SWS\_IpduM\_00220, SWS\_IpduM\_00228, SWS\_IpduM\_00229, SWS\_IpduM\_00230,

SWS\_IpduM\_00209, SWS\_IpduM\_00219, SWS\_IpduM\_00221, SWS\_IpduM\_00222

SWS\_IpduM\_00178, SWS\_IpduM\_00248,

SWS\_IpduM\_00022

SWS\_IpduM\_00152

SWS\_IpduM\_00226

SWS\_IpduM\_00227

SWS\_IpduM\_00022

SWS\_IpduM\_00231

SWS\_IpduM\_00177

SWS\_IpduM\_00249

19 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

SRS\_IpduM\_02824 The ID used in the header SWS\_IpduM\_00204, SWS\_IpduM\_00205,

SRS\_IpduM\_02812 The PduR shall be configu-

lower layer

lower layer

SRS\_IpduM\_02814 The confirmation shall

SRS\_IpduM\_02817 On receiver side the

SRS\_IpduM\_02818 The IPduM confirms to

SRS\_IpduM\_02821 The temporal order of I-

SRS\_IpduM\_02823 The position of I-PDUs

SRS\_IpduM\_02822 Two different Header Sizes

dynamic

PDUs shall be preserved

inside a Container shall be

shall be supported

dynamic part

SRS\_IpduM\_02816 On sender side the IPduM

SRS\_IpduM\_02813 The PduR shall be configu-

red to send multiplexed I-PDUs for de-multiplexing to the IPduM after they were received from the

red to send confirmations related to multiplexed I-PDUs to IPduM after receiving them from the

depend upon selector field

shall combine the static and the appropriate dynamic part within IPduM

IPduM extracts the static and dynamic parts of the multiplexed I-PDU

COM the static part of the multiplexed I-PDU and the

SRS\_IpduM\_02820 Dynamic I-PDU Mapping SWS\_IpduM\_00175, SWS\_IpduM\_00179,

SWS\_IpduM\_00206, SWS\_IpduM\_00207, SWS\_IpduM\_00250, SWS\_IpduM\_00251

SWS\_IpduM\_00234, SWS\_IpduM\_00235, SWS\_IpduM\_00236, SWS\_IpduM\_00237, SWS\_IpduM\_00238, SWS\_IpduM\_00240, SWS\_IpduM\_00241, SWS\_IpduM\_00242, SWS\_IpduM\_00245, SWS\_IpduM\_00246,

SWS\_IpduM\_00247

20 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

shall be independent of the

SRS\_IpduM\_02825 Static I-PDU Mapping SWS\_IpduM\_00232, SWS\_IpduM\_00233,

Container

21 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

There are two different approaches of multiplexing several I-PDUs into one resulting

**I-PDU Multiplexing** means using the same I-PDU ID transferred from the PDU Router to the Communication Hardware Abstraction Layer with more than one unique

**Multiple PDU to Container Mapping** means collecting several I-PDUs into one Container PDU. This Container PDU is then transferred via PduR as one (large) I-PDU. This way advantage of the larger frame sizes of newer bus systems can be taken, allowing an efficient usage of the bandwidth in combination with smaller I-PDU sizes

**[SWS\_IpduM\_00097]** ⌈The IpduM shall be implemented so that no other modules depend on it and that it is be possible to build a system without the IpduM module if it

A multiplexed I-PDU consists of a static part and a dynamic part, where the static part consists of zero or more signals or signal groups. The dynamic part consists of

The dynamic part of an I-PDU is comparable with a union of the programming language *C*. Depending on the value of the selector field inside the I-PDU, the actual

The position of the static and the dynamic part are configurable per I-PDU. The static

Only one selector field can be defined for each multiplexed I-PDU. The value of the selector field defines how the content of the dynamic part of the I-PDU will be interpreted. The selector field has a configurable size between 1 and 16 contiguous bits

See Chapter [10.2.1](#page-53-3) for an overview of the IpduM configuration. Chapter [10.4](#page-89-0) defines

the selector field and one or more signals or signal groups; see **[Figure 2](#page-21-0)**.

and its position can be defined by configuration, see [ECUC\\_IpduM\\_00054.](#page-72-1)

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

> dynamic segment 1

D 3

D 6

D 9

D 4

static part I-PDU may be shortened

<span id="page-21-0"></span>22 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

**Figure 2 Possible layout of a multiplexed I-PDU with shortened static part**

A segment of the dynamic or static part contains either a single signal or

D 7

signal group or a collection of signals and signal groups.

D 0

D 5

D 0

Multiplexing of PDUs is originally known from CAN, but it is not restricted to this communication system. The IpduM is layered next to the PDU Router above the interface layer (Communication Hardware Abstraction) in the AUTOSAR layer architecture and therefore this feature could be used for all bus systems, which can be

> dynamic segment 0

> > size of selector field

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

handled by the PDU Router, for example FlexRay.

static segment 0

S 0

S 1

S 2

IpduM I-PDU

COM I-PDU static part containing signals S0, S1, S2 and S3

COM I-PDU dynamic part layout 00 containing signals D0, D1, D2, D3 and D4

COM I-PDU dynamic part layout 01 containing signals D2,

COM I-PDU dynamic part layout 10 containing signals D0, D7, D8 and D9

D5 and D6

start of the selector field

> S 3

dynamic part I-PDUs may be shortened

S 1

mulitplexed I-PDU

static part I-PDU in COM

static segment

S 0

23 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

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

see Chapter [7.2.4](#page-23-1) and [7.2.5.](#page-27-0)

24 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Inside COM, there are separated I-PDUs for the static part and one for each dynamic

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

ers of the IpduM I-PDUs. For more details, see Chapter [8.3.1.](#page-41-5)

<span id="page-23-0"></span>clude Com.h.

**7.2.3 Initialization**

of the IpduM module.

configuration as follows:

(SRS\_IpduM\_02809)

(SRS\_IpduM\_02809)

therefore is initialized implicitly.

**7.2.4 Transmission**

part of a multiplexed I-PDU.

<span id="page-23-1"></span>tion-time and then copied at run-time.

initialized.

25 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

The IpduM module receives the static and the dynamic part of a multiplexed I-PDU by separated two transmission requests as two single COM I-PDUs from the PDU

The static part and the dynamic parts are treated in COM as separate I-PDUs with

**[SWS\_IpduM\_00015]** ⌈For a multiplexed I-PDU IpduM shall merge the corresponding two COM I-PDUs representing the associated static part and the last received dynamic part into one single IpduM I-PDU with a new unique I-PDU ID. IpduM shall send out this new IpduM I-PDU to the PDU Router module, see also **[Figure 1](#page-12-3)**.⌋

All control functionalities like deadline monitoring of the COM I-PDUs and update-bit evaluation are out of the scope of the IpduM and have to be done by the COM layer. For details about the timing-behavior of the new combined I-PDU see Chapter

The IpduM module provides an IpduM\_Transmit function so that the PDU Router is

**[SWS\_IpduM\_00017]** ⌈The function IpduM\_Transmit shall assemble the multiplexed I-PDU, using the related static and dynamic part, and transmit it according to the trigger conditions/ modes as defined in SWS\_IpduM\_00021 and

As defined in Chapter [7.2.3,](#page-23-0) each outgoing I-PDU has an initial value so that, should an I-PDU be transmitted by the IpduM module before both static and dynamic parts have been sent from COM to the IpduM, a value defined by the configuration is

**[SWS\_IpduM\_00152]** ⌈As long as no transmission confirmation for the IpduM I-PDU is received (regardless of the result), the function IpduM\_Transmit shall return E\_NOT\_OK for any new transmission request from the upper layer with a COM

The IpduM module relies here on a configured transmission configuration in the lower

In case a multiplexed I-PDU is only triggered for sending by either updating the dynamic or static part, the non-triggering part might be overwritten if updated multiple

For details about the trigger of the transmission, see Chapter [7.2.4.2.](#page-24-1)

able to initiate the transmission of an I-PDU; see SWS\_IpduM\_00043.

I-PDU belonging to the same IpduM I-PDU.⌋ (SRS\_IpduM\_02814)

their own I-PDU IDs.

(SRS\_IpduM\_02816)

**7.2.4.1 Transmission request**

<span id="page-24-1"></span>times between two transmissions.

**7.2.4.2 Transmission trigger**

Router module.

ECUC\_IpduM\_00125.⌋ (SRS\_IpduM\_02816)

<span id="page-24-0"></span>[7.2.4.2.](#page-24-1)

transmitted.

layer.

26 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

**[SWS\_IpduM\_00169]** ⌈In case the contents of a multiplexed I-PDU is requested via IpduM\_TriggerTransmit, the IpduM module shall update all parts which have IpduMJitUpdate configured to *true* before returning the contents of the multiplexed

**[SWS\_IpduM\_00021]** ⌈The IpduM module shall be configurable to send a transmission request for the new multiplexed I-PDU to the PDU Router because of the follow-

does not trigger transmission because of receiving anything of this I-PDU

The four trigger conditions/ modes defined by SWS\_IpduM\_00021 allow controlling the transmission mode of the new assembled I-PDU by the transmission modes of

Not all of four trigger conditions/ modes defined by SWS\_IpduM\_00021 guarantee the minimum delay time between consecutive transmissions of different instances of multiplexed I-PDUs, because if the transmission is triggered by static and dynamic part or only by the dynamic part, COM does not take care for the minimum delay time. COM treats the static part and the different dynamic parts as unrelated stand-

The configuration "does not trigger transmission because of receiving anything" is needed if an I-PDU is only sent out because of a TriggerTransmit of a lower layer. With the API IpduM\_TriggerTransmit it is possible for lower layers to trigger a send

In case the IpduMTxTriggerMode is None and the lower layer triggers the transmission via IpduM\_TriggerTransmit, the IpduMTxConfirmationPduId needs to be configured since this ID is also used for resolving the I-PDU in case of

Sometimes it may be unwanted that the IpduM module not just sends out the locally stored parts, since these parts may contain outdated information e.g. update-bits. Therefore, the IpduM supports a per part configurable just-in-time update mecha-

**[SWS\_IpduM\_00168]** ⌈In case the transmission of a multiplexed I-PDU is triggered by the update of one part and IpduMJitUpdate is configured to true for the second part, the IpduM module shall update the second part via PduR\_IpduMTriggerTransmit before the multiplexed I-PDU is sent out via

(IpduMTxTriggerMode None) in case of TriggerTransmit

For configuration, see [ECUC\\_IpduM\\_00052.](#page-59-2)⌋ (SRS\_IpduM\_02811)

ing trigger conditions/ modes:

 receiving a static part receiving a dynamic part

alone I-PDUs.

out of an I-PDU.

nism.

receiving a static or a dynamic part

the single I-PDUs sent by COM, see also [\[5\].](#page-10-5)

IpduM\_TriggerTransmit, see also ECUC\_IpduM\_00158.

**7.2.4.3 Just-In-Time update of parts**

PduR\_IpduMTransmit.⌋ (SRS\_IpduM\_02811)

I-PDU.⌋ (SRS\_IpduM\_02816)

27 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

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

(SRS\_IpduM\_02816)

**7.2.4.4 Transmission confirmation**

(SRS\_IpduM\_02813, SRS\_IpduM\_02818)

IpduMTxTriggerMode.

**Examples:**

generated.

tion is generated.

28 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

IpduM supports a mapping of several I-PDUs to one Container PDU. Both contained and Container PDUs are *regular* PDUs from PduR's point of view. The Container

In case two transmission confirmatios are generated, they are obviously equal, since

Every I-PDU which is received by the Communication Hardware Abstraction (CAN Interface, Lin Interface, FlexRay Interface) is given to the PDU Router. The PDU Router routes multiplexed I-PDUs to the IpduM module. The IpduM module separately routes the static and dynamic parts of the multiplexed I-PDU to their destinations.

It is known at configuration-time which incoming I-PDU IDs correspond to multiplexed I-PDUs with a static part configured. The I-PDU ID is all that is necessary to work out

As all multiplexed I-PDUs contain a dynamic part this part always has to be routed.

will also be ignored silently, since no meaningful processing can be configured.

There are no requirements to handle or notify wrongly configured parts. Hence, if the received I-PDU contains segments not configured for reception on this ECU, they will be ignored silently. Furthermore, if an I-PDU is configured with a PduLength of 0, it

This situation might occur in a gateway setting, if a multiplexed I-PDU is always routed onto another bus by the PDU Router, but contains a signal in one dynamic part that must be passed to the application. In this case, the multiplexed PDU would have

The requirements of this section only apply if IpduMMetaDataSupport is configured to

**[SWS\_IpduM\_00225]** ⌈If IpduMTxTriggerMode is configured to a different value than *NONE*, the IpduM shall use the MetaData of the triggering part for sending of the

**[SWS\_IpduM\_00226]** ⌈If IpduMTxTriggerMode is configured to *NONE*, the IpduM shall use the MetaData of the last updated part for sending of the multiplexed I-PDU.⌋

**[SWS\_IpduM\_00227]** ⌈On receiver side the IpduM shall forward the received

MetaData along with all demultiplexed parts.⌋ (SRS\_IpduM\_02817)

<span id="page-27-0"></span>they are derived from the same I-PDUM transmission confirmation.

**7.2.5 Reception**

if there is a static part present.

<span id="page-27-1"></span>to be routed to the IpduM as well.

multiplexed I-PDU.⌋ (SRS\_IpduM\_02816)

<span id="page-27-2"></span>**7.3 Multiple-PDU-to-Container handling**

**7.2.6 Metadata handling**

(SRS\_IpduM\_02816)

*true*.

29 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

layout can either be dynamically defined using headers in front of the contained I-PDUs or statically without headers but defined static positions for contained I-PDUs.

IpduM relies on PduR beeing configured to forward send-PDUs mapped to a Con-

**Figure 4 Layout of a dynamic Container**

<span id="page-28-1"></span>**DRAFT: [SWS\_IpduM\_00175]** ⌈Inside a dynamic Container PDU IpduM shall place the header of a contained I-PDU in front of the contained I-PDU.⌋

For dynamic Container PDUs, there is no configuration of the positions of contained I-PDUs inside the Container PDU, thus the position of an arbitrary contained I-PDU is determined by the length of payload (DLC) and headers of the preceding (added

The number of I-PDUs contained in a Container PDU is limited by the maximum size

The order of the I-PDUs inside the Container PDU will be retained. This way all contained I-PDUs are extracted in the same order as they have been put into the Con-

The IpduM supports two different header sizes for dynamic Container PDUs (see

<span id="page-28-0"></span>tainer-PDU and received Container-PDUs to IpduM.

See also **[Figure 4](#page-28-1)**: Layout of a dynamic Container PDU.

of the Container PDU (PDULength of ECUC-PDU).

[ECUC\\_IpduM\\_00183:](#page-75-0) IpduMContainerHeaderSize):

tainer PDU. See SWS\_IpduM\_00179 and [SWS\\_IpduM\\_00209.](#page-35-1)

 IPDUM\_HEADERTYPE\_SHORT with 24 bit ID and 8 bit length IPDUM\_HEADERTYPE\_LONG with 32 bit ID and 32 bit length

**7.3.1 Dynamic Container Layout**

(SRS\_IpduM\_02820)

before) contained I-PDUs.

30 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

**[SWS\_IpduM\_00184]** ⌈When adding the first contained I-PDU to a Container PDU and either IpduMContainerTxSendTimeout of the Container PDU or IpduMContainedTxPduSendTimeout of the contained I-PDU is configured greater than zero, the IpduM module shall start the transmission timer of the Container PDU. The timer

The header sizes are configured per Container PDU via IpduMContainerHeaderSize. Thus, it is valid for the whole Container PDU. Mixing of header sizes inside one Con-

**[SWS\_IpduM\_00177]** ⌈Each I-PDU header shall consist of ID field and length field in

**DRAFT: [SWS\_IpduM\_00178]** ⌈Placing of headers and payloads of contained I-PDUs inside a dynamic Container PDU shall be contiguous without any gap.⌋

Rationale: This allows iterating over a Container PDU by considering the header size

This has to be ensured by the implementation of the container collection algorithm, since contained I-PDUs have no dedicated (configured) position inside a Container

To enable the static container layout, the IpduMContainerHeaderSize of the Contain-

**DRAFT: [SWS\_IpduM\_00232]** ⌈If the IpduMContainerHeaderSize is set to *IPDUM\_- HEADERTYPE\_NONE*, the IpduM module shall statically place the contained I-PDUs within the Container PDU according to their configured IpduMContainedTxPduOffset⌋

For the Static Container Layout only contained I-PDUs with IpduMContainedTxPduCollectionSemantics set to *IPDUM\_COLLECT\_LAST\_IS\_BEST* is sup-

**[SWS\_IpduM\_00181]** ⌈When adding a contained I-PDU to a Container PDU which has not been triggered yet, and if IpduMContainedTxPduTrigger is set to *IPDUM\_TRIGGER\_ALWAYS*, the Container PDU shall be triggered immediately.⌋

**[SWS\_IpduM\_00201]** ⌈When adding the first contained I-PDU to a Container PDU with the parameter IpduMContainerTxFirstContainedPduTrigger set to TRUE, IpduM

Rationale: This way a transmission is requested for a time-triggered bus.

er PDU has to be configured to *IPDUM\_HEADERTYPE\_NONE*.

the byte order determined by IpduMHeaderByteOrder.⌋ (SRS\_IpduM\_02822)

tainer PDU is not supported.

(SRS\_IpduM\_02823)

(SRS\_IpduM\_02825)

**7.3.3 Transmission**

(SRS\_IpduM\_02820)

<span id="page-29-0"></span>PDU.

and payload lengths (DLC from header).

**7.3.2 Static Container Layout**

<span id="page-29-1"></span>ported (see ECUC\_IpduM\_00198).

shall call PduR\_IpduMTransmit.⌋ (SRS\_IpduM\_02820)

31 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

**[SWS\_IpduM\_00189]** ⌈The IpduM shall wait for the transmission confirmation (regardless of the result) before invoking PduR\_IpduMTransmit for the next instance of

shall be initialized with the smaller non zero value of IpduMContainerTxSendTimeout

Note: If neither the IpduMContainedTxPduSendTimeout nor the IpduMContainerTx-SendTimeout is provided to the Container PDU and its Contained PDUs, the IpduM module will not trigger the Container PDU by the transmission timer of the Container

Until the Container PDU is fetched (see [SWS\\_IpduM\\_00194\)](#page-31-0) or unless maximum size of the Container PDU is not exceeded further requested I-PDUs assigned to this

**[SWS\_IpduM\_00185]** ⌈When a contained I-PDU is added to a Container PDU, the transmission timer of the Container PDU shall be updated with the contained I-PDU's timeout (IpduMContainedTxPduSendTimeout) if it is less than the remaining time of

**[SWS\_IpduM\_00186]** ⌈When the transmission timer of the Container PDU defined by SWS\_IpduM\_00184 has elapsed, the Container PDU shall be triggered.⌋

**[SWS\_IpduM\_00188]** ⌈When a Container PDU is triggered, IpduM shall invoke

**[SWS\_IpduM\_00192]** ⌈When passing a Container PDU to PduR the Parameter Pdu-InfoPtr shall contain a pointer to the assembled Container PDU in SduDataPtr and the total length (according to SWS\_IpduM\_00187) in SduLength.⌋

In case more than one instance of a Container PDU has to be kept by IpduM, up to IpduMContainerQueueSize instances can be stored in addition to the current instance. The current instance is one instance of the Container PDU that currently contained I-PDUs are being added to. After this instance has either been queued or copied to the lower layer, i.e. after a TriggerTransmit or Transmit API call depending on the configuration of IpduMContainerTxTriggerMode, no more contained I-PDUs

**[SWS\_IpduM\_00195]** ⌈If PduR\_IpduMTransmit has returned *E\_NOT\_OK*, the same transmit request shall be repeated during the next call to IpduM\_MainFunctionTx. The instance of that Container PDU is queued in the meantime.⌋

and IpduMContainedTxPduSendTimeout.⌋ (SRS\_IpduM\_02820)

PDU (no timeout-based triggering for the Container PDU).

container can be added.

(SRS\_IpduM\_02820)

(SRS\_IpduM\_02820)

can be added to this instance.

See also SWS\_IpduM\_00199.

that Container PDU.⌋ (SRS\_IpduM\_02820)

(SRS\_IpduM\_02820)

**7.3.3.1 Queueing**

the Container PDU.⌋ (SRS\_IpduM\_02820)

PduR\_IpduMTransmit.⌋ (SRS\_IpduM\_02820)

32 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

before it transfers the container I-PDU to the lower layer.⌋ (SRS\_IpduM\_02820)

**[SWS\_IpduM\_00220]** ⌈For contained I-PDUs, with IpduMContainedTxPduCollectionSemantics set to IPDUM\_COLLECT\_LAST\_IS\_BEST, IpduM shall use PduR\_IpduMTriggerTransmit to fetch the PDU data from its upper layer immediately

The IpduM module relies here on a configured transmission confirmation for that

**[SWS\_IpduM\_00190]** ⌈In case the transmission confirmation for that Container PDU was received, the IpduM shall invoke PduR\_IpduMTransmit for the next oldest instance of that Container PDU during the next call to IpduM\_MainFunctionTx at the

**[SWS\_IpduM\_00191]** ⌈In case IpduMContainerTxTriggerMode is set to *IPDUM\_DIRECT*, and PduR\_IpduMTransmit returns *E\_OK* for that Container PDU,

In this case instances of a Container-PDU can be lost, if a queue inside CanIf is used since a newer instance could overwrite a previous one. Such last-is-best behavior

**[SWS\_IpduM\_00196]** ⌈If the IpduM receives a TxConfirmation for a specific Container PDU, it shall translate this confirmation into the corresponding confirmations for those contained I-PDUs having IpduMContainedTxPduConfirmation set to *TRUE* and

If the same contained I-PDU is present more than once, this results in multiple

**[SWS\_IpduM\_00199]** ⌈If creating a new instance of a Container PDU would exceed IpduMContainerQueueSize the oldest instance shall be discarded. If IpduMContainerQueueSize is not configured the local instance shall be discarded. In both cases IPDUM\_E\_QUEUEOVFL shall be reported to DET via Det\_ReportRuntimeError.⌋

**[SWS\_IpduM\_00200]** ⌈A Container PDU instance shall be dropped from the queue if

**[SWS\_IpduM\_00193]** ⌈If IpduMContainerTxTriggerMode is set to *IPDUM\_- TRIGGERTRANSMIT*, IpduM shall keep and provide buffered data until it is fetched

<span id="page-31-0"></span>**[SWS\_IpduM\_00194]** ⌈If IpduMContainerTxTriggerMode is set to *IPDUM\_- TRIGGERTRANSMIT*, IpduM\_TriggerTransmit shall copy the oldest Conainer PDU instance in the queue. If the queue is empty/ non-existent, the current instance of the Container PDU is copied. If the current instance of the Container PDU is empty/ nonexistent as well, *E\_NOT\_OK* is returned by IpduM\_TriggerTransmit.⌋

IpduM shall remove that instance from the queue.⌋ (SRS\_IpduM\_02820)

were contained in the last sent out instance of the Container I-PDU.

Container PDU in the lower layer.

latest.⌋ (SRS\_IpduM\_02820)

might not be desired in this case.

TxConfirmations⌋ (SRS\_IpduM\_02820)

it is fetched by TriggerTransmit.⌋ (SRS\_IpduM\_02820)

**7.3.3.2 Triggered Transmission and Last-is-Best semantics**

by a call to IpduM\_TriggerTransmit.⌋ (SRS\_IpduM\_02820)

(SRS\_IpduM\_02820)

(SRS\_IpduM\_02820)

33 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

While it seems natural to use IpduMContainedTxPduCollectionSemantics IPDUM\_COLLECT\_LAST\_IS\_BEST in combination with IpduMContainerTxTrigger-Mode IPDUM\_TRIGGERTRANSMIT, it may also be used in combination with

As soon as a contained I-PDU is configured to use last-is-best semantics, the user accepts that not necessarily all instances/ values of this contained I-PDU are visible on the wire. On the other hand, queued collection semantics guarantees that every

The requirements within this chapter and its subchapters complement the transmis-

Due to the following requirements IpduM will make sure that instances of a contained I-PDU (same PDU-ID) are transmitted (passed to PduR inside their Container PDUs)

**[SWS\_IpduM\_00179]** ⌈When a contained I-PDU with IpduMContainedTxPduCollectionSemantics set to *IPDUM\_COLLECT\_QUEUED* (see [ECUC\\_IpduM\\_00198\)](#page-85-0) is passed to IpduM via IpduM\_Transmit, IpduM shall identify the associated Container PDU and append the contained I-PDU to its payload even if a previous instance of the contained I-PDU is already present in that Container PDU.⌋ (SRS\_IpduM\_02820)

This way a Container PDU can include more than one instance of the same I-PDU. The resulting behavior is FIFO-like in order to preserve the order of I-PDU instances being transmitted. Thus, the upper layer(s) of the receiving IpduM can implement

**[SWS\_IpduM\_00180]** ⌈If a contained I-PDU has been added to a Container PDU that has not been triggered yet, and if the resulting payload is bigger than IpduMContain-

**[SWS\_IpduM\_00182]** ⌈If IpduMContainerTxTriggerMode is set to *IPDUM\_DIRECT* and adding a contained I-PDU would exceed maximum size of the Container I-PDU, first the Container PDU shall be triggered. The contained I-PDU shall be added to a

SWS\_IpduM\_00189 has to be considered also in case both SWS\_IpduM\_00181 and

**[SWS\_IpduM\_00183]** ⌈If IpduMContainerTxTriggerMode is set to *IPDUM\_- TRIGGERTRANSMIT* and adding a contained I-PDU would exceed maximum size of the Container PDU, first the Container PDU shall be queued. Then the contained I-PDU shall be added to a new instance of the Container PDU.⌋ (SRS\_IpduM\_02820)

erTxSizeThreshold the Container PDU shall be triggered.⌋ (SRS\_IpduM\_02820)

<span id="page-32-0"></span>instance/ value of the contained I-PDU is visible on the wire.

in exactly the same order as they are passed to IpduM.

new instance of the Container PDU.⌋ (SRS\_IpduM\_02820)

sion for Dynamic Containers and do not apply to Static Containers.

**7.3.4 Transmission of Dynamic Containers**

either last-is-best or FIFO semantics.

SWS\_IpduM\_00182 apply.

IPDUM\_DIRECT.

34 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Contained I-PDUs will be added to Container PDUs with IpduMContainerTxTrigger-Mode = IPDUM\_TRIGGERTRANSMIT as long as they are neither full nor queued.

**[SWS\_IpduM\_00187]** ⌈After a Container PDU is triggered or being fetched by TriggerTransmit, IpduM shall calculate the overall size of the Container PDU. The total size builds up by the total of all payloads of the contained I-PDUs plus the total length of the corresponding headers. The result shall be the payload size of the Container

In case of contained I-PDUs with IpduMContainedTxPduCollectionSemantics set to *IPDUM\_COLLECT\_LAST\_IS\_BEST*, the IpduM module updates these I-PDUs before sending. If such contained I-PDUs have dynamic size, it can happen that the container size is not sufficient for all contained I-PDUs, if the overall size of the up-

**[SWS\_IpduM\_00231]** ⌈If in case of updating contained I-PDUs with IpduMContainedTxPduCollectionSemantics IPDUM\_COLLECT\_LAST\_IS\_BEST, IpduMContainedTxPduPriorityHandling is set to FALSE and the container size is not sufficient for a contained I-PDU, this contained I-PDU and all following shall be shifted to the

In order to preserve the order of the contained I-PDUs, also all following contained I-PDUs needs to be shifted even if there would be enough space in the current con-

**[SWS\_IpduM\_00221]** ⌈When storing contained I-PDUs into Container PDUs and IpduMContainedTxPduPriorityHandling is set to FALSE, the IpduM shall retain the order in which the contained I-PDUs are passed to IpduM. That is the first passed contained I-PDU is placed at the beginning at the container and so on. If a contained I-PDU with IpduMContainedTxPduCollectionSemantics set to IPDUM\_COLLECT\_LAST\_IS\_BEST is passed multiple times, the IpduM shall store it

**[SWS\_IpduM\_00249]** ⌈ When storing contained I-PDUs with IpduMContainedTxPduCollectionSemantics set to IPDUM\_COLLECT\_LAST\_IS\_BEST into Container PDUs and IpduMContainedTxPduPriorityHandling is set to TRUE, the IpduM shall collect the contained I-PDUs in respect to the IpduMContainedTxPduPriority (highest priority first and so on). I-PDUs with the same IpduMContainedTxPduPriority shall be collected in the order the send request oc-

Note: Multiple triggers of the same ContainedIPdu during collection of one Container-IPdu have no effect, in case IpduMContainedTxPduCollectionSemantics is set to

The requirements [SWS\_IpduM\_00221] and [SWS\_IpduM\_00249] above only defines the order of the contained I-PDUs but not the point in time when the container is constructed. For container with contained I-PDUs having last-is-best semantic, it

only once at the position matching its first occurrence. ⌋ (SRS\_IpduM\_02821)

**7.3.4.1 Triggered Transmission and Last-is-Best semantics**

beginning of the next container instance.⌋ (SRS\_IpduM\_02820)

PDU.⌋ (SRS\_IpduM\_02820)

dated I-PDUs increases.

curred.⌋ ( SRS\_IpduM\_02823)

IPDUM\_COLLECT\_LAST\_IS\_BEST.

tainer.

35 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

might be more efficient to just keep track of the order and construct the Container

**[SWS\_IpduM\_00222]** ⌈In case PduR\_IpduMTriggerTransmit returns *E\_NOT\_OK* for a contained I-PDU, IpduM shall omit this contained I-PDU silently. The associated Container PDU shall be transmitted anyway without the omitted contained I-PDU. All contained I-PDUs behind the skipped one shall be moved up by the size of the omit-

The requirements within this chapter and its subchatpers complement the transmis-

**DRAFT: [SWS\_IpduM\_00234]** ⌈For Container PDUs with static container layout and IpduMContainerTxTriggerMode is set to IPDUM\_DIRECT, the IpduM shall trigger the Container PDU when all contained I-PDUs were updated by the upper layer.⌋

Since, Static Container might include not updated contained I-PDUs, there are means to detect the currentness of contained I-PDUs on receiver side. Either updatebits for contained I-PDUs or an unsed area default pattern might be configured. For

**DRAFT: [SWS\_IpduM\_00235]** ⌈In case a contained I-PDU has a configured Ipdu-MUpdateBitPosition, the IpduM shall ensure that the update bit of this contained I-PDU is set if and only if the contained I-PDU was successfully updated.⌋

**DRAFT: [SWS\_IpduM\_00233]** ⌈In case a Static Container has a configured IpduM-UnusedAreasDefault, the IpduM shall ensure that all not updated areas of the Container are set to the value of IpduMUnusedAreasDefault before the Container PDU is

This allows the IpduM to handle contained I-PDUs with dynamic length also within static containers. However, the receiving IpduM is not able to detect if the SWC or the sending IpduM set the IpduMUnusedAreasDefault-value. Hence, always the

It must be observed, that some bus-systems (eg. CAN-FD and FlexRay) cannot transfer PDUs of arbitrary length and might fill up the sent I-PDU to the next possible length with their own default value. Hence, the configuration of the IpduM-UnusedAreasDefault value and the bus-specifc padding-pattern should be aligned.

ted contained I-PDU including its header.⌋ (SRS\_IpduM\_02821)

sion for Static Containers and do not apply to Dynamic Containers.

the concrete configuration and configuration rules, see Chapter [10.](#page-53-0)

complete, thus eventually filled up contained I-PDU, will be received.

<span id="page-34-0"></span>**7.3.5 Transmission of Static Containers**

PDU on demand.

(SRS\_IpduM\_02825)

(SRS\_IpduM\_02825)

sent.⌋ (SRS\_IpduM\_02825)

36 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

**[SWS\_IpduM\_00212]** ⌈If receiving a new instance of a Container PDU would exceed IpduMContainerQueueSize the oldest instance shall be discarded and

There exist two possible ways how the reception of a received Container PDU can be

**[SWS\_IpduM\_00202]** ⌈If IpduMContainerPduProcessing is set to *IPDUM\_PROCES-SING\_IMMEDIATE*, the processing of the received Container PDUs shall be executed in the context of IpduM\_RxIndication. Otherwise, it is deferred to the next call to IpduM\_MainFunctionRx. All deferred Container PDUs shall be processed in the order

**[SWS\_IpduM\_00203]** ⌈If by a call of IpduM\_RxIndication a Container PDU is re-

**[SWS\_IpduM\_00205]** ⌈If for the received Container PDU the configuration parameter IpduMContainerRxAcceptContainedPdu is set to IPDUM\_ACCEPT\_CONFIGURED, IpduM shall expect and match only contained I-PDUs (IpduMContainedRxPdu) that reference the IpduMContainerRxPdu in IpduMContainedRxInContainerPduRef.⌋

Note that it is well possible to define several IpduMContainedRxPdus with the same IpduMContainedRxPdu(Short/Long)HeaderId as long as the IpduMContainedRxPdus are assigned to different IpduMContainerRxPdus (via IpduMContainedRxInContainerPduRef) with each IpduMContainerRxPdu having IpduMContainerRxAcceptCon-

**[SWS\_IpduM\_00250]**⌈ For an IpduMContainerRxPdu with IpduMContainerRxAcceptContainedPdu=IPDUM\_ACCEPT\_CONFIGURED and IpduMContainerHeader-Size=IPDUM\_HEADERTYPE\_LONG or IPDUM\_HEADERTYPE\_SHORT the

 IpduMContainedRxPdus with an IpduMContainedRxInContainerPduRef to that specific IpduMContainerRxPdu shall have unique IpduMContainedRxPdu-LongHeaderId or IpduMContainedRxPduShortHeaderId, respectively, defined

<span id="page-35-1"></span>**[SWS\_IpduM\_00209]** ⌈Each contained I-PDU shall be notified to PduR via PduR\_IpduMRxIndication. IpduM shall indicate the contained I-PDUs in the same order as the I-PDUs are located inside the Container PDU.⌋ (SRS\_IpduM\_02821)

**[SWS\_IpduM\_00211]** ⌈If a Container PDU is received and IpduMContainerPduProcessing is set to *IPDUM\_PROCESSING\_DEFERRED*, the Container PDU shall be

accept all (only for IPDUM\_HEADERTYPE\_LONG and

ceived, the contained I-PDUs shall be extracted.⌋ (SRS\_IpduM\_02820)

IPDUM\_HEADERTYPE\_SHORT)

of their reception.⌋ (SRS\_IpduM\_02820)

tainedPdu=IPDUM\_ACCEPT\_CONFIGURED.

in the context of that IpduMContainerRxPdu.

<span id="page-35-0"></span>**7.3.6 Reception**

processed by the IpduM: accept configured

(SRS\_IpduM\_02824)

following constraint applies:

⌋ ( SRS\_IpduM\_02824)

**7.3.6.1 Queueing**

queued.⌋ (SRS\_IpduM\_02820)

37 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

*IPDUM\_E\_QUEUEOVFL* shall be reported to DET via Det\_ReportRuntimeError.⌋

The requirements within this chapter and its subchatpers complement the reception

**[SWS\_IpduM\_00204]** ⌈ For each contained I-PDU of a received Container PDU where the IpduMContainerRxPdu has IpduMContainerRxAcceptContainedPdu=IPDUM\_ACCEPT\_ALL the ID from the PDU header shall be used to iden-

 If the received Container PDU uses long or short header (IpduMContainer-HeaderSize = IPDUM\_HEADERTYPE\_LONG or IPDUM\_HEADERTYPE\_SHORT, respectively) the ID shall be compared with the IpduMContainedRxPduLongHeaderId or IpduMContainedRxPduShortHeaderId, respectively, in the set of IpduMContainedRxPdus which do not have an IpduMContainedRxInContainerPduRef

**[SWS\_IpduM\_00206]** ⌈ For a received Container PDU with IpduMContainerRxAcceptContainedPdu=IPDUM\_ACCEPT\_ALL, IpduM shall expect and match only IpduMContainedRxPdus which do not have an IpduMContainedRxInContain-

**[SWS\_IpduM\_00251]**⌈ All IpduMContainedRxPdus with no IpduMContainedRxIn-ContainerPduRef and a defined IpduMContainedRxPduLongHeaderId or IpduMContainedRxPduShortHeaderId, shall have a unique IpduMContainedRxPduLongHeaderId or IpduMContainedRxPduShortHeaderId, re-

Note that due to [SWS\_IpduM\_00206] it is NOT allowed to define several IpduMContainedRxPdus with the same IpduMContainedRxPduShortHeaderId / IpduMContainedRxPduLongHeaderId and no assignment to IpduMContainerRxPdu (no

Note that it is well possible to have two IpduMContainedRxPdus with no assignment to IpduMContainerRxPdu (no IpduMContainedRxInContainerPduRef defined) which have the same header id value defined, as long as one IpduMContainedRxPdu has an IpduMContainedRxPduShortHeaderId defined and the other IpduMCon-

Note that due to two ways how IpduMContainedRxPdus can interact with IpduMContainerRxPdu (IPDUM\_ACCEPT\_CONFIGURED and IPDUM\_ACCEPT\_ALL definition at the IpduMContainerRxPdu) it is well possible that IpduMContainedRxPdus with the same IpduMContainedRxPduShortHeaderId / IpduMContainedRxPduLong-HeaderId exist as long as the constraints defined in [SWS\_IpduM\_00250],

tainedRxPdu has an IpduMContainedRxPduLongHeaderId defined.

<span id="page-36-0"></span>(SRS\_IpduM\_02820)

defined. ⌋ (SRS\_IpduM\_02824)

**7.3.7 Reception of Dynamic Containers**

tify the corresponding contained I-PDU:

erPduRef defined.⌋ (SRS\_IpduM\_02824)

IpduMContainedRxInContainerPduRef defined).

spectively.⌋ (SRS\_IpduM\_02824)

[SWS\_IpduM\_00251] are fulfilled.

of Dynamic Containers and do not apply to Static Containers.

38 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Assumption is that underlying bus modules are configured such that the padded val-

**[SWS\_IpduM\_00207]** ⌈ If a contained I-PDU of a received IpduMContainerRxPdu with IpduMContainerRxAcceptContainedPdu=IPDUM\_ACCEPT\_ALL can not be matched according to [SWS\_IpduM\_00206] then this contained I-PDU shall be dis-

**[SWS\_IpduM\_00208]** ⌈For each contained I-PDU the length given in its header shall

**[SWS\_IpduM\_00210]** ⌈When processing a received Container PDU and detecting a header containing the ID 0 the processing for this Container PDU shall be stopped

Rationale: A header ID of 0 means that Container PDU has been filled with padding

SWS\_IpduM\_00210 does not mean that always a 0 has to be expected at the end of

The requirements within this chapter and its subchatpers complement the reception

In order for the receiving IpduM module to be able to determine which of the PDUs in a received Static Container have actually been updated on the transmitter side, additional update information, so called PDU update bits within the Container Pdu, can be

**DRAFT: [SWS\_IpduM\_00236]** ⌈In case a received contained I-PDU has a configured update bit, the IpduM module shall only process and indicate it to the upper

The above requirement results in silently ignoring contained I-PDUs with configured

With respect to SWS\_IpduM\_00236 expected contained I-PDUs without a configured update-bit are always processed and indicated to the upper layer. They are assumed

There are bus systems where it is not possible to set an arbitrary size for the transmitted L-PDU (e.g. CanFD). The valid payload length of a Container PDU can be derived from the contained headers. Therefore, the difference to the actual length of

be used as the length of the corresponding I-PDU.⌋ (SRS\_IpduM\_02820)

carded silently.⌋ (SRS\_IpduM\_02820, SRS\_IpduM\_02824)

and the remaining bytes shall be ignored.⌋ (SRS\_IpduM\_02820)

of Static Containers and do not apply to Dynamic Containers.

configured per contained I-PDU (see ECUC\_IpduM\_00207).

layer if its received update-bit is set.⌋ (SRS\_IpduM\_02825)

the Container PDU can be considered padding.

ues do not build up a valid header.

bytes and no further data is contained.

**7.3.8 Reception of Static Containers**

<span id="page-37-0"></span>the payload.

but not set update bits.

**7.3.9 Errorhandling**

<span id="page-37-1"></span>allways valid.

39 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

**[SWS\_IpduM\_00213]** ⌈When processing a received Container PDU and detecting a header where the payload length exceeds the remaining bytes of the container the processing for this Container PDU shall be stopped and the remaining bytes shall be ignored. Furthermore, *IPDUM\_E\_HEADER* shall be reported to DET via

A header with a payload length greater than the remaining byte is invalid. No further

**[SWS\_IpduM\_00214]** ⌈If the remaining bytes in a Container PDU are less than the configured IpduMContainerHeaderSize [\(ECUC\\_IpduM\\_00183\)](#page-75-0) the remaining bytes

**DRAFT: [SWS\_IpduM\_00237]** ⌈When processing a received Container PDU with IpduMContainerHeaderSize set to IPDUM\_HEADERTYPE\_NONE, the IpduM shall ignore all contained PDUs that are according to their configuration not or not completely contained in the received Container PDU. Such contained I-PDUs shall not be indicated to the upper layer. If Development Error Detection is configured [\(ECUC\\_IpduM\\_00132\)](#page-56-0) *IPDUM\_E\_CONTAINER* shall be reported to DET via

The requirements of this section only apply if IpduMMetaDataSupport is configured to

**[SWS\_IpduM\_00228]** ⌈In case a Container PDU supports MetaData, the IpduM shall use the MetaData last collected from the contained I-PDUs when sending the Con-

**[SWS\_IpduM\_00229]** ⌈In case the IpduM receives a Container PDU with MetaData, the IpduM shall forward the MetaData of the Container PDU along with all contained

The IpduM does not rearrange MetaData. Thus, it only supports contained I-PDUs assigned to the same Container PDUs, which have no MetaData or have the same

Det\_ReportRuntimeError.⌋ (SRS\_IpduM\_02820)

header is to be expected behind it.

shall be ignored.⌋ (SRS\_IpduM\_02820)

<span id="page-38-0"></span>Det\_ReportError.⌋ (SRS\_IpduM\_02825)

**7.3.10 Metadata handling**

tainer PDU.⌋ (SRS\_IpduM\_02820)

<span id="page-38-1"></span>MetaDataType, see [SWS\\_IpduM\\_00230.](#page-89-4)

error code: IPDUM\_E\_PARAM

**7.4 Error classification**

<span id="page-38-2"></span>**7.4.1 Development Errors**

value [hex]: 0x10

⌋ (SRS\_BSW\_00337)

I-PDU that support MetaData.⌋ (SRS\_IpduM\_02820)

**[SWS\_IpduM\_00026]** ⌈API service called with wrong parameter:

*true*.

40 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

**[SWS\_IpduM\_00162]** ⌈NULL pointer checking

⌋ (SRS\_BSW\_00337, SRS\_BSW\_00414)

error code: IPDUM\_E\_UNINIT

value [hex]: 0x11

value [hex]: 0x20

value [hex]: 0x21

value [hex]: 0x30

value [hex]: 0x31

value [hex]: 0x32

<span id="page-39-2"></span>There are no transient faults.

**7.4.4 Production Errors**

<span id="page-39-3"></span>There are no production errors.

**7.4.5 Extended Production Errors**

There are no extended production errors.

⌋ (SRS\_BSW\_00337)

<span id="page-39-0"></span>⌋ (SRS\_BSW\_00414)

**7.4.2 Runtime Errors**

⌋ (SRS\_IpduM\_02820)

⌋ (SRS\_IpduM\_02820)

<span id="page-39-1"></span>⌋ (SRS\_IpduM\_02825)

**7.4.3 Transient Faults**

tion

error code: IPDUM\_E\_PARAM\_POINTER

**[SWS\_IpduM\_00174]** ⌈Invalid configuration set selection

error code: IPDUM\_E\_INIT\_FAILED

**[SWS\_IpduM\_00215]** ⌈Erroneous header detected

**[SWS\_IpduM\_00216]** ⌈Container Queue overflow error code: IPDUM\_E\_QUEUEOVFL

error code: IPDUM\_E\_CONTAINER

**[SWS\_IpduM\_00247]** ⌈Partly or erroneous container received

error code: IPDUM\_E\_HEADER

**[SWS\_IpduM\_00153]** ⌈API service (except IpduM\_MainFunctionTx,

IpduM\_MainFunctionRx and IpduM\_GetVersionInfo) used without module initializa-

41 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

<span id="page-40-0"></span>**7.5 Error detection and notification**

**[SWS\_IpduM\_00028]** ⌈If IpduMDevErrorDetect is configured to TRUE, all IpduM APIs shall check their input parameters and report detected errors to DET via Det\_ReportError. IPDUM\_E\_PARAM shall be reported for normal parameters and

IPDUM\_E\_PARAM\_POINTER for pointer parameters.⌋ (SRS\_BSW\_00323)

42 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

const IpduM\_ConfigType\* config

Parameters (in): config Implementation specific structure with configuration parameters.

<span id="page-41-0"></span>**8 API specification**

This chapter lists all imported types and the corresponding modules.

ComStackTypes.h PduInfoType

StandardTypes.h Std\_VersionInfoType

Description: This is the type of the data structure containing the initialization data for the I-PDU

Module Header File Imported Type ComStack\_Types ComStackTypes.h PduIdType

Std\_Types StandardTypes.h Std\_ReturnType

<span id="page-41-1"></span>**8.1 Imported types**

**[SWS\_IpduM\_00102]** ⌈

<span id="page-41-2"></span>⌋ (SRS\_BSW\_00357)

**8.2 Type definitions**

<span id="page-41-3"></span>**8.2.1 IpduM\_ConfigType**

Type: Structure

<span id="page-41-4"></span>Available via: IpduM.h ⌋ (SRS\_BSW\_00438)

**8.3.1 IpduM\_Init**

**[SWS\_IpduM\_00032]** ⌈ Service name: IpduM\_Init

Service ID[hex]: 0x00

Parameters (inout): None Parameters (out): None Return value: None

Sync/Async: Synchronous Reentrancy: Non Reentrant

**8.3 Function definitions**

Syntax: void IpduM\_Init(

)

Description: Initializes the I-PDU Multiplexer.

Name: IpduM\_ConfigType

Range: Implementation specific.

multiplexer.

<span id="page-41-5"></span>This is a list of functions provided for upper layer modules.

**[SWS\_IpduM\_00159]** ⌈

43 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

⌋ (SRS\_BSW\_00344, SRS\_BSW\_00405, SRS\_BSW\_00101, SRS\_BSW\_00369)

**[SWS\_IpduM\_00033]** ⌈The function IpduM\_Init shall initialize all module-related

**[SWS\_IpduM\_00084]** ⌈The behavior of the IpduM is unspecified until a correct call to

Std\_VersionInfoType\* versioninfo

Parameters (out): versioninfo Pointer to where to store the version information of this module.

Description: Service returns the version information of this module.

<span id="page-42-1"></span>⌋ (SRS\_BSW\_00407, SRS\_BSW\_00369, SRS\_BSW\_00003)

PduIdType TxPduId,

Parameters (in): TxPduId Identifier of the PDU to be transmitted

const PduInfoType\* PduInfoPtr

Reentrancy: Reentrant for different PduIds. Non reentrant for the same PduId.

Return value: Std\_ReturnType E\_OK: Transmit request has been accepted.

Syntax: Std\_ReturnType IpduM\_Transmit(

Description: Requests transmission of a PDU.

For a detailed description read Chapter [7.2.4.1.](#page-24-0)

Available via: IpduM.h

global variables.⌋ (SRS\_BSW\_00101)

Service name: IpduM\_GetVersionInfo

)

Syntax: void IpduM\_GetVersionInfo(

**8.3.2 IpduM\_GetVersionInfo**

**[SWS\_IpduM\_00037]** ⌈

Service ID[hex]: 0x01

Return value: None

Available via: IpduM.h

**8.3.3 IpduM\_Transmit**

**[SWS\_IpduM\_00043]** ⌈

Service ID[hex]: 0x49

Parameters (inout): None Parameters (out): None

Available via: IpduM.h ⌋ (SRS\_BSW\_00369)

Sync/Async: Synchronous

Service name: IpduM\_Transmit

)

Sync/Async: Synchronous Reentrancy: Reentrant Parameters (in): None Parameters (inout): None

<span id="page-42-0"></span>IpduM\_Init is made.⌋ (SRS\_BSW\_00406)

44 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

<span id="page-43-0"></span>**8.4 Call-back notifications**

Service name: IpduM\_RxIndication

)

Syntax: void IpduM\_RxIndication(

PduIdType RxPduId,

RxPduId ID of the received PDU.

this PDU.

const PduInfoType\* PduInfoPtr

Description: Indication of a received PDU from a lower layer communication interface module.

**[SWS\_IpduM\_00041]** ⌈If there is a static part configured in a multiplexed SDU received from the PDU Router, the function IpduM\_RxIndication transforms the incoming I-PDU ID into the correct I-PDU ID for the static part's destination and then forwards the SDU via the PDU Router, see PduR\_IpduMRxIndication in the PDU

**[SWS\_IpduM\_00042]** ⌈When a multiplexed I-PDU is received from the PDU Router the function IpduM\_RxIndication uses the incoming I-PDU ID and the selector field to find out the correct I-PDU ID for the dynamic part's destination and then forwards the I-PDU via the PDU Router, see PduR\_IpduMRxIndication in the PDU Router SWS.⌋

**[SWS\_IpduM\_00217]** ⌈When a Container PDU is received from the PDU Router, the function IpduM\_RxIndication forwards the contained I-PDUs via the PDU Router, using PduR\_IpduMRxIndication (see SWS\_IpduM\_00105) .⌋ (SRS\_IpduM\_02820)

**[SWS\_IpduM\_00086]** ⌈The function IpduM\_RxIndication shall be callable in interrupt

<span id="page-43-2"></span>context, e.g. from receive interrupt. ⌋ (SRS\_IpduM\_02812)

PduIdType TxPduId, Std\_ReturnType result

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer to a

buffer (SduDataPtr) containing the PDU, and the MetaData related to

Reentrancy: Reentrant for different PduIds. Non reentrant for the same PduId.

<span id="page-43-1"></span>**8.4.1 IpduM\_RxIndication**

**[SWS\_IpduM\_00040]** ⌈

Service ID[hex]: 0x42

Parameters (inout): None Parameters (out): None Return value: None

Available via: IpduM.h

(SRS\_IpduM\_02812)

**8.4.2 IpduM\_TxConfirmation**

Service name: IpduM\_TxConfirmation

)

Syntax: void IpduM\_TxConfirmation(

**[SWS\_IpduM\_00044]** ⌈

⌋ (SRS\_BSW\_00369, SRS\_IpduM\_02817)

Router SWS.⌋ (SRS\_IpduM\_02812)

Parameters (in):

Sync/Async: Synchronous

45 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

If not, it returns E\_NOT\_OK without changing PduInfoPtr.

Description: Within this API, the upper layer module (called module) shall check whether the

Service ID[hex]: 0x40

Parameters (inout): None Parameters (out): None Return value: None

Available via: IpduM.h ⌋ (SRS\_BSW\_00369)

(SRS\_IpduM\_02814)

**8.4.3 IpduM\_TriggerTransmit**

Service name: IpduM\_TriggerTransmit

)

**[SWS\_IpduM\_00060]** ⌈

Service ID[hex]: 0x41

Parameters (out): None

Available via: IpduM.h

Parameters (inout):

Return value:

Sync/Async: Synchronous

COM.

Parameters (in):

Sync/Async: Synchronous

Reentrancy: Reentrant for different PduIds. Non reentrant for the same PduId.

PDU, or the failure to transmit a PDU.

<span id="page-44-0"></span>rupt context, e.g. from a transmit interrupt. ⌋ (SRS\_IpduM\_02814)

Syntax: Std\_ReturnType IpduM\_TriggerTransmit( PduIdType TxPduId, PduInfoType\* PduInfoPtr

Reentrancy: Reentrant for different PduIds. Non reentrant for the same PduId. Parameters (in): TxPduId ID of the SDU that is requested to be transmitted.

data.

data in SduLength.

ber of copied bytes.

PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the num-

available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength.

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

result E\_OK: The PDU was transmitted.

TxPduId ID of the PDU that has been transmitted.

Description: The lower layer communication interface module confirms the transmission of a

**[SWS\_IpduM\_00088]** ⌈The function IpduM\_TxConfirmation shall translate the confirmation received from the PDU Router into confirmations for the I-PDUs which where contained in the sent multiplexed I-PDU or Container PDU.⌋

These confirmations are given again to the PDU Router that has to route them to

**[SWS\_IpduM\_00087]** ⌈The function IpduM\_TxConfirmation shall be callable in inter-

E\_NOT\_OK: Transmission of the PDU failed.

46 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Description: This function performs the processing of the transmission activities that are not

directly handled within the calls from PduR.

**[SWS\_IpduM\_00090]** ⌈Within the function IpduM\_TriggerTransmit, the IpduM shall copy the contents of its I-PDU transmit buffer to the PDU buffer given by Pdu-InfoPtr->SduDataPtr and update PduInfoPtr->SduLength with length of the copied

**[SWS\_IpduM\_00091]** ⌈The IpduM shall take care about the data consistency during

**Use case:** This function is used e.g. by the LIN Master for sending out a LIN frame. In this case, the trigger transmit can be initiated by the Master schedule table itself or

This function is also used by the FlexRay Interface for requesting PDUs to be sent in

**[SWS\_IpduM\_00089]** ⌈The function IpduM\_TriggerTransmit shall be callable in

Many of the functions of the IpduM module are called synchronous in the context of the upper layer (for transmission) and in the context of the lower layer (for reception). However, some functionality is excuted deferred. Therefore, it is performed in either IpduM\_MainFunctionTx or IpduM\_MainFunctionRx, dependent on the respective

functionality is associated to the sender or receiver side respectively.

⌋ (SRS\_BSW\_00369)

a received LIN header.

data accordingly.⌋ (SRS\_IpduM\_02810)

providing the data. ⌋ (SRS\_IpduM\_02810)

<span id="page-45-0"></span>interrupt context. ⌋ (SRS\_IpduM\_02810)

Service name: IpduM\_MainFunctionTx

)

Syntax: void IpduM\_MainFunctionTx( void

**8.5 Scheduled functions**

**[SWS\_IpduM\_91002]** ⌈

Service ID[hex]: 0x12

Parameters (in): None Parameters (inout): None Parameters (out): None Return value: None

⌋ (SRS\_BSW\_00432)

**[SWS\_IpduM\_91001]** ⌈

Service ID[hex]: 0x11

Sync/Async: Synchronous

Sync/Async: Synchronous Reentrancy: Non Reentrant

Available via: IpduM\_SchM.h

Service name: IpduM\_MainFunctionRx

)

Syntax: void IpduM\_MainFunctionRx( void

static part (synchronous to the FlexRay global time).

47 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

foPtr. PduR\_IpduMTxConfirmation PduR\_IpduM.h The lower layer communication interface module con-

a PDU.

Description: This function performs the processing of the reception activities that are not di-

This chapter defines all interfaces that are required to fulfill the core functionality of

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has been configu-

This chapter defines all interfaces that are required to fulfill an optional functionality of

PduR\_IpduMRxIndication PduR\_IpduM.h Indication of a received PDU from a lower layer commu-

PduR\_IpduMTriggerTransmit PduR\_IpduM.h Within this API, the upper layer module (called module)

Det\_ReportError Det.h Service to report development errors.

PduR\_IpduMTransmit PduR\_IpduM.h Requests transmission of a PDU.

red then this callout shall be called.

nication interface module.

shall check whether the available data fits into the buffer

If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the

firms the transmission of a PDU, or the failure to transmit

size reported by PduInfoPtr->SduLength.

actual copied data in PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduIn-

Description

rectly handled within the calls from PduR.

<span id="page-46-1"></span>In this chapter, all interfaces required from other modules are listed.

File

API function Header File Description

Reentrancy: Non Reentrant

Available via: IpduM\_SchM.h

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

API function Header

**[SWS\_IpduM\_00104]** ⌈

<span id="page-46-2"></span>⌋ (SRS\_BSW\_00009)

**8.6.2 Optional Interfaces**

**[SWS\_IpduM\_00105]** ⌈

⌋ (SRS\_BSW\_00009)

the module.

the module.

Parameters (in): None Parameters (inout): None Parameters (out): None Return value: None

<span id="page-46-0"></span>⌋ (SRS\_BSW\_00432)

48 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

<span id="page-47-0"></span>**8.6.3 Configurable interfaces**

Not applicable

49 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

<span id="page-48-1"></span>**9.1 Transmission of a multiplexed I-PDU and Transmit confirmation**

The following sequence chart shows a transmit request initiated by the COM layer. The transmit request is for an I-PDU which has to be transmitted within a multiplexed I-PDU. In the IpduM module is configured that this transmitted I-PDU triggers the

<span id="page-48-0"></span>**9 Sequence diagrams**

sending of the multiplexed I-PDU.

> «module» CanIf

> > copy data from IPduM buffer()

Note:

start timeout for TxConfirmation observation()

Assemble PDU ()

«module» IpduM

«module» Com

Std\_ReturnType

alt TxConfirmation [expected TxConfirmation]

[unexpected TxConfirmation]

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

Com\_TxConfirmation()

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

Com\_TxConfirmation()

PduR\_ComTransmit()

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*):

«module» PduR

> CanIf is a placeholder for one of the HwInterfaces (CanIf, FrIf, LinIf)

50 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

IpduM\_TxConfirmation()

IpduM\_TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_CanIfTxConfirmation()

PduR\_CanIfTxConfirmation()

PduR\_CanIfTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_IpduMTxConfirmation()

IpduM\_TxConfirmation()

PduR\_IpduMTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_IpduMTxConfirmation()

PduR\_IpduMTxConfirmation(PduIdType, Std\_ReturnType)

IpduM\_TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_IpduMTransmit()

IpduM\_Transmit()

CanIf\_Transmit()

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_CanIfTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_IpduMTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*): Std\_ReturnType

IpduM\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

Unexpected TxConfirmations are silently discarded

evaluate I-PDU ID to confirm the correct COM I-PDUs()

This is the TxConfirmation for the COM I-PDU representing the dynamic part of the multiplexed I-PDU

This is the TxConfirmation for the COM I-PDU representing the static part of the multiplexed I-PDU

evaluate I-PDU ID to confirm the correct COM I-PDUs()

> «module» IpduM

> > Assemble PDU ()

51 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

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

<span id="page-50-0"></span>**9.2 Transmission of a multiplexed I-PDU without Trigger**

takes place. For configuration see ECUC\_IpudM\_00052.

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*):

PduR\_ComTransmit()

<span id="page-50-1"></span>**9.3 Reception of the multiplexed I-PDU**

tion to the PDU Router module.

«module» Com

Std\_ReturnType

Note:

It is configurable for what part (static/dynamic) a RxIndication is given to the PDUR. In this case both parts are indicated to the PDUR

evaluate Selector Field Value and look for IDs of the COM I-PDUs()

Assemble the one or two COM I-PDUs out of the IPduM I-PDU()

«module» IpduM

PduR\_CanIfRxIndication(PduIdType, const uint8\*)

«module» CanIf

CanIf is a placeholder for one of the HwInterfaces (CanIf, FrIf, LinIf)

52 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

RxIndication for the COM I-PDU ID of the static part of the multiplexed I-PDU.

PduR\_IpduMRxIndication(PduIdType,

const uint8\*)

PduR\_IpduMRxIndication()

IpduM\_RxIndication(PduIdType, const

PduInfoType\*)

RxIndication for the COM I-PDU ID of the dynamic part of the multiplexed I-PDU.

PduR\_IpduMRxIndication()

IpduM\_RxIndication()

**Figure 7 Reception of a multiplexed I-PDU**

PduR\_CanIfRxIndication()

PduR\_IpduMRxIndication(PduIdType, const uint8\*)

«module» Com

Com\_RxIndication(PduIdType,

Com\_RxIndication()

Com\_RxIndication()

Com\_RxIndication(PduIdType,

PduInfoType\*)

PduInfoType\*)

«module» PduR

> The IpduM transmitts the last sent out instance of the requested I-PDU.

Note:

FrIf, LinIf)

«module» FrIf

FrIf is a placeholder for one of the HwInterfaces (CanIf,

«module» IpduM

53 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

The following sequence chart shows a Trigger Transmit request from an interface

IpduM\_TriggerTransmit(Std\_ReturnType, PduIdType,

IpduM\_TriggerTransmit()

**Figure 8 Trigger Transmit request from interface layer** 

PduR\_FrIfTriggerTransmit()

PduR\_FrIfTriggerTransmit(uint8, PduIdType, uint8\*)

PduInfoType\*)

<span id="page-52-0"></span>**9.4 Trigger Transmit**

«module» PduR

layer.

«module» Com

> IpduMSelectorField: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

IpduMRxIndication: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

IpduMRxStaticPart: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

IpduMRxDynamicPart: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

+subContainer

54 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

**Figure 9 IpduM Configuration Overview**

<span id="page-53-0"></span>**10 Configuration specification**

**10.1 How to read this chapter**

**10.2.1 Configuration overview**

+container

<span id="page-53-2"></span>SWS\_BSWGeneral.

IpduMGeneral: EcucParamConfContainerDef

IpduM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

> IpduMTxDynamicPart: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

containers.

IpduM.

In general, this chapter defines configuration parameters and their clustering into

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details, refer to the chapter 10.1 Introduction to configuration specification in

The following chapters summarize all configuration parameters. The detailed mean-

IpduMRxPathway: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

<span id="page-53-1"></span>Chapter 10.3 specifies published information of the module IpduM.

**10.2Containers and configuration parameters**

<span id="page-53-3"></span>ings of the parameters describe Chapters [7](#page-20-0) and Chapter [8.](#page-41-0)

IpduMTxPathway: EcucParamConfContainerDef

+container +subContainer

+subContainer

IpduMTxStaticPart: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

upperMultiplicity = \* lowerMultiplicity = 0

IpduMTxRequest: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

+subContainer

IpduMConfig: EcucParamConfContainerDef

This container contains the sub containers of the IpduM module.

The IpduMTxPathway subcontainer includes informati-

The IpduMRxPathway includes information about recei-

 The IpduMContainerTxPdu and IpduMContainedTxPdu include information about the sending of Contai-

 The IpduMContainerRxPdu and IpduMContainedRxPdu include information about the reception of Contai-

CommonPublishedInformation container. Note that these parameters do not have any configuration class setting, since they

55 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Description Maximum total size of all Tx buffers. This parameter is needed only in case

<span id="page-54-0"></span>**10.2.2 IpduM**

Included Containers

SWS Item **ECUC\_IpduM\_00204 :** 

Container Name Multiplicity Scope / Dependency

Module Description Configuration of the IpduM (Ipdu Multiplexer) module.

Supported Config Variants VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

on about sent I-PDUs.

Additional published parameters not covered by

This container contains the sub containers of the IpduM module.

formation about the sending of ContainerPdus.

formation about the reception of ContainerPdus.

of post-build loadable implementation using static memory allocation.

The IpduMTxPathway subcontainer includes information about

The IpduMContainerTxPdu and IpduMContainedTxPdu include in-

The IpduMContainerRxPdu and IpduMContainedRxPdu include in-

The IpduMRxPathway includes information about received I-

ved I-PDUs.

nerPdus.

nerPdus.

are published information.

IpduMGeneral 1 Contains the general configuration parameters of IpduM.

sent I-PDUs.

PDUs.

Module Name **IpduM**

Post-Build Variant Support true

IpduMConfig 1

IpduMPublishedInformation 1

SWS Item **ECUC\_IpduM\_00059 :** 

SWS Item **ECUC\_IpduM\_00166 :**  Name IpduMMaxTxBufferSize

Parent Container IpduMConfig

Multiplicity 0..1

Container Name IpduMConfig

<span id="page-54-1"></span>**10.2.3 IpduMConfig**

Configuration Parameters

Description

Pre-compile time X VARIANT-PRE-COMPILE

Post-build time -- Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Post-build time --

Post-build time -- Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Post-build time --

IpduMContainerRxPdu 0..\* Configuration of a receiver ContainerPdu which may collect several ContainedPdus.

IpduMContainedRxPdu 0..\* Configuration of a received contained Pdu. IpduMContainedTxPdu 0..\* Configuration of a sender ContainedPdu.

IpduMContainerTxPdu 0..\* Configuration of a transmitted container Pdu. IpduMRxPathway 0..\* includes information about received I-PDUs IpduMTxPathway 0..\* includes information about sent I-PDUs

Description Contains the general configuration parameters of IpduM.

Description Maximum number of transmitted IPdus. This parameter is needed only in

Link time X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME, VARIANT-POST-BUILD

case of post-build loadable implementation using static memory allocation.

Link time X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Pre-compile time X VARIANT-PRE-COMPILE

56 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Type EcucIntegerParamDef

Range 0 .. 65535

Scope / Dependency scope: local

Parent Container IpduMConfig

Range 0 .. 65535

Scope / Dependency scope: local

Container Name Multiplicity Scope / Dependency

SWS Item **ECUC\_IpduM\_00130 :** 

Container Name IpduMGeneral

Multiplicity 0..1

Default value -- Post-Build Variant Multiplicity false Post-Build Variant Value false

Multiplicity Configuration

Included Containers

<span id="page-55-0"></span>**10.2.4 IpduMGeneral**

Configuration Parameters

Class

SWS Item **ECUC\_IpduM\_00165 :**  Name IpduMMaxTxPathwayCnt

Type EcucIntegerParamDef

Default value -- Post-Build Variant Multiplicity false Post-Build Variant Value false

Multiplicity Configuration

Class

shall be ordered big endian.

shall be ordered little endian.

57 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Pre-compile time X All Variants

Link time -- Post-build time --

SWS Item **ECUC\_IpduM\_00209 :** 

Type EcucBooleanParamDef

SWS Item **ECUC\_IpduM\_00132 :**  Name IpduMDevErrorDetect

Type EcucBooleanParamDef

Parent Container IpduMGeneral

Multiplicity 0..1

Default value false Post-Build Variant Multiplicity false Post-Build Variant Value false

Scope / Dependency scope: ECU

Parent Container IpduMGeneral

Multiplicity 1

Default value false Post-Build Variant Value false

Parent Container IpduMGeneral

Scope / Depen- scope: local

Multiplicity 0..1

Post-Build Variant Value false Value Configuration

Class

Scope / Dependency scope: local

SWS Item **ECUC\_IpduM\_00197 :**  Name IpduMHeaderByteOrder

Type EcucEnumerationParamDef

Multiplicity Configuration

Class

Name IpduMContainedTxPduPriorityHandling

true: enabled

false: disabled

Value Configuration Class Pre-compile time X All Variants

Value Configuration Class Pre-compile time X All Variants

Link time -- Post-build time --

Description This parameter defines the ByteOrder of the headers inside a Container I-PDU.

Range IPDUM\_BIG\_ENDIAN Headers inside a Container I-PDU

IPDUM\_LITTLE\_ENDIAN Headers inside a Container I-PDU

Description This parameter enables/disables handling of priority for IpduMContai-

Pre-compile time X All Variants

Link time -- Post-build time --

<span id="page-56-0"></span>Link time -- Post-build time --

Description Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

IPDUM\_LAST\_IS\_BEST.

nedTxPdu's with IpduMContainedTxPduCollectionSemantics

58 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Description This is to allow optimizations in the case the IpduM will never be used with

Post-build time -- Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Post-build time --

dency

Class

SWS Item **ECUC\_IpduM\_00205 :**  Name IpduMMetaDataSupport

Type EcucBooleanParamDef

SWS Item **ECUC\_IpduM\_00200 :**  Name IpduMRxTimeBase Parent Container IpduMGeneral

here.

Type EcucFloatParamDef

Description This parameter enables/disables the support of meta-data feature.

Link time -- Post-build time --

Link time -- Post-build time --

Description The period between successive calls to IpduM\_MainFunctionRx in se-

The IpduM module (generator) may rely on the fact that

Pre-compile time X VARIANT-PRE-COMPILE

conds. This parameter may be used by the IpduM generator to transform the values of the reception related timing configuration parameters of the IpduM module to internal implementation specific counter or tick values. The IpduM module's internal timing handling is implementation specific.

IpduM\_MainFunctionRx is scheduled according to the value configured

Link time X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Pre-compile time X All Variants

true: enabled false: disabled

Value Configuration Class Pre-compile time X All Variants

Parent Container IpduMGeneral

Multiplicity 0..1

Default value false Post-Build Variant Multiplicity false Post-Build Variant Value false

Scope / Dependency scope: ECU

Multiplicity 0..1

Default value -- Post-Build Variant Multiplicity false Post-Build Variant Value false

Multiplicity Configuration

Class

Range ]0 .. INF[

Scope / Dependency scope: ECU

Parent Container IpduMGeneral

SWS Item **ECUC\_IpduM\_00133 :**  Name IpduMStaticPartExists

a static part.

Multiplicity Configuration

Note that this is a pre-compile option. If this is set to False then it will not

conds. This parameter may be used by the IpduM generator to transform the values of the reception related timing configuration parameters of the IpduM module to internal implementation specific counter or tick values. The IpduM module's internal timing handling is implementation specific.

IpduM\_MainFunctionTx is scheduled according to the value configured

Link time X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME, VARIANT-POST-BUILD

be possible to add static parts after compilation.

True: A static part may exist. False: A static part will never exist.

Link time -- Post-build time --

Description The period between successive calls to IpduM\_MainFunctionTx in se-

Post-build time -- Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Post-build time --

true: version information activated false: version information deactivated

Link time -- Post-build time --

Description Active/Deactivate the version information API.

Value Configuration Class Pre-compile time X All Variants

The IpduM module (generator) may rely on the fact that

Pre-compile time X VARIANT-PRE-COMPILE

Value Configuration Class Pre-compile time X All Variants

Multiplicity 1

Default value -- Post-Build Variant Value false

Multiplicity 0..1

Default value -- Post-Build Variant Multiplicity false Post-Build Variant Value false

Multiplicity Configuration

Class

Range ]0 .. INF[

Scope / Dependency scope: ECU

Multiplicity 1

Default value false Post-Build Variant Value false

SWS Item **ECUC\_IpduM\_00134 :**  Name IpduMVersionInfoApi Parent Container IpduMGeneral

Type EcucBooleanParamDef

Scope / Dependency scope: local

Type EcucBooleanParamDef

SWS Item **ECUC\_IpduM\_00201 :**  Name IpduMTxTimeBase Parent Container IpduMGeneral

here.

Type EcucFloatParamDef

59 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

60 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Description This parameter defines the ByteOrder for all segments (static and dynamic part)

and for the selectorField within the MultiplexedPdu.

definition of the ByteOrder parameter:

most significant bit in an IPDU.

Range BIG\_ENDIAN --

the least significant bit in an IPDU.

LITTLE\_ENDIAN --

Description Contains the configuration parameters transmitted I-PDUs by the IpduM

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

<span id="page-59-2"></span>This container is used to specify the configuration for Transmit requests. There will be one instance of this container for each I-PDU that can be

requested for transmission (the outgoing I-PDUs) by the IpduM.

The absolute position of a segment in the MultiplexedIPdu is determined by the

If BIG\_ENDIAN is specified, the SegmentPosition indicates the bit position of the

If LITTLE\_ENDIAN is specified, the SegmentPosition indicates the bit position of

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Scope / Dependency scope: local

SWS Item **ECUC\_IpduM\_00070 :**  Container Name IpduMTxPathway

SWS Item **ECUC\_IpduM\_00052 :**  Container Name IpduMTxRequest

SWS Item **ECUC\_IpduM\_00162 :** 

Type EcucEnumerationParamDef

Name IpduMByteOrder Parent Container IpduMTxRequest

module.

Container Name Multiplicity Scope / Dependency

IpduMTxRequest 1 configuration for a TxRequest

No Included Containers

<span id="page-59-0"></span>**10.2.5 IpduMTxPathway**

Post-Build Variant Multiplicity true

Multiplicity Configuration

Configuration Parameters

<span id="page-59-1"></span>**10.2.6 IpduMTxRequest**

Configuration Parameters

Multiplicity 1

Post-Build Variant Value true Value Configuration

Class

Included Containers

Description

Class

61 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

NONE Only the buffer in the IpduM are

Range DYNAMIC\_PART\_TRIGGER Writing the I-PDU representing

Description Selects whether to send the multiplexed I-PDU immediately or at some later date.

Scope / Depen-

scope: local

SWS Item **ECUC\_IpduM\_00121 :** 

Type EcucIntegerParamDef

Parent Container IpduMTxRequest

Multiplicity 0..1

Multiplicity Configuration

Range 0 .. 255 Default value -- Post-Build Variant Multiplicity true Post-Build Variant Value true

Scope / Dependency scope: local

Multiplicity 0..1

Default value -- Post-Build Variant Multiplicity false Post-Build Variant Value false

Multiplicity Configuration

Multiplicity 1

Class

Range 0 .. 65535

Scope / Dependency scope: local

SWS Item **ECUC\_IpduM\_00125 :**  Name IpduMTxTriggerMode Parent Container IpduMTxRequest

Type EcucEnumerationParamDef

SWS Item **ECUC\_IpduM\_00158 :**  Name IpduMTxConfirmationPduId

Parent Container IpduMTxRequest

Name IpduMIPduUnusedAreasDefault

Description IpduM module fills not used areas of an I-PDU with this bit-pattern

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

If this attribute is omitted the IpduM module does not fill the I-PDU.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

actually find a symbolicNameValue for the OutgoingPdu.

The existence of this parameter is essential for the PduR generation tool to

the dynamic part does trigger a

written but not send is triggered,

sending of the I-PDU.

Description Handle Id used by the PduR for confirmation (IpduM\_TxConfirmation) and for TriggerTransmit (IpduM\_TriggerTransmit).

Type EcucIntegerParamDef (Symbolic Name generated for this parameter)

Link time -- Post-build time --

Link time -- Post-build time --

Value Configuration Class Pre-compile time X All Variants

Pre-compile time X All Variants

dency

Class

STATIC\_OR\_DYNAMIC\_PART\_TRIGGER Writing the I-PDU representing

STATIC\_PART\_TRIGGER Writing the I-PDU representing

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

> Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

> Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

When the outgoing I-PDU is sent this is the I-PDU ID to give it. It is the

selector field value for this outgoing IpduM I-PDU.

The dynamic part of the multiplexed outgoing I-Pdu (referenced by IpduMOutgoingPduRef) can be separated into several seg-

For each segment one IpduMTxDynamicSegment container shall be created that contains the location and the length of the

Description Reference to the dynamic part that shall be used to initialize this multiple-

IpduM I-PDU ID of the assembled I-PDU.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

ments.

segment.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Description Reference to the PDU defining the outgoing I-PDU.

Post-Build Variant Value true

Value Configuration Class

Scope / Depen-

scope: local

Parent Container IpduMTxRequest

Multiplicity 1

Multiplicity 1

Included Containers

Post-Build Variant Value true

Scope / Dependency scope: ECU

IpduMTxDynamicSegment 1..\*

Post-Build Variant Value true

Scope / Dependency scope: local

SWS Item **ECUC\_IpduM\_00120 :**  Name IpduMOutgoingPduRef Parent Container IpduMTxRequest

Type Reference to [ Pdu ]

Container Name Multiplicity Scope / Dependency

SWS Item **ECUC\_IpduM\_00157 :**  Name IpduMInitialDynamicPart

xed TX-I-PDU.

Type Reference to [ IpduMTxDynamicPart ]

dency

used for IpduM I-PDUs which are requested by TriggerTransmit.

the static or the dynamic part does trigger a sending of the I-

the static part does trigger a sending of the I-PDU.

PDU.

62 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

IpduMSelectorField 1 Specifies the position of the selector field in the outgoing I-PDU. IpduMTxDynamicPart 1..\* This (These) included container(s) must exist for each unique

Please note that each configured segment will be copied out of the source I-Pdu that is referenced in the IpduMTxDynamicPart container and will be copied to the same location in the multiplexed outgoing I-Pdu. The segment layout for all dynamic Parts

The static part of the multiplexed outgoing I-Pdu (referenced by IpduMOutgoingPduRef) can be separated into several seg-

For each segment one IpduMTxStaticSegment container shall be created that contains the location and the length of the seg-

Please note that each segment in the source I-Pdu that is referenced in the IpduMTxStaticPart container will be copied to the

same location in the multiplexed outgoing I-Pdu.

Configuration parameters for an instance of a TxRequest call into the IpduM. When a Tx Request with the IpduMTxDynamicHandleId is received by the IpduM, all segments (defined in the IpduMDynamicSegment container) are copied from the incoming I-PDU into the outgoing I-PDU buffer and then the send mode honored. This container is used by the dynamic part of a TxRequest configuration. Therefore, for each outgoing I-PDU there will be one instance of this container for the dynamic part.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

is always identical. IpduMTxStaticPart 0..1 This included container configures the static part, if present.

ments.

ment.

IpduMTxStaticSegment 0..\*

<span id="page-62-0"></span>**10.2.7 IpduMTxDynamicPart**

Post-Build Variant Multiplicity true

Multiplicity 0..1

Default value false Post-Build Variant Multiplicity true Post-Build Variant Value true

Scope / Dependency scope: local

Multiplicity Configuration

Multiplicity Configuration

Configuration Parameters

Description

Class

Class

SWS Item **ECUC\_IpduM\_00056 :**  Container Name IpduMTxDynamicPart

SWS Item **ECUC\_IpduM\_00167 :** 

Type EcucBooleanParamDef

Name IpduMJitUpdate Parent Container IpduMTxDynamicPart

63 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Description If configured to true fetch the data of this part Just-In-Time via the trigger-

Transmit API of the PduR.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

64 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

SWS Item **ECUC\_IpduM\_00163 :**  Name IpduMTxDynamicConfirmation

Parent Container IpduMTxDynamicPart

Type EcucBooleanParamDef

SWS Item **ECUC\_IpduM\_00127 :**  Name IpduMTxDynamicHandleId Parent Container IpduMTxDynamicPart

Multiplicity 1

Default value -- Post-Build Variant Value true

Multiplicity 1

Default value -- Post-Build Variant Value false

Multiplicity 1

No Included Containers

Description

Post-Build Variant Value true

Scope / Dependency scope: ECU

<span id="page-63-0"></span>**10.2.8 IpduMTxDynamicSegment**

SWS Item **ECUC\_IpduM\_00168 :**  Container Name IpduMTxDynamicSegment

Range 0 .. 65535

Scope / Dependency scope: ECU

SWS Item **ECUC\_IpduM\_00126 :**  Name IpduMTxDynamicPduRef Parent Container IpduMTxDynamicPart

Type Reference to [ Pdu ]

Scope / Dependency scope: local

part is generated.

Value Configuration Class Pre-compile time X All Variants

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Description A transmit request can be confirmed by the lower layer. If this parameter is

Description This defines an incoming handle id. When the handle of an incoming Tx

the IpduMTxTriggerMode is honored.

Link time -- Post-build time --

exchange file to be transmitted.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Type EcucIntegerParamDef (Symbolic Name generated for this parameter)

Description Reference to the Pdu representation in the ECU Configuration Description

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

The dynamic part of the multiplexed outgoing I-Pdu (referenced by IpduMOutgoingPduRef) can be separated into several segments.

For each segment one IpduMTxDynamicSegment container shall be crea-

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

set to true a confirmation of the I-PDU in COM representing the dynamic

Request matches this id, the configured dynamic segments are copied and

ted that contains the location and the length of the segment.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Configuration parameters for an instance of a Tx\_Request call into the IpduM. When a Tx Request with the IpduMTxStaticHandleId is received by the IpduM, all segments (defined in the IpduMStaticSegment container) are copied from the incoming I-PDU into the outgoing I-PDU buffer and then the send mode honored. This container is used for the static part of a TxRequest configuration. Therefore, for each outgoing I-PDU there will be

ment layout for all dynamic Parts is always identical.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Post-Build Variant Multiplicity true

SWS Item **ECUC\_IpduM\_00114 :**  Name IpduMSegmentLength Parent Container IpduMTxDynamicSegment Description Length of the segment in bits.

Type EcucIntegerParamDef

SWS Item **ECUC\_IpduM\_00159 :**  Name IpduMSegmentPosition Parent Container IpduMTxDynamicSegment

Type EcucIntegerParamDef

SWS Item **ECUC\_IpduM\_00082 :**  Container Name IpduMTxStaticPart

Description Segments bit position in the multiplexed Pdu.

Multiplicity Configuration

Configuration Parameters

Multiplicity 1

Default value -- Post-Build Variant Value true

Multiplicity 1

Default value -- Post-Build Variant Value true

No Included Containers

Description

<span id="page-64-0"></span>**10.2.9 IpduMTxStaticPart**

Range 0 .. 2031

Scope / Dependency scope: local

Range 1 .. 2032

Scope / Dependency scope: local

Class

Please note that each configured segment will be copied out of the source I-Pdu that is referenced in the IpduMTxDynamicPart container and will be copied to the same location in the multiplexed outgoing I-Pdu. The seg-

65 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

one instance of this container for the static part if it exists.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

set to true a confirmation of the I-PDU in COM representing the static part

Request matches this id, the configured static segments are copied and

Description A transmit request can be confirmed by the lower layer. If this parameter is

Description If configured to true fetch the data of this part Just-In-Time via the trigger-

Transmit API of the PduR.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

66 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Description This defines an incoming handle id. When the handle of an incoming Tx

the IpduMTxTriggerMode is honored.

Link time -- Post-build time --

Value Configuration Class Pre-compile time X All Variants

Type EcucIntegerParamDef (Symbolic Name generated for this parameter)

Post-Build Variant Multiplicity true

Multiplicity 0..1

Default value false Post-Build Variant Multiplicity true Post-Build Variant Value true

Scope / Dependency scope: local

Multiplicity 1

Default value -- Post-Build Variant Value true

Multiplicity 1

Default value -- Post-Build Variant Value false

Range 0 .. 65535

Scope / Dependency scope: ECU

SWS Item **ECUC\_IpduM\_00128 :** 

Scope / Dependency scope: local

Multiplicity Configuration

SWS Item **ECUC\_IpduM\_00167 :** 

Type EcucBooleanParamDef

SWS Item **ECUC\_IpduM\_00164 :**  Name IpduMTxStaticConfirmation

Type EcucBooleanParamDef

SWS Item **ECUC\_IpduM\_00129 :**  Name IpduMTxStaticHandleId Parent Container IpduMTxStaticPart

is generated.

Parent Container IpduMTxStaticPart

Name IpduMJitUpdate Parent Container IpduMTxStaticPart

Multiplicity Configuration

Configuration Parameters

Class

Class

67 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Name IpduMTxStaticPduRef Parent Container IpduMTxStaticPart

Type Reference to [ Pdu ]

Multiplicity 1

No Included Containers

Description

Class

Post-Build Variant Value true

Scope / Dependency scope: ECU

<span id="page-66-0"></span>**10.2.10 IpduMTxStaticSegment**

Post-Build Variant Multiplicity true

Multiplicity Configuration

Configuration Parameters

Multiplicity 1

Default value -- Post-Build Variant Value true

Multiplicity 1

Range 0 .. 2031

Range 1 .. 2032

Scope / Dependency scope: local

SWS Item **ECUC\_IpduM\_00171 :**  Container Name IpduMTxStaticSegment

SWS Item **ECUC\_IpduM\_00114 :**  Name IpduMSegmentLength Parent Container IpduMTxStaticSegment Description Length of the segment in bits.

Type EcucIntegerParamDef

SWS Item **ECUC\_IpduM\_00159 :**  Name IpduMSegmentPosition Parent Container IpduMTxStaticSegment

Type EcucIntegerParamDef

Description Segments bit position in the multiplexed Pdu.

Description Reference to the Pdu representation in the ECU Configuration Description

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

goingPduRef) can be separated into several segments.

that contains the location and the length of the segment.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

The static part of the multiplexed outgoing I-Pdu (referenced by IpduMOut-

For each segment one IpduMTxStaticSegment container shall be created

Please note that each segment in the source I-Pdu that is referenced in the IpduMTxStaticPart container will be copied to the same location in the

exchange file to be transmitted.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

multiplexed outgoing I-Pdu.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

68 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Description This parameter defines the ByteOrder for all segments (static and dynamic part)

The absolute position of a segment in the MultiplexedIPdu is determined by the

If BIG\_ENDIAN is specified, the SegmentPosition indicates the bit position of the

If LITTLE\_ENDIAN is specified, the SegmentPosition indicates the bit position of

and for the selectorField within the MultiplexedPdu.

definition of the ByteOrder parameter:

most significant bit in an IPDU.

Range BIG\_ENDIAN --

the least significant bit in an IPDU.

LITTLE\_ENDIAN --

Default value -- Post-Build Variant Value true

No Included Containers

Scope / Dependency scope: local

<span id="page-67-0"></span>**10.2.11 IpduMRxPathway**

Post-Build Variant Multiplicity true

<span id="page-67-1"></span>**10.2.12 IpduMRxIndication**

SWS Item **ECUC\_IpduM\_00162 :** 

Type EcucEnumerationParamDef

Name IpduMByteOrder Parent Container IpduMRxIndication

SWS Item **ECUC\_IpduM\_00047 :**  Container Name IpduMRxIndication

Multiplicity Configuration

Configuration Parameters

Configuration Parameters

Multiplicity 1

Post-Build Variant Value true

Included Containers

Class

SWS Item **ECUC\_IpduM\_00071 :**  Container Name IpduMRxPathway

module.

Container Name Multiplicity Scope / Dependency

IpduMRxIndication 1 configuration for RxIndication

Description Contains the configuration for incoming RxIndication calls.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Description Contains the configuration parameters received I-PDUs by the IpduM

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

PDU ID matches this value then it is unpacked according to the specificati-

Description This is the I-PDU ID of the incoming I-PDU. If an incoming RxIndication's I-

Type EcucIntegerParamDef (Symbolic Name generated for this parameter)

Description Reference to the received Pdu representation in the ECU Configuration

IpduMRxDynamicPart 0..\* Each of these containers contains the configuration for one

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

value of the selector field for the incoming I-PDU's dynamic part.

The dynamic part of the multiplexed incoming I-Pdu (referenced by IpduMRxIndicationPduRef) can be separated into several

For each segment one IpduMRxDynamicSegment container shall be created that contains the location and the length of the

Please note that each configured segment will be copied into the destination I-Pdu that is referenced in the IpduMRxDynamicPart container and will be copied from the same location in the multiplexed incoming I-Pdu. The segment layout for all

This contains the configuration for the incoming I-PDU's static

IpduMRxIndicationPduRef) can be separated into several seg-

If the incoming I-PDU has no static part then this is omitted.

Link time -- Post-build time --

Description exchange file.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

segments.

segment.

part.

on in this container.

Value Configuration Class Pre-compile time X All Variants

69 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

IpduMRxStaticSegment 0..\* The static part of the multiplexed incoming I-Pdu (referenced by

dynamic Parts is always identical.

Value Configuration

Multiplicity 1

Default value -- Post-Build Variant Value false

Multiplicity 1

Included Containers

Post-Build Variant Value true

Scope / Dependency scope: ECU

IpduMRxDynamicSegment 0..\*

IpduMRxStaticPart 0..1

Range 0 .. 65535

Scope / Dependency scope: ECU

SWS Item **ECUC\_IpduM\_00108 :** Name IpduMRxIndicationPduRef

Parent Container IpduMRxIndication

Type Reference to [ Pdu ]

Container Name Multiplicity Scope / Dependency

scope: local

SWS Item **ECUC\_IpduM\_00109 :**  Name IpduMRxHandleId Parent Container IpduMRxIndication

Scope / Depen-

Class

dency

For each segment one IpduMRxStaticSegment container shall be created that contains the location and the length of the seg-

Please note that each configured segment will be copied into the destination I-Pdu that is referenced in the IpduMRxStaticPart container and will be copied from the same location in

selector field is used to select which dynamic part is unpacked.

This container contains the configuration for the dynamic part of incoming RxIndication calls. When an incoming received I-PDU's selector field matches the IpduMRxSelectorValue, the new outgoing I-PDU for the dynamic part is constructed as defined by the segments (defined in the IpduMDynamicSegment container) and sent out with the I-PDU ID referenced by

In case no dynamic part shall be extracted from this received I-PDU this container does not exist. This use-case can occur in case a MultiplexedIPdu is received by an ECU which is only interested in the static part of

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

the sent PDU representation in the ECU Configuration Description

70 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Description When the new I-PDU is sent out it is sent with this I-PDU ID. Reference to

ments.

ment.

<span id="page-69-0"></span>**10.2.13 IpduMRxDynamicPart**

Post-Build Variant Multiplicity true

Multiplicity Configuration

Configuration Parameters

Multiplicity 1

Default value -- Post-Build Variant Value true

Range 0 .. 65535

Scope / Dependency scope: local

Description

Class

SWS Item **ECUC\_IpduM\_00048 :**  Container Name IpduMRxDynamicPart

SWS Item **ECUC\_IpduM\_00113 :**  Name IpduMRxSelectorValue Parent Container IpduMRxDynamicPart

Type EcucIntegerParamDef

SWS Item **ECUC\_IpduM\_00112 :** 

Parent Container IpduMRxDynamicPart

Name IpduMOutgoingDynamicPduRef

exchange file.

the multiplexed incoming I-Pdu.

IpduMSelectorField 1 This contains the location of the selector field. At run-time, the

IpduMOutgoingDynamicPduRef.

the MultiplexedIPdu.

Description This is the selector value that this container refers to.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

71 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Multiplicity 1

No Included Containers

Description

Class

Post-Build Variant Value true

Post-Build Variant Multiplicity true

Multiplicity Configuration

Configuration Parameters

Multiplicity 1

Default value -- Post-Build Variant Value true

Multiplicity 1

Default value -- Post-Build Variant Value true

Range 0 .. 2031

Range 1 .. 2032

Scope / Dependency scope: local

Scope / Dependency scope: ECU

Type Reference to [ Pdu ]

<span id="page-70-0"></span>**10.2.14 IpduMRxDynamicSegment**

SWS Item **ECUC\_IpduM\_00170 :**  Container Name IpduMRxDynamicSegment

SWS Item **ECUC\_IpduM\_00114 :**  Name IpduMSegmentLength Parent Container IpduMRxDynamicSegment Description Length of the segment in bits.

Type EcucIntegerParamDef

SWS Item **ECUC\_IpduM\_00159 :**  Name IpduMSegmentPosition Parent Container IpduMRxDynamicSegment

Type EcucIntegerParamDef

Description Segments bit position in the multiplexed Pdu.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

The dynamic part of the multiplexed incoming I-Pdu (referenced by IpduMRxIndicationPduRef) can be separated into several segments. For each segment one IpduMRxDynamicSegment container shall be crea-

Please note that each configured segment will be copied into the destination I-Pdu that is referenced in the IpduMRxDynamicPart container and will be copied from the same location in the multiplexed incoming I-Pdu. The

ted that contains the location and the length of the segment.

segment layout for all dynamic Parts is always identical.

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

This container contains the configuration for the static part of incoming RxIndication calls. On reception, the new outgoing I-PDU for the static part is constructed as defined by the segments (defined in the IpduMStaticSegment container) and sent out with the I-PDU ID referenced by

the sent Pdu representation in the ECU Configuration Description exchan-

The static part of the multiplexed incoming I-Pdu (referenced by IpduMR-

For each segment one IpduMRxStaticSegment container shall be created

Please note that each configured segment will be copied into the destination I-Pdu that is referenced in the IpduMRxStaticPart container and will be

xIndicationPduRef) can be separated into several segments.

copied from the same location in the multiplexed incoming I-Pdu.

that contains the location and the length of the segment.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Description When the new I-PDU is sent out it is sent with this I-PDU ID. Reference to

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Scope / Dependency scope: local

<span id="page-71-0"></span>**10.2.15 IpduMRxStaticPart**

Post-Build Variant Multiplicity true

Multiplicity Configuration

Configuration Parameters

Multiplicity 1

No Included Containers

Description

Post-Build Variant Value true

Scope / Dependency scope: ECU

<span id="page-71-1"></span>**10.2.16 IpduMRxStaticSegment**

Post-Build Variant Multiplicity true

SWS Item **ECUC\_IpduM\_00169 :**  Container Name IpduMRxStaticSegment

SWS Item **ECUC\_IpduM\_00049 :**  Container Name IpduMRxStaticPart

SWS Item **ECUC\_IpduM\_00115 :**  Name IpduMOutgoingStaticPduRef

ge file.

Parent Container IpduMRxStaticPart

Type Reference to [ Pdu ]

IpduMOutgoingStaticPduRef.

No Included Containers

Description

Class

72 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

73 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Multiplicity Configuration

Configuration Parameters

Multiplicity 1

Default value -- Post-Build Variant Value true

Multiplicity 1

Default value -- Post-Build Variant Value true

No Included Containers

Configuration Parameters

Multiplicity 1

Range 1 .. 16 Default value -- Post-Build Variant Value true

Range 0 .. 2031

Scope / Dependency scope: local

<span id="page-72-0"></span>**10.2.17 IpduMSelectorField**

<span id="page-72-1"></span>SWS Item **ECUC\_IpduM\_00054 :**  Container Name IpduMSelectorField

SWS Item **ECUC\_IpduM\_00160 :** Name IpduMSelectorFieldLength Parent Container IpduMSelectorField

Type EcucIntegerParamDef

Description Length of the selector field in bits.

Range 1 .. 2032

Scope / Dependency scope: local

SWS Item **ECUC\_IpduM\_00114 :**  Name IpduMSegmentLength Parent Container IpduMRxStaticSegment Description Length of the segment in bits.

Type EcucIntegerParamDef

SWS Item **ECUC\_IpduM\_00159 :**  Name IpduMSegmentPosition Parent Container IpduMRxStaticSegment

Type EcucIntegerParamDef

Description Segments bit position in the multiplexed Pdu.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Description This contains the location and the length of the selector field.

Class

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Scope / Dependency scope: local

Multiplicity 1

Default value -- Post-Build Variant Value true

No Included Containers

Range 0 .. 2031

Scope / Dependency scope: local

SWS Item **ECUC\_IpduM\_00161 :**  Name IpduMSelectorFieldPosition

Description Selector field bit position in the multiplexed Pdu.

Range: 0..63 for CAN/ LIN I-PDUs,

0..511 for CAN FD I-PDUs, 0..2031 for FlexRay I-PDUs.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Parent Container IpduMSelectorField

Type EcucIntegerParamDef

74 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

+destination

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

PduLength: EcucIntegerParamDef min = 0 max = 4294967295

+parameter

+destination

75 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Description Configuration of a receiver ContainerPdu which may collect several Con-

IpduMContainedRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

IpduMContainerRxPduRef: EcucReferenceDef IpduMContainerRxHandleId: EcucIntegerParamDef

IpduMContainerHeaderSize: EcucEnumerationParamDef

IpduMContainerQueueSize: EcucIntegerParamDef

IpduMContainerPduProcessing: EcucEnumerationParamDef

IpduMContainerRxAcceptContainedPdu: EcucEnumerationParamDef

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

+reference

+reference

+parameter

+literal

+literal

+literal

+literal

+literal

+literal

+literal

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

**Figure 10 Configuration Overview RxContainer**

+parameter

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 symbolicNameValue = true

min = 1 max = 255 defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

IpduMContainerRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

IpduMConfig: EcucParamConfContainerDef

+subContainer

+subContainer

<span id="page-74-0"></span>**10.2.18 IpduMContainerRxPdu**

SWS Item **ECUC\_IpduM\_00188 :**  Container Name IpduMContainerRxPdu

+destination

> \* Header Id 32 bit \* Dlc 32 bit

atp.Status=draft

\* Header Id 24 bit

**Tags:**

\* Dlc 8 bit

<span id="page-75-0"></span>Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

76 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Defined in number of instances of this ContainerPdu.

tainedPdus.

Description Defines the layout of the header information (header id and length).

Range IPDUM\_HEADERTYPE\_LONG Header size is 64 bit:

IPDUM\_HEADERTYPE\_NONE Static Container Layout

IPDUM\_HEADERTYPE\_SHORT Header size is 32 bit:

Description Defines whether the handling of this ContainerPdu shall be done in the context of the

IPDUM\_PROCESSING\_IMMEDIATE --

Description Defines a local queue for handling of each ContainerPdu.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

caller (IMMEDIATE) or in the next call to IpduM\_MainFunctionRx (DEFERRED).

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Post-Build Variant Multiplicity true

SWS Item **ECUC\_IpduM\_00183 :**  Name IpduMContainerHeaderSize Parent Container IpduMContainerRxPdu

Type EcucEnumerationParamDef

scope: local

Name IpduMContainerPduProcessing

Type EcucEnumerationParamDef

scope: local

SWS Item **ECUC\_IpduM\_00185 :**  Name IpduMContainerQueueSize Parent Container IpduMContainerRxPdu

Type EcucIntegerParamDef

Multiplicity 0..1

Range IPDUM\_PROCESSING\_DEFERRED --

SWS Item **ECUC\_IpduM\_00184 :** 

Parent Container IpduMContainerRxPdu

Multiplicity Configuration

Configuration Parameters

Multiplicity 1

Post-Build Variant Value true

Value Configurati-

Scope / Depen-

Multiplicity 1

Post-Build Variant Value true Value Configurati-

Scope / Depen-

on Class

dency

on Class

dency

Class

referencing this IpduMContainerRxPdu are expected inside this IpduMContainerRxPdu, but there may also occur other Pdus inside this IpduMContainerRxPdu as well. This also supports the case where no IpduMContainedRxPdu references the IpduMCon-

which are referencing this IpduMContainerRxPdu are expected inside this

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

ContainedRxPdus (via the reference IpduMContainedPduContainerRefRx) is a closed

IPDUM\_ACCEPT\_CONFIGURED Only the IpduMContainedRxPdus

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

tainerRxPdu.

IpduMContainerRxPdu.

Description Defines for the received IpduMContainerRxPdu whether the list of referencing IpduM-

Range IPDUM\_ACCEPT\_ALL The IpduMContainedRxPdus which are

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

77 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Type EcucIntegerParamDef (Symbolic Name generated for this parameter)

Link time -- Post-build time --

Range 1 .. 255 Default value 1 Post-Build Variant Multiplicity true Post-Build Variant Value true

Scope / Dependency scope: local

SWS Item **ECUC\_IpduM\_00186 :** 

Parent Container IpduMContainerRxPdu

set.

Type EcucEnumerationParamDef

scope: local

SWS Item **ECUC\_IpduM\_00187 :**  Name IpduMContainerRxHandleId Parent Container IpduMContainerRxPdu

Description Handle Id used by the PduR for RxIndication.

Value Configuration Class Pre-compile time X All Variants

Name IpduMContainerRxAcceptContainedPdu

Multiplicity Configuration

Multiplicity 1

Post-Build Variant Value true

Value Configuration Class

Scope / Depen-

Multiplicity 1

Default value -- Post-Build Variant Value false

Range 0 .. 65535

Scope / Dependency scope: ECU

SWS Item **ECUC\_IpduM\_00189 :**  Name IpduMContainerRxPduRef

dency

Class

78 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Description LongHeader Id which is part of the ContainerPdu when this ContainedPdu

Parent Container IpduMContainerRxPdu

Type Reference to [ Pdu ]

Multiplicity 1

No Included Containers

Post-Build Variant Value true

Scope / Dependency scope: ECU

<span id="page-77-0"></span>**10.2.19 IpduMContainedRxPdu**

Post-Build Variant Multiplicity true

Multiplicity 0..1

Default value -- Post-Build Variant Value true

Multiplicity 0..1

Scope / Dependency scope: ECU

Multiplicity Configuration

Configuration Parameters

Class

SWS Item **ECUC\_IpduM\_00174 :**  Container Name IpduMContainedRxPdu

SWS Item **ECUC\_IpduM\_00206 :**  Name IpduMContainedPduOffset Parent Container IpduMContainedRxPdu

Type EcucIntegerParamDef Range 0 .. 4294967295

SWS Item **ECUC\_IpduM\_00203 :** 

Parent Container IpduMContainedRxPdu

Type EcucIntegerParamDef Range 1 .. 4294967295

Name IpduMContainedRxPduLongHeaderId

is inside.

Description Configuration of a received contained Pdu.

Description Static offset (in bytes) of the ContainedPdu.

atp.Status=draft

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

IPDUM\_HEADERTYPE\_NONE.

have variable length.

**Tags:**

ception.

Description Reference to the Pdu which represents the container and is used for re-

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

dependency: - only valid if IpduMContainerHeaderSize is set to

- only the ContainedPdu with the highest offset within a ContainerPdu may

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

dependency: Only valid if IpduMContainerHeaderSize is set to

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

dependency: Only valid if IpduMContainerHeaderSize is set to

PDU (bit location of PDU's Update-Bit in the Container PDU).

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

dependency: - only valid if IpduMContainerHeaderSize is set to

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

IPDUM\_HEADERTYPE\_LONG

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

IPDUM\_HEADERTYPE\_SHORT

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

IPDUM\_HEADERTYPE\_NONE.

Description This value specifies where the PDU's Update-Bit is stored in the Container

Description ShortHeader Id which is part of the ContainerPdu when this ContainedPdu

79 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Default value -- Post-Build Variant Multiplicity true Post-Build Variant Value true

Scope / Dependency scope: local

Multiplicity 0..1

Default value -- Post-Build Variant Multiplicity true Post-Build Variant Value true

Multiplicity Configuration

Class

SWS Item **ECUC\_IpduM\_00202 :** 

Parent Container IpduMContainedRxPdu

Type EcucIntegerParamDef

Range 1 .. 16777215

Scope / Dependency scope: local

Multiplicity 0..1

Default value -- Post-Build Variant Value true

Scope / Dependency scope: local

SWS Item **ECUC\_IpduM\_00207 :**  Name IpduMPduUpdateBitPosition Parent Container IpduMContainedRxPdu

Type EcucIntegerParamDef Range 0 .. 4294967295

SWS Item **ECUC\_IpduM\_00173 :** 

Name IpduMContainedRxInContainerPduRef

**Tags:**

atp.Status=draft

Name IpduMContainedRxPduShortHeaderId

is inside.

Multiplicity Configuration

Class

80 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Parent Container IpduMContainedRxPdu

Multiplicity 0..1

Scope / Dependency scope: local

Multiplicity 1

No Included Containers

Post-Build Variant Value true

Scope / Dependency scope: ECU

SWS Item **ECUC\_IpduM\_00175 :**  Name IpduMContainedRxPduRef Parent Container IpduMContainedRxPdu

Type Reference to [ Pdu ]

Post-Build Variant Multiplicity true Post-Build Variant Value true

Multiplicity Configuration

Class

Description Optional reference to an IpduMContainerRxPdu this IpduMContainedRxPdu may be received in.

nedPdu=IPDUM\_ACCEPT\_ALL

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

reception indication.

Type Reference to [ IpduMContainerRxPdu ]

tainerRxPdu with IpduMContainerRxAcceptContainedPdu=IPDUM\_ACCEPT\_CONFIGURED then the IpduMContainedRxInContainerPduRef shall be defined.

nerRxPdu with IpduMContainerRxAcceptContai-

If this IpduMContainedRxPdu shall be received in exactly one IpduMCon-

If this IpduMContainedRxPdu can be received in any IpduMContai-

then the IpduMContainedRxInContainerPduRef shall NOT be defined.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Description Reference to the Pdu which represents this ContainedPdu and is used for

+destination

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

81 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

**Figure 11 Configuration Overview TxContainer**

IpduMContainerTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

IpduMConfig: EcucParamConfContainerDef

> min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

IpduMContainedPduOffset: EcucIntegerParamDef

IpduMPduUpdateBitPosition: EcucIntegerParamDef

IpduMContainerTxPduRef: EcucReferenceDef

IpduMContainerTxHandleId: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 symbolicNameValue = true IpduMContainerHeaderSize: EcucEnumerationParamDef

+parameter

+reference

+parameter

+parameter

+subContainer

+destination

+parameter

+parameter

IpduMContainerTxTriggerMode: EcucEnumerationParamDef

IpduMUnusedAreasDefault: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

IpduMContainerTxSendTimeout: EcucFloatParamDef

> IpduMContainedTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

IPDUM\_HEADERTYPE\_LONG: EcucEnumerationLiteralDef IPDUM\_HEADERTYPE\_SHORT:

+literal +literal

+parameter

+literal

+literal

+literal

IPDUM\_HEADERTYPE\_NONE: EcucEnumerationLiteralDef

> IPDUM\_DIRECT: EcucEnumerationLiteralDef IPDUM\_TRIGGERTRANSMIT: EcucEnumerationLiteralDef

IpduMContainedTxInContainerPduRef: EcucReferenceDef

IpduMContainedTxPduRef: EcucReferenceDef IpduMContainedTxPduHandleId: EcucIntegerParamDef

IpduMContainedTxPduSendTimeout: EcucFloatParamDef

+parameter

+literal

+literal

IpduMContainedTxPduTrigger: EcucEnumerationParamDef

IpduMContainedTxPduCollectionSemantics: EcucEnumerationParamDef

> IpduMContainedTxPduPriority: EcucIntegerParamDef

min = 0 max = 255 defaultValue = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 symbolicNameValue = true IpduMContainedPduHeaderId: EcucIntegerParamDef

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

+reference

+parameter

EcucEnumerationLiteralDef IpduMContainerTxSizeThreshold:

+parameter

+parameter

IpduMContainerTxFirstContainedPduTrigger: EcucBooleanParamDef

EcucIntegerParamDef

IpduMContainerQueueSize: EcucIntegerParamDef min = 1 max = 255 defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1

> IpduMContainedTxPduConfirmation: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

+destination

PduLength: EcucIntegerParamDef min = 0 max = 4294967295

+parameter

IPDUM\_TRIGGER\_NEVER: EcucEnumerationLiteralDef IPDUM\_TRIGGER\_ALWAYS: EcucEnumerationLiteralDef

+literal

+literal

IPDUM\_COLLECT\_QUEUED: EcucEnumerationLiteralDef IPDUM\_COLLECT\_LAST\_IS\_BEST: EcucEnumerationLiteralDef

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

> \* Header Id 32 bit \* Dlc 32 bit

atp.Status=draft

\* Header Id 24 bit

**Tags:**

\* Dlc 8 bit

82 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

<span id="page-81-0"></span>**10.2.20 IpduMContainerTxPdu**

SWS Item **ECUC\_IpduM\_00183 :**  Name IpduMContainerHeaderSize Parent Container IpduMContainerTxPdu

Type EcucEnumerationParamDef

scope: local

SWS Item **ECUC\_IpduM\_00185 :**  Name IpduMContainerQueueSize Parent Container IpduMContainerTxPdu

Type EcucIntegerParamDef

Multiplicity 0..1

Multiplicity Configuration

Range 1 .. 255 Default value 1 Post-Build Variant Multiplicity true Post-Build Variant Value true

Scope / Dependency scope: local

SWS Item **ECUC\_IpduM\_00199 :** 

Post-Build Variant Multiplicity true

Multiplicity Configuration

Configuration Parameters

Multiplicity 1

Post-Build Variant Value true

Value Configurati-

Scope / Depen-

on Class

dency

Class

Class

SWS Item **ECUC\_IpduM\_00192 :**  Container Name IpduMContainerTxPdu

Description Configuration of a transmitted container Pdu.

Description Defines the layout of the header information (header id and length).

Range IPDUM\_HEADERTYPE\_LONG Header size is 64 bit:

Description Defines a local queue for handling of each ContainerPdu.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

IPDUM\_HEADERTYPE\_NONE Static Container Layout

IPDUM\_HEADERTYPE\_SHORT Header size is 32 bit:

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Defined in number of instances of this ContainerPdu.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

83 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Name IpduMContainerTxFirstContainedPduTrigger

the ContainerPdu.

Value Configuration Class Pre-compile time X All Variants

Defined in seconds.

Description Defines if the transmission of this IpduMContainerTxPdu shall be reques-

Description Handle Id used by the PduR for TxConfirmation and for TriggerTransmit of

Pre-compile time X All Variants

Description When this timeout expires the ContainerPdu is triggered for sending. The

respective timer is started when the first Pdu is put into the ContainerPdu.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Type EcucIntegerParamDef (Symbolic Name generated for this parameter)

Link time -- Post-build time --

Link time -- Post-build time --

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

ted right after the first IpduMContainedTxPdu was put into it.

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Parent Container IpduMContainerTxPdu

Type EcucBooleanParamDef

SWS Item **ECUC\_IpduM\_00191 :**  Name IpduMContainerTxHandleId Parent Container IpduMContainerTxPdu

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

Scope / Dependency scope: local

SWS Item **ECUC\_IpduM\_00195 :** 

Parent Container IpduMContainerTxPdu

Name IpduMContainerTxSizeThreshold

Name IpduMContainerTxSendTimeout

Scope / Dependency scope: local

when this ContainerPdu is triggered.

IpduM and fetched via trigger trans-

84 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

dependency: Only valid if IpduMContainerHeaderSize is set to

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Description IpduM fills not updated areas of the Container PDU with this byte-pattern.

Description Defines the size threshold in bytes which, when exceeded, triggers the

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Description Defines whether this ContainerPdu is fetched via trigger transmit.

Range IPDUM\_DIRECT The IpduM sends this ContainerPdu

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

Scope / Dependency scope: ECU

**Tags:**

atp.Status=draft

Multiplicity Configuration

Multiplicity 1

Post-Build Variant Value true

Value Configurati-

Scope / Depen-

on Class

dency

Class

Type EcucIntegerParamDef Range 0 .. 4294967295

parameter of Pdu object) has not been reached yet.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

dependency: only valid if IpduMContainerHeaderSize is set to IPDUM\_HEADERTYPE\_SHORT or IPDUM\_HEADERTYPE\_LONG

IPDUM\_TRIGGERTRANSMIT This ContainerPdu is stored in the

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

mit.

sending of the ContainerPdu although the maxium Pdu size (PduLength

IPDUM\_HEADERTYPE\_NONE / should be aligned to bus-specific padding

value if available.

transmission.

Description Reference to the Pdu which represents the container and is used for

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

dependency: only valid if IpduMContainerHeaderSize is set to IPDUM\_HEADERTYPE\_SHORT or IPDUM\_HEADERTYPE\_LONG.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

SWS Item **ECUC\_IpduM\_00193 :**  Name IpduMContainerTxPduRef Parent Container IpduMContainerTxPdu

Type Reference to [ Pdu ]

Multiplicity 1

No Included Containers

Post-Build Variant Value true

Scope / Dependency scope: ECU

<span id="page-84-0"></span>**10.2.21 IpduMContainedTxPdu**

Post-Build Variant Multiplicity true

Multiplicity 0..1

Default value -- Post-Build Variant Value true

Scope / Dependency scope: local

Multiplicity Configuration

Configuration Parameters

Class

SWS Item **ECUC\_IpduM\_00177 :**  Container Name IpduMContainedTxPdu

SWS Item **ECUC\_IpduM\_00172 :**  Name IpduMContainedPduHeaderId Parent Container IpduMContainedTxPdu

Type EcucIntegerParamDef Range 1 .. 4294967295

SWS Item **ECUC\_IpduM\_00206 :**  Name IpduMContainedPduOffset Parent Container IpduMContainedTxPdu

Description Static offset (in bytes) of the ContainedPdu.

atp.Status=draft

**Tags:**

inside.

Description Configuration of a sender ContainedPdu.

85 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Description Header Id which is part of the ContainerPdu when this ContainedPdu is

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

> be fetched via TriggerTransmit just before the transmission executes.

instantly be stored to the IpduMContainerTxPdu in the context of the

Transmit API.

86 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Pre-compile time X All Variants

Link time -- Post-build time --

Link time -- Post-build time --

Value Configuration Class Pre-compile time X All Variants

Description This Parameter determines whether for this contained I-PDU a TxConfir-

Multiplicity 0..1

Default value -- Post-Build Variant Value true

Scope / Dependency scope: ECU

SWS Item **ECUC\_IpduM\_00198 :** 

Parent Container IpduMContainedTxPdu

Type EcucEnumerationParamDef

scope: local

SWS Item **ECUC\_IpduM\_00178 :** 

Parent Container IpduMContainedTxPdu

Type EcucBooleanParamDef

Multiplicity 0..1

Default value false Post-Build Variant Multiplicity false Post-Build Variant Value false

Scope / Dependency scope: local

Multiplicity Configuration

Name IpduMContainedTxPduConfirmation

Multiplicity 1

Post-Build Variant Value true

Value Configuration Class

Scope / Depen-

dency

Class

Name IpduMContainedTxPduCollectionSemantics

<span id="page-85-0"></span>queued semantics.

Type EcucIntegerParamDef Range 0 .. 4294967295

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

IPDUM\_HEADERTYPE\_NONE.

Description Defines whether this IpduMContainedTxPdu shall be collected using a last-is-best or

Range IPDUM\_COLLECT\_LAST\_IS\_BEST The IpduMContainedTxPdu data will

have variable length.

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

dependency: - only valid if IpduMContainerHeaderSize is set to

IPDUM\_COLLECT\_QUEUED The IpduMContainedTxPdu data will

mation shall be provided. If set to TRUE a TxConfirmation is issued. It is not used when an I-PDU is requested using the trigger transmit API.

If this Parameter is omitted, the default value shall be used.

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

- only the ContainedPdu with the highest offset within a ContainerPdu may

87 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

SWS Item **ECUC\_IpduM\_00179 :** 

Parent Container IpduMContainedTxPdu

Multiplicity 1

Default value -- Post-Build Variant Value false

Multiplicity 0..1

Multiplicity Configuration

Class

Range 0 .. 255 Default value 255 Post-Build Variant Multiplicity true Post-Build Variant Value true

Scope / Dependency scope: local

Multiplicity 0..1

Default value -- Post-Build Variant Multiplicity true Post-Build Variant Value true

Multiplicity Configuration

Class

SWS Item **ECUC\_IpduM\_00181 :** 

Parent Container IpduMContainedTxPdu

Type EcucFloatParamDef

Range [0 .. 65.535]

Scope / Dependency scope: local

Name IpduMContainedTxPduSendTimeout

nerPdu.

Defined in seconds.

Range 0 .. 65535

Scope / Dependency scope: ECU

SWS Item **ECUC\_IpduM\_00210 :**  Name IpduMContainedTxPduPriority

Parent Container IpduMContainedTxPdu

Type EcucIntegerParamDef

Name IpduMContainedTxPduHandleId

Description Handle Id of the ContainedPdu.

Value Configuration Class Pre-compile time X All Variants

Type EcucIntegerParamDef (Symbolic Name generated for this parameter)

Description Defines a priority of a ContainedTxPdu. 255 represents the lowest priority

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

IpduMContainedTxPduPriorityHandling is set to TRUE.

Description Defines a ContainedPdu specific sender timeout which can reduce the

dependency: The IpduMContainedTxPduPriority shall only be considered if

ContainerPdu timer when this ContainedPdu is put inside the Contai-

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

and 0 represent the highest priority.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Link time -- Post-build time --

of the ContainerPdu.

sending of the ContainerPdu (other trigger criteria might still trigger sending of the ContainerPdu).

88 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Description Reference to the container Pdu which this contained Pdu shall be collected

SWS Item **ECUC\_IpduM\_00182 :**  Name IpduMContainedTxPduTrigger

Parent Container IpduMContainedTxPdu

Type EcucEnumerationParamDef

scope: local

SWS Item **ECUC\_IpduM\_00207 :**  Name IpduMPduUpdateBitPosition Parent Container IpduMContainedTxPdu

Type EcucIntegerParamDef Range 0 .. 4294967295

SWS Item **ECUC\_IpduM\_00176 :** 

Parent Container IpduMContainedTxPdu

SWS Item **ECUC\_IpduM\_00180 :**  Name IpduMContainedTxPduRef

Name IpduMContainedTxInContainerPduRef

Type Reference to [ IpduMContainerTxPdu ]

in.

Multiplicity 0..1

Default value -- Post-Build Variant Value true

Multiplicity 1

Post-Build Variant Value true

Scope / Dependency scope: local

Scope / Dependency scope: local

**Tags:**

atp.Status=draft

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

IPDUM\_HEADERTYPE\_NONE.

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

Multiplicity 1

Post-Build Variant Value true

Value Configurati-

Scope / Depen-

on Class

dency

Description Defines whether this Pdu triggers the sending of the ContainerPdu.

Range IPDUM\_TRIGGER\_ALWAYS This Pdu directly triggers the sending

Description This value specifies where the PDU's Update-Bit is stored in the Container

IPDUM\_TRIGGER\_NEVER This Pdu does not triggers the

Pre-compile time X VARIANT-PRE-COMPILE Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

PDU (bit location of PDU's Update-Bit in the Container PDU).

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

dependency: - only valid if IpduMContainerHeaderSize is set to

89 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

Parent Container IpduMContainedTxPdu

Type Reference to [ Pdu ]

Multiplicity 1

No Included Containers

Description

Configuration Parameters

Multiplicity 1

Default value -- Post-Build Variant Value false

No Included Containers

Scope / Dependency scope: local

Post-Build Variant Value true

Scope / Dependency scope: ECU

<span id="page-88-0"></span>**10.3Published Information**

**10.3.1 IpduMPublishedInformation**

SWS Item **ECUC\_IpduM\_00141 :**  Container Name IpduMPublishedInformation

SWS Item **ECUC\_IpduM\_00142 :**  Name IpduMRxDirectComInvocation Parent Container IpduMPublishedInformation

Type EcucBooleanParamDef

tion.

transmission.

Description Reference to the Pdu which represents this ContainedPdu and is used for

Link time X VARIANT-LINK-TIME Post-build time X VARIANT-POST-BUILD

Value Configuration Class Pre-compile time X VARIANT-PRE-COMPILE

<span id="page-88-1"></span>For details refer to the Chapter 10.3 Published Information in SWS\_BSWGeneral.

Description If set to TRUE the COM invocation optimization as defined in

IPDUM140 is implemented.

Value Configuration Class Published Information X All Variants

Additional published parameters not covered by

CommonPublishedInformation container. Note that these parameters do not have any configuration class setting, since they are published informa-

90 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

**[SWS\_IpduM\_00011]** ⌈The number of values used of the selector field, i.e. values used to distinguish between different I-PDU layouts, does not have to be the whole

**Example:** The size of a selector field with 3 bits leads to 2³ possible selector field values; it shall be allowed to use only an arbitrary subset of these values. The used

**[SWS\_IpduM\_00224]** ⌈All static and dynamic parts shall be configured to allocate exactly the same bits in the multiplexed and the de-multiplexed I-PDUs.⌋

The above requirement assures that the IpduM does not need to shift or swap any bits or bytes but is able to construct the (de-) multiplexed I-PDUs by masking and copying operations. The IpduM handles all segments as opaque data and performs

**[SWS\_IpduM\_00219]** ⌈IpduM shall reject configurations in which the transmit properties (see [ECUC\\_IpduM\\_00198:](#page-85-0) IpduMContainedTxPduCollectionSemantics) of the contained I-PDUs which are assigned to a specific Container PDU are mixed. A Container PDU shall contain either solely I-PDUs with IPDUM\_COLLECT\_- LAST\_IS\_BEST or solely I-PDUs with IPDUM\_COLLECT\_QUEUED semantic.⌋

Container PDUs that have only I-PDUs assigned with IPDUM\_COLLECT\_LAST\_-

<span id="page-89-4"></span>**[SWS\_IpduM\_00230]** ⌈IpduM shall reject configurations in which contained I-PDU supporting MetaData have a different MetaDataType from the MetaDataType of the

The above requirement implies that multiple contained I-PDUs supporting MetaData

**DRAFT: [SWS\_IpduM\_00238]** ⌈For a Container PDU with IpduMContainerHeader-Size set to IPDUM\_HEADERTYPE\_NONE, all contained I-PDUs shall have IpduMContainedTxPduCollectionSemantics set to IPDUM\_COLLECT\_-

assigned to the same Container PDU have the same MetaDataType.

<span id="page-89-0"></span>**10.4Configuration Rules**

<span id="page-89-2"></span>subset needs no to be contiguous.

range of possible values.⌋ (SRS\_IpduM\_02803)

**10.4.2 Placement of static and dynamic parts**

<span id="page-89-3"></span>no endianness or sign conversion of the copied data.

IS\_BEST semantic to can be realized buffer efficiently.

LAST\_IS\_BEST.⌋ (SRS\_IpduM\_02825)

(SRS\_IpduM\_02816, SRS\_IpduM\_02817)

**10.4.3 Multiple PDU to Container Mapping**

(SRS\_IpduM\_02821)

Container PDU.⌋ (SRS\_IpduM\_02820)

<span id="page-89-1"></span>**10.4.1 Selector Field**

91 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

**DRAFT: [SWS\_IpduM\_00241]** ⌈For a Container PDU with IpduMContainerHeader-Size set to IPDUM\_HEADERTYPE\_NONE, all contained I-PDUs shall have a config-

**DRAFT: [SWS\_IpduM\_00242]** ⌈For a Container PDU with IpduMContainerHeader-Size set to IPDUM\_HEADERTYPE\_NONE and IpduMUnusedAreasDefault not set, all contained I-PDUs shall have a configured IpduMPduUpdateBitPosition.⌋

**DRAFT: [SWS\_IpduM\_00240]** ⌈Contained I-PDUs with a configured IpduMPduUpdateBitPosition shall only be assigned to Container PDUs with IpduMContain-

**DRAFT: [SWS\_IpduM\_00246]** ⌈Only the last contained IPdu (according to IpduMContainedPduOffset) of a ContainerIPdu with static container layout (i.e. IpduMContainerHeaderSize set to *IPDUM\_HEADERTYPE\_NONE*) may be a dynamic length PDU (i.e, a PDU that at runtime may exhibit a length different from the one statically configured via Pdu.length of the respective Pdu). All other contained PDUs of a ContainerIPdu with static container layout have to be static length PDUs.⌋

This constraint is in line with similar constraints in Com (SWS\_Com\_00754 and

**DRAFT: [SWS\_IpduM\_00245]** ⌈All IpduMPduUpdateBitPositions shall be configured

**[SWS\_IpduM\_00248]** ⌈ All contained I-Pdus with Collection Semantic IPDUM\_COLLECT\_LAST\_IS\_BEST and IpduMContainedTxPduPriorityHandling is set to TRUE, shall have an IpduMContainedTxPduPriority. If the IpduMContainedTxPduPriority is not configured, the IpduMContainedTxPduPriority shall be set

<span id="page-90-0"></span>to their own not otherwise occupied bit position.⌋ (SRS\_IpduM\_02825)

to default value 255 (lowest available priority).⌋ (SRS\_IpduM\_02823)

erHeaderSize set to IPDUM\_HEADERTYPE\_NONE.⌋ (SRS\_IpduM\_02825)

ured IpduMContainedTxPduOffset.⌋ (SRS\_IpduM\_02825)

SWS\_Com\_00755) and in the FrIf (SWS\_FrIf\_05092).

(SRS\_IpduM\_02825)

(SRS\_IpduM\_02825)

**10.4.4 Priority**

92 of 92 Document ID 182: AUTOSAR\_SWS\_IPDUMultiplexer AUTOSAR confidential

<span id="page-91-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00325, SRS\_BSW\_00314, SRS\_BSW\_00377)

**[SWS\_IpduM\_00999]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00171, SRS\_BSW\_00375, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00427, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00386, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00164,