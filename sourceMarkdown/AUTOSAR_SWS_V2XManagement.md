**Document Title** Specification of Vehicle-2-X

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

**Document Identification No** 796

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

Management

**Document Change History**

Header file clean-up

Editorial changes

Editorial changes

Initial Release

names

Fixed position and time parameter

1 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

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

2 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

10.1.2 V2xM [.................................................................................................](#page-55-3) 56 10.1.3 [V2xMConfig.......................................................................................](#page-55-4) 56 10.1.4 V2xMSecurityConfig [..........................................................................](#page-56-0) 57 10.1.5 [V2xMGeneral.....................................................................................](#page-57-0) 58

11 Not applicable requirements [..........................................................................](#page-60-0) 61

5 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

**Crypto Services**

Crypto Service Manager

**Crypto Drivers**

Crypto Driver

Crypto Interface

**Crypto Hardware Abstraction**

<span id="page-5-0"></span>**1 Introduction and functional overview**

of V2X protocol stack entities.

**1.1 Architectural overview**

below.

NvM

**System Services**

This document specifies the functionality, API and the configuration of the AUTOSAR

Management module together with the Vehicle-2-X Facilities (V2xFac), Vehicle-2-X Basic Transport Protocol (V2xBtp), the Vehicle-2-X GeoNetworking (V2xGn) and the communication driver layer forms the V2X stack within the AUTOSAR architecture.

V2xM is designed to be hardware independent. It controls and supports the services

The position of the V2xM module within the Layered Software Architecture is shown

Basic Software module Vehicle-2-X Management (V2xM). The Vehicle-2-X

<span id="page-5-1"></span>Note that figures in this document are not regarded as requirements.

**Wireless Comm. Drivers**

V2X GeoNetwork

V2X Basic TP

WEth

<span id="page-5-2"></span>Figure 1-1 – AUTOSAR BSW architecture - V2xM scope

**1.2 Functional overview**

**Wireless Comm. HW Abstraction**

WEthTrcv

**Off-board Communication Services**

**AUTOSAR Runtime Environment (RTE)**

**Application Layer**

V2X Facilities

6 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

The V2xM module manages the operation of the V2X protocol stack. It does support the V2X protocol stack modules with a number of services and furthermore provide

**Communication HW Abstraction**

> Ethernet Interface

V2X Management

some Application interfaces to let applications control the V2X-Stack within the

Within the AUTOSAR architecture, the POTI service is a V2X Application within the Application layer. The V2xM module takes positional information from the POTI

A V2X Station has one identity that is used by every V2X module, that uses identity in its header information. For security and privacy reasons, the identity changes over time and travel distance. All modules that are using the identity shall be notified.

V2xM provides standardized security services to the V2X-Stack according to ETSI specification, this includes signing and verification of messages as described in [\[7\].](#page-8-3)

V2xM provides congestion control services for the V2X Stack, to provide the current

<span id="page-6-3"></span>The APIs shall be implemented using CSM services provided by AUTOSAR.

<span id="page-6-0"></span>limited range that the ETSI/C2C-CC Requirements left for applications..

<span id="page-6-1"></span>service and makes is available to the V2xFac and V2xGn modules [\[6\].](#page-8-2)

**1.2.1 Position and Time management (POTI)**

**1.2.4 Decentralized Congestion Control (DCC)**

V2X radio congestion state for a specific channel.

**1.2.2 Identity**

<span id="page-6-2"></span>**1.2.3 Security**

7 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*Description:*

API Application Programming Interface

CAM Cooperative Awareness Message DCC Decentralized Congestion Control

EcuM Electronic Control Unit Manager ITS Intelligent Transport System

POTI Position and Time management

DENM Decentralized Environmental Notification Messages

DEM Diagnostic Event Manager

BTP Basic Transport Protocol

LTC Long Term Certificate

VOD Verification on Demand

DET Default Error Tracer

BSW Basic Software

*Abbreviation / Acronym:*

8 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

<span id="page-8-0"></span>**3 Related documentation**

[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

ETSI EN 302 665 V1.1.1 (2010-09)

<span id="page-8-5"></span>[8] Specification of Default Error Tracer

<span id="page-8-6"></span>[9] Specification of ECU State Manager

AUTOSAR\_SWS\_ V2XFacilities.pdf

[12] Specification of Ethernet Interface

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_SWS\_ECUStateManager.pdf

[10] Specification of Module Vehicle-2-X Facilities

AUTOSAR\_SWS\_ V2XBasicTransport.pdf

AUTOSAR\_SWS\_EthernetInterface.pdf

[13] Specification of Crypto Service Manager

[15] Specification of Vehicle-2-X Facilities AUTOSAR\_SWS\_V2XFacilities.pdf

AUTOSAR\_SWS\_CryptoServiceManager.pdf

[14] Specification of Vehicle-2-X Geo Networking AUTOSAR\_SWS\_V2XGeoNetworking.pdf

[11] Specification of Module Vehicle-2-X Basic Transport

AUTOSAR\_TR\_Glossary

ETSI TS 102 890-3

ETSI TS 102 723-8

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] AUTOSAR General Requirements on Basic Software Modules

<span id="page-8-4"></span>[3] AUTOSAR General Specification for Basic Software Modules

[5] Intelligent Transport Systems (ITS); Communications Architecture

<span id="page-8-3"></span>[7] Intelligent Transport Systems (ITS); OSI cross-layer topics; Part 8: Interface

<span id="page-8-2"></span>[6] Intelligent Transport System (ITS); Facilities layer function;

between security entity and network and transport layer

Part 3: Position and time facility specification"

<span id="page-8-1"></span>**3.1 Input documents** 

[4] Glossary

9 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

[16] Specification of Vehicle-2-X Basic Transport AUTOSAR\_SWS\_V2XBasicTransport.pdf

<span id="page-9-2"></span>[17] Specification of Module NVRAM Manager AUTOSAR\_SWS\_ NVRAMManager.pdf

[18] IEC 7498-1 The Basic Model, IEC Norm, 1994

C2CCC\_RS\_2037\_BSP\_Requirements.docx

<span id="page-9-0"></span>**3.2 Related standards and norms**

<span id="page-9-3"></span>[19] ETSI TS 103 097 V1.2.1 (2015-06)

<span id="page-9-5"></span>[21] ETSI TS 102 894-2 V1.2.1 (2014-09)

<span id="page-9-6"></span>[22] ETSI EN 302 637-2 V1.3.2 (2014-11)

[24] ETSI EN 302 663 – V1.2.1 (2013-07)

<span id="page-9-4"></span><span id="page-9-1"></span>[25] ETSI TS 102 723-8 V1.1.1 (2016-04)

**3.3 Related specification**

[\[3\]](#page-8-4) which is also valid for V2xM.

required specification for V2xM.

[23] ETSI EN 302 636-4-1 V1.2.1 (2014-07)

<span id="page-9-7"></span>[20] C2C-CC BSP Requirement

10 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

Thus, the specification SWS BSW General [\[3\]](#page-8-4) shall be considered as additional and

<span id="page-10-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

This specification is applicable to all car domains.

<span id="page-10-1"></span>**4.1 Limitations**

<span id="page-10-2"></span>No limitations.

11 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

<span id="page-11-0"></span>**5 Dependencies to other modules**

**5.1 AUTOSAR DET (Default Error Tracer)**

**5.2 AUTOSAR EcuM (Ecu State Manager)**

**5.3 AUTOSAR CSM (Cryptographic Service Manager)**

<span id="page-11-3"></span>The EcuM [\[9\]](#page-8-6) initializes the V2xM module.

**5.4 AUTOSAR NvM (NVRAMManager)**

**5.5 AUTOSAR Math libraries (Mfl, Efx)**

**5.6 File structure**

<span id="page-11-7"></span>**5.6.1 Code file structure**

<span id="page-11-5"></span>(startup-time of the v2x stack) is stored and loaded by NvM.

<span id="page-11-6"></span>For mathematical calculations, the Mfl or the Efx library is needed.

<span id="page-11-2"></span>function of the DET Module, [\[8\].](#page-8-5)

<span id="page-11-1"></span>modules use.

<span id="page-11-4"></span>used.

This section describes the relations of the V2xM module to other modules within the AUTOSAR basic software architecture. It outlines the modules that are required or optional for the realization of the V2xM module and the V2xM services that these

In development mode, the V2xM module reports errors through the Det\_ReportError

The CSM module is used for cryptographic calculations, needed by the V2X-Stack to secure packets. Therefore, sign and verify and other services of the CSM are being

The NvM [\[17\]](#page-9-2) is used by V2xM to load certificates used for pseudonyms, signature generation and verification of V2X messages. Furthermore, the last ignition-time

12 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

For details refer to the chapter 5.1.6 "Code file structure" in *SWS\_BSWGeneral* [\[3\].](#page-8-4)

SWS\_V2xM\_00191

SWS\_V2xM\_00118

SWS\_V2xM\_00163

SWS\_V2xM\_20173

SWS\_V2xM\_20410

SWS\_V2xM\_00095

SWS\_V2xM\_00126

SWS\_V2xM\_20239

SWS\_V2xM\_00113

SWS\_V2xM\_20177, SWS\_V2xM\_20179, SWS\_V2xM\_20182, SWS\_V2xM\_20183, SWS\_V2xM\_20191, SWS\_V2xM\_20192, SWS\_V2xM\_20402, SWS\_V2xM\_20409

SWS\_V2xM\_00130, SWS\_V2xM\_20170,

SWS\_V2xM\_20173, SWS\_V2xM\_20180, SWS\_V2xM\_20403, SWS\_V2xM\_20411

SWS\_V2xM\_00005, SWS\_V2xM\_00099

SWS\_V2xM\_00176, SWS\_V2xM\_00177

<span id="page-12-0"></span>**6 Requirements traceability**

C2C-CC Basic System Profile

SRS\_BSW\_00345 BSW Modules shall support pre-

parameter

SRS\_BSW\_00457 Callback functions of Application

SRS\_V2X\_00010 The implementation of the V2X

requirements

signature

SRS\_V2X\_00163 The ''verification'' of a message shall

SRS\_V2X\_00174 The V2X system shall support key

signing requests

SRS\_V2X\_00190 The V2X system shall handle vehicle

SRS\_V2X\_00193 The V2X system shall use ITS time as time base

SRS\_V2X\_00239 The V2X DCC mechanism shall be configurable

geographical areas

SRS\_V2X\_00279 The V2X system shall support

SRS\_V2X\_00280 The V2X system shall use high-

SRS\_V2X\_00176 The V2X system shall change pseudonyms

SRS\_V2X\_00184 The V2X system shall allow

change

compile configuration

configuration structure as single

software components shall be invoked by the Basis SW

system shall follow additional guidance given by C2C-CC

comprise at least cryptographic verification of the message's

origin authentication for the new (long-term or pseudonym) public keys that are provided in certificate

applications to block the pseudonym

circular, rectangular and ellipsoidal

accuracy methods to calculate the distance between two coordinates

states in a consistent manner

SRS\_BSW\_00414 Init functions shall have a pointer to a

requirement has its origin:

and not inherited.

Requirement IDs within this document have an encoding to state where each

**Requirement Description Satisfied by**

- SWS items starting with a leading 0 (SWS\_V2xM\_0xxxx) are module specific

- SWS items starting with a leading 2 (SWS\_V2xM\_2xxxx) are inherited from

**Note:**

13 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

SWS\_V2xM\_20240

SWS\_V2xM\_00135

SWS\_V2xM\_00095

SWS\_V2xM\_00095

SWS\_V2xM\_20293

SWS\_V2xM\_00188, SWS\_V2xM\_00189, SWS\_V2xM\_20238, SWS\_V2xM\_20239,

SWS\_V2xM\_00038, SWS\_V2xM\_00074,

SWS\_V2xM\_00074, SWS\_V2xM\_00135

SRS\_V2X\_00322 The V2X system shall provide

of the shared media

SRS\_V2X\_00406 The end-to-end security envelope

message type

SRS\_V2X\_00407 The signature in the end-to-end

SRS\_V2X\_00412 The V2X system shall inform the

SRS\_V2X\_00413 The V2X system shall inform the

SRS\_V2X\_00711 The V2X system's CA basic service

services to avoid channel congestion

SRS\_V2X\_00401 - SWS\_V2xM\_00035

shall be generated depending on the

security envelope shall be generated using a private key corresponding to

a valid authorization ticket (pseudonym certificate)

pseudonym certificates

Long Term Certificates

shall be compliant to ETSI Specification of Cooperative Awareness Basic Service

driver about the expiration of the

driver about the expiration of the

14 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

<span id="page-14-0"></span>**7 Functional specification**

the internal states of the V2xM module.

respective configured EthIfController V2xMEthIfCtrlRef.

The function V2xM\_Init (refer to chapter 8.3.1) of the V2xM shall initialize

The function V2xM\_Init of the V2xM shall initialize the underlying MCAL/ECUAL modules WEth and WEthTrcv with a call to EthIf\_SetControllerMode with the

The Ethernet State Manager (EthSm) shall not be involved in the startup of the

Note: See [Figure 9-5](#page-54-0) for the initialization of the wireless communication stack

The Wireless Communication is active until the ECU hardware is being shut down or

reset. There are no means to stop the Vehicle-2-X wireless communication in

The V2xM module shall implement the identity management, also known as the

The V2xM module shall change all addresses and identifiers of other layers transmitted over the wireless communication media (such as StationId in

a consistent value is used in each layer of the V2X Stack.

pseudonym. Specific V2X modules shall be notified with the current identity to ensure

<span id="page-14-1"></span>**7.1 Startup behavior**

**[SWS\_V2xM\_00001]** ⌈

**[SWS\_V2xM\_00196]** ⌈

**[SWS\_V2xM\_00197]** ⌈

<span id="page-14-2"></span>MCAL/ECUAL modules.

**[SWS\_V2xM\_00198]** ⌈

**[SWS\_V2xM\_00004]** ⌈

**[SWS\_V2xM\_20182]** ⌈

user. ⌋ (SRS\_V2X\_00010)

advance.

<span id="page-14-3"></span>⌋ ()

⌋ ( )

wireless communication stack.

**7.2 Shutdown behavior**

**7.3 Identity management**

⌋ ()

⌋ ()

⌋ ()

15 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

CAM/DENM, GeoNetworking Source Address, MAC Source Address) when the used pseudonym changes. Those changes are necessary to ensure the privacy of the

Note: In V2xFac, the identity is represented in the Station Id, in V2xGn the identity is represented in the GeoNetworking address, in the Wireless Ethernet Driver the

All identifiers according to **[SWS\_V2xM\_20182]** (MAC Source Address, StationId in CAM/DENM, GN Source Address) shall be derived from the pseudonym ID. The required number of least significant bytes of the pseudonym ID shall be used as

The V2xM module shall provide a mechanism to permit V2X modules to inhibit the identity change for a duration of maximum 15 minutes (e.g. during DENM event) via

The V2xM shall not inhibit an identity change when the pseudonym identity expires (i.e. when the certificate that provides the current pseudonym expires within the period where the identity change inhibit was requested). ⌋ (SRS\_V2X\_00184)

The function V2xM\_Init shall initialize the identity management and provide an initial

The V2xM identity management shall initiate a change of identity at minimum of 10

V2xM shall use the pseudonym validity periods as defined by the Pseudonym CA in

messages, it shall stop transmitting messages that use the security profiles specified

In case that an V2xM module has no valid pseudonym certificates for signing

The V2xM\_MainFunction shall be used to initiate a change of the identity. ⌋ ( )

Note: The V2xM\_MainFunction can also be used for software implementation

minutes and a maximum of 30 minutes randomly. ⌋ (SRS\_V2X\_00176)

conformance to the rules of the Root CA. ⌋ (SRS\_V2X\_00174)

in [\[19\],](#page-9-3) clause 7.1, clause 7.2, and clause 7.3. ⌋ (SRS\_V2X\_00174)

identity is represented in the MAC address.

respective identifier. ⌋ (SRS\_V2X\_00010)

an API call to V2xM\_LockPseudonymChange.

identity to the V2X protocol stack modules. ⌋ ( )

**[SWS\_V2xM\_20183]** ⌈

**[SWS\_V2xM\_00005]** ⌈

⌋ (SRS\_V2X\_00184)

**[SWS\_V2xM\_00099]** ⌈

**[SWS\_V2xM\_00006]** ⌈

**[SWS\_V2xM\_20410]** ⌈

**[SWS\_V2xM\_20180]** ⌈

**[SWS\_V2xM\_20411]** ⌈

**[SWS\_V2xM\_00008]** ⌈

**[SWS\_V2xM\_00100]** ⌈

specific execution of cyclic tasks.

16 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

The V2xM shall initiate a change of the pseudonym within two phases. A first prepare

phase and a second commit or abort phase. The second phase depends on the result of all called modules within the first phase. If the first phase was successful,

the commit phase shall be initiated, if the first phase was unsuccessful, the abort

In the prepare phase, the desired API <Module>\_PreparePseudonymChange() shall

In the commit phase, the desired API <Module>\_CommitPseudonymChange() shall

In the abort phase, the desired API <Module>\_AbortPseudonymChange() shall be

The modules that shall be notified with the two phase pseudonym change by V2xM

The EthernetInterface and the Wireless Ethernet Driver do not support a two phase id change. Within the commit phase of the two phase pseudonym change, the API EthIf\_SetPhysAddr shall be called to initiate the pseudonym change within the

The maximum amount of pseudonyms per week shall be 20. ⌋ (SRS\_V2X\_00174)

NOTE: In case of 20 pseudonyms: For each year about 1040 pseudonyms are necessary. Within the overlapping phase, the number of valid pseudonyms could be

The pseudonym used by the V2xM module shall change every time when the

10 minutes, the pseudonym shall not be changed. ⌋ (SRS\_V2X\_00010)

vehicle's ignition is switched on except if the system gets restarted within a period of

The pseudonym change after turning on ignition shall be performed within a grace

Pseudonyms may be reused within their validity period. ⌋ (SRS\_V2X\_00010)

The pseudonym validity periods shall not be longer than one week + overlapping

phase shall be initiated. ⌋ ( )

**[SWS\_V2xM\_00101]** ⌈

**[SWS\_V2xM\_00102]** ⌈

**[SWS\_V2xM\_00103]** ⌈

**[SWS\_V2xM\_00104]** ⌈

**[SWS\_V2xM\_00105]** ⌈

**[SWS\_V2xM\_20403]** ⌈

**[SWS\_V2xM\_20177]** ⌈

**[SWS\_V2xM\_20409]** ⌈

**[SWS\_V2xM\_20179]** ⌈

**[SWS\_V2xM\_20402]** ⌈

period. ⌋ (SRS\_V2X\_00010)

period of 1 minute. ⌋ (SRS\_V2X\_00010)

up to 40.

are V2xGn and V2xFac. ⌋ ( )

Wireless Ethernet Driver. ⌋ ( )

be called. ⌋ ( )

be called. ⌋ ( )

called. ⌋ ( )

17 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

<span id="page-17-0"></span>**7.4 Security**

⌋ ( )

**[SWS\_V2xM\_00009]** ⌈

**[SWS\_V2xM\_00175]** ⌈

**[SWS\_V2xM\_20170]** ⌈

[\[19\].](#page-9-3) ⌋ (SRS\_V2X\_00163)

**[SWS\_V2xM\_20173]** ⌈

**[SWS\_V2xM\_00135]** ⌈

**[SWS\_V2xM\_00136]** ⌈

**[SWS\_V2xM\_00130]** ⌈

**7.5 Position and Time**

**[SWS\_V2xM\_20191]** ⌈

**[SWS\_V2xM\_20192]** ⌈

(SRS\_V2X\_00010)

SRS\_V2X\_00407)

18 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

The V2xM module shall provide the Encap and Decap services required by V2xGn

The V2xM shall disable CAM generation in case of unusable position (e.g. due to no position available, degenerated dead reckoning, time jitter/drift). This is done via a

The V2xM module shall use for sending messages digital signatures and certificates based on ECDSA-256 using the elliptic curve NIST P-256 algorithm as defined in

signature over internally generated public key(s), where public keys for LTCs shall be signed with the module private key and public keys for PCs shall be signed with a previously registered LTC private key. ⌋ (SRS\_V2X\_00163, SRS\_V2X\_00174)

Note: The "module private key" is a vehicle specific unique private key that could be generated randomly inside the HSM when the ECU is initialized in the first place

The V2xM module shall support key origin authentication via the creation of a

The function V2xM\_V2xGn\_ReqEncap shall encapsulate the payload of the

GeoNetworking packet as defined in [\[25\]](#page-9-4) and [\[19\].](#page-9-3)⌋ ( )

<span id="page-17-1"></span>the data given by SecuredDataPtr ⌋ (SRS\_V2X\_00163)

GeoNetworking packet to be sent as defined in [\[25\]](#page-9-4) and [\[19\].](#page-9-3)⌋ (SRS\_V2X\_00406,

The function V2xM\_V2xGn\_ReqDecap shall decapsulate the payload of a received

The function V2xM\_V2xGn\_ReqDecap shall invoke CSM APIs for the verification of

WGS 84 shall be used as the reference coordinate system as defined in [\[21\].](#page-9-5) Altitude information shall be interpreted as height above WGS84 Ellipsoid. ⌋

and Verification On Demand (VOD) by utilizing CSM.

call to V2xFac\_V2xM\_SetCaBsOperation. ⌋ ( )

Heading shall be interpreted as the direction of the horizontal velocity vector. The starting point of the velocity vector shall be the ITS Vehicle Reference Point as

The function V2xM\_GetPositionAndTime shall provide the currently known position

The function V2xM\_GetRefTimePtr shall provide an address pointer to 32 bit data

The function V2xM\_CalcHeadingTolerance shall calculate if the difference of two

The V2xM module shall use the channel load measurement mechanism specified in "C2C-CC White Paper Decentralized Congestion Control (DCC) for Day One". In

The probing sample duration T<sup>p</sup> shall be set to 8 µs, i.e., one data symbol.

 The channel load, *channelLoad*(Sth), shall be calculated as the number of channel probe samples for which the received signal strength was larger than Sth (i.e., when the channel is "busy") divided by the total number of samples

 The channel load measurement, i.e. *channelLoad*(Sth),value shall be provided by the MAC layer synchronously every Measuring interval Tm, with Tm= *100* 

 The minimum receiver sensitivity for the modulation and coding schemes supported shall be *-88 dBm*. This includes a sensitivity variation margin (factoring in temperature, production, implementation and aging losses) of *3* 

 The DCC Mechanism shall perform a smoothing of the reported channel load values The following filter shall be used to smooth out the channel load value (i.e., CL in **[SWS\_V2xM\_20238]**) that is used to control the state transitions in

containing the current V2X Time, i.e. the TAI milliseconds from 2004-01-01

The function V2xM\_CalcDistance shall calculate the distance between two

defined in CAM specification [\[22\]](#page-9-6) B.19 ⌋ (SRS\_V2X\_00010)

00:00:00.000 modulo 2^32. ⌋ (SRS\_V2X\_00193)

<span id="page-18-0"></span>heading values are within a given tolerance value. ⌋ ( )

that were probed. In formal terms

The DCC-CCA *Threshold* (Sth) shall be set to -85 dBm

geographical points. ⌋ (SRS\_V2X\_00280)

**[SWS\_V2xM\_00121]** ⌈

**[SWS\_V2xM\_00126]** ⌈

**[SWS\_V2xM\_00177]** ⌈

**[SWS\_V2xM\_00179]** ⌈

**7.6 DCC Management**

**[SWS\_V2xM\_20240]** ⌈

particular:

*ms*

*dB*.

DCC:

(SRS\_V2X\_00322)

**[SWS\_V2xM\_20238]** ⌈

and time information. ⌋ ( )

19 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

CLnow = a\**channelLoad*(Sth)(t)+ß\*CL(t-1)+y\*CL(t-2), where a=ß=0.5, and y=0. ⌋

The V2xM module shall use the DCC Mechanism specified in "C2C-CC White Paper Decentralized Congestion Control (DCC) for Day One." and summarized in the table.

The V2xM module shall implement the DCC State Machine with the parameter set defined in this table. Wireless Ethernet Transceiver specific parameters (like the maximum output power or the packet transmission interval) shall be set with

*PTx* Transmission power There is no default value set in

*Transmission Interval, TTX [ms]*

*CL< 19% 60 16,7*

*CL < 27% 100 10*

*CL < 35% 180 5,6*

*CL < 43% 260 3,8*

*CL < 51% 340 2,9*

*CL < 59% 420 2,4*

*59% 460 2,2*

The DCC Mechanism is located at the DCC Access Sub-layer.

*(%)*

≤

≤

≤

≤

≤

≤

respective calls of the EthIf wrapper APIs.

≥

*Parameter Meaning Default*

states and DPs when in *toll communication mode* (see

load that triggers transition to

load that triggers transition to

NOTE: minimum transmission

message bursts (additionaly to

message burst is measured

interval for DP0 is 50 ms

a more restrictive state

a less restrictive state

*TTX\_MAX* Maximum transmission interval for all states

*TTX\_MIN* Minimum transmission interval for DP1-DP3

*RBurst* Maximum message rate of

*TBurst* Time period over which

rate of DP1-DP3)

*PToll* Transmission power across all

NOTE 3 in [14])

*Tup* Time of sustained channel

*Tdown* Time of sustained channel

**DCC States** *ChannelLoad,CL* 

**Relaxed** *0%* 

**Active\_1** *19%* 

**Active\_2** *27%* 

**Active\_3** *35%* 

**Active\_4** *43%* 

**Active\_5** *51%* 

**Restricted** *CL* 

⌋ (SRS\_V2X\_00322)

**[SWS\_V2xM\_20239]** ⌈

20 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

this document. For each system the default TX power will depend on what is needed to fulfill the minimum communication range

*Tup* = 5 s conflicting with ETSI

*Tdown* = 1 s conflicting with ETSI

*RBurst* = 20 messages per second

requirement

*Tup*= *1 s*

*Tdown* = *5 s*

*TTX\_MAX* = 460 ms

*TTX\_MIN* = 60 ms

*TBurst* = 1 second

*PToll* = 10 dBm

*Message Rate, R [Hz]*

*TBurstPeriod* = 10 seconds

See Table 4.

*CLmax = 59%*

*CLmin = 19%*

*CLactive\_k , k= 1…n*

*m* = 1, see Table in **[SWS\_V2xM\_20238]**

*n* = 5, see Table in **[SWS\_V2xM\_20238]**

*q* = 1, see Table in **[SWS\_V2xM\_20238]**

DP values in Table **[SWS\_V2xM\_20238]**

Default values are *α*=*β*=0.5, γ=0

Default values are *Tm*= 100 ms, *T<sup>p</sup>* = 8 μs, *N<sup>p</sup>* =12 500, and *Sth* = -

*n*=1

*m=1*

85 dBm

*MCS* Modulation an Coding Scheme 6 Mbps QPSK ½ for all states and

*TBurst* seconds is allowed very

*TWaitBurst* seconds. *TBurstPeriod* Time period in which one burst

is allowed.

*Rmax\_relaxed* Maximum message rate in *relaxed* state

*Rmax\_active,k* Maximum message rate in *active* sub-states

*Rmax\_restrictive* Maximum message rate in

*CLmax* Transition threshold between

*CLmin* Transition threshold between

active states

per Table 4

per Table 4

per Table 4

*q* Number of *restrictive (*sub- )states

*m* Number of *relaxed (*sub- )states

*α ,β,γ* Channel Load smoothing parameters

parameters

⌋ (SRS\_V2X\_00322, SRS\_V2X\_00239)

relaxed state. ⌋ (SRS\_V2X\_00322)

*tl , l=1..q restrictive* (sub-)states

*tj , j=1..m relaxed* (sub-)states

*tk , k=1..n active* (sub-)states

*CLactive\_k ,k=* 

*Sth, Np, Tm ,* 

**[SWS\_V2xM\_20293]** ⌈

**[SWS\_V2xM\_00188]** ⌈

*Tp*

*1…n*

*restrictive* sub-states

*active* and *restrictive* states

Transition threshold between

transmission interval values as

transmission interval values as

transmission interval values as

*n* Number of *active* sub-states *n*=5

Channel Load estimation

of the current state v and pushed to the V2xFac module via the V2xFac\_V2xM\_SetTGenCamDcc API. ⌋ (SRS\_V2X\_00711)

*relaxed* and *active* states

21 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

The parameter T\_GenCam\_Dcc (see [2]) shall be set periodically to the value of TTX

The current state (restrictive, active sub-state, relaxed, see [SWS\_V2xM\_20238]) shall be set periodically to the WEthTrcv Module to allow message bursts within the

AUTOSAR CP Release 4.4.0

*Rmax\_relaxed*=36,7messages/second

The inverse of the transmission interval for each CL value. *k*=1..*n*

V2XM\_E\_UNINIT 0x04

<span id="page-21-0"></span>The current transmission interval (see [SWS\_V2xM\_20238]) shall be set periodically to the WEthTrcv Module to allow triggering of transmit queues. ⌋ (SRS\_V2X\_00322)

*Type of error Related error code Value [hex]*

API service called with wrong parameter V2XM\_E\_PARAM 0x01 API service called with invalid pointer V2XM\_E\_PARAM\_POINTER 0x02 V2xM initialization failed V2XM\_E\_INIT\_FAILED 0x03

**[SWS\_V2xM\_00189]** ⌈

<span id="page-21-1"></span>**7.7 Error classification**

**7.7.1 Development Errors**

API function called before the V2xM module has been fully initialized

**[SWS\_ V2xM\_00031]**

**7.7.2 Runtime Errors**

<span id="page-21-3"></span>There are no runtime errors.

**7.7.3 Transient Faults**

<span id="page-21-4"></span>There are no transient faults.

**7.7.4 Production Errors**

<span id="page-21-5"></span>There are no production errors.

**7.7.5 Extended Production Errors**

There are no extended production errors.

⌈

<span id="page-21-2"></span>⌋ ( )

22 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

<span id="page-22-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

Csm <none> Crypto\_VerifyResultType

Rte\_Csm\_Type.h Crypto\_OperationModeType

Gpt.h Gpt\_PredefTimerType Gpt.h Gpt\_ValueType

Rte\_NvM\_Type.h NvM\_RequestResultType

Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_UserDataType

StandardTypes.h Std\_VersionInfoType

V2xM.h shall include V2x\_GeneralTypes.h for the inclusion of general V2X type

V2x\_GeneralTypes.h V2x\_ChanType V2x\_GeneralTypes.h V2x\_PseudonymType V2x\_GeneralTypes.h V2x\_SecProfileType V2x\_GeneralTypes.h V2x\_SecReportType V2x\_GeneralTypes.h V2x\_SecReturnType WEth\_GeneralTypes WEth\_GeneralTypes.h WEthTrcv\_GetChanRxParamIdType

Rte\_StbM\_Type.h StbM\_TimeStampExtendedType

WEth\_GeneralTypes.h WEthTrcv\_SetChanRxParamIdType WEth\_GeneralTypes.h WEthTrcv\_SetChanTxParamIdType WEth\_GeneralTypes.h WEthTrcv\_SetRadioParamIdType

StbM Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType

V2x\_GeneralTypes Rte\_V2xM\_Type.h V2xM\_PositionAndTimeType

*Module Header File Imported Type*

Gpt Gpt.h Gpt\_ChannelType

NvM Rte\_NvM\_Type.h NvM\_BlockIdType

Std\_Types StandardTypes.h Std\_ReturnType

<span id="page-22-1"></span>**8.1 Imported types** 

**[SWS\_V2xM\_00033]** ⌈

<span id="page-22-2"></span>⌋ ()

**8.2 Type definitions**

**8.2.1 V2xM\_ConfigType**

*Type:* Structure

*Available via:* V2xM.h

*Name:* V2xM\_ConfigType

*Range:* implementation

specific

*Description:* Configuration data structure of the V2xM module.

**[SWS\_V2xM\_00107]** ⌈

**[SWS\_V2xM\_00110]** ⌈

<span id="page-22-3"></span>declarations. ⌋ ()

23 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

implementation specific.

The content of the configuration data structure is

<span id="page-23-0"></span>⌋ ()

<span id="page-23-1"></span>⌋ ()

<span id="page-23-2"></span>⌋ ()

**8.2.2 V2x\_GnPacketTransportType**

*Available via:* V2x\_GeneralTypes.h

**8.2.3 V2x\_GnDestinationType**

*Type:* Enumeration

**8.2.4 V2x\_GnAddressType**

**[SWS\_V2xM\_00035]** ⌈

<span id="page-23-3"></span>⌋ (SRS\_V2X\_00401)

**[SWS\_V2xM\_00113]** ⌈

⌋ (SRS\_V2X\_00279)

*Type:* Enumeration

*Type:* uint64

*Name:* V2x\_GnDestinationType

*Available via:* V2x\_GeneralTypes.h

*Name:* V2x\_GnAddressType

**8.2.5 V2x\_GnAreaShapeType**

*Name:* V2x\_GnAreaShapeType

*Available via:* V2x\_GeneralTypes.h

*Description:* The GeoNetworking address. *Available via:* V2x\_GeneralTypes.h

**[SWS\_V2xM\_00112]** ⌈

*Name:* V2x\_GnPacketTransportType

*Range:* V2X\_GN\_GEOUNICAST 0x00 --

e.g. via V2xFac and V2xBtp for the transmit path.

*Description:* Specifies the packet transport type for GeoNetworking packages. This is passed

*Range:* V2X\_GN\_DESTINATION\_ADDRESS 0x00 --

via V2xFac and V2xBtp for the transmit path.

*Description:* Specifies the destination type for GeoNetworking packages. This is passed e.g.

V2X\_GN\_DESTINATION\_AREA 0x01 --

V2X\_GN\_GEOANYCAST 0x01 -- V2X\_GN\_GEOBROADCAST 0x02 -- V2X\_GN\_TSB 0x03 -- V2X\_GN\_SHB 0x04 --

**[SWS\_V2xM\_00034]** ⌈

*Type:* Enumeration

24 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

V2X\_GN\_SHAPE\_RECT 0x01 -- V2X\_GN\_SHAPE\_ELLIPSE 0x02 --

*Range:* V2X\_GN\_SHAPE\_CIRCLE 0x00 --

*Description:* Specifies the shape type for GeoNetworking Areas.

<span id="page-24-0"></span>**8.2.6 V2x\_GnDestinationAreaType**

*Available via:* V2x\_GeneralTypes.h

*Name:* V2x\_GnTxResultType

successfully.

*Available via:* V2x\_GeneralTypes.h

*Name:* V2x\_SecProfileType

**8.2.8 V2x\_SecProfileType**

*Type:* Enumeration

**[SWS\_V2xM\_00038]** ⌈

**8.2.7 V2x\_GnTxResultType**

*Type:* Enumeration

**[SWS\_V2xM\_00114]** ⌈

*Name:* V2x\_GnDestinationAreaType

*Description:* Definition of the GeoNetworking destination area

*Element:* sint32 latitude Latitude [1/10 microdegree]

*Range:* V2X\_GNTX\_ACCEPTED -- GeoNetworking transmit has been

*Description:* The result code used to specify if a V2xGn\_Transmit has been processed

*Range:* V2X\_SECPROF\_CAM -- Cam Security Profile

sint32 longitude Longitude [1/10 microdegree] uint16 distanceA Distance a of the geometric shape

uint16 distanceB Distance b of the geometric shape

V2x\_GnAreaShapeType shape Shape type of the geometric area

uint16 angle Angle of the geometric shape [degrees

accepted V2X\_GNTX\_E\_MAXSDUSIZEOVFL -- GeoNetworking transmit has been rejected

V2X\_GNTX\_E\_MAXPACKETLIFETIME -- GeoNetworking transmit has been rejected

V2X\_GNTX\_E\_TCID -- GeoNetworking transmit has been rejected

V2X\_GNTX\_E\_MAXGEOAREASIZE -- GeoNetworking transmit has been rejected

V2X\_GNTX\_E\_UNSPECIFIED -- GeoNetworking transmit has been rejected

due to maximum length exceedance

due to maximum lifetime exceedance

due to unsupported Traffic Class ID

due to GeoArea exceeds max size

message types that have to be

message types that are signed

due to unspecified reasons

signed

externally

[meters]

[meters]

from North]

**[SWS\_V2xM\_00036]** ⌈

<span id="page-24-1"></span>⌋ ()

<span id="page-24-2"></span>⌋ ()

*Type:* Structure

25 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

V2X\_SECPROF\_DENM -- Denm Security Profile V2X\_SECPROF\_OTHER\_SIGNED --Security Profile for other

V2X\_SECPROF\_OTHER\_SIGNED\_EXTERNAL --Security Profile for other

V2X\_SECPROF\_OTHER\_SIGNED\_ENCRYPTED --Security Profile for other

*Description:* Used to describe the security service invoked by V2xM

V2X\_E\_NOT\_OK --Failure during operation

output

-- Invalid

*Description:* Specifies the maximum tolerable time (in seconds) a GeoNetworking packet can

V2X\_E\_UNVERIFIED -- Message has not been verified. Used for VoD

V2X\_E\_BUF\_OVFL -- Destination buffer too small for security operation data

*Available via:* V2x\_GeneralTypes.h

**8.2.9 V2x\_SecReturnType**

*Type:* Enumeration

*Name:* V2x\_SecReturnType

*Available via:* V2x\_GeneralTypes.h

**8.2.10 V2x\_MaximumPacketLifetimeType**

*Name:* V2x\_MaximumPacketLifetimeType

*Range:* 0..6300 -- Valid values 6301..uint16 Max Value

be buffered.

*Name:* V2x\_TrafficClassIdType

Value

*Available via:* V2x\_GeneralTypes.h

*Range:* 0..63 -- Valid values 64..uint8 Max

*Available via:* V2x\_GeneralTypes.h

**8.2.11 V2x\_TrafficClassIdType**

*Range:* V2X\_E\_OK -- Return with success

*Description:* Used for return values of security related functions

<span id="page-25-0"></span>⌋ (SRS\_V2X\_00406)

**[SWS\_V2xM\_00115]** ⌈

**[SWS\_V2xM\_00039]** ⌈

**[SWS\_V2xM\_00043]** ⌈

*Type:* uint8

**8.2.12 V2x\_ChanType**

*Name:* V2x\_ChanType

**[SWS\_V2xM\_00044]** ⌈

*Type:* uint16

<span id="page-25-1"></span>⌋ ()

<span id="page-25-2"></span>⌋ ()

<span id="page-25-3"></span>⌋ ()

26 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

-- Invalid

*Description:* Requirements on packet transport coming from ITS Facilities layer

AUTOSAR CP Release 4.4.0

message types that have to be

signed and encrypted

*Type:* Enumeration

<span id="page-26-0"></span>⌋ ()

<span id="page-26-1"></span>⌋ ()

<span id="page-26-2"></span>⌋ ()

⌋ ()

*Available via:* V2x\_GeneralTypes.h

**8.2.13 V2x\_GnUpperProtocolType**

*Available via:* V2x\_GeneralTypes.h

*Available via:* V2x\_GeneralTypes.h

*Name:* V2x\_PseudonymType

*Available via:* V2x\_GeneralTypes.h

**8.2.15 V2x\_PseudonymType**

**[SWS\_V2xGn\_00057]** ⌈

*Type:* uint64

**8.2.14 V2x\_GnLongPositionVectorType**

*Name:* V2x\_GnLongPositionVectorType

*Name:* V2x\_GnUpperProtocolType

*Range:* V2X\_ANY -- Unspecified

*Description:* Specifies the GeoNetworking payload.

**[SWS\_V2xM\_00045]** ⌈

**[SWS\_V2xM\_00046]** ⌈

*Type:* Structure

*Type:* Enumeration

*Range:* V2X\_SCH4 172 Service channel 4

V2X\_SCH3 174 Service channel 3 V2X\_SCH1 176 Service channel 1 V2X\_SCH2 178 Service channel 2 V2X\_CCH 180 Control channel

*Description:* Specifies the channel type to use. Channels from ITS-G5A and ITS-G5B are used.

V2X\_BTPA --Transport protocol: BTP-A (for interactive packet transport). V2X\_BTPB --Transport protocol: BTP-B (for non-interactive packet

Values matching IEEE 802.11-2012 channel numbers.

transport).

*Element:* V2x\_GnAddressType gnAddress GeoNetworking Address

*Description:* Position-related information as defined within [23] chapter 8.5.2.

uint32 timestamp Timestamp [ms]

sint16 speed Speed [1/100 m/s] uint16 heading Heading [1/10 degrees]

sint32 latitude Latitude [1/10 microdegree] sint32 longitude Longitude [1/10 microdegree] boolean pai Positional accuracy indicator

V2X\_IPV6 --IPv6 header

27 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

*Description:* Pseudonym, derived from Pseudonym Certificates. The pseudonym is distributed

to different modules to support privacy within the V2X System to the outside world.

<span id="page-27-0"></span>**8.3 Function definitions**

<span id="page-27-1"></span>modules.

**8.3.1 V2xM\_Init**

**[SWS\_V2xM\_00070]** ⌈ *Service name:* V2xM\_Init

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

*Available via:* V2xM.h

**[SWS\_V2xM\_00116]** ⌈

**[SWS\_V2xM\_00118]** ⌈

**[SWS\_V2xM\_00071]** ⌈

*Service ID[hex]:* 0x02

*Parameters (out):* None *Return value:* None

*Available via:* V2xM.h

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.3.2 V2xM\_GetVersionInfo**

*Service name:* V2xM\_GetVersionInfo

)

None

*Description:* Provides the version information of this module.

*Syntax:* void V2xM\_GetVersionInfo(

<span id="page-27-2"></span>(SRS\_BSW\_00414)

*Parameters (inout):*

⌋ ()

calls. ⌋ ( )

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void V2xM\_Init(

)

None

*Description:* Initializes the V2xM module.

This is a list of functions provided for upper layer modules and other V2X stack

const void \* CfgPtr

*Parameters (in):* CfgPtr ConfigPtr Pointer to the selected configuration set.

The function shall store the access to the configuration structure for subsequent API

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (in):* VersionInfoPtr Pointer to store the version information of this module.

The Configuration pointer configPtr shall always have a NULL\_PTR value⌋

28 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter

V2xM\_PositionAndTimeType\* Poti

*Parameters (out):* Poti Current position and time information including positional error

If development error detection is enabled: the function shall check that the service V2xM\_Init was previously called. If the check fails, the function shall raise the development error V2XM\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter Poti

<span id="page-28-1"></span>for being valid. If the check fails, the function shall raise the development error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK. ⌋ ( )

const uint32\*\* RefTimePtr

E\_NOT\_OK: Time and/or position not available.

information.

VersionInfoPtr for being valid. If the check fails, the function shall raise the

<span id="page-28-0"></span>development error V2XM\_E\_PARAM\_POINTER. ⌋ ( )

*Syntax:* Std\_ReturnType V2xM\_GetPositionAndTime(

**8.3.3 V2xM\_GetPositionAndTime**

*Service name:* V2xM\_GetPositionAndTime

)

None

*Return value:* Std\_ReturnType E\_OK: request successful

*Description:* Provides the instantaneous position information.

**[SWS\_V2xM\_00120]** ⌈

**[SWS\_V2xM\_00072]** ⌈

*Service ID[hex]:* 0x03

*Available via:* V2xM.h

**[SWS\_V2xM\_00122]** ⌈

**[SWS\_V2xM\_00123]** ⌈

**[SWS\_V2xM\_00125]** ⌈

*Service ID[hex]:* 0x04

*Parameters (in):* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.4 V2xM\_GetRefTimePtr**

*Service name:* V2xM\_GetRefTimePtr

)

None

*Syntax:* Std\_ReturnType V2xM\_GetRefTimePtr(

E\_NOT\_OK. ⌋ ( )

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

29 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

*Parameters (out):* RefTimePtr Pointer to the current time information.

If development error detection is enabled: the function shall check that the service V2xM\_Init was previously called. If the check fails, the function shall raise the development error V2XM\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter RefTimePtr for being valid. If the check fails, the function shall raise the development error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.

E\_NOT\_OK: request failed

*Return value:* Std\_ReturnType E\_OK: request successful

*Available via:* V2xM.h

**[SWS\_V2xM\_00127]** ⌈

**[SWS\_V2xM\_00128]** ⌈

**[SWS\_V2xM\_00074]** ⌈

*Service ID[hex]:* 0x06

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

**8.3.5 V2xM\_V2xGn\_ReqEncap**

*Service name:* V2xM\_V2xGn\_ReqEncap

)

of the result.

*Available via:* V2xM\_V2xGn.h

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Syntax:* V2x\_SecReturnType V2xM\_V2xGn\_ReqEncap(

uint16 TransactionId16,

V2x\_SecProfileType SecProfile, uint16 UnsecuredDataLength, const uint8\* UnsecuredDataPtr, uint16\* SecuredDataLength, uint8\* SecuredDataPtr

response

V2x\_SecReturnType V2X\_E\_OK: request successful

*Description:* This function is called by the V2xGn to sign and/or encrypt a message. An

SecProfile The security profile to use for encapsulation UnsecuredDataLength The length of the data to use for encapsulation UnsecuredDataPtr The pointer to the data to use for encapsulation

at output direction.

SecuredDataPtr The pointer where the secured data shall be put.

TransactionId16 The request identifier that the client can use to match the

SecuredDataLength The length pointer containing the maximum length of

V2X\_E\_NOT\_OK: request failed

asynchronous V2xGn\_V2xM\_EncapConfirmation call will be used to notify V2xGn

security operation result data

secured data SecuredDataPtr at input direction. Shall contain the actual size of the secured data SecuredDataPtr

V2X\_E\_BUF\_OVFL: SecuredDataLength is too small for

E\_NOT\_OK. ⌋ ( )

⌋ ()

<span id="page-29-0"></span>⌋ ( )

*Description:* Provides a pointer to the time reference of the V2X-Stack.

30 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

⌋ (SRS\_V2X\_00406, SRS\_V2X\_00407)

If development error detection is enabled: the function shall check that the service V2xM\_Init was previously called. If the check fails, the function shall raise the development error V2XM\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter UnsecuredDataPtr for being valid. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter SecuredDataLength for being valid. If the check fails, the function shall raise the development error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter SecuredDataPtr for being valid. If the check fails, the function shall raise the

development error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

development error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

**[SWS\_V2xM\_00131]** ⌈

V2X\_E\_NOT\_OK. ⌋ ( )

**[SWS\_V2xM\_00132]** ⌈

V2X\_E\_NOT\_OK. ⌋ ( )

**[SWS\_V2xM\_00133]** ⌈

V2X\_E\_NOT\_OK. ⌋ ( )

**[SWS\_V2xM\_00134]** ⌈

<span id="page-30-0"></span>V2X\_E\_NOT\_OK. ⌋ ( )

**[SWS\_V2xM\_00075]** ⌈

*Service ID[hex]:* 0x07

*Parameters (in):*

*Parameters (inout):*

**8.3.6 V2xM\_V2xGn\_ReqDecap**

*Service name:* V2xM\_V2xGn\_ReqDecap

)

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Syntax:* V2x\_SecReturnType V2xM\_V2xGn\_ReqDecap(

uint32\* ItsAid, uint8\* SspLength, uint8\* SspBits

uint32 TransactionId32, uint16 SecuredDataLength, const uint8\* SecuredDataPtr, uint16\* UnsecuredDataLength, uint8\* UnsecuredDataPtr, V2x\_SecReportType\* SecReport,

uint64\* CertificateId,

31 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

TransactionId32 Transaction Id of the received Packet SecuredDataLength The length of the data to decrypt and verify SecuredDataPtr The pointer to the data to decrypt and verify

UnsecuredDataLength The pointer to the data length of the unsecured data. Shall

UnsecuredDataPtr The pointer where the decrypted /verified data shall be put

and the actual used length (outgoing direction)

contain the maximum available length (incoming direction)

CertificateId The identification of the used for verification (by certificate

V2X\_E\_NOT\_OK: request failed

asynchronous V2xGn\_V2xM\_DecapConfirmation call will be used to notify V2xGn

security operation result data

V2X\_E\_UNVERIFIED: VOD is being used

V2X\_E\_BUF\_OVFL: UnsecuredDataLength is too small for

SspLength The length (in octets, up to 31) of the SSP bits

SecReport The security report.

SspBits The SSP bits

of the result.

*Available via:* V2xM\_V2xGn.h

*Parameters (out):* None

**[SWS\_V2xM\_00137]** ⌈

V2X\_E\_NOT\_OK. ⌋ ( )

**[SWS\_V2xM\_00138]** ⌈

V2X\_E\_NOT\_OK. ⌋ ( )

**[SWS\_V2xM\_00139]** ⌈

V2X\_E\_NOT\_OK. ⌋ ( )

**[SWS\_V2xM\_00140]** ⌈

V2X\_E\_NOT\_OK. ⌋ ( )

**[SWS\_V2xM\_00183]** ⌈

V2X\_E\_NOT\_OK. ⌋ ( )

**[SWS\_V2xM\_00184]** ⌈

*Return value:*

⌋ ()

hash) ItsAid The numerical value of the ITS-AID

V2x\_SecReturnType V2X\_E\_OK: request successful

*Description:* This function is called by the V2xGn to decrypt and verify a message. An

If development error detection is enabled: the function shall check that the service V2xM\_Init was previously called. If the check fails, the function shall raise the development error V2XM\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter SecuredDataPtr for being valid. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter UnsecuredDataLength for being valid. If the check fails, the function shall raise the development error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter UnsecuredDataPtr for being valid. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter SecReport for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter CertificateId for being valid. If the check fails, the function shall raise the development

error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

development error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

development error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

32 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter ItsAid for being valid. If the check fails, the function shall raise the development error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return V2X\_E\_NOT\_OK.

If development error detection is enabled: the function shall check the parameter SspLength for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter Ssp

V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return V2X\_E\_NOT\_OK.

for being valid. If the check fails, the function shall raise the development error

error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

*Syntax:* Std\_ReturnType V2xM\_TriggerPseudonymChange(

*Return value:* Std\_ReturnType E\_OK: request successful

and update the identity of the V2X-Stack to the adjacent modules. ⌋ ( )

*Description:* This function is called by the V2xFac, V2xGn or another entity to change the

The function V2xM\_TriggerPseudonymChange shall trigger the pseudonym change

If development error detection is enabled: the function shall check that the service V2xM\_Init was previously called. If the check fails, the function shall raise the development error V2XM\_E\_UNINIT otherwise (if DET is disabled) return

V2X\_E\_NOT\_OK. ⌋ ( )

**[SWS\_V2xM\_00185]** ⌈

**[SWS\_V2xM\_00186]** ⌈

V2X\_E\_NOT\_OK. ⌋ ( )

**[SWS\_V2xM\_00187]** ⌈

**[SWS\_V2xM\_00077]** ⌈

*Service ID[hex]:* 0x08

*Parameters (in):* None

*Parameters (out):* None

*Available via:* V2xM.h

**[SWS\_V2xM\_00142]** ⌈

**[SWS\_V2xM\_00143]** ⌈

E\_NOT\_OK. ⌋ ( )

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.7 V2xM\_TriggerPseudonymChange**

*Service name:* V2xM\_TriggerPseudonymChange

)

None

void

⌋ ( )

<span id="page-32-0"></span>⌋ ( )

33 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

E\_NOT\_OK: request failed

Pseudonym used by the V2X-Stack, e.g. due to a GeoNetworking address conflict.

E\_NOT\_OK: request failed

[SWS\_V2xM\_00144]⌈ If the pseudonym change is locked E\_NOT\_OK shall be

<span id="page-33-0"></span>returned ⌋()

**[SWS\_V2xM\_00078]** ⌈

*Service ID[hex]:* 0x09

*Available via:* V2xM.h

**[SWS\_V2xM\_00145]** ⌈

**[SWS\_V2xM\_00146]** ⌈

**[SWS\_V2xM\_00147]** ⌈

**[SWS\_V2xM\_00079]** ⌈

*Service ID[hex]:* 0x0a

**8.3.9 V2xM\_UnlockPseudonymChange**

*Service name:* V2xM\_UnlockPseudonymChange

)

*Syntax:* Std\_ReturnType V2xM\_UnlockPseudonymChange( uint64 HandleId

E\_NOT\_OK. ⌋ ( )

*Parameters (inout):*

⌋ ()

<span id="page-33-1"></span>⌋ ( )

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.3.8 V2xM\_LockPseudonymChange**

*Service name:* V2xM\_LockPseudonymChange

)

None

*Syntax:* Std\_ReturnType V2xM\_LockPseudonymChange( uint16 Duration, uint64\* HandleId

*Parameters (in):* Duration Number of seconds to lock

*Parameters (out):* HandleId Handle to unlock manually *Return value:* Std\_ReturnType E\_OK: request successful

the pseudonym change.

the pseudonym. The requirements from [\[20\]](#page-9-7) shall apply.⌋ ( )

*Description:* This function is called by V2xGn or from the Application Service Interface to lock

The function V2xM\_LockPseudonymChange shall prevent the module from changing

If development error detection is enabled: the function shall check that the service V2xM\_Init was previously called. If the check fails, the function shall raise the development error V2XM\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter HandleId for being valid. If the check fails, the function shall raise the development error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.

34 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (out):* None

*Available via:* V2xM.h

**[SWS\_V2xM\_00149]** ⌈

pseudonym again.⌋ ( )

**[SWS\_V2xM\_00150]** ⌈

**[SWS\_V2xM\_00151]** ⌈

**[SWS\_V2xM\_00080]** ⌈

*Service ID[hex]:* 0x0b

*Parameters (out):* None *Return value:* None

**[SWS\_V2xM\_00154]** ⌈

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* V2xM\_V2xGn.h

<span id="page-34-0"></span>**8.3.10 V2xM\_V2xGn\_SetGlobalRxParams**

*Service name:* V2xM\_V2xGn\_SetGlobalRxParams

)

None

*Syntax:* void V2xM\_V2xGn\_SetGlobalRxParams(

*Parameters (in):* Cbr\_Gs List of current channel busy values

the specified channel

const uint16\* Cbr\_Gs,

const V2x\_ChanType\* Channel

E\_NOT\_OK. ⌋ ( )

None

*Return value:* Std\_ReturnType E\_OK: request successful

unlock the pseudonym change.

*Parameters (inout):*

⌋ ()

*Parameters (in):* HandleId Handle to unlock manually, available from

LockPseudonymChange function.

E\_NOT\_OK: request failed

*Description:* This function is called by V2xGn or from the Application Service Interface to

The function V2xM\_UnlockPseudonymChange shall allow the module to change the

If development error detection is enabled: the function shall check that the service V2xM\_Init was previously called. If the check fails, the function shall raise the development error V2XM\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter HandleId for being valid. If the check fails, the function shall raise the development error V2XM\_E\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK. ⌋ ( )

35 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

*Description:* This function is called by V2xGn to set the current channel busy percentage for

Channel List of channel types to that the busy values belong to

If development error detection is enabled: the function shall check that the service V2xM\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter Cbr\_G for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter Channel for being valid. If the check fails, the function shall raise the development

const V2x\_ChanType\* channel,

*Parameters (out):* Cbr List of current channel busy values (in tenths of a percent) for the

The function V2xM\_V2xGn\_GetGlobalTxParams shall change provide a list with

If development error detection is enabled: the function shall check that the service V2xM\_Init was previously called. If the check fails, the function shall raise the

*Description:* This function is called by V2xGn to get the current channel busy percentage for

specified channel type

development error V2XM\_E\_UNINIT. ⌋ ( )

V2XM\_E\_PARAM\_POINTER.⌋ ( )

<span id="page-35-0"></span>error V2XM\_E\_PARAM\_POINTER. ⌋ ( )

)

*Parameters (in):* channel List of channels

None

**8.3.11 V2xM\_V2xGn\_GetGlobalTxParams**

*Service name:* V2xM\_V2xGn\_GetGlobalTxParams

*Syntax:* void V2xM\_V2xGn\_GetGlobalTxParams(

uint16\* Cbr

the specified channel

CBR values for the specific list of channels. ⌋ ( )

development error V2XM\_E\_UNINIT. ⌋ ( )

V2XM\_E\_PARAM\_POINTER. ⌋ ( )

**[SWS\_V2xM\_00155]** ⌈

**[SWS\_V2xM\_00156]** ⌈

**[SWS\_V2xM\_00081]** ⌈

*Service ID[hex]:* 0x0c

*Return value:* None

**[SWS\_V2xM\_00158]** ⌈

**[SWS\_V2xM\_00159]** ⌈

**[SWS\_V2xM\_00160]** ⌈

**[SWS\_V2xM\_00161]** ⌈

*Available via:* V2xM\_V2xGn.h

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

36 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter Cbr

for being valid. If the check fails, the function shall raise the development error

E\_NOT\_OK: Calculation failed, input parameters out of

If development error detection is enabled: the function shall check the parameter Channel for being valid. If the check fails, the function shall raise the development

> LatitudeA Latitude of geographical point A LongitudeA Longitude of geographical point A LatitudeB Latitude of geographical point B LongitudeB Longitude of geographical point B

*Parameters (out):* Distance Distance between geographical points A and B [m]

range *Description:* Calculates the distance between two geographical points on earth with the

If development error detection is enabled: the function shall check the parameter Distance for being valid. If the check fails, the function shall raise the development error V2XM\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.

Std\_ReturnType E\_OK: Calculation ok

assumption that they are on elevation 0.

<span id="page-36-0"></span>error V2XM\_E\_PARAM\_POINTER. ⌋ ( )

**8.3.12 V2xM\_CalcDistance**

*Service name:* V2xM\_CalcDistance

)

None

**8.3.13 V2xM\_CalcHeadingInTolerance**

*Service name:* V2xM\_CalcHeadingInTolerance

*Parameters (in):* Heading1 First heading value

)

*Syntax:* boolean V2xM\_CalcHeadingInTolerance( float32 Heading1, float32 Heading2, float32 Tolerance

Heading2 Second heading value

*Syntax:* Std\_ReturnType V2xM\_CalcDistance(

sint32 LatitudeA, sint32 LongitudeA, sint32 LatitudeB, sint32 LongitudeB, float32\* Distance

**[SWS\_V2xM\_00176]** ⌈

*Service ID[hex]:* 0x0e

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Available via:* V2xM.h

**[SWS\_V2xM\_00181]** ⌈

**[SWS\_V2xM\_00178]** ⌈

*Service ID[hex]:* 0x0f

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ (SRS\_V2X\_00280)

<span id="page-36-1"></span>⌋ ( )

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

37 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

Tolerance Allowed tolerance between heading values

FALSE: diff of headings is outside tolerance

*Return value:* boolean TRUE: diff of headings is within tolerance

*Description:* Calculates if difference of heading values are within a tolerance value

sint32 protectedZoneLatitude, sint32 protectedZoneLongitude, uint32 cenDsrcTollingZoneID

protectedZoneLatitude Latitude of the tolling zone protectedZoneLongitude Longitude of the tolling zone

cenDsrcTollingZoneID ID of the tolling zone

*Description:* Set available tolling zone information. This is done from V2xFac that receives this

The V2xM Module shall check the provided positional information. In case of a distance less than one kilometer to the Tolling Zone, tolling zone power reduction

If no tolling zone power reduction is currently active, nothing needs to be done. Otherwise, in case of a distance less than one kilometer to the Tolling Zone position

given by V2xM\_SetTollingZoneInformation, the module shall push that to the WEthTrcv via the API EthIf\_SetRadioParams so that WEthTrcv is able to reduce output power of specific packets. If the position drops out of the one kilometer range,

*Parameters (inout):*

<span id="page-37-0"></span>⌋ ()

*Parameters (out):* None

*Available via:* V2xM.h

**[SWS\_V2xM\_00182]** ⌈

*Service ID[hex]:* 0x10

*Parameters (out):* None *Return value:* None

*Available via:* V2xM.h

**[SWS\_V2xM\_00190]** ⌈

shall be enabled. ⌋()

**[SWS\_V2xM\_00170]**⌈

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

None

**8.3.14 V2xM\_SetTollingZoneInformation**

*Service name:* V2xM\_SetTollingZoneInformation

)

None

*Syntax:* void V2xM\_SetTollingZoneInformation(

information via CAM messages.

Used for automatic handling of tolling zone power reduction.

tolling zone power reduction shall be switched off. ⌋()

38 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

<span id="page-38-0"></span>**8.4 Call-back notifications**

<span id="page-38-1"></span>**8.4.1 CSM callback interfaces**

<span id="page-38-3"></span>**8.5 Scheduled functions**

**8.5.1 V2xM\_MainFunction**

*Available via:* SchM\_V2xM.h

Ethernet Transceiver Driver. ⌋ ( )

Used for cyclic pseudonym change. ⌋ ( )

*Service name:* V2xM\_MainFunction

)

*Syntax:* void V2xM\_MainFunction( void

*Description:* Scheduled MainFunction of V2xM

**[SWS\_V2xM\_00163]** ⌈

<span id="page-38-2"></span>⌋ (SRS\_BSW\_00457)

**[SWS\_V2xM\_00164]** ⌈

*Service ID[hex]:* 0x0D

**[SWS\_V2xM\_00165]** ⌈

**[SWS\_V2xM\_00166]** ⌈

**[SWS\_V2xM\_00167]** ⌈

**[SWS\_V2xM\_00168]** ⌈

**[SWS\_V2xM\_00169]** ⌈

<span id="page-38-4"></span>**8.6 Expected Interfaces**

⌋ ()

39 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

Used for automatic unlocking of pseudonym changes if locking interval is due. ⌋ ( )

In this chapter all external interfaces required from other modules are listed.

If the V2xM module uses the Csm module asynchronously to calculate or verify the signatures, V2xM shall provide callback functions according to Csm\_CallbackType.

Used for polling DCC information via EthIf\_GetChanRxParamsAPI call from Wireless

Used for pushing DCC information to adjacent V2X modules. ⌋ ( )

Used for polling state of asynchronous security functions of CSM. ⌋ ( )

function to the CRYIF.

Note:

key element

the certificate.

identified by keyId.

Channel Idle Time (CIT).

frequency.

indexed controller.

information.

calculation and stores the hash.

location pointed by the key pointer.

<span id="page-39-0"></span>**8.6.1 Mandatory Interfaces**

functionality of the module.

**[SWS\_V2xM\_00092]** ⌈

This chapter defines all external interfaces which are required to fulfill the core

Csm\_CertificateParse Csm.h This function shall dispatch the certificate parse

Csm\_CertificateVerify Csm.h Verifies the certificate stored in the key

Csm\_Hash Csm.h Uses the given data to perform the hash

Csm\_KeyElementGet Csm.h Retrieves the key element bytes from a specific

Csm\_KeyElementSet Csm.h Sets the given key element bytes to the key

Csm\_RandomGenerate Csm.h Generate a random number and stores it in the

Csm\_SignatureGenerate Csm.h Uses the given data to perform the signature

Csm\_SignatureVerify Csm.h Verifies the given MAC by comparing if the

EthIf\_GetChanRxParams EthIf.h Read values related to the receive direction of

EthIf\_SetChanRxParams EthIf.h Set values related to the receive direction of a

EthIf\_SetChanTxParams EthIf.h Set values related to the transmit direction of a

EthIf\_SetPhysAddr EthIf.h Sets the physical source address used by the

EthIf\_SetRadioParams EthIf.h Set values related to a transceiver's wireless

NvM\_GetErrorStatus NvM.h Service to read the block dependent error/status

NvM\_ReadBlock NvM.h Service to copy the data of the NV block to its

NvM\_WriteBlock NvM.h Service to copy the data of the RAM block to its

*API function Header File Description*

40 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

referenced by verifyKeyId with the certificate stored in the key referenced by keyId.

Only certificates stored in the same Crypto Driver can be verified against each other. If the

CRYPTO\_KE\_CERTIFICATE\_CURRENT\_TIME is used for the verification of the validity period of the certificate indentified by verifyKeyId, it shall have the same format as the timestamp in

key element of the key identified by the keyId and stores the key element in the memory

memory location pointed by the result pointer.

calculation and stores the signature in the memory location pointed by the result pointer.

signature is generated with the given data.

could be a channel parameter like the

could be the bitrate of a channel.

the radio settings (channel, ...).

corresponding RAM block.

the transceiver. For example, this could be a Channel Busy Ratio (CBR) or the average

transceiver's wireless channel. For example, this

transceiver's wireless channel. For example, this

radio. For example, this could be the selection of

corresponding NV block.

CA Basic Service.

V2xFac\_V2xM\_AbortPseudonymChange V2xFac\_V2xM.h This function is called by the V2xM when not all

V2xFac\_V2xM\_PreparePseudonymChange V2xFac\_V2xM.h By this API primitive the V2xFac module gets an

V2xFac\_V2xM\_SetCaBsOperation V2xFac\_V2xM.h By this API primitive the V2xFac module gets an

V2xFac\_V2xM\_SetTGenCamDcc V2xFac\_V2xM.h By this API primitive the V2xFac module gets an

V2xGn\_V2xM\_AbortPseudonymChange V2xGn\_V2xM.h This function is called by the V2xM when not all

V2xGn\_V2xM\_CommitPseudonymChange V2xGn\_V2xM.h This function is called by the V2xM when all

V2xGn\_V2xM\_DecapConfirmation V2xGn\_V2xM.h This function is called by the V2xM when a

V2xGn\_V2xM\_EncapConfirmation V2xGn\_V2xM.h This function is called by the V2xM when an

V2xGn\_V2xM\_PreparePseudonymChange V2xGn\_V2xM.h This function is called by the V2xM when a

This chapter defines all external interfaces which are required to fulfill an optional

*Description*

Efx\_ArcCos\_s32\_u32 Efx.h This service computes the inverse cosine of a value. Efx\_ArcSin\_s32\_s32 Efx.h This service computes the inverse sine of a value. Efx\_Cos\_s32\_s32 Efx.h This service computes the cosine of an angle. Efx\_Sin\_s32\_s32 Efx.h This service computes the sine of an angle. Efx\_Sqrt\_u32\_u32 Efx.h This service computes the square root of a value

Gpt\_GetPredefTimerValue Gpt.h Delivers the current value of the desired GPT Predef Timer.

Mfl\_ArcSin\_f32 Mfl.h Returns the arc sine of an angle, in the range of -pi/2 through

Mfl\_Sqrt\_f32 Mfl.h Returns the square root of the operand (ValSqrt), determined

according to the following equation

Mfl\_ArcCos\_f32 Mfl.h Returns the arc cosine of an angle, in the range of 0.0 through pi.

pi/2.

Mfl\_Cos\_f32 Mfl.h Calculates the cosine of the argument. Mfl\_Sin\_f32 Mfl.h Calculates the sine of the argument.

<span id="page-40-0"></span>⌋ ()

**8.6.2 Optional Interfaces**

functionality of the module.

*API function Header* 

*File*

Gpt\_StartTimer Gpt.h Starts a timer channel.

Det\_ReportError Det.h Service to report development errors.

**[SWS\_V2xM\_00093]** ⌈

V2xFac\_V2xM\_CommitPseudonymChange V2xFac\_V2xM.h This function is called by the V2xM when all

41 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

StbM\_GetCurrentTime StbM.h Returns a time value (Local Time Base derived from Global

AUTOSAR CP Release 4.4.0

modules are OK with the pseudonym change

modules are OK with the pseudonym change

indication that the given Pseudonym and hereby

indication of the current operation state of the

indication of the current TGenCamDcc value.

modules are OK with the pseudonym change

modules are OK with the pseudonym change

Pseudonym Change occurs to prepare the

and the change is to be rolled back.

and the change is to be committed.

the StationId is about to be changed

and the change is to be rolled back.

and the change is to be committed.

decapsulation has been finished.

encapsulation has been finished.

change in every module using it.

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the function call).

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the function call).

Time Base) in standard format.

Time Base) in extended format.

StbM\_GetCurrentTimeExtended StbM.h Returns a time value (Local Time Base derived from Global

Comment Interfaces for Vehicle Data Provider (VDP) to get and set V2X related vehicle

information in the BSW V2X-Stack

0 E\_OK

GetNextLongTermCertificateExpirationDate

the nearest future.

1 E\_NOT\_OK

⌋ ()

<span id="page-41-0"></span>**8.7 Service Interfaces**

**8.7.1.1 V2xM\_Vdp**

**[SWS\_V2xM\_00095]** ⌈ Name V2xM\_Vdp

IsService true

Variation --

Possible Errors

Operations

Variation --

Possible Errors

Parameters ExpirationDate

<span id="page-41-1"></span>**8.7.1 Client-Server-Interfaces**

42 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

Comments Service to get the certificate expiration date of the long term certificates that expires in

[19].

Type uint32

Variation --

E\_OK Operation successful

E\_NOT\_OK Operation failed

Direction OUT

Comment Date is based on format Time32 that is specified in

GetNextPseudonymCertificateExpirationDate

Variation --

Possible Errors

GetTime32

Possible Errors

Variation --

Parameters Time32

SetPositionAndTime

Variation --

Parameters positionAndTime

Parameters ExpirationDate

in the nearest future.

Comments Service to get the certificate expiration date of the pseudonym certificates that expires

[19].

Type uint32

Variation --

Comment

Type uint32

Variation --

E\_OK Operation successful

E\_NOT\_OK Operation failed

Direction OUT

Comments Service for setting positional and time information relevant for the V2X-Stack

Comment --

Variation --

Direction IN

00:00:00.000.

E\_OK Operation successful

E\_NOT\_OK Operation failed

Comments Service to get the current reference time.

Direction OUT

Comment Date is based on format Time32 that is specified in

Time is based on TAI mod 2^32, where TAI is the number of elapsed TAI milliseconds since 2004-01-01

43 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

Type V2xM\_PositionAndTimeType

Possible Errors

E\_OK Operation successful

Comment Interfaces for Applications to lock and unlock pseudonym changes within the V2X-

Comments Service for locking the pseudonym change. See [SWS\_V2xM\_00078] for more

Comment Duration to lock.

Comment HandleId for manual Unlock

Type uint16

Variation --

Direction IN

Type uint64

Variation --

Direction OUT

information about locking the pseudonym change.

E\_OK Operation successful

information about locking the pseudonym change.

E\_NOT\_OK Operation failed

E\_NOT\_OK Operation failed

⌋ (SRS\_V2X\_00412, SRS\_V2X\_00413, SRS\_V2X\_00190)

**8.7.1.2 V2xM\_PseudonymChange**

Name V2xM\_PseudonymChange

BSW-Stack.

0 E\_OK

1 E\_NOT\_OK

**[SWS\_V2xM\_00172]** ⌈

IsService true

Variation --

Possible Errors

Operations

Variation --

Duration

HandleId

Parameters

Possible Errors

Unlock

Variation --

Lock

44 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

Comments Service for unlocking the pseudonym change. See [SWS\_V2xM\_00079] for more

Comment HandleId to unlock

Type uint64

Variation --

Direction IN

E\_OK Operation successful

E\_NOT\_OK Operation failed

Comment Security related interfaces for applications

0 E\_OK

incoming messages, to reduce ECU load.

E\_OK Operation successful

E\_NOT\_OK Operation failed

1 E\_NOT\_OK

Comments Interfaces for Applications to verify messages on demand instead of verify all

Type uint32

Variation --

Direction IN

Comment --

Variation --

Direction OUT

Type V2xM\_SecReportType

Comment TransactionId of the packet to be verified

45 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

Parameters HandleId

**8.7.1.3 V2xM\_Sec**

**[SWS\_V2xM\_00173]** ⌈

Name V2xM\_Sec

TransactionId32

SecReport

IsService true

Variation --

Possible Errors

Variation --

Parameters

Possible Errors

Operations

Verify

Possible Errors

⌋ ()

⌋ ()

**8.7.1.4 V2xM\_GeoMath**

IsService true

Variation --

Possible Errors

Variation --

Operations

Distance

Parameters

Name V2xM\_GeoMath

latitudeA

longitudeA

latitudeB

longitudeB

Comment Interfaces for Applications to math functions

0 E\_OK

1 E\_NOT\_OK

Comments Service for Calculating the distance between two geographical points

Type sint32

Variation --

Direction IN

Type sint32

Variation --

Direction IN

Type sint32

Variation --

Direction IN

Type sint32

Variation --

Direction IN

Comment Latitude of geographical point A

Comment Longitude of geographical point A

Comment Latitude of geographical point B

Comment Longitude of geographical point B

distance Comment Distance between geographical points A and B in [m].

**[SWS\_V2xM\_00180]** ⌈

46 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

Type float32

Variation --

E\_OK Operation successful

E\_NOT\_OK Operation failed

Possible Errors

HeadingInTolerance

Variation --

heading1

heading2

toleranceValue

tolerated

Parameters

Possible Errors

Direction OUT

Comments Service for Calculating if difference of heading values are within a tolerance value

Comment First heading value

Comment Next heading value

Comment Tolerated difference between heading1 and heading2

Type float32

Type float32

Type float32

Comment Return value

Type boolean

Variation --

Direction IN

Variation --

Direction IN

Variation --

Direction IN

Variation --

E\_OK Operation successful

E\_NOT\_OK Operation failed

Direction OUT

47 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

⌋ ()

<span id="page-47-0"></span>**8.7.2 Implementation Data Types**

**[SWS\_V2xM\_91000]** ⌈

Kind Type

from uint8

Derived

Range

Name V2xM\_SecReportType

**8.7.2.1 ImplementationDataType V2xM\_SecReportType**

Decapsulation (verify or decrypt)

Description Used to describe the security report after invocation of security services for

V2X\_SECREP\_SUCCESS 0x00

V2X\_SECREP\_FALSE\_SIGNATURE 0x01

V2X\_SECREP\_INVALID\_CERTIFICATE 0x02

V2X\_SECREP\_REVOKED\_CERTIFICATE 0x03

V2X\_SECREP\_INCONSISTENT\_CHAIN 0x04

V2X\_SECREP\_INVALID\_TIMESTAMP 0x05

V2X\_SECREP\_DUPLICATE\_MESSAGE 0x06

V2X\_SECREP\_INVALID\_MOBILITY\_DATA 0x07

V2X\_SECREP\_UNSIGNED\_MESSAGE 0x08

V2X\_SECREP\_SIGNER\_CERTIFICATE\_NOT\_FOUND 0x09

48 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

Indicating security service has successfully executed

Indicating false signature

Indicating invalid certificate

Indicating revoked certificate

Indicating inconsistent certificate chain

Indicating invalid timestamp

Indicating duplicate message

Indicating invalid mobility data

Indicating unsigned message

Indicating signer certificate not

found

V2X\_SECREP\_UNSUPPORTED\_SIGNER\_IDENTIFIER\_TYPE 0x0a

V2X\_SECREP\_INCOMPATIBLE\_PROTOCOL 0x0b

V2X\_SECREP\_UNENCRYPTED\_MESSAGE 0x0c

V2X\_SECREP\_DECRYPTION\_ERROR 0x0d

V2X\_SECREP\_NONE 0xff

latitude sint32 Latitude [1/10 microdegree]

longitude sint32 Longitude [1/10 microdegree]

altitude sint32 Altitude [1/100 m]

speed sint16 Speed [1/100 m/s]

timestamp uint32 Timestamp [ms]

heading uint16 Heading [1/10 degrees]

semiMajorConfidence uint16 From position confidence ellipse

semiMinorConfidence uint16 From position confidence ellipse

semiMajorOrientation uint16 From position confidence ellipse

informationValid boolean Indicates that position information is valid

**8.7.2.2 ImplementationDataType V2xM\_PositionAndTimeType**

Variation --

via Rte\_V2xM\_Type.h

**[SWS\_V2xM\_00047]** ⌈

Kind Structure

Name V2xM\_PositionAndTimeType

Available

Elements

⌋ ()

49 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

pai boolean Positional accuracy indicator

AUTOSAR CP Release 4.4.0

Indicating unsupported signer identifier type

Indicating incompatible protocol

Indicating unencrypted message

Indicating decryption error

Indicating no security service has been executed.

Description Position and time related information as defined within [23] chapter 7.2.

Kind ProvidedPort Interface V2xM\_GeoMath

Kind ProvidedPort Interface V2xM\_PseudonymChange

Kind ProvidedPort Interface V2xM\_Sec

Description Service port for security operations of V2X messages.

Description Service port for pseudonym lock and unlock requests.

Description Service port for geographical calculation requests.

<span id="page-49-0"></span>⌋ ()

Variation --

**8.7.3 Ports**

Available via Rte\_V2xM\_Type.h

**8.7.3.1 V2xM\_V2xM\_GeoMath**

Name V2xM\_GeoMath

**8.7.3.2 V2xM\_V2xM\_PseudonymChange**

Name V2xM\_PseudonymChange

**[SWS\_V2xM\_00192]** ⌈

Variation --

**[SWS\_V2xM\_00193]** ⌈

Variation --

**8.7.3.3 V2xM\_V2xM\_Sec**

Name V2xM\_Sec

**8.7.3.4 V2xM\_V2xM\_Vdp**

**[SWS\_V2xM\_00195]** ⌈ Name V2xM\_Vdp

**[SWS\_V2xM\_00194]** ⌈

Variation --

⌋ ()

⌋ ()

⌋ ()

50 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

Kind ProvidedPort Interface V2xM\_Vdp

Provider SW-C.

Variation --

⌋ ()

Description Service port for exchange of vehicle related data. This port is used by the Vehicle Data

51 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

«module» V2xBtp

V2xFac\_Init(const void \*)

V2xBtp\_Init(void\*)

<span id="page-51-0"></span>**9 Sequence diagrams**

«module» V2xM

<span id="page-51-1"></span>**9.1 V2xM\_Init – Time initialization**

V2xM\_GetRefTimePtr(Std\_ReturnType, uint32\*\* const\*)

**Figure 9-1: V2xM\_Init - Time initialization**

«module» V2xGn

V2xM\_Init(const void \*)

V2xGn\_Init(const void \*)

«module» EcuM

V2xM\_GetRefTimePtr(Std\_ReturnType, uint32\*\* const\*)

52 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

«module» V2xFac

<span id="page-52-0"></span>**9.2 Position and time update V2xGn**

«module» V2xM

V2xM\_Vdp\_SetPositionAndTime(positionAndTime: V2xM\_PositionAndTimeType)

loop Every 100ms (V2xGn\_MainFunction)

V2xM\_GetPositionAndTime(Std\_ReturnType, V2xM\_PositionAndTimeType\*)

Update ECU time (Gpt, StbM or other means)

Vehicle Data Provider SW-C

loop Application activation interval

**Figure 9-2: Position and time update V2xGn**

53 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

«module» V2xGn

«module» V2xGn

<span id="page-53-0"></span>**9.3 Position and time update V2xFac**

«module» V2xFac

«module» V2xBtp

V2xGn\_Transmit(V2x\_GnTxResultType, uint16, const V2xGn\_TxParamsType\*, uint16)

V2xBtp\_CopyTxData(Std\_ReturnType, uint16, uint8\*, uint16\*\*)

V2xFac\_RxIndication(uint32, const V2xFac\_RxParamsType\*, uint16, const uint8\*)

V2xBtp\_Transmit(Std\_ReturnType, uint16, const V2xBtp\_TxParamsType\*, uint16, const uint8\*)

V2xBtp

Timestamp comparison()

V2xBtp\_RxIndication(uint32, const V2xBtp\_RxParamsType\*, uint16, const uint8\*)

Check CAM generation()

Generate CAM()

«module» V2xM

loop V2xFac\_CaBs\_MainFunction

V2xM\_GetPositionAndTime(Std\_ReturnType, V2xM\_PositionAndTimeType\*)

<span id="page-53-1"></span>**Figure 9-3: Position and time update V2xFac**

**9.4 Time handling at reception**

<span id="page-53-2"></span>Figure 9-4 – Time handling at reception

**9.5 Initialization of Wireless Drivers**

V2xGn\_RxIndication()

«module» V2xGn

«module» EthIf

alt Timestamp [valid]

54 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

The Initialization of the Wireless Ethernet Driver and the Wireless Ethernet

Transceiver Driver shall be done as depicted in [Figure 9-5.](#page-54-0)

AUTOSAR CP Release 4.4.0

Update position and time in GN header()

Packet transmission via EthIf()

Protocol operations()

V2xFac\_V2xApplRxIndication\_xxx()

«module» V2X Application SW-C

«module» V2xFac

55 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

<span id="page-54-0"></span>Figure 9-5: WEth and WEthTrcv initialization

<span id="page-55-0"></span>**10 Configuration specification**

**10.1Containers and configuration parameters**

<span id="page-55-2"></span>meanings of the parameters describe Chapters [7](#page-14-0) and Chapter [8.](#page-22-0)

*Module Description* Configuration of the V2xM (V2XManagement) module.

<span id="page-55-4"></span>V2xMGeneral 1 General configuration of V2xM module.

V2xM.

**10.1.1 Variants**

**10.1.2 V2xM**

*SWS Item* 

<span id="page-55-3"></span>(SRS\_BSW\_00345)

*Included Containers* 

**10.1.3 V2xMConfig**

*Configuration Parameters* 

*Included Containers* 

*Module Name V2xM*

*Post-Build Variant Support* false

*Supported Config Variants* VARIANT-PRE-COMPILE

*SWS Item* **ECUC\_V2xM\_00001 :** 

*Container Name* V2xMConfig

*Container Name Multiplicity Scope / Dependency* 

*Container Name Multiplicity Scope / Dependency* 

Chapter 10.1 specifies the structure (containers) and the parameters of the module

<span id="page-55-1"></span>Chapter 10.2 specifies additionally published information of the module V2xM.

The following chapters summarize all configuration parameters. The detailed

**[SWS\_V2xM\_00191]** ⌈ The V2xM module only supports VARIANT-PRE-COMPILE ⌋

V2xMConfig 1 This container contains the configuration parameters and sub

*Description* This container contains the configuration parameters and sub containers of

the AUTOSAR V2xM module.

V2xMSecurityConfig 1 Configuration of the security services of V2xM.

containers of the AUTOSAR V2xM module.

56 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

<span id="page-56-0"></span>**10.1.4 V2xMSecurityConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_V2xM\_00007 :** 

*Parent Container* V2xMSecurityConfig

*Name* V2xMSignatureGenerationConfigRef

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_V2xM\_00003 :** 

*Parent Container* V2xMSecurityConfig

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_V2xM\_00002 :**  *Container Name* V2xMSecurityConfig

*SWS Item* **ECUC\_V2xM\_00005 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_V2xM\_00004 :** 

*Parent Container* V2xMSecurityConfig

*Parent Container* V2xMSecurityConfig

*Description* Configuration of the security services of V2xM.

*Value Configuration Class Pre-compile time* X All Variants

certificates.

*Description* Switches the Verification on Demand (VoD) ON or OFF.

true: enabled (ON)

false: disabled (OFF)

*Link time* -- *Post-build time* --

*Description* Reference to NVRAM block containing the none volatile data of long term

*Name* V2xMSecurityNvMBlockDescriptorLongTermCertificates

*Type* Symbolic name reference to [ NvMBlockDescriptor ]

*Link time* -- *Post-build time* --

*Name* V2xMSecurityNvMBlockDescriptorPseudonymCertificates

pseudonym certificates.

*Type* Symbolic name reference to [ NvMBlockDescriptor ]

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ CsmSignatureGenerateConfig ]

*Description* Reference to NVRAM block containing the none volatile data of

*Link time* -- *Post-build time* --

*Description* Select CSM service configuration that is used for authentication.

*Value Configuration Class Pre-compile time* X All Variants

*Name* V2xMSecurityVerificationOnDemand

57 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

*Post-Build Variant Value* false

*Multiplicity* 1

<span id="page-57-0"></span>*No Included Containers* 

**10.1.5 V2xMGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Range* ]0 .. 0.1[ *Default value* 0.1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* V2xMGeneral

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_V2xM\_00008 :** 

*SWS Item* **ECUC\_V2xM\_00009 :**  *Name* V2xMDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_V2xM\_00015 :**  *Name* V2xMMainFunctionPeriod

*Type* EcucFloatParamDef

[s]

*Description* General configuration of V2xM module.

OFF.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* V2xMGeneral

*Parent Container* V2xMGeneral

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_V2xM\_00006 :** 

*Parent Container* V2xMSecurityConfig

*Name* V2xMSignatureVerifyConfigRef

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ CsmSignatureVerifyConfig ]

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Select CSM service configuration that is used for authentication.

*Link time* -- *Post-build time* --

58 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

*Description* This parameter defines the schedule period of V2xM\_MainFunction.Unit:

*Description* Switches the Default Error Tracer (Det) detection and notification ON or

true: enabled (ON)

false: disabled (OFF)

*Link time* -- *Post-build time* --

*Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* V2xMGeneral

*Scope / Dependency* scope: local

*Parent Container* V2xMGeneral

*Multiplicity* 1

*Post-Build Variant Value* false

*SWS Item* **ECUC\_V2xM\_00011 :**  *Name* V2xMNvMBlockDescriptor

*Multiplicity* 0..1

*Post-Build Variant Value* false

*SWS Item* **ECUC\_V2xM\_00013 :** 

*Name* V2xMGptChannelConfigurationRef

*Description* Reference to General Purpose Timer.

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_V2xM\_00010 :**  *Name* V2xMVersionInfoApi *Parent Container* V2xMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_V2xM\_00012 :**  *Name* V2xMEthIfCtrlRef *Parent Container* V2xMGeneral

*Value Configuration Class Pre-compile time* X All Variants

Module.

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ EthIfController ]

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

true: enabled (ON)

false: disabled (OFF)

*Link time* -- *Post-build time* --

should be read and written to.

*Link time* -- *Post-build time* --

*Type* Symbolic name reference to [ GptChannelConfiguration ]

*Link time* -- *Post-build time* --

*Description* Reference to NVRAM block containing the none volatile data.

*Type* Symbolic name reference to [ NvMBlockDescriptor ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to EthIf controller where the channel and radio parameters

*Description* Enable/disables the API for reading the version information of the V2xM

59 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X All Variants

*Name* V2xMStbMSynchronizedTimeBaseRef

*Description* Reference to synchronized time-base.

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Parent Container* V2xMGeneral

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Post-Build Variant Value* false

*No Included Containers* 

*SWS Item* **ECUC\_V2xM\_00014 :** 

*Link time* -- *Post-build time* --

*Type* Symbolic name reference to [ StbMSynchronizedTimeBase ]

*Link time* -- *Post-build time* --

60 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -

<span id="page-60-0"></span>**11 Not applicable requirements**

61 of 61 Document ID 796: AUTOSAR\_SWS\_V2XManagement - AUTOSAR confidential -