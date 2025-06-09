Added option to send default authentication information Added an authentic PDU length

Added new options to override the

Minor corrections / clarifications /

Changed Document Status from

 Handle Dynamic length PDUs Added option to send wrong Authentication Information

Provide failed verification status to

Minor corrections / clarifications /

 Clarify new authentication data layout with optional parameters.

Clarified the details for SW-C

Minor corrections / clarifications /

editorial changes; For details please refer to the Change Documentation.

Freshness Value Manager (Section

editorial changes; For details please refer to the Change Documentation.

editorial changes; For details please refer to the Change Documentation

Onboard Communication

header

verification status

Final to published

application.

11).

**Document Title** Specification of Secure

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

**Document Identification No** 654

1 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Handle freshness in external

New feature to send authenticator in

Secured diagnostic communication

parameter AuthInfoTxLength to 1 Changed the type of the parameter

SecOC\_AssociateKey() to uint16

editorial changes; For details please refer to the Change Documentation

Minor corrections / clarifications /

freshness manager

an additional message

Increase minimum value of

keyID of the interface

Initial Release

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release

Management

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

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

3 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

1 [Introduction and functional overview................................................................](#page-7-0) 8 2 [Acronyms, abbreviations and definitions........................................................](#page-9-0) 10

2.1 Acronyms and abbreviations [.......................................................................](#page-9-1) 10 2.2 [Definitions....................................................................................................](#page-9-2) 10

3 Related documentation [..................................................................................](#page-11-0) 12

4 [Constraints and assumptions.........................................................................](#page-13-0) 14

5 Dependencies to other modules [....................................................................](#page-14-0) 15

6 [Requirements traceability...............................................................................](#page-15-0) 16 7 [Functional specification..................................................................................](#page-27-0) 28

7.1 [Specification of the security solution............................................................](#page-27-1) 28 7.1.1 [Basic entities of the security solution](#page-28-0) .................................................... 29 7.1.2 [Authentication of I-PDUs.......................................................................](#page-37-0) 38 7.1.3 [Verification of I-PDUs............................................................................](#page-38-0) 39 7.1.4 [Adaptation in case of asymmetric approach](#page-41-0) ......................................... 42 7.2 [Relationship to PduR...................................................................................](#page-41-1) 42 7.3 [Initialization..................................................................................................](#page-42-0) 43 7.4 [Authentication of outgoing PDUs.................................................................](#page-43-0) 44 7.4.1 [Authentication during direct transmission](#page-45-0) ............................................. 46 7.4.2 [Authentication during triggered transmission](#page-46-0) ........................................ 47 7.4.3 [Authentication during transport protocol transmission](#page-48-0) .......................... 49 7.4.4 [Error handling and cancelation of transmission](#page-50-0) .................................... 51 7.5 Verification of incoming PDUs [.....................................................................](#page-51-0) 52 7.5.1 [Verification during bus interface reception](#page-54-0) ............................................ 55 7.5.2 [Verification during transport protocol reception.....................................](#page-55-0) 56 7.5.3 [Skipping Authentication for Secured I-PDUs at SecOC........................](#page-57-0) 58 7.5.4 [Error handling and discarding of reception](#page-57-1) ........................................... 58 7.6 Gateway functionality [..................................................................................](#page-59-0) 60 7.7 [Multicore Distribution...................................................................................](#page-59-1) 60 7.8 Error Classification [......................................................................................](#page-59-2) 60 7.8.1 Development Errors [..............................................................................](#page-59-3) 60 7.8.2 [Runtime Errors......................................................................................](#page-60-0) 61 7.8.3 Transient Faults [....................................................................................](#page-60-1) 61 7.8.4 Production Errors [..................................................................................](#page-60-2) 61 7.8.5 [Extended Production Errors..................................................................](#page-60-3) 61 7.9 [Error detection.............................................................................................](#page-60-4) 61

4.1 Applicability to car domains [.........................................................................](#page-13-1) 14

5.1 [Dependencies to PduR................................................................................](#page-14-1) 15 5.2 [Dependencies to CSM.................................................................................](#page-14-2) 15 5.3 Dependencies to the RTE [...........................................................................](#page-14-3) 15

3.1 [Input documents..........................................................................................](#page-11-1) 12 3.2 Related standards and norms [.....................................................................](#page-12-0) 13 3.3 Related specification [...................................................................................](#page-12-1) 13

**Table of contents**

4 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

8.8.4 Ports [.....................................................................................................](#page-97-0) 98 8.8.5 Implementation Data Types [..................................................................](#page-98-0) 99

9 Sequence diagrams [.....................................................................................](#page-101-0) 102

10 [Configuration specification...........................................................................](#page-112-0) 113

10.1 [Containers and configuration parameters](#page-112-1) .............................................. 113 10.1.1 [SecOC.............................................................................................](#page-115-0) 116 10.1.2 SecOCGeneral [................................................................................](#page-117-0) 118 10.1.3 [SecOCSameBufferPduCollection](#page-121-0) .................................................... 122 10.1.4 [SecOCRxPduProcessing.................................................................](#page-122-0) 123 10.1.5 [SecOCRxSecuredPduLayer............................................................](#page-127-0) 128 10.1.6 [SecOCRxSecuredPdu.....................................................................](#page-127-1) 128 10.1.7 SecOCRxAuthenticPduLayer [..........................................................](#page-128-0) 129 10.1.8 SecOCRxSecuredPduCollection [.....................................................](#page-129-0) 130 10.1.9 SecOCRxCryptographicPdu [............................................................](#page-130-0) 131 10.1.10 SecOCRxAuthenticPdu [...................................................................](#page-131-0) 132 10.1.11 [SecOCTxPduProcessing.................................................................](#page-132-0) 133 10.1.12 [SecOCTxAuthenticPduLayer...........................................................](#page-135-0) 136 10.1.13 SecOCTxSecuredPduLayer [............................................................](#page-136-0) 137 10.1.14 SecOCTxSecuredPdu [.....................................................................](#page-137-0) 138 10.1.15 [SecOCTxSecuredPduCollection......................................................](#page-138-0) 139 10.1.16 [SecOCTxAuthenticPdu....................................................................](#page-138-1) 139 10.1.17 SecOCTxCryptographicPdu [............................................................](#page-139-0) 140 10.1.18 [SecOCUseMessageLink..................................................................](#page-140-0) 141 10.1.19 [SecOCTxPduSecuredArea..............................................................](#page-141-0) 142 10.1.20 SecOCRxPduSecuredArea [.............................................................](#page-141-1) 142 10.2 [Published Information.............................................................................](#page-142-0) 143

9.1 [Authentication of outgoing PDUs...............................................................](#page-102-0) 103 9.1.1 [Authentication during direct transmission](#page-102-1) ........................................... 103 9.1.2 [Authentication during triggered transmission](#page-103-0) ...................................... 104 9.1.3 [Authentication during transport protocol transmission](#page-104-0) ........................ 105 9.1.4 [Authentication with upper layer transport protocol](#page-106-0) .............................. 107 9.2 Verification of incoming PDUs [...................................................................](#page-107-0) 108 9.2.1 [Verification during direct reception......................................................](#page-107-1) 108 9.2.2 [Verification during transport protocol reception...................................](#page-108-0) 109 9.2.3 [Verification with upper layer transport protocol](#page-109-0) ................................... 110 9.3 Re-authentication Gateway [.......................................................................](#page-110-0) 111 9.4 [Freshness Handling...................................................................................](#page-111-0) 112

6 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

11 [Annex A: Application hints for the development of SW-C Freshness Value](#page-143-0) 

[Manager.......................................................................................................](#page-143-0) 144

11.1 [Overview of freshness value construction..............................................](#page-143-1) 144 11.2 [Freshness Value Based on Single Freshness Counter..........................](#page-143-2) 144 11.3 [Freshness Value Based on Single Freshness Timestamp.....................](#page-144-0) 145 11.4 [Freshness Value Based on Multiple Freshness Counters......................](#page-146-0) 147 11.4.1 [Definition of Freshness Value..........................................................](#page-148-0) 149 11.4.2 [Synchronization Message Format](#page-152-0) ................................................... 153 11.4.3 [Processing of FV Management Master............................................](#page-152-1) 153 11.4.4 [Processing of Slave ECUs...............................................................](#page-153-0) 154

[A Not applicable requirements................................................................................](#page-160-0) 161

7 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

<span id="page-7-0"></span>**1 Introduction and functional overview**

asymmetric authentication approaches can be used.

module.

This specification is the AUTOSAR Secure Onboard Communication (SecOC) module Software Specification. It is based on AUTOSAR SecO[C\[5\]](#page-11-2) and specifies how the requirements of the AUTOSAR SecOC SRS shall be realized. It describes the basic security features, the functionality and the API of the AUTOSAR SecOC

The SecOC module aims for resource-efficient and practicable authentication mechanisms for critical data on the level of PDUs. The authentication mechanisms shall be seamlessly integrated with the current AUTOSAR communication systems. The impact with respect to resource consumption should be as small as possible in order to allow protection as add-on for legacy systems. The specification is based on the assumption that mainly symmetric authentication approaches with message authentication codes (MACs) are used. They achieve the same level of security with much smaller keys than asymmetric approaches and can be implemented compactly and efficiently in software and in hardware. However, the specification provides the necessary level of abstraction so that both, symmetric approaches as well as

The SecOC module integrates on the level of the AUTOSAR PduR. **[Figure 1](#page-7-1)** shows the integration of the SecOC module as part of the Autosar communication stack.

8 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

**Figure 1: Integration of the SecOC BSW**

<span id="page-7-1"></span>In this setting,PduR is responsible to route incoming and outgoing security related I-PDUs to the SecOC module. The SecOC module shall then add or process the security relevant information and shall propagate the results in the form of an I-PDU back to the PduR. PduR is then responsible to further route the I-PDUs.Moreover, the SecOC module makes use of the cryptographic services provided by the CSM and interacts with the Rte to allow key and counter management. The SecOC

module shall support all kind of communication paradigms and principles that are supported by PduR, especially Multicast communications, Transport Protocols and the PduR Gateway. The following sections provide a detailed specification of SecOC

interfaces, functionality and configuration.

9 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

<span id="page-9-0"></span>**2 Acronyms, abbreviations and definitions**

<span id="page-9-1"></span>**2.1 Acronyms and abbreviations**

FV Freshness Value FM Freshness Manager

*Description:*

SecOC Secure Onboard Communication MAC Message Authentication Code

Secured I-PDU.

PDU.

CSM The AUTOSAR Crypto Service Manager

*Abbreviation / Acronym:*

<span id="page-9-2"></span>**2.2 Definitions**

from [\[14\]](#page-11-3) are used:

Authentication Information

*Term: Description:*

10 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Data integrity Data integrity is the property whereby data has not been altered in

For this document the definitions of data integrity, authentication, entity authentication, data origin, message authentication and transaction authentication

Authentic I-PDU An Authentic I-PDU is an arbitrary AUTOSAR I-PDU the content of

Authentication Authentication is a service related to identification. This function

modified, the source has changed).

by SecOC to realize the Secured I-PDU Authenticator Authenticator is data that is used to provide message

different properties and constraints.

which is secured during network transmission by means of the

The secured content comprises the complete I-PDU or a part of the I-

applies to both entities and information itself. Two parties entering into a communication should identify each other. Information delivered over a channel should be authenticated as to origin, date of origin, data content, time sent, etc. For these reasons, this aspect of cryptography is usually subdivided into two major classes: entity authentication and data origin authentication. Data origin authentication implicitly provides data integrity (for if a message is

The Authentication Information consists of a Freshness Value (or a part thereof) and an Authenticator (or a part thereof). Authentication Information are the additional pieces of information that are added

authentication. In general, the term Message Authentication Code (MAC) is used for symmetric approaches while the term Signature

an unauthorized manner since the time it was created, transmitted, or stored by an authorized source. To assure data integrity, one should have the ability to detect data manipulation by unauthorized parties. Data manipulation includes such things as insertion,

or Digital Signature refers to asymmetric approaches having

Data origin authentication is a type of authentication whereby a party is corroborated as the (original) source of specified data created at some (typically unspecified) time in the past. By

In unilateral authentication, one side proves identity. The requesting side is not even authenticated to the extent of proving that it is allowed to request authentication. In bilateral authentication, the requester is also authenticated at least (see below) to prove the privilege of requesting. There is an efficient and more secure way to authenticate both endpoints, based on the bilateral authentication described above. Along with the authentication (in the second message) requested initially by the receiver (in the first message), the sender also requests an authentication. The receiver sends a third message providing the authentication requested by the sender. This is only three messages (in contrast to four with two

Entity authentication is the process whereby one party is assured (through acquisition of corroborative evidence) of the identity of a second party involved in a protocol, and that the second has actually participated (i.e., is active at, or immediately prior to, the

Note: Entity authentication means to prove presence and operational readiness of a communication endpoint. This is for example often done by proving access to a cryptographic key and knowledge of a secret.It is necessary to do this without disclosing either key or secret.Entity authentication can be used to prevent record-and-replay attacks. Freshness of messages only complicates them by the need to record a lifetime and corrupt either senders or receivers (real-time) clock.Entity authentication is triggered by the receiver, i.e. the one to

Record and replay attacks on entity authentication are usually prevented by allowing the receiver some control over the authentication process.In order to prevent the receiver from using this control for steering the sender to malicious purposes or from determining a key or a secret ("oracle attack"), the sender can add more randomness.If not only access to a key (implying membership to a privileged group) but also individuality is to be proven, the sender additionally

Message authentication is a term used analogously with data origin authentication. It provides data origin authentication with respect to the original message source (and data integrity, but no uniqueness

Transaction authentication denotes message authentication augmented to additionally provide uniqueness and timeliness guarantees on data (thus preventing undetectable message

an Authentic I-PDU supplemented by additional Authentication

definition, data origin authentication includes data integrity.

deletion, and substitution.

unilateral messages).

time the evidence is acquired).

Data origin authentication

Distinction unilateral/ bilateral

authentication

Entity

authentication

Message authentication

Transaction authentication

11 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Secured I-PDU A Secured I-PDU is an AUTOSAR I-PDU that contains Payload of

be convinced, while the sender has to react by convincing.

adds and authenticates its unique identification.

and timeliness guarantees).

Information.

replay).

<span id="page-11-0"></span>**3 Related documentation**

[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

[4] Specification of Communication

[6] Specification of I-PDU Multiplexer

AUTOSAR\_SWS\_PduRouter.pdf

[10] Software Component Template,

Surfaces, USENIX Security 2011

Cryptography. CRC Press, 1996.

[8] Specification of Crypt Service Manager

AUTOSAR\_SWS\_CryptoServiceManager.pdf

IEEE Symposium on Security and Privacy

[mplate\\_063/AUTOSAR\\_TPS\\_SystemTemplate.pdf](https://svn3.autosar.org/repos2/work/24_Sources/branches/R4.0/TPS_SystemTemplate_063/AUTOSAR_TPS_SystemTemplate.pdf)

[7] Specification of PDU Router

[9] System Template,

AUTOSAR\_SWS\_I-PDUMultiplexer.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] AUTOSAR General Requirements on Basic Software Modules

<span id="page-11-4"></span>[3] AUTOSAR General Specification for Basic Software Modules

AUTOSAR\_SWS\_COM - Specification of Communication

<span id="page-11-2"></span>[5] AUTOSAR SecOC Software Requirements Specification AUTOSAR\_SRS\_SecureOnboardCommunication.pdf

<span id="page-11-1"></span>**3.1 Input documents**

12 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

<span id="page-11-3"></span>[14] A. J. Menezes, P. C. van Oorschot, and S. A. Vanstone. Handbook of Applied

[https://svn3.autosar.org/repos2/work/24\\_Sources/branches/R4.0/TPS\\_SystemTe](https://svn3.autosar.org/repos2/work/24_Sources/branches/R4.0/TPS_SystemTemplate_063/AUTOSAR_TPS_SystemTemplate.pdf)

[https://svn3.autosar.org/repos2/work/24\\_Sources/branches/R4.0/TPS\\_SoftwareC](https://svn3.autosar.org/repos2/work/24_Sources/branches/R4.0/TPS_SoftwareComponentTemplate_062/AUTOSAR_TPS_SoftwareComponentTemplate.pdf) [omponentTemplate\\_062/AUTOSAR\\_TPS\\_SoftwareComponentTemplate.pdf](https://svn3.autosar.org/repos2/work/24_Sources/branches/R4.0/TPS_SoftwareComponentTemplate_062/AUTOSAR_TPS_SoftwareComponentTemplate.pdf)

[11] Koscher et al: Experimental Security Analysis of a Modern Automobile, 2010

[12] Checkoway et al: Comprehensive Experimental Analyses of Automotive Attack

[13] Auguste Kerckhoffs, 'La cryptographie militaire', Journal des sciences

militaires, vol. IX, pp. 5–38, Jan. 1883, pp. 161–191, Feb. 1883.

[15] Danny Dolev and Andrew C. Yao: On the security of public key protocols, In

<span id="page-12-2"></span>[16] M. Dworkin: Recommendation for Block Cipher Modes of Operation: The CMAC Mode for Authentication, U.S. Department of Commerce, Information Technology Laboratory (ITL), National Institute of Standards and Technology (NIST), Gaithersburg, MD, USA, NIST Special Publication 800-38B, 2005

[18] National Institute of Standards and Technology (NIST): FIPS-180-4, Secure

<span id="page-12-3"></span>[19] FIPS Pub 197: Advanced Encryption Standard (AES), U.S. Department of Commerce, Information Technology Laboratory (ITL), National Institute of

Processing Standards Publication, 2001, electronically available at

<http://csrc.nist.gov/publications/fips/fips197/fips-197.pdf>

Standards and Technology (NIST), Gaithersburg, MD, USA, Federal Information

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

Thus, the SWS BSW General specificatio[n\[3\]](#page-11-4) shall be considered as an additional

Hash Standard (SHS), March 2012, available electronically at <http://csrc.nist.gov/publications/fips/fips180-4/fips-180-4.pdf>

Foundations of Computer Science, SFCS 1981

[17] IEC 7498-1 The Basic Model, IEC Norm, 1994

<span id="page-12-0"></span>**3.2 Related standards and norms**

<span id="page-12-1"></span>**3.3 Related specification**

[\[3\],](#page-11-4) which is also valid for SecOC module

set of requirements for the AUTOSAR SecOC module.

13 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

<span id="page-13-0"></span>**4 Constraints and assumptions**

<span id="page-13-1"></span>**4.1 Applicability to car domains**

This document is applicable for AUTOSAR release 4.3.

The SecOC module is used in all ECUs where secure communication is necessary.

The SecOC module has not been specified to work with MOST and LIN communication networks. With MOST not being specifically supported,the

applicability to multimedia and telematic car domains may be limited.

14 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

<span id="page-14-0"></span>**5 Dependencies to other modules**

<span id="page-14-1"></span>configuration items are consistent between the modules.

the API of the communication interface modules,

the API of the Transport Protocol Modules,

<span id="page-14-2"></span>requires the respective API function of the PduR.

the MAC-generate interface (Csm\_MacGenerate),

the Signature-verify interface (Csm\_SignatureVerify),

the Signature-generate interface (Csm\_SignatureGenerate),

The API functions are specified in more detail in Section [0.](#page-64-0)

scheduler calling the functions SecOC\_MainFunctionRx and

the MAC-verify interface (Csm\_MacVerify),

<span id="page-14-3"></span>**5.3 Dependencies to the RTE**

 SecOC\_VerificationStatus SecOC\_VerifyStatusOverride.

and SecOCMainFunctionPeriodTx.

**5.1 Dependencies to PduR**

interface modules.

**5.2 Dependencies to CSM**

namely

This chapter lists all the features from other modules that are used by the AUTOSAR

The SecOC module depends on the API and capabilities of the PduR. It provides the

the API of the upper layer modules which process I-PDUs originating from communication

To serve the PduR with the results of the security processing, the SecOC module

The SecOC module depends on cryptographic algorithms that are provided in AUTOSAR by the CSM module. The SecOC module requires API functions to generate and verify Cryptographic Signatures or Message Authentication Codes,

SecOC module and functionalities that are provided by the AUTOSAR SecOC module to other modules. Because the SecOC module deals with I-PDUs that are

either sourced or sunk by other modules, care should be taken that shared

upper and lower layer API functions required by the PDU Router, namely

the API of the upper layer modules which use transport protocol modules,

15 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SecOC\_MainFunctionTx at a period as configured in SecOCMainFunctionPeriodRx

The SecOC module provides an API with management functions. This API contains the following API functions that are provided as Service Interfaces by the RTE.

The Rte includes the BSW-Scheduler. The SecOC module relies on the BSW-

SWS\_SecOC\_00107

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00106

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

<span id="page-15-0"></span>**6 Requirements traceability**

SRS\_BSW\_00003 All software modules shall

SRS\_BSW\_00004 All Basic SW Modules shall

include files

SRS\_BSW\_00005 Modules of the µC Abstraction

interfaces

dependent.

SRS\_BSW\_00007 All Basic SW Modules written

SRS\_BSW\_00009 All Basic SW Modules shall be

SRS\_BSW\_00010 The memory consumption of

platforms.

SRS\_BSW\_00101 The Basic Software Module

beings

layers

SRS\_BSW\_00162 The AUTOSAR Basic Software

abstraction layer

SRS\_BSW\_00161 The AUTOSAR Basic Software

SRS\_BSW\_00160 Configuration files of

SRS\_BSW\_00006 The source code of software

provide version and identification information

perform a pre-processor check of the versions of all imported

Layer (MCAL) may not have hard coded horizontal

Abstraction Layer (MCAL) shall not be processor and compiler

in C language shall conform to the MISRA C 2012 Standard.

documented according to a

all Basic SW Modules shall be documented for a defined configuration for all supported

SRS\_BSW\_00158 - SWS\_SecOC\_00999

AUTOSAR Basic SW module shall be readable for human

shall provide a microcontroller abstraction layer which provides a standardized interface to higher software

shall provide a hardware

SRS\_BSW\_00164 The Implementation of interrupt SWS\_SecOC\_00999

shall be able to initialize variables and hardware in a separate initialization function

common standard.

modules above the µC

the fulfillment of these.

The following table references the requirements specified i[n\[3\]](#page-11-4) and [\[5\]](#page-11-2) and links to

**Requirement Description Satisfied by**

16 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00153

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00103

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

service routines shall be done by the Operating System, complex drivers or modules

tested by a function defined in a common API in the Basis-

Components shall provide information about their

dependency from faults, signal qualities, driver demands

Basic-SW component that is not required in the ECU shall be configurable at pre-compile-

built inside the Basic Software Modules shall be compatible with the strategy used in the

Modules shall be identified by an unambiguous name

Modules shall only import the

Modules shall use the following data types instead of native C

SRS\_BSW\_00305 Data types naming convention SWS\_SecOC\_00999

Modules shall be compiler and

Modules shall not define global data in their header files, but in

SRS\_BSW\_00309 All AUTOSAR Basic Software SWS\_SecOC\_00999

platform independent

necessary information

Modules shall only export information needed by other

Modules shall provide configuration rules and constraints to enable plausibility checks

SRS\_BSW\_00167 All AUTOSAR Basic Software

SRS\_BSW\_00168 SW components shall be

SW

SRS\_BSW\_00171 Optional functionality of a

time

SRS\_BSW\_00172 The scheduling strategy that is

system

SRS\_BSW\_00300 All AUTOSAR Basic Software

SRS\_BSW\_00301 All AUTOSAR Basic Software

SRS\_BSW\_00302 All AUTOSAR Basic Software

modules

SRS\_BSW\_00304 All AUTOSAR Basic Software

data types

convention

the C file

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00307 Global variables naming

SRS\_BSW\_00308 AUTOSAR Basic Software

SRS\_BSW\_00170 The AUTOSAR SW

17 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_91009

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00106, SWS\_SecOC\_00107, SWS\_SecOC\_00112, SWS\_SecOC\_00113, SWS\_SecOC\_00122, SWS\_SecOC\_00124, SWS\_SecOC\_00125, SWS\_SecOC\_00126, SWS\_SecOC\_00127, SWS\_SecOC\_00128, SWS\_SecOC\_00129, SWS\_SecOC\_00130, SWS\_SecOC\_00152, SWS\_SecOC\_00157, SWS\_SecOC\_00161, SWS\_SecOC\_91008,

Modules shall indicate all global data with read-only purposes by explicitly assigning the const keyword SRS\_BSW\_00310 API naming convention SWS\_SecOC\_00999 SRS\_BSW\_00312 Shared code shall be reentrant SWS\_SecOC\_00999

> separate the interrupt frame definition from the service

Software Module file shall provide version numbers in the

AUTOSAR Basic Software Modules shall be enumerated according specific rules

Modules shall check passed API parameters for validity

routines and functions that are running in interrupt context

SRS\_BSW\_00314 All internal driver modules shall

routine

header file

SRS\_BSW\_00323 All AUTOSAR Basic Software

SRS\_BSW\_00325 The runtime of interrupt service

convention

SRS\_BSW\_00328 All AUTOSAR Basic Software

SRS\_BSW\_00330 It shall be allowed to use

SRS\_BSW\_00331 All Basic Software Modules

SRS\_BSW\_00333 For each callback function it

SRS\_BSW\_00334 All Basic Software Modules

convention

SRS\_BSW\_00335 Status values naming

SRS\_BSW\_00327 Error values naming

shall be kept short

runtime is critical

status information

Modules shall avoid the duplication of code

macros instead of functions where source code is used and

shall strictly separate error and

shall be specified if it is called from interrupt context or not

shall provide an XML file that contains the meta data

SRS\_BSW\_00336 Basic SW module shall be able SWS\_SecOC\_00999

SRS\_BSW\_00318 Each AUTOSAR Basic

SRS\_BSW\_00321 The version numbers of

18 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SWS\_SecOC\_00166

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00166

SWS\_SecOC\_91009

SWS\_SecOC\_00106

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00102, SWS\_SecOC\_00164,

SWS\_SecOC\_00112, SWS\_SecOC\_00113, SWS\_SecOC\_00122, SWS\_SecOC\_00127, SWS\_SecOC\_00128, SWS\_SecOC\_00129, SWS\_SecOC\_00130, SWS\_SecOC\_91008,

SWS\_SecOC\_00106, SWS\_SecOC\_00107, SWS\_SecOC\_00119, SWS\_SecOC\_00124, SWS\_SecOC\_00125, SWS\_SecOC\_00126, SWS\_SecOC\_00152, SWS\_SecOC\_00161

SWS\_SecOC\_00101, SWS\_SecOC\_00102, SWS\_SecOC\_00114, SWS\_SecOC\_00164,

to shutdown

relevant error status

contains all needed

AUTOSAR ECU out of modules provided as source code and modules provided as object code, even mixed

specification and configuration of Basic SW modules shall be preferably in physical time unit

Modules shall provide at least a basic set of module files

different instances of BSW drivers shall be in place

Modules shall allow the enabling/disabling of detection and reporting of development

call a standard return type shall

functions implemented by AUTOSAR Basic Software Modules shall be void

Modules callback functions shall avoid return types other

Modules callback functions are allowed to have parameters

standardized keywords of compiler specific scope shall be placed and organized in a compiler specific type and

than void if possible

keyword header

SRS\_BSW\_00337 Classification of development errors

SRS\_BSW\_00339 Reporting of production

SRS\_BSW\_00343 The unit of time for

SRS\_BSW\_00341 Module documentation shall

informations

SRS\_BSW\_00342 It shall be possible to create an

SRS\_BSW\_00346 All AUTOSAR Basic Software

SRS\_BSW\_00350 All AUTOSAR Basic Software

errors.

SRS\_BSW\_00357 For success/failure of an API

SRS\_BSW\_00359 All AUTOSAR Basic Software

SRS\_BSW\_00360 AUTOSAR Basic Software

SRS\_BSW\_00361 All mappings of not

SRS\_BSW\_00358 The return type of init()

be defined

SRS\_BSW\_00347 A Naming seperation of

19 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SRS\_BSW\_00369 All AUTOSAR Basic Software SWS\_SecOC\_00107, SWS\_SecOC\_00112,

SWS\_SecOC\_00171, SWS\_SecOC\_00176

SWS\_SecOC\_91008

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00137, SWS\_SecOC\_00138

SWS\_SecOC\_00101, SWS\_SecOC\_00102, SWS\_SecOC\_00108, SWS\_SecOC\_00109, SWS\_SecOC\_00114, SWS\_SecOC\_00121, SWS\_SecOC\_00151, SWS\_SecOC\_00155, SWS\_SecOC\_00164, SWS\_SecOC\_00166, SWS\_SecOC\_00213, SWS\_SecOC\_00263, SWS\_SecOC\_00264, SWS\_SecOC\_00265

SWS\_SecOC\_00101, SWS\_SecOC\_00114

Modules shall not return specific development error

pointers as API parameter is forbidden for all AUTOSAR Basic Software Modules

of each AUTOSAR Basic Software Module shall be named according the defined

shall provide a readable module vendor identification

report wake-up reasons

return a module specific types

provide a module identifier in the header file and in the module XML description file.

being stored in memory shall be placed into separate c-files

specifications shall specify which other configuration files from other modules they use at

specifications shall specify at least in the description which other modules they require

configuration for detecting an

group configuration parameters that are defined for the same

least in the description

codes via the API

SRS\_BSW\_00371 The passing of function

SRS\_BSW\_00373 The main processing function

convention

SRS\_BSW\_00374 All Basic Software Modules

SRS\_BSW\_00375 Basic Software Modules shall

SRS\_BSW\_00377 A Basic Software Module can

boolean type

SRS\_BSW\_00378 AUTOSAR shall provide a

SRS\_BSW\_00379 All software modules shall

SRS\_BSW\_00380 Configuration parameters

SRS\_BSW\_00383 The Basic Software Module

SRS\_BSW\_00384 The Basic Software Module

SRS\_BSW\_00386 The BSW shall specify the

error

SRS\_BSW\_00388 Containers shall be used to

object

20 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SRS\_BSW\_00385 List possible error notifications SWS\_SecOC\_00077, SWS\_SecOC\_00089,

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00107

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00107

SRS\_BSW\_00389 Containers shall have names SWS\_SecOC\_00999

SRS\_BSW\_00392 Parameters shall have a type SWS\_SecOC\_00999 SRS\_BSW\_00393 Parameters shall have a range SWS\_SecOC\_00999

> specifications shall specify the scope of the configuration

> specifications shall specify the supported configuration classes for changing values and multiplicities for each parameter/container

in pre-compile time are fixed before compilation starts

achieved on object code basis in the stage after compiling and

located in a separate segment and shall be loaded after the

specifications shall list all configuration parameter

unique within the module

SRS\_BSW\_00390 Parameter content shall be

SRS\_BSW\_00394 The Basic Software Module

SRS\_BSW\_00395 The Basic Software Module

SRS\_BSW\_00396 The Basic Software Module

SRS\_BSW\_00397 The configuration parameters

SRS\_BSW\_00398 The link-time configuration is

SRS\_BSW\_00399 Parameter-sets shall be

code

SRS\_BSW\_00400 Parameter shall be selected

SRS\_BSW\_00401 Documentation of multiple

SRS\_BSW\_00402 Each module shall provide

SRS\_BSW\_00405 BSW Modules shall support

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00407 Each BSW module shall

before linking

from multiple sets of parameters after code has been loaded and started

version information

instances of configuration parameters shall be available

multiple configuration sets

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

provide a function to read out the version information of a

dedicated module implementation

parameters

dependencies

21 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00106

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00171, SWS\_SecOC\_00176

SRS\_BSW\_00408 All AUTOSAR Basic Software

rule

SRS\_BSW\_00409 All production code error ID

SRS\_BSW\_00410 Compiler switches shall have

SRS\_BSW\_00411 All AUTOSAR Basic Software

SRS\_BSW\_00413 An index-based accessing of

SRS\_BSW\_00414 Init functions shall have a

SRS\_BSW\_00416 The sequence of modules to

SRS\_BSW\_00417 Software which is not part of

SRS\_BSW\_00419 If a pre-compile time

configurable

fully operational.

separate c-file

SRS\_BSW\_00422 Pre-de-bouncing of error status

SRS\_BSW\_00423 BSW modules with AUTOSAR

Template

SRS\_BSW\_00424 BSW module main processing

SRS\_BSW\_00425 The BSW module description

objects

DEM

shall be done

defined values

Modules configuration parameters shall be named according to a specific naming

symbols are defined by the Dem module and shall be retrieved by the other BSW

Modules shall apply a naming rule for enabling/disabling the

SRS\_BSW\_00412 - SWS\_SecOC\_00999

the instances of BSW modules

pointer to a configuration structure as single parameter

the SW-C shall report error events only after the DEM is

configuration parameter is implemented as "const" it should be placed into a

information is done within the

interfaces shall be describable with the means of the SW-C

functions shall not be allowed

template shall provide means to model the defined trigger conditions of schedulable

SRS\_BSW\_00426 BSW Modules shall ensure SWS\_SecOC\_00110

to enter a wait state

be initialized shall be

modules from Dem configuration

existence of the API

22 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00102

SWS\_SecOC\_00999

SWS\_SecOC\_00112, SWS\_SecOC\_00113, SWS\_SecOC\_00122, SWS\_SecOC\_00125, SWS\_SecOC\_00127, SWS\_SecOC\_00152, SWS\_SecOC\_91008, SWS\_SecOC\_91009

data consistency of data which is shared between BSW

and documented in the BSW module description template

main processing function(s) has to be executed in a specific order or sequence

SRS\_BSW\_00429 Access to OS is restricted SWS\_SecOC\_00999

main processing functions for read/receive and write/transmit

only allowed to be called from task bodies provided by the

the possibility to define RAM segments which are not to be initialized during startup

invocation by the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call API

modules SRS\_BSW\_00427 ISR functions shall be defined

SRS\_BSW\_00428 A BSW module shall state if its

SRS\_BSW\_00432 Modules should have separate

data path

BSW Scheduler

defined in a structure

handle interrupts

macro and function

structure of BSW Modules Implementing Autosar Service

requirements from Other

Autosar Application Software shall return a Std\_ReturnType

initialized module shall return

protected if concurrent access to these registers occur

SRS\_BSW\_00452 Classification of runtime errors SWS\_SecOC\_00999

SRS\_BSW\_00433 Main processing functions are

SRS\_BSW\_00437 Memory mapping shall provide

SRS\_BSW\_00438 Configuration data shall be

SRS\_BSW\_00439 Enable BSW modules to

SRS\_BSW\_00441 Naming convention for type,

SRS\_BSW\_00448 Module SWS shall not contain

Modules

immediately

SRS\_BSW\_00449 BSW Service APIs used by

SRS\_BSW\_00450 A Main function of a un-

SRS\_BSW\_00451 Hardware registers shall be

SRS\_BSW\_00447 Standardizing Include file

SRS\_BSW\_00440 The callback function

23 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00012

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SRS\_BSW\_00453 BSW Modules shall be

harmonized

a parameter of category DATA\_REFERENCE shall be

in order to harmonize BSW

components shall be invoked

concurrently execute a service offered by a BSW module in

SRS\_BSW\_00460 Reentrancy Levels SWS\_SecOC\_00999

modules shall satisfy all interfaces requested by the

Interfaces shall have unique requirement Id / number

case sensitive regardless of the filesystem in which they are

any two files so that they only differ by the cases of their

only be called by BswM or

production error detection

the ability to heal from

production errors and extended

detection of production errors -

previously detected production

Application software

by the Basis SW

different partitions

generic module

SRS\_BSW\_00454 An alternative interface without

available.

SRS\_BSW\_00456 A Header file shall be defined

Modules

SRS\_BSW\_00458 Classification of production errors

SRS\_BSW\_00461 Modules called by generic

SRS\_BSW\_00462 All Standardized Autosar

SRS\_BSW\_00463 Naming convention of callout prototypes

SRS\_BSW\_00464 File names shall be considered

used

SRS\_BSW\_00465 It shall not be allowed to name

letters

SRS\_BSW\_00467 The init / deinit services shall

EcuM

SRS\_BSW\_00470 Execution frequency of

SRS\_BSW\_00471 Do not cause dead-locks on

SRS\_BSW\_00469 Fault detection and healing of

production errors

production errors

SRS\_BSW\_00466 Classification of extended

SRS\_BSW\_00457 Callback functions of

SRS\_BSW\_00459 It shall be possible to

24 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SWS\_SecOC\_00047, SWS\_SecOC\_00094, SWS\_SecOC\_00232, SWS\_SecOC\_00233

SWS\_SecOC\_91003, SWS\_SecOC\_91004, SWS\_SecOC\_91005, SWS\_SecOC\_91006, SWS\_SecOC\_91007, SWS\_SecOC\_91012

SWS\_SecOC\_00012, SWS\_SecOC\_00104, SWS\_SecOC\_00190, SWS\_SecOC\_00191, SWS\_SecOC\_00192, SWS\_SecOC\_00193, SWS\_SecOC\_00194, SWS\_SecOC\_00230, SWS\_SecOC\_00231, SWS\_SecOC\_00232, SWS\_SecOC\_00244, SWS\_SecOC\_00245, SWS\_SecOC\_00246, SWS\_SecOC\_00247, SWS\_SecOC\_00249, SWS\_SecOC\_00250

SWS\_SecOC\_00054, SWS\_SecOC\_00162, SWS\_SecOC\_00172, SWS\_SecOC\_00177, SWS\_SecOC\_00226, SWS\_SecOC\_00235

SWS\_SecOC\_00011, SWS\_SecOC\_00031, SWS\_SecOC\_00033, SWS\_SecOC\_00034, SWS\_SecOC\_00035, SWS\_SecOC\_00036, SWS\_SecOC\_00037, SWS\_SecOC\_00040, SWS\_SecOC\_00042, SWS\_SecOC\_00046, SWS\_SecOC\_00057, SWS\_SecOC\_00058, SWS\_SecOC\_00106, SWS\_SecOC\_00146, SWS\_SecOC\_00157, SWS\_SecOC\_00161, SWS\_SecOC\_00219, SWS\_SecOC\_00230, SWS\_SecOC\_00231, SWS\_SecOC\_00243, SWS\_SecOC\_00261, SWS\_SecOC\_00262

SWS\_SecOC\_00047, SWS\_SecOC\_00094, SWS\_SecOC\_00234, SWS\_SecOC\_00235, SWS\_SecOC\_00236, SWS\_SecOC\_00237, SWS\_SecOC\_00238, SWS\_SecOC\_00239, SWS\_SecOC\_00240, SWS\_SecOC\_00241, SWS\_SecOC\_00242, SWS\_SecOC\_00243

SWS\_SecOC\_00060, SWS\_SecOC\_00061, SWS\_SecOC\_00062, SWS\_SecOC\_00063, SWS\_SecOC\_00064, SWS\_SecOC\_00065, SWS\_SecOC\_00066, SWS\_SecOC\_00067, SWS\_SecOC\_00068, SWS\_SecOC\_00069, SWS\_SecOC\_00070, SWS\_SecOC\_00071, SWS\_SecOC\_00072, SWS\_SecOC\_00073, SWS\_SecOC\_00074, SWS\_SecOC\_00075, SWS\_SecOC\_00078, SWS\_SecOC\_00079, SWS\_SecOC\_00080, SWS\_SecOC\_00081, SWS\_SecOC\_00082, SWS\_SecOC\_00083, SWS\_SecOC\_00084, SWS\_SecOC\_00085, SWS\_SecOC\_00086, SWS\_SecOC\_00088,

SWS\_SecOC\_00999

errors

SRS\_SecOC\_00002 Range of verification retry by the receiver

SRS\_SecOC\_00003 Configuration of different

SRS\_SecOC\_00005 Initialisation of security

SRS\_SecOC\_00007 Verification retry by the receiver

SRS\_SecOC\_00010 Communication security is

information

SRS\_SecOC\_00006 Creation of a Secured I-PDU

production errors with the

SRS\_SecOC\_00001 Selection of Authentic I-PDU SWS\_SecOC\_00104 SRS\_SECOC\_00002 - SWS\_SecOC\_91005

SRS\_SECOC\_00003 - SWS\_SecOC\_91001, SWS\_SecOC\_91002,

SRS\_SECOC\_00006 - SWS\_SecOC\_91003, SWS\_SecOC\_91004

same root cause.

security properties / requirements

from an Authentic I-PDU

available for all communication paradigms of AUTOSAR

SRS\_BSW\_00472 Avoid detection of two

25 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SWS\_SecOC\_00060, SWS\_SecOC\_00061, SWS\_SecOC\_00062, SWS\_SecOC\_00063, SWS\_SecOC\_00064, SWS\_SecOC\_00065, SWS\_SecOC\_00066, SWS\_SecOC\_00067, SWS\_SecOC\_00068, SWS\_SecOC\_00069, SWS\_SecOC\_00070, SWS\_SecOC\_00071, SWS\_SecOC\_00072, SWS\_SecOC\_00073, SWS\_SecOC\_00074, SWS\_SecOC\_00075, SWS\_SecOC\_00078, SWS\_SecOC\_00079, SWS\_SecOC\_00080, SWS\_SecOC\_00081, SWS\_SecOC\_00082, SWS\_SecOC\_00083, SWS\_SecOC\_00084, SWS\_SecOC\_00085, SWS\_SecOC\_00086, SWS\_SecOC\_00088, SWS\_SecOC\_00113, SWS\_SecOC\_00124, SWS\_SecOC\_00125, SWS\_SecOC\_00126, SWS\_SecOC\_00127, SWS\_SecOC\_00128, SWS\_SecOC\_00129, SWS\_SecOC\_00130, SWS\_SecOC\_00150, SWS\_SecOC\_00152,

SWS\_SecOC\_00060, SWS\_SecOC\_00061, SWS\_SecOC\_00062, SWS\_SecOC\_00063, SWS\_SecOC\_00064, SWS\_SecOC\_00065, SWS\_SecOC\_00066, SWS\_SecOC\_00067, SWS\_SecOC\_00068, SWS\_SecOC\_00069, SWS\_SecOC\_00070, SWS\_SecOC\_00071, SWS\_SecOC\_00072, SWS\_SecOC\_00073, SWS\_SecOC\_00074, SWS\_SecOC\_00075, SWS\_SecOC\_00078, SWS\_SecOC\_00079, SWS\_SecOC\_00080, SWS\_SecOC\_00081, SWS\_SecOC\_00082, SWS\_SecOC\_00083, SWS\_SecOC\_00084, SWS\_SecOC\_00085, SWS\_SecOC\_00086, SWS\_SecOC\_00088,

SWS\_SecOC\_00119, SWS\_SecOC\_00122, SWS\_SecOC\_00142, SWS\_SecOC\_00991

SWS\_SecOC\_00076, SWS\_SecOC\_00087, SWS\_SecOC\_00151, SWS\_SecOC\_00214, SWS\_SecOC\_00215, SWS\_SecOC\_00216, SWS\_SecOC\_00217, SWS\_SecOC\_00218, SWS\_SecOC\_00225, SWS\_SecOC\_00226, SWS\_SecOC\_00227, SWS\_SecOC\_00228, SWS\_SecOC\_00229, SWS\_SecOC\_91013

SWS\_SecOC\_00047, SWS\_SecOC\_00048, SWS\_SecOC\_00050, SWS\_SecOC\_00087, SWS\_SecOC\_00121, SWS\_SecOC\_00141, SWS\_SecOC\_00148, SWS\_SecOC\_00149, SWS\_SecOC\_00160, SWS\_SecOC\_00214, SWS\_SecOC\_00215, SWS\_SecOC\_00216, SWS\_SecOC\_00236, SWS\_SecOC\_00237, SWS\_SecOC\_00238, SWS\_SecOC\_00239, SWS\_SecOC\_00240, SWS\_SecOC\_00241,

SWS\_SecOC\_00150

SWS\_SecOC\_91009

SWS\_SecOC\_00150

SWS\_SecOC\_00161

SRS\_SecOC\_00012 Support of Automotive BUS Systems

SRS\_SecOC\_00013 Support for end-to-end and

SRS\_SecOC\_00017 PDU security information override

SRS\_SecOC\_00022 Received PDU verification

failure handling

SRS\_SecOC\_00020 Security operational

SRS\_SecOC\_00021 Transmitted PDU

point-to-point protection

information persistency

authentication failure handling

26 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SRS\_SECOC\_00021 - SWS\_SecOC\_91002, SWS\_SecOC\_91012

SRS\_SECOC\_00022 - SWS\_SecOC\_91002, SWS\_SecOC\_91012

SRS\_SecOC\_00025 Authentication and verification

SRS\_SecOC\_00026 Capability to transmit data and

SRS\_SecOC\_00028 Properly match up data and

separately

when verifying

SRS\_SecOC\_00032 Interaction decoupling between

upper and lower layer modules

SWS\_BSW\_00242 Access to Meta Data SWS\_SecOC\_00212

processing time

authentication information

authentication information

SRS\_SecOC\_00029 Flexible freshness construction SWS\_SecOC\_00219, SWS\_SecOC\_00220,

SWS\_SecOC\_00248, SWS\_SecOC\_00251

SWS\_SecOC\_00173, SWS\_SecOC\_00174, SWS\_SecOC\_00175, SWS\_SecOC\_00178, SWS\_SecOC\_00179, SWS\_SecOC\_00180

SWS\_SecOC\_00201, SWS\_SecOC\_00202, SWS\_SecOC\_00203, SWS\_SecOC\_00204, SWS\_SecOC\_00205, SWS\_SecOC\_00206, SWS\_SecOC\_00207, SWS\_SecOC\_00208

SWS\_SecOC\_00203, SWS\_SecOC\_00209, SWS\_SecOC\_00210, SWS\_SecOC\_00211

SWS\_SecOC\_00221, SWS\_SecOC\_00222, SWS\_SecOC\_00223, SWS\_SecOC\_00224, SWS\_SecOC\_00225, SWS\_SecOC\_00226, SWS\_SecOC\_00227, SWS\_SecOC\_00228, SWS\_SecOC\_00229, SWS\_SecOC\_00230, SWS\_SecOC\_00231, SWS\_SecOC\_00232, SWS\_SecOC\_00233, SWS\_SecOC\_00234, SWS\_SecOC\_00235, SWS\_SecOC\_00236, SWS\_SecOC\_00237, SWS\_SecOC\_00238, SWS\_SecOC\_00239, SWS\_SecOC\_00240, SWS\_SecOC\_00241, SWS\_SecOC\_00242, SWS\_SecOC\_00243, SWS\_SecOC\_00244, SWS\_SecOC\_00245, SWS\_SecOC\_00246, SWS\_SecOC\_00247, SWS\_SecOC\_00248, SWS\_SecOC\_00249, SWS\_SecOC\_00250,

SWS\_SecOC\_00252, SWS\_SecOC\_00255

SWS\_SecOC\_00251

27 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

**Authentication and integrity protection** of sensitive data is necessary to protect correct and safe functionality of the vehicle systems – this ensures that received data

The SecOC module aims for resource-efficient and practicable authentication mechanisms of sensitive data on the level of PDUs. The approach proposed in this specification generally supports the use of symmetric and asymmetric methods for authenticity and integrity protection. Both methods roughly aim at the same goal and show major similarities in the concept, but there are also some differences due to differing technical properties of the underlying primitives. In addition, the commonly used terms for Authenticator are different. In general, the term Message Authentication Code (MAC) is used for symmetric approaches while the term signature or digital signature refers to asymmetric approaches having different

In order to ease presentation and improve legibility, the following approach is taken: The subsequent section describes the technical approach using symmetric mechanisms in some detail. Here also the common terms for symmetric primitives are used. The adaptations that need to be done in case of an asymmetric approach

The SecOC module as described in this document provides functionality necessary to verify the authenticity and freshness of PDU based communication between ECUs within the vehicle architecture. The approach requires both the sending ECU and the receiving ECU to implement a SecOC module. Both SecOC modules are integrated providing the upper and lower layer PduR APIs on the sender and receiver side. The

To provide message freshness, the SecOC module on the sending and receiving side get freshness from an external Freshness Manager for each uniquely identifiable

On the sender side, the SecOC module creates a Secured I-PDU by adding authentication information to the outgoing Authentic I-PDU. The authentication information comprises of an Authenticator (e.g. Message Authentication Code) and optionally a Freshness Value. Regardless if the Freshness Value is or is not included in the Secure I-PDU payload, the Freshness Value is considered during generation of the Authenticator. When using a Freshness Counter instead of a Timestamp, the Freshness Counter should be incremented by the Freshness Manager prior to

SecOC modules on both sides generally interact with the PduR module.

<span id="page-27-0"></span>**7 Functional specification**

properties and constraints.

<span id="page-27-1"></span>are separately given in section [7.1.4.](#page-41-0)

**7.1 Specification of the security solution**

Secured I-PDU, i.e. for each secured communication link.

providing the authentication information to the receiver side.

comes from the right ECU and has the correct value.

28 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

On the receiver side, the SecOC module checks the freshness and authenticity of the Authentic I-PDU by verifying the authentication information that has been appended by the sending side SecOC module. To verify the authenticity and freshness of an Authentic I-PDU, the Secured I-PDU provided to the receiving side SecOC should be

the same Secured I-PDU provided by the sending side SecOC and the receiving side SecOC should have knowledge of the Freshness Value used by the sending side

**Figure 2: Message Authentication and Freshness Verification**

The main purpose of the SecOC module is the realization of the security functionality

The term Authentic I-PDU refers to an AUTOSAR I-PDU that requires protection

The payload of a Secured I-PDU consists of the Authentic I-PDU and an Authenticator (e.g. Message Authentication Code). The payload of a Secured I-PDU may optionally include the Freshness Value used to create the Authenticator (e.g. MAC). The order in which the contents are structured in the Secured I-PDU is

SecOC during creation of the Authenticator.

<span id="page-28-0"></span>described throughout this specification.

compliant with **[Figure 3](#page-28-1)**.

**7.1.1.1 Authentic I-PDU and Secured I-PDU**

**7.1.1 Basic entities of the security solution**

against unauthorized manipulation and replay attacks.

29 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

<span id="page-28-1"></span>The length of the Authentic I-PDU, the Freshness Value and the Authenticator within a Secured I-PDU may vary from one uniquely indefinable Secured I-PDU to another.

**Figure 3: Secured I-PDU contents** 

The Authenticator (e.g. MAC) refers to a unique authentication data string generated using a Key, Data Identifier of the Secured I-PDU, Authentic Payload, and Freshness Value. The Authenticator provides a high level of confidence that the data in an Authentic I-PDU is generated by a legitimate source and is provided to the receiving

Depending on the authentication algorithm(parameter SecOCTxAuthServiceConfigRef or SecOCRxAuthServiceConfigRef) used to generate the Authenticator, it may be possible to truncate the resulting Authenticator (e.g. in case of a MAC) generated by the authentication algorithm. Truncation may be desired when the message payload is limited in length and does not have sufficient

The Authenticator length contained in a Secured I-PDU (parameter SecOCAuthInfoTruncLength) is specific to a uniquely identifiable Secured I-PDU. This allows provision of flexibility across the system (i.e. two independent unique Secured I-PDUs may have different Authenticator lengths included in the payload of the Secure I-PDU) by providing fine grain configuration of the MAC truncation length

If truncation is possible, the Authenticator should only be truncated down to the most significant bits of the resulting Authenticator generated by the authentication algorithm. Figure 5 shows an example of the truncation of the Authenticator and the Freshness Values respecting the parameter SecOCFreshnessValueTruncLength and

ECU at the time in which it is intended for.

space to include the full Authenticator.

for each Secured I-PDU.

SecOCAuthInfoTruncLength.

[\[19\]](#page-12-3) with an adequate key length).

30 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

**Figure 4: An example of Secured I-PDU contents with truncated Freshness Counter and** 

Note: For the resource constraint embedded use case with static participants, we propose using Message Authentication Codes (MACs) as a basis for authentication (e.g. a CMAC [\[16\]](#page-12-2) based on AES

Note: In case a MAC is used, it is possible to transmit and compare only parts of the MAC. This is known as MAC truncation. However, this results in a lower security level at least for forgery of single MACs. While we propose to always use a key length of at least 128 bit, a MAC truncation can be beneficial. Of course, the actual length of the MAC for each use case has to be chosen carefully. For

**truncated Authenticator (without Secured I-PDU Header)**

some guidance, we refer to appendix A of [\[16\].](#page-12-2) In general, MAC sizes of 64 bit and above are considered to provide sufficient protection against guessing attacks by NIST. Depending on the use case, different MAC sizes can be appropriate, but this requires careful judgment by a security expert.

All SecOC data (e.g. Freshness Value, Authenticator, Data Identifier, SecOC message link data,...) that is directly or indirectly transmitted to the other side of a communication link shall be encoded in Big Endian byte order so that each SecOC

The Secured I-PDU Header shall indicate the length of the Authentic I-PDU in bytes. The length of the Header shall be configurable by the parameter

Note: the SecOC supports combined usage of authentication data in a separate message (secured PDU collection) and Secured I-PDU Header. Also the SecOC

The data that the Authenticator is calculated on consists of the Data Identifier of the Secured I-PDU (parameter SecOCDataId), Authentic I-PDU data, and the Complete Freshness Value. The Data Identifier of the Secured I-PDU (parameter SecOCDataId), the secured part of the Authentic I-PDU, and the complete Freshness Value are concatenated together respectively to make up the bit array that is passed

**DataToAuthenticator** = Data Identifier | secured part of the Authentic I-PDU |

Each Secured I-PDU is configured with at least one Freshness Value. The Freshness Value refers to a monotonic counter that is used to ensure freshness of the Secured I-PDU. Such a monotonic counter could be realized by means of individual message counters, called Freshness Counter, or by a time stamp value called Freshness

Timestamp. Freshness Values are to be derived from a Freshness Manager.

freshness value shall not be included in the secured I-PDU.

into the authentication algorithm for Authenticator generation/verification.

**[SWS\_SecOC\_00011]**⌈

⌋ (SRS\_SecOC\_00006)

**[SWS\_SecOC\_00261]**⌈

⌋ (SRS\_SecOC\_00006)

Complete Freshness Value

Note: "|" denotes concatenation

**7.1.1.3 Freshness Values**

**[SWS\_SecOC\_00094]**⌈

secured I-PDU.

SecOCAuthPduHeaderLength.

covers dynamic length Authentic I-PDU.

**7.1.1.2 Data covered by Authenticator**

module interprets the data in the same way.

31 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

If the parameter SecOCFreshnessValueTruncLength is configured to 0, the

If the parameter SecOCFreshnessValueTruncLength is configured to a smaller length than the actual freshness value, SecOC shall include only the least significant bits of the freshness value up to SecOCFreshnessValueTruncLength within the

Note: The larger number of bits of the complete Freshness Value included in the authenticated message payload results in a larger window where the receiver remains synchronized with the

Note: When including part of the Freshness Value in the authenticated message payload, the Freshness Value is referred to as two parts, the most significant bits and the least significant bits. The part of the counter included in the Secured I-PDU payload is referred to as the least significant bits of the Freshness Value and the remaining part of the counter is referred to as the most significant bits of

If SecOCUseAuthDataFreshness is set to TRUE, SecOC shall use a part of the Authentic I-PDU as freshness. In this case, SecOCAuthDataFreshnessStartPosition determines the start position in bits of the freshness inside the Authentic I-PDU and SecOCAuthDataFreshnessLen

Note: This allows reusing existing freshness values from the payload which are guaranteed to be unique within the validity period of a Freshness Timestamp, e.g. a 4 bit E2E counter. In this case

If SecOCUseAuthDataFreshness is set to TRUE, SecOCAuthDataFreshnessStartPosition is set to '11' and SecOCAuthDataFreshnessLen is set to '4', the following part of the PDU would be

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 …

The Freshness Manager provides or receives freshness information in interface functions as byte arrays. The freshness is always aligned to the MSB of the first byte in the array. The 8th bit of the freshness is the MSB of the 2nd byte and so on. Unused bits of the freshness array must be set to 0. The associated length

The 10-bit freshness "001101011" (bin) can be located in a 2 byte array and corresponds to the value:

If SecOCQueryFreshnessValue = CFUNC AND SecOCProvideTxTruncatedFreshnessValue= TRUE for a PDU configuration, the SecOC calls the interface function SecOC\_GetTxFreshnessTruncData

⌋ (SRS\_SecOC\_00002, SRS\_SecOC\_00007)

⌋ (SRS\_SecOC\_00006, SRS\_SecOC\_00029)

SecOC does not need to generate any additional counter values.

Byte index of the PDU 0 1 …

For a PDU "AB CD" (hex), the authentic data freshness would be "0110" (bin).

the Freshness Value.

Example:

extracted:

scheme

Example:

Start bit numbering

[**SWS\_SecOC\_00220**]⌈

⌋ (SRS\_SecOC\_00029)

**[SWS\_SecOC\_00221]**⌈

⌋ (SRS\_SecOC\_00029)

information must be given in bits.

"35 80" (hex). The length value is 10.

[**SWS\_SecOC\_00219**]⌈

determines its length in bits.

transmitters Freshness Value without executing a synchronization strategy.

32 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

whenever the DataToAuthenticator is constructed for the respective PDU.

If SecOCQueryFreshnessValue = CFUNC AND SecOCProvideTxTruncatedFreshnessValue= FALSE for a PDU configuration, the SecOC calls the interface function SecOC\_GetTxFreshness whenever the

If SecOCQueryFreshnessValue = RTE AND SecOCProvideTxTruncatedFreshnessValue= TRUE for a PDU configuration, the SecOC calls the service operation FreshnessManagement\_GetTxFreshnessTruncData whenever the

If SecOCQueryFreshnessValue = RTE AND SecOCProvideTxTruncatedFreshnessValue= FALSE for a PDU configuration, the SecOC calls the service operation FreshnessManagement\_GetTxFreshness

For every transmission request that is queued to SecOC an authentication build

Upon the initial processing of a transmission request of a secured I-PDU SecOC

If either the query of the freshness function (e.g. SecOC\_GetTxFreshness()) returns E\_BUSY or the calculation of the authenticator (e.g. Csm\_MacGenerate()) returns E\_BUSY, QUEUE\_FULL or any other recoverable error, the authentication

⌋ (SRS\_SecOC\_00005, SRS\_SecOC\_00021,SRS\_SecOC\_00029)

Note: The return value E\_NOT\_OK is not considered as a recoverable error.

whenever the DataToAuthenticator is constructed for the respective PDU.

DataToAuthenticator is constructed for the respective PDU.

DataToAuthenticator is constructed for the respective PDU.

**[SWS\_SecOC\_00222]**⌈

⌋ (SRS\_SecOC\_00029)

**[SWS\_SecOC\_00223]**⌈

⌋ (SRS\_SecOC\_00029)

**[SWS\_SecOC\_00224]**⌈

⌋ (SRS\_SecOC\_00029)

**[SWS\_SecOC\_00225]**⌈

**[SWS\_SecOC\_00226]**⌈

**[SWS\_SecOC\_00227]**⌈

**[SWS\_SecOC\_00228]**⌈

Tx main function.

build counter shall be incremented.

counter shall be maintained.

⌋ (SRS\_SecOC\_00021, SRS\_SecOC\_00029)

shall set the authentication build counter to 0.

⌋ (SRS\_SecOC\_00021,SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00021, SRS\_SecOC\_00029)

33 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

If building the authentication has failed and the authentication build counter has not yet reached the configuration value SecOCAuthenticationBuildAttempts, the freshness attempt and authenticator calculation shall be retried in the next call to the

If the authentication build counter has reached the configuration value SecOCAuthenticationBuildAttempts, or the query of the freshness function returns E\_NOT\_OK or the calculation of the authenticator has returned a non-recoverable error such as returning E\_NOT\_OK or KEY\_FAILURE, the SecOC module shall use SecOCDefaultAuthenticationInformationPattern for all the bytes of Freshness Value and Authenticator to build the Authentication Information if sending SecOCDefaultAuthenticationInformationPattern is enabled by service SecOC\_SendDefaultAuthenticationInformation . If sending SecOCDefaultAuthenticationInformationPattern is not enabled, the SecOc module shall remove the Authentic I-PDU from its internal buffer and cancel the transmission

The resulting default Authentication Information within the secured PDU would be 0x05 (Truncated Freshness Value) | 0xA5 0xA5 0xA0 (Truncated Authenticator). "|"

If SecOCQueryFreshnessValue = CFUNC AND SecOCProvideTxTruncatedFreshnessValue= TRUE for a PDU configuration, SecOC calls a function named SecOC\_GetTxFreshnessTruncData, to get the

If SecOCQueryFreshnessValue = CFUNC AND SecOCProvideTxTruncatedFreshnessValue= FALSE for a PDU configuration, SecOC calls a function named SecOC\_GetTxFreshness, to get the current

If SecOCQueryFreshnessValue = CFUNC for a PDU configuration, SecOC calls a function with the signature described in SWS\_SecOC\_91005 to indicate that the

Note: It is not intended, that this function is called after the message has appeared on the bus. It is considered to be more secure calling this function after the successful transmission request to the

⌋ (SRS\_SecOC\_00003, SRS\_SecOC\_00006, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00003, SRS\_SecOC\_00006, SRS\_SecOC\_00029)

Secured I-PDU has been successfully initiated for transmission. ⌋ (SRS\_SecOC\_00002, SRS\_SecOC\_00003, SRS\_SecOC\_00029)

**[SWS\_SecOC\_00229]**⌈

⌋ (SRS\_SecOC\_00021, SRS\_SecOC\_00029)

SecOCFreshnessValueTxLength = 4bits

SecOCDefaultAuthenticatorValue = 0xA5

SecOCAuthInfoTxLength = 20 bits

current freshness for TX messages.

denotes concatenation.

**[SWS\_SecOC\_00230]**⌈

**[SWS\_SecOC\_00231]**⌈

freshness for TX messages.

**[SWS\_SecOC\_00232]**⌈

**[SWS\_SecOC\_00233]**⌈

PduR.

request.

Note: Example:

34 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

If SecOCQueryFreshnessValue = RTE for a PDU configuration, SecOC calls the service operation FreshnessManagement\_SPduTxConfirmation to indicate that

For every processed secured I-PDU within SecOC an authentication build counter

Upon the initial processing of a received secured I-PDU, the authentication build

If the query of the freshness function (e.g. SecOC\_GetRxFreshness()) returns E\_BUSY the authentication build counter shall be incremented and no attempt for

If the verification of the authenticator (e.g. Csm\_MacVerify()) returns E\_BUSY, QUEUE\_FULL or any other recoverable error, the authentication build counter shall be

If the authentication build attempts have failed and the authentication build counter has not yet reached the configuration value SecOCAuthenticationBuildAttempts, the freshness attempt and the

If the verification of the authenticator could be successfully executed but the verification failed (e.g. the MAC verification has failed or the key was invalid), the authentication verify attempt counter shall be incremented and the authentication

authenticator verification shall be retried in the next call to the Rx main function.

the Secured I-PDU has been successfully initiated for transmission.

and an authentication verify attempt counter shall be maintained.

counter and the authentication verify attempt counter shall be set to 0. ⌋ (SRS\_SecOC\_00005, SRS\_SecOC\_00007, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00007, SRS\_SecOC\_00022, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00007, SRS\_SecOC\_00022, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00007, SRS\_SecOC\_00022, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00007, SRS\_SecOC\_00022, SRS\_SecOC\_00029)

early even though authentication verify attempts are still possible.

Note: The return value E\_NOT\_OK is not considered as a recoverable error.

⌋ (SRS\_SecOC\_00002, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00007, SRS\_SecOC\_00029)

verification of authentication shall be executed.

**[SWS\_SecOC\_00234]**⌈

**[SWS\_SecOC\_00235]**⌈

**[SWS\_SecOC\_00236]**⌈

**[SWS\_SecOC\_00237]**⌈

**[SWS\_SecOC\_00238]**⌈

**[SWS\_SecOC\_00239]**⌈

**[SWS\_SecOC\_00240]**⌈

build counter shall be set to 0.

incremented.

35 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Note: Resetting the authentication build counter shall prevent to drop the authentication process too

If the authentication build counter has reached the configuration value SecOCAuthenticationBuildAttempts the SecOC module shall remove the Authentic I-PDU from its internal buffer and shall drop the received message. The VerificationResultType shall be set to

if SecOC\_VerifyStatusOverride is used, the verification result and I-PDU are

If the query of the freshness function returns E\_NOT\_OK the SecOC module shall remove the Authentic I-PDU from its internal buffer and shall drop the received message. The VerificationResultType shall be set to

If the authentication verify attempt counter has reached the configuration value SecOCAuthenticationVerifyAttempts or the verification of the authenticator has returned a non-recoverable error such as returning E\_NOT\_OK or KEY\_FAILURE, the SecOC module shall remove the Authentic I-PDU from its internal buffer and shall drop the received message. The VerificationResultType shall be set to

If SecOC\_VerifyStatusOverride is used, the verification result and I-PDU are

If the verification of the authenticator was successful, the

The Freshness Management shall use the verification status callout function (SWS\_SECOC\_00119) to get the result of the verification of a secured I-PDU. This notification can be used as example to synchronize additional freshness attempts or

Note: SecOC allows to overwrite the status (see SWS\_SECOC\_00142). Therefore, care must be taken if the Freshness Management relies on the status callout while status overwrite function is also used. This can lead to conflicts in the Freshness Management and may lead to incorrect freshness

VerificationResultType shall be set to SECOC\_VERIFICATIONSUCCESS.

⌋ (SRS\_SecOC\_00007, SRS\_SecOC\_00022, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00006, SRS\_SecOC\_00007, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00007, SRS\_SecOC\_00022, SRS\_SecOC\_00029)

SECOC\_AUTHENTICATIONBUILDFAILURE.

handled according to overrideStatus value.

**[SWS\_SecOC\_00256]**⌈

**[SWS\_SecOC\_00241]**⌈

**[SWS\_SecOC\_00242]**⌈

**[SWS\_SecOC\_00243]**⌈

**[SWS\_SecOC\_00244]**⌈

values.

⌋ ()

SECOC\_FRESHNESSFAILURE.

SECOC\_VERIFICATIONFAILURE.

handled according to overrideStatus value.

Note: The sequence diagram in [9.4](#page-111-0) illustrates this behavior.

⌋ (SRS\_SecOC\_00007, SRS\_SecOC\_00029)

can be used for counter increments.

36 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

If SecOCQueryFreshnessValue = RTE AND SecOCUseAuthDataFreshness = TRUE for a PDU configuration and the secured PDU is received completely, the SecOC calls the Rte service FreshnessManagement\_GetRxFreshnessAuthData to query the current freshness. A part of the received PDU data are passed to this service operation as configured by the configuration SecOCAuthDataFreshnessStartPosition and

If SecOCQueryFreshnessValue = RTE AND SecOCUseAuthDataFreshness = FALSE for a PDU configuration and the secured PDU is received completely, the SecOC calls the Rte service FreshnessManagement\_GetRxFreshness to query

If SecOCQueryFreshnessValue = CFUNC AND SecOCUseAuthDataFreshness = TRUE for a PDU configuration and the secured PDU is received completely, the SecOC calls the interface function SecOC\_GetRxFreshnessAuthData to query the current freshness. A part of the received PDU data are passed to this function as configured by the configuration SecOCAuthDataFreshnessStartPosition and

If SecOCQueryFreshnessValue = CFUNC AND SecOCUseAuthDataFreshness = FALSE for a PDU configuration and the secured PDU is received completely, the SecOC calls the interface function SecOC\_GetRxFreshness to query the current

If the Rx freshness request function returns E\_NOT\_OK, the verification of an Authentic I-PDU is considered to be failed and the authentication retry counter for this PDU shall be incremented. If the number of authentication attempts has reached SecOCAuthenticationVerifyAttempts, the SecOC module shall remove the Authentic I-PDU from its internal buffer. The failure SECOC\_E\_RE\_FRESHNESS\_FAILURE

SecOCAuthDataFreshnessLen.

SecOCAuthDataFreshnessLen.

**[SWS\_SecOC\_00245]**⌈

the current freshness.

**[SWS\_SecOC\_00246]**⌈

**[SWS\_SecOC\_00247]**⌈

**[SWS\_SecOC\_00248]**⌈

**[SWS\_SecOC\_00249]**⌈

**[SWS\_SecOC\_00250]**⌈

freshness.

⌋ (SRS\_SecOC\_00003, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00003, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00003, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00003, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00022, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00003, SRS\_SecOC\_00029)

shall be reported to the DET module.

37 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

If SecOCQueryFreshnessValue = CFUNC AND SecOCUseAuthDataFreshness = TRUE for a PDU configuration, SecOC queries a function named SecOC\_GetRxFreshnessAuthData, to get the current freshness for RX messages.

If SecOCQueryFreshnessValue = CFUNC AND SecOCUseAuthDataFreshness = FALSE for a PDU configuration, SecOC queries a function named

The creation of a Secured I-PDU and thus the authentication of an Authentic I-

The SecOC module shall prepare the Secured I-PDU. During preparation,SecOC shall allocate the necessary buffers to hold the intermediate and final results of the

The SecOC module shall construct the DataToAuthenticator, i.e. the data that is used to calculate the Authenticator. DataToAuthenticator is formed by concatenating the full 16 bit representation of the Data Id (parameter SecOCDataId), the secured part of the Authentic I-PDU and the complete Freshness Value corresponding to SecOCFreshnessValueID in the given order. The Data Id and the Freshness Value shall be encoded in Big Endian byte order for that purpose.

The SecOC module shall generate the Authenticator by passing DataToAuthenticator, length of DataToAuthenticator into the Authentication

The SecOC module shall truncate the resulting Authenticator down to the number of

Algorithm corresponding to SecOCTxAuthServiceConfigRef.

bits specified by SecOCAuthInfoTruncLength.

SecOC\_GetRxFreshness, to get the current freshness for RX messages.

<span id="page-37-0"></span>⌋ (SRS\_SecOC\_00003, SRS\_SecOC\_00029)

**7.1.2 Authentication of I-PDUs**

PDUconsists of the following six steps:

2. Construct Data for Authenticator

**[SWS\_SecOC\_00031]**⌈

⌋ (SRS\_SecOC\_00006)

**[SWS\_SecOC\_00033]**⌈

authentication process. ⌋ (SRS\_SecOC\_00006)

**[SWS\_SecOC\_00034]**⌈

⌋(SRS\_SecOC\_00006)

**[SWS\_SecOC\_00035]**⌈

⌋ (SRS\_SecOC\_00006)

**[SWS\_SecOC\_00036]**⌈

⌋ (SRS\_SecOC\_00006)

**[SWS\_SecOC\_00037]**⌈

1. Prepare Secured I-PDU

3. Generate Authenticator 4. Construct Secured I-PDU 5. Increment Freshness Counter 6. Broadcast Secured I-PDU

38 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

The SecOC module shall construct the Secured I-PDU by adding the Secured I-PDU Header (optional), the Freshness Value (optional) and the Authenticator to the

The scheme for the Secured I-PDU (includes the order in which the contents are

SecuredPDU = SecuredIPDUHeader (optional) | AuthenticIPDU | FreshnessValue [SecOCFreshnessValueTruncLength] (optional) | Authenticator

Note: The Freshness Counter and the Authenticator included as part of the Secured I-PDU may be truncated per configuration specific to the identifier of the Secured I-PDU. Also, Freshness Value may

If SecOCRxSecuredPduCollection is used then SecOC shall not perform any verification until it has received both the Authentic I-PDU and Cryptographic I-PDU which make up the Secured I-PDU. Only after both have been received SecOC shall attempt to verify the resulting Secure I-PDU. If SecOC\_VerifyStatusOverride is used, the verification result and I-PDU are handled according to overrideStatus

Note: This applies to all instances when a Secured I-PDU is received by SecOC from the PduR, which happens in parts as described above when SecOCRxSecuredPduCollection is used. There is no

If SecOCRxSecuredPduCollection is used then SecOC shall not attempt to verify the Secured I-PDU until it has received and buffered an Authentic I-PDU and Cryptographic I-PDU with matching Message Linker values. If SecOC\_VerifyStatusOverride is used, the verification result and I-PDU are

further distinction made throughout this document to avoid duplication and clutter.

structured in the Secured I-PDU) shall be compliant with below:

The verification of a Secured I-PDU consists of the following six steps:

Parse Authentic I-PDU, Freshness Value and Authenticator

Authentic I-PDU.

[SecOCAuthInfoTruncLength] ⌋ (SRS\_SecOC\_00006)

**[SWS\_SecOC\_00040]**⌈

⌋ (SRS\_SecOC\_00006)

**[SWS\_SecOC\_00203]**⌈

**[SWS\_SecOC\_00211]**⌈

value. ⌋

⌋

<span id="page-38-0"></span>be a part of Authentic I-PDU (see [SWS\_SecOC\_00219]).

Get Freshness Value from Freshness Manager

Send Confirmation to Freshness Manager

**7.1.3 Verification of I-PDUs**

 Construct Data to Authentication Verify Authentication Information

Pass Authentic I-PDU to upper layer

(SRS\_SecOC\_00026, SRS\_SecOC\_00028)

handled according to overrideStatus value.

39 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Note: If SecOCUseMessageLink has 0 multiplicity, it means SecOCMessageLinkLen is 0 and that

Upon reception of a secured I-PDU, SecOC shall parse the Authentic I-PDU, the

(SRS\_SecOC\_00028)

**[SWS\_SecOC\_00042]**⌈

⌋ (SRS\_SecOC\_00006)

Message Linker Values are always matching.

**Figure 5: Construction of Freshness Value**

**[SWS\_SecOC\_00046]**⌈

⌋ (SRS\_SecOC\_00006)

**[SWS\_SecOC\_00047]**⌈

Freshness Value and the Authenticator from it.

40 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

The SecOC module shall construct the data that is used to calculate the Authenticator (DataToAuthenticator) on the receiver side. This data is

comprised of SecOCDataId| AuthenticIPDU | FreshnessVerifyValue

**Drop message**

**[Attempts >= SecOCFreshnessValueSyncAttempts]**

The SecOC module shall verify the Authenticator by passing DataToAuthenticator, length of DataToAuthenticator, the Authenticator parsed from Secured I-PDU, and SecOCAuthInfoTruncLength into the

authentication algorithm corresponding to SecOCRxAuthServiceConfigRef.

If SecOC\_VerifyStatusOverride is used, the verification result and I-PDU are

**MAC Verification**

**fails &&**

**passes**

The verification process is repeated as outlined in chapter 9.2.

⌋(SRS\_SecOC\_00002, SRS\_SecOC\_00007, SRS\_SecOC\_00022)

handled according to overrideStatus value.

**act Verify MAC**

**fails &&**

**Figure 6: Verification of MAC [SWS\_SecOC\_00048]**⌈

**Attempts++**

**[Attempts < SecOCFreshnessValueSyncAttempts]**

**most significant bits of FreshnessVerifyValue ++1**

⌋ (SRS\_SecOC\_00022)

service provided by SecOC.

**[SWS\_SecOC\_00050]**⌈

SecOCVerificationStatusPropagationMode).

**7.1.3.1 Successful verification of I-PDUs**

41 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

If the verification of a Secured I-PDU was successful or the status override was set accordingly, the SecOC module shall pass the Authentic I-PDU to the upper layer

The SecOC module shall report each individual verification status (the final one as well as all intermediate ones) by serving the call out function SecOC\_VerificationStatusCalloutand the SecOC\_VerificationStatus interface according to its current configuration (see parameter

**step back continue abort**

Note: If the Freshness Manager requires the status of a secured PDU if it was verified successfully or not, e.g. to synchronize time or counter, then this status shall be taken from the VerificationStatus

communication modules using the lower layer interfaces of the

Although this document consequently uses the terms and concepts from symmetric cryptography, the SecOC module can be configured to use both,symmetric as well as asymmetric cryptographic algorithms.In case of an asymmetric approach using digital signatures instead of the MAC-approach described throughout the whole document,

1. Instead of a shared secret between sender and (all) receivers, a key pair consisting of public key and secret key is used. The secret (or private) key is used by the sender to generate the signature, the corresponding public keys is used by (all) receiver(s) to verify the signature. The private key must not be feasibly computable from the public

2. In order to verify a message, the receiver needs access to the complete signature /output of the signature generation algorithm. Therefore, a truncation of the signature as proposed in the MAC case is NOT possible. The parameter SecOCAuthInfoTruncLength has to be set to the complete length of the

3. The signature verification uses a different algorithm then the signature generation. So instead of "rebuilding" the MAC on receiver side and comparing it with the received (truncated) MAC as given above, the receiver / verifier performs the verification algorithm using the DataToAuthenticator (including full counter) and the signature as inputs and getting a Boolean value as output, determining whether the

The SecOC module is arranged next to the PDU-Router in the layered architecture of

**7.1.4 Adaptation in case of asymmetric approach**

key and it shall not be assessable by the receivers.

<span id="page-41-0"></span>PduR.⌋ (SRS\_SecOC\_00022)

some adaptations have to be made:

verification passed or failed.

<span id="page-41-1"></span>**7.2 Relationship to PduR**

AUTOSAR; see [Figure 7.](#page-42-1)

signature.

42 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

43 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Within SecOC\_Init, the module shall initialize all internal global variables and the

<span id="page-42-1"></span>**Figure 7:Transformation of an Authentic I-PDU in a Secured I-PDU by SecOC** 

**Upper Layer SW Module (e.g. COM)**

**PDUR**

**Lower Layer Communication Modules (e.g. CanIf, CanTp)**

unchanged in the corresponding secured PDU, and vice versa.

The SecOC module shall be implemented so that no other modules depend on it and

Authentic I-PDU

Secured I-PDU Authentic I-PDU Authentication

SecOC shall ensure that MetaData received in an authentic PDU will be present

The SecOC module provides an initialization function (SecOC\_Init) as defined in SWS\_SecOC\_00106. This function initializes all internal global variables and the buffers to store the SecOC I-PDUs and all intermediate results. The environment of the SecOC shall call SecOC\_Init before calling any other function of the SecOC module except SecOC\_GetVersionInfo.The implementer has to ensure that SecOC\_E\_UNINIT is returned in development mode in case an API function is called

For the I-PDU data transmission pathway through the SecOC module, a buffer is allocated inside the SecOC module. This buffer needs to be initialized because it might be transmitted before it has been fully populated with data by the upper layer of

that it is possible to build a system without the SecOC module if it is not needed.

**[SWS\_SecOC\_00153]**⌈

⌋ (SRS\_BSW\_00171)

**[SWS\_SecOC\_00212]**⌈

<span id="page-42-0"></span>⌋ (SWS\_BSW\_00242)

**7.3 Initialization**

before the module is initialized.

**[SWS\_SecOC\_00054]**⌈

buffers of the SecOC I-PDUs.

lower layer communication modules.

AUTOSAR CP R19-11

**SecOC (Secure Onboard Communication)**

Information

<span id="page-43-0"></span>⌋ (SRS\_SecOC\_00005)

**7.4 Authentication of outgoing PDUs**

organized according to the following scheme:

SecOC\_[If|Tp]Transmit.

the PduR module.

Secured I-PDU.

**[SWS\_SecOC\_00252]**⌈

⌋ (SRS\_SecOC\_00032)

**[SWS\_SecOC\_00201]**⌈

interfaces.

The term authentication describes the creation of a Secured I-PDU by adding Authentication Information to an Authentic I-PDU. This process is described in general terms in Section [7.1.2.](#page-37-0) This section refines the general description with respect to requirements arising from the integration with the PduR module considering different bus interfaces and transport protocols. In general, the interaction with the PduR module and the authentication of Authentic I-PDUs are

1. For each transmission request of an Authentic I-PDU, the upper layer communication

2. The PduR routes this request to the SecOC module and calls

4. During the next scheduled call of its main function, the SecOC module creates the Secured I-PDU by calculating the Authentication Information and initiates the transmission of the Secured I-PDU by notifying the respective lower layer module via

5. Thereafter, the SecOC module takes the role of an upper layer communication module and thus serves all lower layer requests to provide information on or to copy data of the

6. Finally, the confirmation of the successful or unsuccessful transmission of the Secured I-PDU are provided to the upper layer communication module as confirmation of the

Note: For each Authentic I-PDU, the upper layer communication module shall be configured in such a way that it calls the PduR module as it normally does for a direct transmission request. In this case, the upper layer is decoupled from TriggerTransmit and TP behavior by means of the SecOC module.

To initiate the transmission of an Authentic I-PDU, the upper layer module always (and independent of the bus interface that is used for the concrete transmission) calls the PduR module through PduR\_<Up>Transmit. The PduR routes this request to the SecOC module so that the SecOC module has immediate access to the

The SecOC module shall copy the complete Authentic I-PDU to its internal memory

Note: This means there is no dependency between the IF/TP configuration of Up versus Lower PDU

module shall call the PduR module through PduR\_<Up>Transmit.

successful or unsuccessful transmission of the Authentic I-PDU

Authentic I-PDU in the buffer of the upper layer communication module.

before starting transmission of the corresponding Secured I-PDU.

3. The SecOC module copies the Authentic I-PDU to its own memory and returns.

44 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

If SecOCTxSecuredPduCollection is used, then SecOC shall transmit the Secured I-PDU as two messages: The original Authentic I-PDU and a separate

Cryptographic I-PDU. The Cryptographic I-PDU shall contain all Authentication Information of the Secured I-PDU, so that the Authentic I-PDU and the Cryptographic

Note: This applies to all instances when a Secured I-PDU is transmitted by SecOC to the PduR. There

SecOC shall transmit an Authentic I-PDU and its corresponding Cryptographic I-PDU

If SecOCTxSecuredPduCollection is used then SecOC shall repeat a part of the Authentic I-PDU inside the Cryptographic I-PDU as Message Linker and the

If SecOCUseMessageLink is used then SecOC shall use the value at bit position SecOCMessageLinkPos of length SecOCMessageLinkLen bits inside the

The SecOC module shall provide sufficient buffer capacities to store the incoming Authentic I-PDU, the outgoing Secured I-PDU and all intermediate data of the authentication process according to the process described in SWS\_SecOC\_00031.

The SecOC module shall provide separate buffers for the Authentic I-PDU and the

Any transmission request from the upper layer communication module shall overwrite the buffer that contains the Authentic I-PDU without affecting the buffer of the

Thus, upper layer updates for Authentic I-PDUs could be processed without affecting ongoing transmission activities of Secured I-PDUs with the lower layer

Cryptographic I-PDU =Authentication Data | Message Linker

I-PDU contain all information necessary to reconstruct the Secured I-PDU.

is no further distinction made throughout this document to avoid duplication and clutter.

⌋(SRS\_SecOC\_00026)

**[SWS\_SecOC\_00202]**⌈

⌋(SRS\_SecOC\_00026)

**[SWS\_SecOC\_00209]**⌈

⌋(SRS\_SecOC\_00028)

Note: "|" denotes concatenation.

**[SWS\_SecOC\_00210]**⌈

⌋(SRS\_SecOC\_00028)

**[SWS\_SecOC\_00057]**⌈

⌋ (SRS\_SecOC\_00006)

**[SWS\_SecOC\_00146]**⌈

⌋ (SRS\_SecOC\_00006)

**[SWS\_SecOC\_00110]**⌈

⌋ (SRS\_BSW\_00426)

communication module.

**[SWS\_SecOC\_00262]**⌈

respective Secured I-PDU.

Secured I-PDU.

within the same main function cycle.

Cryptographic I-PDU shall be constructed as

Authentic I-PDU as the Message Linker.

45 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

For a Tx Secured I-PDU with SecOCAuthPduHeaderLength > 0, the SecOC module shall add the Secured I-PDU Header to the Secured I-PDU with the length of the

Note: Primary purpose of this Header is to indicate the position of Freshness Value and Authenticator in Secured I-PDUs with dynamic length Authentic I-PDU.Also some buses which cannot select arbitrary length of L-PDU (e.g. CAN FD and FlexRay) require this Header, because the position of Freshness Value and Authenticator is not always at the end of the Secured I-PDU, as lower layer modules (e.g. CanIf and FrIf) may add bus-specific padding bytes after processing at SecOC (then the L-PDU containing the Secured I-PDU with padding will be: Secured I-PDU = Secured I-PDU Header | Authentic I-PDU | Freshness Value | Authenticator | Bus-

For transmission of an Authentic I-PDU using bus interfaces that allow ad-hoc transmission (e.g. CanIf), the PDU Router module triggers the transmit operation of the SecOC module for an Authentic I-PDU.In this case, the SecOC module prepares the creation of aSecured I-PDUon basis of the Authentic I-PDU by allocating internal buffer capacities and by copying the Authentic I-PDU to a local buffer location.

The SecOC module shall allocate internal buffer capacities to store the Authentic I-

The actual creation of the Secured I-PDU is processed during the next subsequent call of the scheduled main function. This includes calculating the Authentication Information according to SWS\_SecOC\_00031 and adding the Authentication Information (i.e. the Authenticator and the possibly truncated Freshness Value) consecutively to the buffer location directly behind the Authentic I-PDU. Thereafter, SecOC module triggers the transmission of the Secured I-PDU to the destination

For transmission of Authentic I-PDUs using bus interfaces that allow ad-hoc transmission (e.g. CanIf), the SecOC module shall calculate the Authenticator in the scheduled main function according to the overall approach specified in

PDU and the Authentication Information in a consecutive memory location.

lower layer module by calling PduR\_SecOCTransmit at the PduR.

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

Authentic I-PDU within the Secured I-PDU, to handle dynamic Authentic I-PDU.

**7.4.1 Authentication during direct transmission**

Afterwards it returns from SecOC\_[If|Tp]Transmit.

specific padding).

<span id="page-45-0"></span>⌋ (SRS\_SecOC\_00006)

**[SWS\_SecOC\_00058]**⌈

⌋ (SRS\_SecOC\_00006)

**[SWS\_SecOC\_00060]**⌈

SWS\_SecOC\_00031.

**[SWS\_SecOC\_00061]**⌈

the scheduled main function.

46 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

For transmission of Authentic I-PDUs using bus interfaces that allow ad-hoc communication (e.g. CanIf), the SecOC module shall create the Secured I-PDU in

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

layer module by calling PduR\_SecOC[If|Tp]TxConfirmation. ⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

<span id="page-46-0"></span>⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

**7.4.2 Authentication during triggered transmission**

SWS\_SecOC\_00057, SWS\_SecOC\_00058, SWS\_SecOC\_00059).

by calling PduR\_SecOCTransmit at the PduR.

The SecOC module shall provide the complete Secured I-PDU for further transmission to the destination lower layer module by triggering

If the PDU Router module notifies the SecOC module that the destination lower layer module has either confirmed the transmission of the Secured I-PDU or reported an error during transmission by calling SecOC\_[If|Tp]TxConfirmation, the SecOC module shall pass the received result of the respective Authentic I-PDU to the upper

For transmission of Authentic I-PDUs using bus interfaces that allow ad-hoc communication (e.g. CanIf), the SecOC module shall free the buffer that contains the

For transmission of an Authentic I-PDU using bus interfaces that allow triggered transmission (e.g. FrIf), the upper layer is configured in such a way that it calls the PduR module like it normally does for a direct transmission. Thus, the upper layer module immediately provides access to the Authentic I-PDU by providing the required buffer information through PduR\_<Up>Transmit. The PduR forwards this

Note: Authentication for triggered transmission is only supported, if the upper layer initiates the transmission by explicitly calling PduR\_<Up>Transmit in before. Triggered transmission in mode

In turn, the SecOC module allocates sufficient buffer capacities to store the Authentic I-PDU, the Secured I-PDU and all intermediate data of the authentication process. The SecOC module copies the Authentic I-PDU into its own buffer and returns (see

The actual creation of the Secured I-PDU is processed during the subsequent call of the scheduled main function. This includes calculating the Authentication Information according to SWS\_SecOC\_00031 and adding the Authentication Information (i.e. the Authenticator and the possibly truncated Freshness Value) consecutively to the buffer location directly behind the Authentic I-PDU. Thereafter, SecOC module triggers the transmission of the Secured I-PDU to the destination lower layer module

transmission request to the SecOC module by calling SecOC\_TriggerTransmit.

Secured I-PDU if SecOC\_TxConfirmation is called for the Secured I-PDU.

**[SWS\_SecOC\_00062]**⌈

PduR\_SecOCTransmit.

**[SWS\_SecOC\_00063]**⌈

**[SWS\_SecOC\_00064]**⌈

AlwaysTransmit shall not be used.

**[SWS\_SecOC\_00065]**⌈

47 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

For transmission of Authentic I-PDUs using bus interfaces that allow triggered transmission (e.g. FrIf), the SecOC module shall calculate the Authenticator in the scheduled main function according to the overall approach specified in

For transmission of Authentic I-PDUs using bus interfaces that allow triggered transmission (e.g. FrIf), the SecOC module shall create the Secured I-PDU in the

In the following, the SecOC module serves as a data provider for the subsequent transmission request from the lower layer module. Thus, the SecOC module holds the complete Secured I-PDU and acts as the upper layer module. The upper layer module does not expect any further call back that request the copying of the

For transmission of Authentic I-PDUs using bus interfaces that allow triggered transmission (e.g. FrIf), the SecOC module shall indicate the transmission request for the complete Secured I-PDU by triggering PduR\_SecOCTransmit at the PduR. The PduR is responsible to further process the request and to notify the respective lower

The destination lower layer module calls PduR\_<Lo>TriggerTransmit when it is ready to transmit the Secured I-PDU. PduR forwards this request to the SecOC module and the SecOC module copies the complete Secured I-PDU to the lower

Note: The SecOc module must not forward the trigger transmit call to the upper layer but takes itself

When SecOC\_TriggerTransmit is called by the PduR module, the SecOC module

When SecOC\_TriggerTransmit is called by the PduR module and the SecOC module is not able to provide a Secured I-PDU to the lower layer (no Secured I-PDU

Finally, when the lower layer confirms the processing of the Secured I-PDU via PduR\_<Lo>TxConfirmation (the result can be positive, if the PDU was successfully sent or negative if a transmission was not possible), the confirmation is forwarded to the SecOC module by calling SecOC\_TxConfirmation. In turn, the SecOC module passes the result of the transmission process of the Authentic I-PDU

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

the role of the upper layer and copies the complete Secured I-PDU to the lower layer.

shall copy the Secured I-PDU to the lower layer destination module. ⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

available), the SecOC module shall return the call with E\_NOT\_OK. ⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

SWS\_SecOC\_00031.

**[SWS\_SecOC\_00066]**⌈

scheduled main function.

**[SWS\_SecOC\_00067]**⌈

layer. Afterwards it returns.

**[SWS\_SecOC\_00068]**⌈

**[SWS\_SecOC\_00150]**⌈

layer module.

Authentic I-PDU to the lower layer module.

48 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

at the PduR module so that the PduR module could forward the result via <Up>\_TxConfirmation to the upper layer module which was the source of the

During triggered transmission, the update rates of the upper layer modules and the lower layer modules might be different. Thus, the lower layer module might request a new transmission of a Secured I-PDU while the upper layer has not updated the Authentic I-PDU. In this case, the SecOC module supports the repeated transmission of the Authentic I-PDU by means of an updated Secure I-PDU. Thus, it has to preserve the Authentic I-PDU until the Secured I-PDU has been sent and its transmission has been confirmed by a means of SecOC\_TxConfirmation. In this case, the SecOC module treats the existing Authentic I-PDU as new and re-

For transmission of Authentic I-PDUs using bus interfaces that allow triggered transmission (e.g. FrIf) and the transmission of the Secured I-PDU was confirmed by SecOC\_TxConfirmation (successfully sent), the SecOC module shall free the buffer that contain Authentication Information and preserve the buffer that contain the Authentic I-PDU. The Authentic I-PDU shall be treated as if it has been set by the upper layer and thus shall undergo a new authentication procedure with the

authenticates it during the subsequent call to the SecOC\_MainFunctionTx.

original I-PDU (see SWS\_SecOC\_00063).

subsequent call of the SecOC\_MainFunctionTx.

returns from SecOC\_[If|Tp]Transmit.

**[SWS\_SecOC\_00253]**⌈

**[SWS\_SecOC\_00254]**⌈

⌋ ()

⌋ ()

<span id="page-48-0"></span>⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

**7.4.3 Authentication during transport protocol transmission**

consecutively to the buffer location directly behind the Authentic I-PDU.

SecOC buffer by calling PduR\_SecOCTpCopyTxData.

For transmission of an Authentic I-PDU using transport protocol transmission (e.g. CanTP, FrTp), the PDU Router module triggers the transmit operation of the SecOC module for an Authentic I-PDU.In this case, the SecOC module prepares the creation of a Secured I-PDU on basis of the Authentic I-PDU by allocation internal buffer capacities and by copying the Authentic I-PDU to a local buffer location. Afterwards it

The actual creation of the Secured I-PDU is processed during the next following call of the scheduled main function. This includes calculating the Authentication Information according to SWS\_SecOC\_00031 and adding the Authentication Information(i.e. the Authenticator and the possibly truncated Freshness Value)

In case SecOCPduType is configured to SECOC\_TPPDU, then function

SecOC\_TpTransmit shall trigger the transmit operation for an Authentic I-PDU.

**[SWS\_SecOC\_00069]**⌈

49 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

After a transmit operation for SecOCPduType of SECOC\_TPPDU was triggered, the SecOC shall instruct the upper layer to copy the next part of the I-PDU to a local

Note: The call to PduR\_SecOCTpCopyTxData may happen in the context of SecOC\_TpTransmit.

For transmission of Authentic I-PDUs using transport protocol, the SecOC module shall calculate the Authenticator in the scheduled main function according to the

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

shall create the Secured I-PDU in the scheduled main function. ⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

the request and to notify the respective lower layer module.

Authentic I-PDU to the lower layer module.

layer transport protocol module.

**[SWS\_SecOC\_00073]**⌈

SecOC\_CopyTxData.

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

overall approach specified in SWS\_SecOC\_00031. In case SecOCPduType is configured to SECOC\_TPPDU the freshness value shall be retrieved as late as possible i.e. just in time when this part of the message will be transmitted next to the

Note: The late freshness value retrieval is necessary to have an up-to-date value for the case that the

For transmission of Authentic I-PDUs using transport protocol, the SecOC module

Thereafter, SecOC module triggers the transmission of the Secured I-PDU to the destination lower layer module by calling PduR\_SecOCTpStartOfReception at the PduR. Thus, it notifies the lower level module about its transmission request for

For transmission of Authentic I-PDUs using transport protocol, the SecOC module shall indicate the transmission request for the complete Secured I-PDU by triggering PduR\_SecOCTransmit at the PduR. The PduR is responsible to further process

In the following, the SecOC module serves as a data provider for the subsequent transmission request from the lower layer module. Thus, the SecOC module holds the complete Secured I-PDU and acts as the upper layer module. The upper layer module does not expect any further call back that request the copying of the

When the PduR iteratively polls the SecOC module by means of SecOC\_CopyTxData to effectively transmit the Secured I-PDU to a lower layer module, the SecOC module copies the NPDUs for the Secured I-PDU to the lower

For transmission of Authentic I-PDUs using transport protocol, the SecOC module shall copy the NPDUs addressed by SecOC\_CopyTxData into the buffer of the transport protocol module. After each copy process, it returns from

**[SWS\_SecOC\_00070]**⌈

TP transmission took a while

**[SWS\_SecOC\_00071]**⌈

the Secured I-PDU.

**[SWS\_SecOC\_00072]**⌈

bus.

50 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Finally, when the lower layer confirms the processing of the Secured I-PDU via PduR\_<Lo>TxConfirmation (the result can be positive, if the PDU was successfully sent or negative if a transmission was not possible), the result is forwarded to the SecOC module and the SecOC module in turn confirms the processing of the Authentic I-PDU, so that the PduR module could forward the result

For transmission of Authentic I-PDUs using transport protocol and when the lower Layer either confirms the transmission of the Secured I-PDU or signals an error during transmission by calling SecOC\_TpTxConfirmation, the SecOC module

SECOC\_IFPDU or by PduR\_SecOCTpTxConfirmation in case SecOCPduType is

For transmission of Authentic I-PDUs using transport protocol, the SecOC module shall free the buffer that contains the Secured I-PDU only, if

If the upper layer module requests a cancelation of an ongoing transmission of the Authentic I-PDU by calling SecOC\_[If|Tp]CancelTransmit, the SecOC module shall immediately inform the lower layer transport protocol module to cancel the ongoing transmission of the Secured I-PDU, stop all internal actions related to the

If the lower layer transport protocol module reports an error during transmission of a Secured I-PDU using the return value E\_NOT\_OK, the SecOC module shall not perform any error handling other than skipping the confirmation of the transmission

If the CSM module reports a recoverable error (example: E\_BUSY, QUEUE\_FULL) during authentication of an Authentic I-PDU , the SecOC module shall not provide a Secured I-PDU to the lower layer. It shall keep that Authentic I-PDU (if not overwritten by an incoming Authentic I-PDU of the same type) to start the authentication with the next call of the scheduled main function until the number of additional authentication attempts for that Authentic I-PDU has reached its limits.

request for the corresponding Authentic I-PDU to the upper layer module.

shall in turn pass the received result of the Authentic I-PDU either by

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

<span id="page-50-0"></span>SecOC\_TpTxConfirmation is called for the Secured I-PDU. ⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

**7.4.4 Error handling and cancelation of transmission**

PduR\_SecOCIfTxConfirmation in case SecOCPduType is configured to

via <Up>\_TxConfirmation to the upper layer.

**[SWS\_SecOC\_00074]**⌈

configured to SECOC\_TPPDU.

**[SWS\_SecOC\_00075]**⌈

**[SWS\_SecOC\_00076]**⌈

⌋ (SRS\_SecOC\_00021)

**[SWS\_SecOC\_00077]**⌈

⌋ (SRS\_BSW\_00385)

**[SWS\_SecOC\_00151]**⌈

Authentic I-PDU, and free all related buffers.

⌋ (SRS\_SecOC\_00021, SRS\_BSW\_00385)

51 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

If the number of attempts for an Authentic I-PDU has reached the limit SecOCAuthenticationBuildAttempts that defines the maximum number of freshness values provided by the freshness manager, the SecOC module shall report

If the SecOC module is not able to serve any upper layer or lower layer request during transmission of an Authentic I-PDU due to an arbitrary internal error, it shall

If the upper layer module requests a cancelation of an ongoing reception of the Authentic I-PDU by calling SecOC\_TpCancelReceive, the SecOC module shall immediately inform the lower layer transport protocol module to cancel the ongoing reception of the Secured I-PDU, stop all internal actions related to the Authentic I-

Authentic I-PDU by calling SecOC\_ChangeParameter, the SecOC module shall

If the upper layer transport protocol module reports BUFREQ\_E\_BUSY in a call to PduR\_SecOCTpCopyTxData then SecOC shall retry the call in the next subsequent

If the upper layer transport protocol module reports BUFREQ\_E\_NOT\_OK in a call to PduR\_SecOCTpCopyTxData then SecOC shall immediately abort the transmission via calling PduR\_SecOCTpTxConfirmation with E\_NOT\_OK result, shall stop all

internal actions related to the Authentic I-PDU, and shall free all related buffers.

If the upper layer module requests a change of parameters of the

immediately inform the lower layer transport protocol module.

**[SWS\_SecOC\_00155]**⌈

⌋ (SRS\_BSW\_00385)

**[SWS\_SecOC\_00108]**⌈

⌋ (SRS\_BSW\_00385)

[**SWS\_SecOC\_00217**]⌈

⌋ (SRS\_SecOC\_00021)

[**SWS\_SecOC\_00218**]⌈

⌋ (SRS\_SecOC\_00021)

**[SWS\_SecOC\_00260]**⌈

**[SWS\_SecOC\_00266]** ⌈

⌋ ()

<span id="page-51-0"></span>⌋ ()

call of its scheduled main function.

**7.5 Verification of incoming PDUs**

Authentic I-PDU contained in the Secured I-PDU.

return this request with E\_NOT\_OK.

PDU, and free all related buffers.

SECOC\_E\_CRYPTO\_FAILURE to the DET module.

52 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

The term verification describes the process of comparing the Authentication Information contained in a Secured I-PDU with the Authentication Information calculated on basis of the local Data Identifier, the local Freshness Value and the

The process of verifying incoming Secured I-PDUs is described in general terms in Section [7.1.3.](#page-38-0) This section refines the general description with respect to requirements arising from the integration with the PduR module considering different bus interfaces and transport protocols. The overall interaction with the PduR module and the verification of Secured I-PDUs is organized as described in the following

1. For each indication of an incoming Secured I-PDU from a lower layer bus interface or transport protocol module, the SecOC module takes the role of an upper layer communication module and thus serves all lower layer requests that are necessary to

3. Thereafter, when the complete Secured I-PDU is available and during the next scheduled call of its main function, the SecOC module verifies the contents of the

4.If the verification fails and the parameter SecOCIgnoreVerificationResult is

5.If the verification succeeds or the verification fails and the parameter SecOCIgnoreVerificationResult is configured to TRUE, the SecOC module takes the role of a lower layer communication module and calls

Thus, SecOC decouples the interaction between upper layer modules and lower layer modules. The SecOC module manages the interaction with lower layer module until it has copied the complete Secured I-PDU into its own buffer. It does so without affecting the upper layer module. Thereafter, it verifies the contents of the Secured I-PDU and, dependent on the verification results, initiates the transmission of the

In case the SecOCReceptionOverflowStrategy is set to REPLACE, the SecOC module shall free all buffer related to a Secured I-PDU if the reception of a Secured I-

In case the SecOCReceptionOverflowStrategy is set to REJECT and SecOC is currently busy with the same Secured I-PDU, the SecOC module shall ignore any subsequent call of SecOC\_RxIndication and return BUFREQ\_E\_NOT\_OK for any

2. The SecOC module copies the Secured I-PDU into its own memory.

configured to FALSE, the SecOC module drops the Secured I-PDU.

PduR\_SecOC[If|Tp]RxIndication for the Authentic I-PDU. 6. The SecOC reports the verification results according to SWS\_SecOC\_00048.

Secured I-PDU according to SWS\_SecOC\_00040.

Authentic I-PDU to the upper layer communication module.

PDU with the same Pdu Identifier has been initiated.

⌋ (SRS\_SecOC\_00021, SRS\_SecOC\_00022)

subsequent call of SecOC\_StartOfReception. ⌋ (SRS\_SecOC\_00021, SRS\_SecOC\_00022)

Cryptographic I-PDU and the resulting Authentic I-PDU.

[**SWS\_SecOC\_00214**]⌈

[**SWS\_SecOC\_00215**]⌈

**[SWS\_SecOC\_00204]**⌈

⌋(SRS\_SecOC\_00026)

scheme:

receive the complete Secured I-PDU.

53 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Note: Thus, lower layer updates of Secured I-PDUs could be processed without affecting

SecOC shall provide separate buffers for the incoming Secured I-PDU,

ongoing deliveries of an Authentic I-PDU to the upper layer communication modules.

been filled with a previous I-PDU, the previous I-PDU is overwritten.

In case the SecOCReceptionOverflowStrategy is set to QUEUE and SecOC is currently busy with the same Secured I-PDU, the SecOC module shall additionally receive the Secured I-PDU and queue them for a subsequent processing after the currently processed Secured I-PDU is finalized. In case the limit which is given by

For each Secured I-PDU having SecOCRxSecuredPduCollection present in the corresponding SecOCRxSecuredPduLayer SecOC shall buffer only the last Authentic I-PDU and Cryptographic I-PDU it has received. If a buffer has already

Note: An Authentic I-PDU and its corresponding Cryptographic I-PDU must be received in direct succession but their order does not matter. This can be realized for example via priority handling

SecOC shall construct and the Secured I-PDU immediately after it has received both the respective Authentic I-PDU and Cryptographic I-PDU. If SecOC\_VerifyStatusOverride is used, the verification result and I-PDU are

If the subsequent verification of the resulting Secured I-PDU is successful, then

For a Secured Rx I-PDU with SecOCAuthPduHeaderLength = 0 or not configured and DynamicLength of the referred global Pdu (see ECUC\_EcuC\_00078) is set to FALSE, the SecOC module shall extract the Authentic I-PDU by using the configured

For a Secured Rx I-PDU with SecOCAuthPduHeaderLength = 0 or not configured and DynamicLength of the referred global Pdu (see ECUC\_EcuC\_00078) is set to TRUE, the SecOC module shall extract the Authentic I-PDU by using the length

SecOC shall clear the buffers of both the Authentic and Cryptographic I-PDU.

SecOCReceptionQueueSize is reach any further reception shall be rejected.

[**SWS\_SecOC\_00216**]⌈

**[SWS\_SecOC\_00205]**⌈

⌋(SRS\_SecOC\_00026)

**[SWS\_SecOC\_00206]**⌈

⌋(SRS\_SecOC\_00026)

**[SWS\_SecOC\_00207]**⌈

⌋(SRS\_SecOC\_00026)

**[SWS\_SecOC\_00257]**⌈

**[SWS\_SecOC\_00258]**⌈

provided by the lower layer.

**[SWS\_SecOC\_00259]**⌈

⌋ ()

⌋ ()

length of the corresponding global PDU.

dependent on the underlying bus system.

⌋ (SRS\_SecOC\_00021, SRS\_SecOC\_00022)

handled according to overrideStatus value.

54 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

For a Secured Rx I-PDU with SecOCAuthPduHeaderLength > 0, the SecOC module shall extract the Authentic I-PDU using the length provided at runtime within

When a Secured I-PDU is received by means of a lower layer bus interface(e.g. CanIf, FrIf), the PduR module calls SecOC\_RxIndication to inform the SecOC module for each incoming Secured I-PDU. During the processing of SecOC\_RxIndication, the SecOC module copies the Authentic I-PDU to its own

During reception of a static length (Secured / Authentic / Cryptographic) I-PDU, i.e. EcuC Parameter DynamicLength (ECUC\_EcuC\_00078) is set to FALSE, by means of a lower layer bus interface and when SecOC\_RxIndication has been called, the SecOC module shall silently discard this I-PDU in case of the received length is

Note: Static PDUs will normally be sent with configured length, therefore a mismatch between received length and configured length is seen as an error scenario. Also as static PDUs do not contain header length Information it could lead to errors in case of a shorter length in combination with

During reception of an (Secured / Authentic / Cryptographic) I-PDU by means of a lower layer bus interface and when SecOC\_RxIndication has been called, the SecOC module shall copy the I-PDU into the according buffer according to the minimum of received length and configured length of this I-PDU. The copied length

Note: Copying only minimum of configured and passed length ensures that buffer cannot be overwritten and that non-expected data (which was maybe added due to padding) is discarded. For reception from TP this restriction is not needed as TP ensures a valid length value passed. For dynamic length PDUs with a shorter length than configured only the length provided will be copied. Also for dynamic length PDUs TPS\_SYST\_02189 ensures that a reliable length information is

Thereafter, the actual verification of anincoming Secured I-PDU is initiated during the next call of the scheduled main function. The SecOC module extracts the Authentic I-PDU, the Authentication Information from the Secured I-PDU. The SecOC module verifies the authenticity and freshness of the Authentic I-PDU according to SecOC\_SWS\_0040. If the verification is successful, the SecOC indicates the reception of the Authentic I-PDU by calling PduR\_SecOC[If|Tp]RxIndication for the Authentic I-PDU. If the verification fails, the SecOC drops the PDU and does

**7.5.1 Verification during bus interface reception**

the Secured I-PDU Header.

**[SWS\_SecOC\_00268]**⌈

**[SWS\_SecOC\_00078]**⌈

smaller than the configured length.

shall then be used for all further reception processings.

not call PduR\_SecOC[If|Tp]RxIndication.

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

<span id="page-54-0"></span>⌋ ()

buffer.

⌋ ()

padding bytes.

available.

55 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

During reception of a Secured I-PDU that is received by means of a lower layer bus interface, the SecOC module shall verify the Authenticator according to the overall approach specified in SWS\_SecOC\_00040. The verification shall be processed in

During reception of a Secured I-PDU that is received by means of a lower layer bus interface and if the verification eventually succeeds, the SecOC module shall call PduR\_SecOC[If|Tp]RxIndication referencing the Authentic I-PDU that is

During reception of a Secured I-PDU that is received by means of a lower layer bus interface and if the verification fails and the SecOCIgnoreVerificationResult is configured to TRUE, the SecOC module shall call PduR\_SecOC[If|Tp]RxIndication referencing the Authentic I-PDU that is

Note: If the verification eventually fails, the SecOC module does not call PduR\_SecOC[If|Tp]RxIndication for the Authentic I-PDU that is contained in the Secured I-

When a Secured I-PDU is received by means of a lower layer transport protocol interface (e.g. CanTp, FrTp), the PduR module calls SecOC\_StartOfReception to notify the SecOC module that the reception process of the respective Secured I-PDU

During reception of a Secured I-PDU that is received by means of a lower layer transport protocol interface and when SecOC\_StartOfReception is called, the

module shall provide buffer capacities to store the complete Secured I-PDU. Further it shall forward the SecOC\_StartOfReception call by calling PduR\_SecOCTpStartOfReception in case SecOCPduType is configured to

Note: In case the upper layer does not accept the reception, SecOC should not accept the reception

When the lower layer iteratively indicates the reception of the individual NPDUs that constitute the Secured I-PDU (i.e. when SecOC\_CopyRxData is called), the SecOC

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

**7.5.2 Verification during transport protocol reception**

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

module copies the NPDUs to its own buffer.

**[SWS\_SecOC\_00079]**⌈

**[SWS\_SecOC\_00080]**⌈

**[SWS\_SecOC\_00081]**⌈

<span id="page-55-0"></span>PDU.

will start.

SecOC

as well.

SECOC\_TPPDU.

**[SWS\_SecOC\_00082]**⌈

the scheduled main function.

contained in the Secured I-PDU.

contained in the Secured I-PDU.

56 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

During reception of a Secured I-PDU that is received by means of a lower layer transport protocol interface and when SecOC\_CopyRxData is called, the SecOC module shall copy the NPDUs addressed by SecOC\_CopyRxData into its own

Finally, when the lower layer confirms the complete reception of the Secured I-PDU via SecOC\_TpRxIndication and thus the complete Secured I-PDU is available in the buffer of the SecOC module for further processing, the SecOC module starts the verification of the Authentication Information according to Section [7.1.3](#page-38-0) during its

During reception of a Secured I-PDU that is received by means of a lower layer transport protocol interface and when SecOC\_TpRxIndication is called, the SecOC module shall returns SecOC\_TpRxIndication without any further

During reception of a Secured I-PDU that is received by means of a lower layer transport protocol interface and when SecOC\_TpRxIndication has been called, the SecOC module shall verify the contents of the Secured I-PDU according to the

During reception of a Secured I-PDU that is received by means of a lower layer transport protocol interface and when the verification eventually succeeds, the

During reception of a Secured I-PDU that is received by means of a lower layer

SecOC module shall call PduR\_SecOCIfRxIndication with references to the Authentic I-PDU contained in the Secured I-PDU in case SecOCPduType is

In case SecOCPduType is configured to SECOC\_TPPDU SecOC shall forward in advance all data to the upper layer by first calling PduR\_SecOCTpCopyRxData and afterwards PduR\_SecOCTpRxIndication with references to the Authentic I-PDU

**[SWS\_SecOC\_00083]**⌈

**[SWS\_SecOC\_00084]**⌈

**[SWS\_SecOC\_00085]**⌈

**[SWS\_SecOC\_00086]**⌈

configured to SECOC\_IFPDU.

contained in the Secured I-PDU.

**[SWS\_SecOC\_00088]**⌈

shall call

the

process described in Section [7.1.3.](#page-38-0)

processing.

buffers. Finally, it returns from SecOC\_CopyRxData.

next scheduled call of its main function.

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

transport protocol interface and when the verification fails and the

Secured I-PDU in case SecOCPduType is configured to SECOC\_IFPDU.

57 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SecOCIgnoreVerificationResult is configured to TRUE, the SecOC module

PduR\_SecOCIfRxIndication with references to the Authentic I-PDU contained in

In case SecOCPduType is configured to SECOC\_TPPDU SecOC shall forward in advance all data to the upper layer by first calling PduR\_SecOCTpCopyRxData and afterwards PduR\_SecOCTpRxIndication with references to the Authentic I-PDU

In case the SecOC frees buffers related to a Secured I-PDU (see SWS\_SecOC\_00087) and SecOCPduType is configured to SECOC\_TPPDU the SecOC shall cancel the reception in the upper layer (negative

> 1. it has passed the respective authenticated I-PDU to the PduR via PduR\_SecOCIfRxIndication or PduR\_SecOCTpRxIndication,

> 3. the transmission of a Secured I-PDU has been canceled by the upper

The SecOC module shall receive the complete Secured I-PDU in its internal memory

For a Rx Secured I-PDU with SecOCSecuredRxPduVerification=false, the SecOC

If the lower layer transport protocol module reports an error by returning something else than E\_OK during reception of a Secured I-PDU using SecOC\_TpRxIndication, the SecOC module shall drop the Secured I-PDU and

The SecOC module shall free all buffer related to a Secured I-PDU either if

2. the verification of a Secured I-PDU eventually failed,

before starting any copying of the corresponding Authentic I-PDU.

module shall extract the Authentic I-PDU without Authentication.

**7.5.4 Error handling and discarding of reception**

**7.5.3 Skipping Authentication for Secured I-PDUs at SecOC**

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

contained in the Secured I-PDU.

PduR\_SecOCTpRxIndication).

or lower layer.

⌋ (SRS\_SecOC\_00021, SRS\_SecOC\_00022)

[**SWS\_SecOC\_00213**]⌈

⌋ (SRS\_BSW\_00385)

**[SWS\_SecOC\_00087]**⌈

**[SWS\_SecOC\_00255]**⌈

<span id="page-57-0"></span>⌋ (SRS\_SecOC\_00032)

**[SWS\_SecOC\_00265]**⌈

<span id="page-57-1"></span>⌋ (SRS\_BSW\_00385)

**[SWS\_SecOC\_00089]**⌈

⌋ (SRS\_BSW\_00385)

**[SWS\_SecOC\_00121]**⌈

free all corresponding buffers.

58 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

If the CSM module reports an error during verification (verification attempt returns E\_NOT\_OK) of a Secured I-PDU, the SecOC module shall not provide the Authentic I-PDU. It shall keep the Secured I-PDU (if not overwritten by an incoming Secured I-PDU of the same type) and start the verification with the next call of the scheduled

If SecOC has received both an Authentic I-PDU and a Cryptographic PDU and the verification of the resulting Secured I-PDU fails, both the Authentic and Cryptographic I-PDU shall remain buffered and verification shall be reattempted each time new data

Note: This and the above requirement ensure that even if either an Authentic I-PDU or a Cryptographic I-PDU is lost in transit, SecOC will still function as expected as soon as an Authentic I-

If the SecOC module is not able to serve any upper layer or lower layer request during reception of A Secured I-PDU due to an arbitrary internal error, it shall return

For a Rx Secured I-PDU with SecOCAuthPduHeaderLength > 0 and the length of Authentic I-PDU in the Header is longer than configured length (in case of dynamic length IPdus (containing a dynamical length signal), this value indicates the maximum data length) of the Authentic I-PDU, the SecOC module shall discard the I-PDU. In such case with SecOC\_StartOfReception, BUFREQ\_E\_NOT\_OK shall be

For a Rx Secured I-PDU with SecOCAuthPduHeaderLength > 0, the SecOC module shall process Secured I-PDU Header, Authentic I-PDU (with the length specified by the Header), Freshness Value and Authenticator of the Rx Secured I-

If the upper layer transport protocol module reports BUFREQ\_E\_NOT\_OK in a call to PduR\_SecOCTpCopyRxData then SecOC shall immediately abort the reception via calling PduR\_SecOCTpRxIndication with E\_NOT\_OK result, shall stop all internal

PDU and its corresponding Cryptographic I-PDU are received in direct succession.

main function.

**[SWS\_SecOC\_00208]**⌈

for any of them is received.

⌋(SRS\_SecOC\_00026)

**[SWS\_SecOC\_00109]**⌈

⌋ (SRS\_BSW\_00385)

**[SWS\_SecOC\_00263]**⌈

⌋ (SRS\_BSW\_00385)

**[SWS\_SecOC\_00264]**⌈

⌋ (SRS\_BSW\_00385)

⌋ ()

**[SWS\_SecOC\_00267]** ⌈

this request with E\_NOT\_OK.

returned (see [SWS\_COMTYPE\_00012]).

Note: SecOC\_RxIndication has no return value.

PDU. The rest of bytes in the Secured I-PDU shall be discarded.

actions related to the Secured I-PDU, and shall free all related buffers.

⌋ (SRS\_SecOC\_00022, SRS\_BSW\_00385)

59 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

The SecOC module supports authentication and verification for I-PDUs that are routed from one source bus to one or more destination busses. This allows for the realization of re-authentication gateways that can be used to realize networks with different security zones or properties. The actions necessary to support the required gateway functionality can be simply derived from the authentication and verification scenarios in Sections [7.4](#page-43-0) and [7.5.](#page-51-0) Each authentication or verification process for a

 re-authentication gateways, i.e. the verification of incoming I-PDUs in combination of their immediate re-authentication, when the I-PDU is routed to

According to current AUTOSAR architecture it is assumed, the CSM module is only present in one partition. In order to avoid a dependency between the Com-Stack and the Crypto-Stack the PDUs connected to SecOC module should be assigned to the partition, where SecOC module is assigned to (via an EcucPduDedicatedPartition per PDU connected to SecOC module). By doing so there is no core affinity between the SecOC and the rest of the Com-Stack, because PduR dispatches the context to/from

In this case the SecOC module could be deployed on the "Crypto-Stack core", no

given I-PDU need to be configured separately. This functionality includes:

<span id="page-59-0"></span>**7.6 Gateway functionality**

 authentication of outgoing I-PDUs, verification of incoming I-PDUs,

another lower layer module.

<span id="page-59-1"></span>**7.7 Multicore Distribution**

SecOC to the other modules.

<span id="page-59-3"></span>**7.8 Error Classification**

An API service was called with a NULL

API service used without module initialization

pointer

⌈

matter where the Com-Stack is deployed.

**7.8.1 Development Errors**

<span id="page-59-2"></span>A multi instantiation of SecOC itself is not supported.

**[SWS\_SecOC\_00101]** Development Error Types

Note: "Gatewaying-on-the-fly" is not supported by SecOC

60 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SECOC\_E\_PARAM\_POINTER 0x01

SECOC\_E\_UNINIT 0x02

*Type or error Related error code Value [hex]*

Invalid I-PDU SECOC\_E\_INVALID\_PDU\_SDU\_ID 0x03

SECOC\_E\_INIT\_FAILED 0x07

SECOC\_E\_FRESHNESS\_FAILURE 0x08

Crypto service failed SECOC\_E\_CRYPTO\_FAILURE 0x04

*Type or error Related error code Value [hex]*

<span id="page-60-0"></span>⌋ (SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00386)

<span id="page-60-1"></span>⌋ (SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00386)

identifier

⌈

initialization of SecOC failed

**7.8.2 Runtime Errors**

**7.8.3 Transient Faults**

**7.8.4 Production Errors**

**7.8.5 Extended Production Errors**

<span id="page-60-4"></span>There are no extended production errors.

<span id="page-60-2"></span>There are no transient faults.

<span id="page-60-3"></span>There are no production errors.

**7.9 Error detection**

<span id="page-60-5"></span>SecOcDevErrorDetect).

**7.10Error notification**

NO freshness value available from the Freshness Manager

**[SWS\_SecOC\_00114]** Runtime Error Types

61 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

The SecOC module checks the initialization state when one of its API functions is called, and reports the DET error SECOC\_E\_UNINIT in case an API call other than SecOC\_Init or SecOC\_GetVersionInfo occurs. If the initialization of the SecOC failed, the SecOC module reports the DET error SECOC\_E\_INIT\_FAILED.Besides this, the SecOC module performs parameter checks for all called APIs. It reports the DET error SECOC\_E\_PARAM\_POINTER when a call provides a NULL pointer and SECOC\_E\_INVALID\_PDU\_SDU\_ID when a check

The detection of development errors is configurable (see Section 10.2,

of aI-PDU ID fails. It reports SECOC\_E\_CRYPTO\_FAILURE when the use of CSM

If DET reporting is enabled via SecOCDevErrorDetect and if the SecOC module has not been initialized, all functions except SecOC\_Init and

If DET reporting is enabled via SecOCDevErrorDetect, the SecOC module shall check the I-PDU Id parameters of its API functions against its configuration and shall report the DET error SECOC\_E\_INVALID\_PDU\_SDU\_ID when an unknown I-PDU Id

If DET reporting is enabled via SecOCDevErrorDetect, the SecOC module shall report the DET error SECOC\_E\_CRYPTO\_FAILURE when it is finally not able to get

The SecOC module shall report the DET error SECOC\_E\_RE\_FRESHNESS\_FAILURE when it is finally not able to get the required

**[SWS\_SecOC\_00311]**⌈If the parameter SecOCSecuredTxPduOffset or SecOCSecuredRxPduOffset is available, the applied Security Profile shall only

**[SWS\_SecOC\_00312]**⌈If the parameter SecOCSecuredTxPduLength or SecOCSecuredRxPduLength is available, the applied Security Profile shall only

**[SWS\_SecOC\_00313]**⌈If the sum of configured value of SecOCSecuredTxPduLength and SecOCSecuredTxPduOffset is longer than the PduInfoPtr->SduLength provided to SecOC\_IfTransmit or SecOC\_TpTransmit, this

freshness services for authentication/verification from the Freshness Manager.

the required security services for authentication/verification from the CSM.

⌋ (SRS\_BSW\_00337, SRS\_BSW\_00350, SRS\_BSW\_00385, SRS\_BSW\_00450)

function finally lead to a situation that PDUs can't be authenticated or.

SecOC\_GetVersionInfo shall report the error SECOC\_E\_UNINIT.

⌋ (SRS\_BSW\_00337, SRS\_BSW\_00350, SRS\_BSW\_00385)

⌋ (SRS\_BSW\_00337, SRS\_BSW\_00350,SRS\_BSW\_00385)

⌋ (SRS\_SecOC\_00022, SRS\_SecOC\_00029)

**7.11.1 Secured area within a Pdu**

consider the bytes starting with the configured offset.⌋()

Pdu shall be discarded and E\_NOT\_OK shall be returned.⌋()

**[SWS\_SecOC\_00102]**⌈

**[SWS\_SecOC\_00164]**⌈

is referenced by the call.

**[SWS\_SecOC\_00166]**⌈

**[SWS\_SecOC\_00251]**⌈

<span id="page-61-1"></span><span id="page-61-0"></span>**7.11Security Profiles**

consider the configured length. ⌋()

62 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

**[SWS\_SecOC\_00314]**⌈If the sum of configured value of SecOCSecuredRxPduLength and SecOCSecuredRxPduOffset are longer than the

The specification of the module Secure Onboard Communication allows different configurations for which cryptographic algorithms and modes to use for the MAC calculation and how the truncation of the MAC and freshness value (if applicable) shall be done. The security profiles provide a consistent set of values for a subset of configuration parameters that are relevant for the configuration of Secure Onboard

Each Security Profile shall provide the configuration values for the authentication algorithm (parameter algorithmFamily, algorithmMode and algorithmSecondaryFamily in CryptoServicePrimitive), length of freshness Value, if applicable (parameter SecOCFreshnessValueLength), length of truncated Freshness Value (parameter SecOCFreshnessValueTruncLength), length of truncated MAC (parameter SecOCAuthInfoTruncLength), and a

A security profile shall be defined by the following mandatory parameters in the

received Pdu length itself, this Pdu shall be discarded.⌋()

<span id="page-62-0"></span>**7.11.2 Overview of security profiles**

Communication.

**[SWS\_SecOC\_00190]**⌈

description of the profile. ⌋(SRS\_SecOC\_00003)

**[SWS\_SecOC\_00191]**⌈

<span id="page-62-1"></span>⌋(SRS\_SecOC\_00003)

**[SWS\_SecOC\_00192]**⌈

⌋(SRS\_SecOC\_00003)

truncated MAC.

+ algorithmFamily:String [0..1] + algorithmMode :String [0..1]

+ algorithmSecondaryFamily :String [0..1]

+ freshnessValueTruncLength :PositiveInteger

**7.11.3 SecOC Profile 1 (or 24Bit-CMAC-8Bit-FV)**

+ authInfoTxLength :PositiveInteger + freshnessValueLength :PositiveInteger

System Template:

63 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Parameter Configuration value*

Using the CMAC algorithm based on AES-128 according to NIST SP 800-38B to calculate the MAC, use the eight least significant bit of the freshness value as truncated freshness value and use the 24 most significant bits of the MAC as

AES

\_CMAC

8 bits

24 bits

AES

0

0 bits

24 bits

\_CMAC

NOT\_SET

NOT\_SET

Not Specified

The algorithm for the MAC (parameter

Length of Freshness Value (parameter SecOCFreshnessValueLength)

SecOCFreshnessValueTruncLength

<span id="page-63-0"></span>length of truncated MAC (parameter SecOCAuthInfoTruncLength)

The algorithm mode for the MAC (parameter

Additional algorithm family configuration (parameter algorithmSecondaryFamily, not used in this profile)

length of truncated Freshness Value (parameter

significant bits of the MAC as truncated MAC.

There is no restriction to a special bus.

The algorithm for the MAC (parameter

Length of Freshness Value (parameter SecOCFreshnessValueLength)SecOC

SecOCFreshnessValueTruncLength

<span id="page-63-1"></span>length of truncated MAC (parameter SecOCAuthInfoTruncLength)

Master-Slave Synchronization method.

The algorithm mode for the MAC (parameter

Additional algorithm family configuration (parameter algorithmSecondaryFamily, not used in this profile)

length of truncated Freshness Value (parameter

**7.11.5 SecOC Profile 3 (or JASPAR)**

[UC\_SecOC\_00202]. The profile shall be used for CAN.

**7.11.4 SecOC Profile 2 (or 24Bit-CMAC-No-FV)**

Using the CMAC algorithm based on AES-128 according to NIST SP 800-38B to calculate the MAC, don't use any freshness value at all and use the 24 most

The profile shall only be used if no synchronized freshness value is established.

*Parameter Configuration value*

algorithmFamily)

**[SWS\_SecOC\_00193]**⌈

⌋(SRS\_SecOC\_00003)

algorithmFamily)

**[SWS\_SecOC\_00194]**⌈

as truncated MAC.

algorithmMode)

algorithmMode)

64 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Freshness Value provided to SecOC shall be constructed as described in the

This profile depicts one configuration and usage of the JasPar counter base FV with

It uses the CMAC algorithm based on AES-128 according to NIST SP 800-38B Appendix-A to calculate the MAC. Use the 4 least significant bits of the freshness value as truncated freshness value and use the 28 most significant bits of the MAC

AUTOSAR CP R19-11

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOMODE

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOMODE

CRYPTO\_ALGOFAM\_

AES

\_CMAC

64 bits

4 bits

28 bits

NOT\_SET

*Parameter Configuration value*

⌋(SRS\_SecOC\_00003)

algorithmFamily)

algorithmMode)

The algorithm for the MAC (parameter

Length of Freshness Value (parameter SecOCFreshnessValueLength)

SecOCFreshnessValueTruncLength

<span id="page-64-0"></span>length of truncated MAC (parameter SecOCAuthInfoTruncLength)

The algorithm mode for the MAC (parameter

Additional algorithm family configuration (parameter algorithmSecondaryFamily, not used in this profile)

length of truncated Freshness Value (parameter

65 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

AUTOSAR CP R19-11

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOMODE

CRYPTO\_ALGOFAM\_

<span id="page-65-0"></span>**8 API specification**

In this chapter, all types included from the following modules are listed:

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

ComStack\_Types.h RetryInfoType

ComStack\_Types.h TpDataStateType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

Rte\_Csm\_Type.h Crypto\_OperationModeType

Rte\_Csm\_Type.h Crypto\_VerifyResultType

*Module Header File Imported Type*

<span id="page-65-1"></span>**8.1 Imported types**

**[SWS\_SecOC\_00103]**⌈

ComStack\_Types

⌋(SRS\_BSW\_00301)

<span id="page-65-3"></span><span id="page-65-2"></span>**8.2 Type definitions**

**[SWS\_SecOC\_00104]**⌈

*Kind* Structure

*via* SecOC.h

*Elements*

*Available* 

*Name* SecOC\_ConfigType

**8.2.1 SecOC\_ConfigType**

implementation specific

specific.

*Description* Configuration data structure of SecOC module

⌋(SRS\_SecOC\_00001, SRS\_SecOC\_00003)

*Type* --

Csm

Std

66 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Comment* The content of the configuration data structure is implementation

SECOC\_UNINIT -- SecOC module is not initialized

SECOC\_INIT -- SecOC module is initialized

<span id="page-66-0"></span>**8.2.2 SecOC\_StateType**

*Name* SecOC\_StateType

*Description* States of the SecOC module

void SecOC\_Init (

const SecOC\_ConfigType\* config

*Parameters (in)* config Pointer to a selected configuration structure

*Kind* Enumeration

*Available via* SecOC.h

<span id="page-66-2"></span>**8.3 Function definitions**

**8.3.1 SecOC\_Init**

*Service Name* SecOC\_Init

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

OC\_INIT.

SRS\_BSW\_00414, , SRS\_SecOC\_00006)

**[SWS\_SecOC\_00106]**⌈

*Service ID [hex]* 0x01

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* SecOC.h

<span id="page-66-1"></span>⌋(SRS\_SecOC\_00005)

**[SWS\_SecOC\_00162]**⌈

*Range*

*Syntax*

*Parameters* 

67 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description* Initializes the the SecOC module. Successful initialization leads to state Sec

⌋(SRS\_BSW\_00101, SRS\_BSW\_00323, SRS\_BSW\_00358, SRS\_BSW\_00359,

**8.3.2 SecOC\_DeInit**

void

void SecOC\_DeInit (

initialized state (SecOC\_UNINIT).

<span id="page-67-0"></span>**[SWS\_SecOC\_00161]**⌈

*Name* SecOC\_DeInit

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*[hex]* 0x05

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* SecOC.h

**[SWS\_SecOC\_00157]**⌈

**[SWS\_SecOC\_00107]**⌈

*Service ID [hex]* 0x02

*Sync/Async* Synchronous

*Syntax*

buffers of the SecOC I-PDUs.

<span id="page-67-1"></span>⌋ (SRS\_BSW\_00323, SRS\_SecOC\_00006)

**8.3.3 SecOC\_GetVersionInfo**

*Service Name* SecOC\_GetVersionInfo

)

68 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

void SecOC\_GetVersionInfo (

Std\_VersionInfoType\* versioninfo

This service stops the secure onboard communication. All buffered I-PDU are removed and have to be obtained again, if needed, after SecOC\_Init has been called. By a call to SecOC\_DeInit the AUTOSAR SecOC module is put into a not

⌋(SRS\_BSW\_00323, SRS\_BSW\_00359, SRS\_SecOC\_00006, SRS\_SecOC\_00020)

Within SecOC\_DeInit the module shall clear all internal global variables and the

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

⌋(SRS\_BSW\_00323, SRS\_BSW\_00359, SRS\_BSW\_00407, SRS\_BSW\_00369,

Std\_ReturnType SecOC\_IfTransmit (

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Data.

TxPduId Identifier of the PDU to be transmitted

PduInfoPtr Length of and pointer to the PDU data and pointer to Meta

E\_OK: Transmit request has been accepted.

E\_NOT\_OK: Transmit request has not been accepted.

PduIdType TxPduId,

*Description* Returns the version information of this module.

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* SecOC.h

**[SWS\_SecOC\_00112]**⌈

*Service ID [hex]* 0x49

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* SecOC.h

Type

For detailed description, see Section [7.4.](#page-43-0)

*Description* Requests transmission of a PDU.

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Syntax*

<span id="page-68-0"></span>SRS\_BSW\_00003, SRS\_BSW\_00402)

**8.3.4 SecOC\_IfTransmit**

*Service Name* SecOC\_IfTransmit

)

69 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

⌋(SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_BSW\_00369, SRS\_BSW\_00449)

<span id="page-69-0"></span>**8.3.5 SecOC\_TpTransmit**

*Service Name* SecOC\_TpTransmit

)

Std\_ReturnType SecOC\_TpTransmit (

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Data.

TxPduId Identifier of the PDU to be transmitted

⌋(SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_BSW\_00369, SRS\_BSW\_00449)

Std\_ReturnType SecOC\_IfCancelTransmit (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId Identification of the PDU to be cancelled.

PduIdType TxPduId

PduInfoPtr Length of and pointer to the PDU data and pointer to Meta

E\_OK: Transmit request has been accepted.

E\_NOT\_OK: Transmit request has not been accepted.

PduIdType TxPduId,

**[SWS\_SecOC\_91008]**⌈

*Service ID [hex]* 0x49

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* SecOC.h

**[SWS\_SecOC\_00113]**⌈

*Service ID [hex]* 0x4a

*(inout)* None

*Sync/Async* Synchronous

*Syntax*

*Parameters* 

Type

<span id="page-69-1"></span>For detailed description, see Section [7.4.](#page-43-0)

*Service Name* SecOC\_IfCancelTransmit

)

**8.3.6 SecOC\_IfCancelTransmit**

*Description* Requests transmission of a PDU.

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Syntax*

70 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

E\_OK: Cancellation was executed successfully by the

E\_OK: Cancellation was executed successfully by the

E\_NOT\_OK: Cancellation was rejected by the destination

E\_NOT\_OK: Cancellation was rejected by the destination

destination module.

*Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer

<span id="page-70-0"></span>⌋(SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_BSW\_00449, SRS\_SecOC\_00012)

Std\_ReturnType SecOC\_TpCancelTransmit (

destination module.

*Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer

<span id="page-70-1"></span>⌋(SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_BSW\_00449, SRS\_SecOC\_00012)

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

module.

communication module.

*Parameters (in)* TxPduId Identification of the PDU to be cancelled.

module.

communication module.

PduIdType TxPduId

**8.3.7 SecOC\_TpCancelTransmit**

*Service Name* SecOC\_TpCancelTransmit

)

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* SecOC.h

**[SWS\_SecOC\_91009]**⌈

*Service ID [hex]* 0x4a

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* SecOC.h

**[SWS\_SecOC\_91010]**⌈

Type

**8.3.8 SecOC\_TpCancelReceive**

*Sync/Async* Synchronous

*Syntax*

*Parameters* 

Type

71 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

E\_OK: Cancellation was executed successfully by the

E\_NOT\_OK: Cancellation was rejected by the destination

*Service Name* SecOC\_TpCancelReceive

)

*Service ID [hex]* 0x4c

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* SecOC.h

functionality of the module.

)

*Sync/Async* Synchronous

ValueIDs

**[SWS\_SecOC\_00122]**⌈

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x0b

Type

**8.3.9 Optional Interfaces**

*Name* SecOC\_VerifyStatusOverride

uint16 ValueID,

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Std\_ReturnType SecOC\_TpCancelReceive (

destination module.

*Description* Requests cancellation of an ongoing reception of a PDU in a lower layer

This chapter defines all external interfaces that are required to fulfil an optional

Std\_ReturnType SecOC\_VerifyStatusOverride (

SecOC\_OverrideStatusType overrideStatus,

uint8 numberOfMessagesToOverride

module.

transport protocol module.

PduIdType RxPduId

*Parameters (in)* RxPduId Identification of the PDU to be cancelled.

*Syntax*

*Parameters* 

<span id="page-71-0"></span>⌋()

72 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Parameters* ValueID If SecOCOverrideStatusWithDataId is configured to FALSE, ValueID

*Reentrancy* Non Reentrant for the same FreshnessValueID. Reentrant for different Freshness

behaviour of all assigned Secured I-PDUs according to the override Status. If SecOCOverrideStatusWithDataId is configured to TRUE, ValueID is the DataID of a Secured I-PDU that shall be controlled by

Defines whether verification is executed and whether the I-PDU is

Number of sequential verification to override when using a specific counter for authentication verification. This is only considered when OverrideStatus is equal to SECOC\_OVERRIDE\_DROP\_UNTIL\_ LIMIT, SECOC\_OVERRIDE\_SKIP\_UNTIL\_LIMIT or SECOC\_

passed on, and for how long the override is active.

This service provides the ability to force specific behaviour of SecOc: accept or drop an I-PDU with or without performing the verification of authenticator or independent of

the authenticator verification result, and to force a specific result for SecOC\_ VerificationResultType allowing additional fault handling in the application. Option SECOC\_OVERRIDE\_PASS\_UNTIL\_NOTICE, SECOC\_OVERRIDE\_SKIP\_UNTIL\_ LIMIT, SECOC\_OVERRIDE\_PASS\_UNTIL\_LIMIT or SECOC\_OVERRIDE\_SKIP\_ UNTIL\_NOTICE are available only if SecOCEnableForcedPassOverride is set to

⌋(SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_BSW\_00449, SRS\_SecOC\_00017)

boolean sendDefaultAuthenticationInformation

*Reentrancy* Non Reentrant for the same FreshnessValueID. Reentrant for different Freshness

*(in)* FreshnessValueID ID of the Freshness Value for which sending SecOCDefault

AuthenticationInformationPattern should be enabled.

Std\_ReturnType SecOC\_SendDefaultAuthenticationInformation (

*(in)* is the ID of the Freshness Value used to control the verification

OVERRIDE\_PASS\_UNTIL\_LIMIT.

E\_OK: request successful E\_NOT\_OK: request failed

the overrideStatus.

override Status

numberOf MessagesTo Override

Std\_Return-Type

TRUE.

*Name* SecOC\_SendDefaultAuthenticationInformation

uint16 FreshnessValueID,

*Parameters* 

*Parameters* 

*Description*

*Available* 

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*[hex]* 0x04

*via* SecOC.h

**[SWS\_SecOC\_91013]**⌈

)

*Sync/Async* Synchronous

ValueIDs

*Return value*

*(inout)* None

*(out)* None

73 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

FALSE - sending SecOCDefaultAuthenticationInformation Pattern shall be disabled for given FreshnessValueID TRUE sending SecOCDefaultAuthenticationInformationPattern shall

be enabled for given FreshnessValueID

E\_NOT\_OK: request failed

Information and will not cancel the transmission request.

The service provides the ability to enable the sending of un-authenticated PDU to lower layer. (example: in case authentication build counter has reached the

configuration value SecOCAuthenticationBuildAttempts or the query of the freshness function returns E\_NOT\_OK or the calculation of the authenticator has returned a non-recoverable error such as returning E\_NOT\_OK or KEY\_FAILURE). This service is optional (the service is available only if SecOCDefaultAuthenticationInformation Pattern is configured). If the service is not available or the service is available but the service was called with sendDefaultAuthenticationInformation as FALSE for a given FreshnessValueID , SecOC module shall remove the Authentic I-PDU from its internal buffer and cancel the transmission request in case the building of

authentication Information failed. If the service is available and the service was called with sendDefaultAuthenticationInformation as TRUE for a given FreshnessValueID , SecOc will use SecOCDefaultAuthenticationInformationPattern as authentication

sendDefault Authentication Information

*Return value* Std\_ReturnType E\_OK: request successful

*Parameters* 

*Parameters* 

*Description*

*Available via* SecOC.h

<span id="page-73-0"></span>⌋(SRS\_SecOC\_00021)

**[SWS\_SecOC\_00124]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x42

*Sync/Async* Synchronous

<span id="page-73-1"></span>**8.4 Call-back notifications**

*Service Name* SecOC\_RxIndication

)

RxPdu

**8.4.1 SecOC\_RxIndication**

void SecOC\_RxIndication ( PduIdType RxPduId,

Id ID of the received PDU.

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*(inout)* None

*(out)* None

74 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Pdu Contains the length (SduLength) of the received PDU, a pointer to a

InfoPtr buffer (SduDataPtr) containing the PDU, and the MetaData related to this

*Description* Indication of a received PDU from a lower layer communication interface module.

PDU.

<span id="page-74-0"></span>⌋(SRS\_BSW\_00323, SRS\_BSW\_00359, SRS\_SecOC\_00012)

void SecOC\_TpRxIndication (

id Identification of the received I-PDU.

*Description* Called after an I-PDU has been received via the TP API, the result indicates

<span id="page-74-1"></span>⌋(SRS\_BSW\_00323, SRS\_BSW\_00359, SRS\_BSW\_00449, SRS\_SecOC\_00012)

whether the transmission was successful or not.

result Result of the reception.

Std\_ReturnType result

PduIdType id,

**8.4.2 SecOC\_TpRxIndication**

*Service Name* SecOC\_TpRxIndication

)

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* SecOC.h

**[SWS\_SecOC\_00125]**⌈

*[hex]* 0x45

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* SecOC.h

**[SWS\_SecOC\_00126]**⌈

**8.4.3 SecOC\_TxConfirmation**

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

75 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Service Name* SecOC\_TxConfirmation

)

*Service ID [hex]* 0x40

*(inout)* None

*(out)* None

*Return value* None

*Available via* SecOC.h

**[SWS\_SecOC\_00152]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(in)*

*[hex]* 0x48

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Parameters* None

*Parameters (in)*

*Parameters* 

*Parameters* 

*Sync/Async* Synchronous

void SecOC\_TxConfirmation ( PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU failed.

PDU, or the failure to transmit a PDU.

<span id="page-75-0"></span>⌋(SRS\_BSW\_00323, SRS\_BSW\_00359, SRS\_SecOC\_00012)

void SecOC\_TpTxConfirmation (

Std\_ReturnType result

**8.4.4 SecOC\_TpTxConfirmation**

PduIdType id,

*Service Name* SecOC\_TpTxConfirmation

)

TxPduId ID of the PDU that has been transmitted.

*Description* The lower layer communication interface module confirms the transmission of a

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

*Syntax*

76 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

id Identification of the transmitted I-PDU.

result Result of the transmission of the I-PDU.

Contains a pointer to a buffer (SduDataPtr) to where the SDU data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU data in SduLength.

E\_OK: SDU has been copied and SduLength indicates the number of

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid data.

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates whether the transmission was successful or not.

<span id="page-76-0"></span>⌋(SRS\_BSW\_00323, SRS\_BSW\_00359, SRS\_BSW\_00449, SRS\_SecOC\_00012)

Std\_ReturnType SecOC\_TriggerTransmit (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*(in)* TxPduId ID of the SDU that is requested to be transmitted.

copied bytes.

NOT\_OK without changing PduInfoPtr.

*(out)*

*Return value* None

*Available via* SecOC.h

**[SWS\_SecOC\_00127]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

*Available via* SecOC.h

*[hex]* 0x41

**8.4.5 SecOC\_TriggerTransmit**

PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Name* SecOC\_TriggerTransmit

)

*Sync/Async* Synchronous

*(inout)* PduInfoPtr

Std\_- Return-Type

*(out)* None

77 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

⌋(SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_BSW\_00449, SRS\_SecOC\_00012)

Provides the source buffer (SduDataPtr) and the number of bytes to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

**8.4.6 SecOC\_CopyRxData**

PduIdType id,

BufReq\_ReturnType SecOC\_CopyRxData (

id Identification of the received I-PDU.

case, the SduDataPtr may be a NULL\_PTR.

Ptr Available receive buffer after data has been copied.

BUFREQ\_OK: Data copied successfully

const PduInfoType\* info, PduLengthType\* bufferSizePtr

*Name* SecOC\_CopyRxData

)

*Sync/Async* Synchronous

info

bufferSize

BufReq\_- Return-Type

**8.4.7 SecOC\_CopyTxData**

PduIdType id,

occurred.

<span id="page-77-1"></span>⌋(SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_SecOC\_00012)

BufReq\_ReturnType SecOC\_CopyTxData (

const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

*Reentrancy* Reentrant

<span id="page-77-0"></span>**[SWS\_SecOC\_00128]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

*Service* 

*Syntax*

*Available via* SecOC.h

**[SWS\_SecOC\_00129]**⌈

*Name* SecOC\_CopyTxData

)

*(out)*

*(inout)* None

*(in)*

*[hex]* 0x44

78 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Provides the destination buffer (SduDataPtr) and the number of bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case,

This parameter is used to acknowledge transmitted data or to retransmit

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a valid RetryInfoType

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_ DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in

Indicates the remaining number of bytes that are available in the upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp) to determine the

BUFREQ\_OK: Data has been copied to the transmit buffer completely

BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->Tp DataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by availableDataPtr.

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

*Return value*

*Description*

*Available* 

*via* SecOC.h

*(inout)* None

*(in)*

*[hex]* 0x43

*Sync/Async* Synchronous

info

retry

available DataPtr

BufReq\_- Return-Type

id Identification of the transmitted I-PDU.

the SduDataPtr may be a NULL\_PTR.

bytes from the current data copy position.

this call later on. No data has been copied.

size of the following CFs.

as requested.

⌋(SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_SecOC\_00012)

data after transmission problems.

element.

*Reentrancy* Reentrant

79 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Pointer to a PduInfoType structure containing the payload data (without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this

Available receive buffer in the receiving module. This parameter will be used to compute the Block Size (BS) in the transport protocol module.

BUFREQ\_OK: Connection has been accepted. bufferSizePtr indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0 shall be indicated

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is

BUFREQ\_E\_OVFL: No buffer of the required length can be provided;

**8.4.8 SecOC\_StartOfReception**

PduIdType id,

const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

id Identification of the I-PDU.

by bufferSizePtr.

⌋(SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_SecOC\_00012)

BufReq\_ReturnType SecOC\_StartOfReception (

parameter is set to NULL\_PTR.

Length Total length of the N-SDU to be received.

*Name* SecOC\_StartOfReception

)

*Sync/Async* Synchronous

info

TpSdu

buffer SizePtr

BufReq\_- Return-Type

*Reentrancy* Reentrant

<span id="page-79-0"></span>**[SWS\_SecOC\_00130]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

*Available via* SecOC.h

**[SWS\_SecOC\_00181]** ⌈

*(out)*

*(inout)* None

*(in)*

*[hex]* 0x46

80 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

In case SecOC\_StartOfReceptionis called with TpSduLengthequal to 0, the SecOC module shall return BUFREQ\_E\_NOT\_OK and no further action shall be taken.

aborted. bufferSizePtr remains unchanged.

maximum buffer size when invoked with TpSduLength equal to 0.

reception is aborted. bufferSizePtr remains unchanged.

This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available

<span id="page-80-0"></span>⌋ ()

**8.4.9 CSM callback interfaces**

<span id="page-80-1"></span>⌋ (SRS\_BSW\_00457, SRS\_SecOC\_00003)

**8.5.1 SecOC\_GetRxFreshness**

SecOCFreshness

SecOCTruncated FreshnessValue

SecOCTruncated FreshnessValue

SecOCAuthVerify

SecOCFreshness

Length

Attempts

*Name* SecOC\_GetRxFreshness

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

If the SecOC module uses the Csm module asynchronously to calculate or verify the

authenticator, SecOC shall provide callback functions according to

<span id="page-80-2"></span>integration. The content of most callouts is hand-written code.

Callouts are pieces of code that have to be added to the SecOC during ECU

Std\_ReturnType SecOC\_GetRxFreshness ( uint16 SecOCFreshnessValueID,

uint16 SecOCAuthVerifyAttempts, uint8\* SecOCFreshnessValue,

uint32\* SecOCFreshnessValueLength

const uint8\* SecOCTruncatedFreshnessValue, uint32 SecOCTruncatedFreshnessValueLength,

ValueID Holds the identifier of the freshness value.

the Secured I-PDU.

Holds the truncated freshness value that was contained in

Holds the length in bits of the truncated freshness value.

Holds the number of authentication verify attempts of this PDU since the last reception. The value is 0 for the first attempt and incremented on every unsuccessful verification

**[SWS\_SecOC\_00012]** ⌈

Csm\_CallbackType.

**8.5 Callout Definitions**

**[SWS\_SecOC\_91007]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*(in)*

*[hex]* 0x4f

81 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

ValueLength Holds the length in bits of the freshness value.

attempt.

Holds the freshness value to be used for the calculation of

E\_NOT\_OK: request failed, a freshness value cannot be provided due to general issues for freshness or this

E\_BUSY: The freshness information can temporarily not be

Holds the truncated freshness value that was contained in

Holds the length in bits of the truncated freshness value.

This is the length value in bits that holds the freshness from

The parameter holds a part of the received, not yet authenticated PDU. The parameter is optional (see

the authentic PDU. The parameter is optional (see

the authenticator.

FreshnessValueId.

provided.

*Description* This interface is used by the SecOC to obtain the current freshness value.

Std\_ReturnType SecOC\_GetRxFreshnessAuthData (

const uint8\* SecOCTruncatedFreshnessValue, uint32 SecOCTruncatedFreshnessValueLength, const uint8\* SecOCAuthDataFreshnessValue, uint16 SecOCAuthDataFreshnessValueLength,

uint16 SecOCFreshnessValueID,

uint16 SecOCAuthVerifyAttempts, uint8\* SecOCFreshnessValue,

uint32\* SecOCFreshnessValueLength

E\_OK: request successful

*Parameters* 

SecOCFreshness

**8.5.2 SecOC\_GetRxFreshnessAuthData**

*Name* SecOC\_GetRxFreshnessAuthData

SecOCFreshness

SecOCTruncated FreshnessValue

SecOCTruncated FreshnessValue

SecOCAuthData FreshnessValue

SecOCAuthData FreshnessValue

Length

Length

Value

*Return value* Std\_ReturnType

*Available via* SecOC.h

<span id="page-81-0"></span>⌋(SRS\_SECOC\_00003)

**[SWS\_SecOC\_91006]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x4e

*(out)*

82 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

description)

description).

ValueID Holds the identifier of the freshness value.

the Secured I-PDU.

Holds the number of authentication verify attempts of this PDU since the last reception. The value is 0 for the first attempt and incremented on every unsuccessful verification

Holds the freshness value to be used for the calculation of

E\_NOT\_OK: request failed, a freshness value cannot be provided due to general issues for freshness or this

E\_BUSY: The freshness information can temporarily not be

SecOCAuthVerify

SecOCFreshness

SecOCFreshness

**8.5.3 SecOC\_GetTxFreshness**

SecOCFreshness

SecOCFreshness

SecOCFreshness

*Service Name* SecOC\_GetTxFreshness

)

attempt.

ValueLength Holds the length in bits of the freshness value.

E\_OK: request successful

the authenticator.

FreshnessValueId.

provided.

*Description* This interface is used by the SecOC to obtain the current freshness value.

Std\_ReturnType SecOC\_GetTxFreshness ( uint16 SecOCFreshnessValueID, uint8\* SecOCFreshnessValue,

uint32\* SecOCFreshnessValueLength

Attempts

Value

*Return value* Std\_ReturnType

*Available via* SecOC.h

<span id="page-82-0"></span>⌋(SRS\_SECOC\_00003)

**[SWS\_SecOC\_91004]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(in)*

*(out)*

*[hex]* 0x52

*Sync/Async* Synchronous

*Return value* Std\_ReturnType

*Reentrancy* Reentrant

*Parameters (inout)*

*Parameters* 

*(out)*

83 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

FreshnessValueId.

ValueID Holds the identifier of the freshness value.

Value Holds the current freshness value

ValueLength Holds the length of the provided freshness in bits.

E\_OK: request successful

E\_NOT\_OK: request failed, a freshness value cannot be provided due to general issues for freshness or this

E\_BUSY: The freshness information can temporarily not be

provided.

*Available via* SecOC.h

**[SWS\_SecOC\_91003]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)*

*(in)*

*[hex]* 0x51

<span id="page-83-0"></span>⌋(SRS\_SECOC\_00003, SRS\_SECOC\_00006)

*Name* SecOC\_GetTxFreshnessTruncData

SecOCFreshness

SecOCFreshness

SecOCTruncated FreshnessValue

SecOCFreshness

SecOCTruncated FreshnessValue

Length

*Return value* Std\_ReturnType

**8.5.4 SecOC\_GetTxFreshnessTruncData**

*Description* This API returns the freshness value from the Most Significant Bits in the first byte in the array (SecOCFreshnessValue), in big endian format.

Std\_ReturnType SecOC\_GetTxFreshnessTruncData (

uint32\* SecOCTruncatedFreshnessValueLength

ValueID Holds the identifier of the freshness value.

length is the same.

Value Holds the current freshness value.

provided.

ValueLength Holds the length of the provided freshness in bits.

E\_OK: request successful

Provides the truncated freshness length configured for this freshness. The function may adapt the value if needed or can leave it unchanged if the configured length and provided

Holds the truncated freshness to be included into the

E\_NOT\_OK: request failed, a freshness value cannot be provided due to general issues for freshness or this

E\_BUSY: The freshness information can temporarily not be

Secured I-PDU. The parameter is optional.

interface function provides also the truncated freshness transmitted in the secured I-

uint16 SecOCFreshnessValueID, uint8\* SecOCFreshnessValue,

uint32\* SecOCFreshnessValueLength, uint8\* SecOCTruncatedFreshnessValue,

84 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description* This interface is used by the SecOC to obtain the current freshness value. The

FreshnessValueId.

PDU.

<span id="page-84-0"></span>⌋(SRS\_SECOC\_00003, SRS\_SECOC\_00006)

**8.5.5 SecOC\_SPduTxConfirmation**

initiated for transmission.

void SecOC\_MainFunctionRx (

⌋(SRS\_SECOC\_00002, SRS\_SECOC\_00003)

**8.6.1 SecOC\_MainFunctionRx**

*Service Name* SecOC\_MainFunctionRx

)

void

void SecOC\_SPduTxConfirmation ( uint16 SecOCFreshnessValueID

*Parameters (in)* SecOCFreshnessValueID Holds the identifier of the freshness value.

*Description* This interface is used by the SecOC to indicate that the Secured I-PDU has been

*Service Name* SecOC\_SPduTxConfirmation

)

*Available via* SecOC.h

**[SWS\_SecOC\_91005]**⌈

*Service ID [hex]* 0x4d

*(inout)* None

*(out)* None

*Return value* None

*Available via* SecOC.h

**[SWS\_SecOC\_00171]**⌈

*Syntax*

*Service ID* 

*[hex]* 0x06

<span id="page-84-2"></span><span id="page-84-1"></span>**8.6 Scheduled functions**

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

*Parameters* 

85 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description* This function performs the processing of the SecOC module's authentication and

If the SecOC module was not previously initialized with a call to SecOC\_Init, then a call to SecOC\_MainFunctionRx shall simply return.

The cycle time of the SecOC\_MainFunctionRx is configured by the parameter

If SecOC\_MainFunctionRx is scheduled, the SecOC shall firstly check if there are new Secured I-PDUs to be verified. If yes the SecOC module shall process the verification of each of the IPDUs identified as new subsequently in the very same main function call.

For each newly successfully verified Secured I-PDU, the SecOC module shall immediately pass the Authentic I-PDU to the upper layer communication module by calling PduR\_SecOC[If|Tp]RxIndicationfor the Authentic I-PDU.

verification processing for the Rx path.

*Available via* SchM\_SecOC.h

**[SWS\_SecOC\_00172]**⌈

⌋ (SRS\_SecOC\_00005)

**[SWS\_SecOC\_00173]**⌈

⌋ (SRS\_SecOC\_00025)

**[SWS\_SecOC\_00174]**⌈

⌋ (SRS\_SecOC\_00025)

**[SWS\_SecOC\_00175]**⌈

<span id="page-85-0"></span>⌋ (SRS\_SecOC\_00025)

**[SWS\_SecOC\_00176]**⌈

*Syntax*

*Service ID* 

*[hex]* 0x03

**8.6.2 SecOC\_MainFunctionTx**

void SecOC\_MainFunctionTx (

verification processing for the Tx path.

*Service Name* SecOC\_MainFunctionTx

)

*Available via* SchM\_SecOC.h

**[SWS\_SecOC\_00177]**⌈

void

⌋(SRS\_BSW\_00373, SRS\_BSW\_00425)

SecOCMainFunctionPeriodRx.

⌋(SRS\_BSW\_00373, SRS\_BSW\_00425)

86 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description* This function performs the processing of the SecOC module's authentication and

If the SecOC module was not previously initialized with a call to SecOC\_Init, then a call to SecOC\_MainFunctionTx shall simply return.

The cycle time of the SecOC\_MainFunctionTx is configured by the parameter

If SecOC\_MainFunctionTx is scheduled, the SecOC shall firstly check if there are new Authentic I-PDUs to be authenticated. If yes the SecOC module shall process the authentication of each of the IPDUs identified as new subsequently in the very same main function call.

For each newly authenticated Authentic I-PDU, the SecOC module shall immediately trigger the transmission of the Secured I-PDU at the lower layer module by calling the

This chapter defines all external interfaces that are required to fulfill the core

configured then this callout shall be called.

lower layer communication module.

Requests cancellation of an ongoing transmission of a PDU in a

Indication of a received PDU from a lower layer communication

The lower layer communication interface module confirms the transmission of a PDU, or the failure to transmit a PDU.

Error Det.h Service to report runtime errors. If a callout has been

interface module.

OC.h Requests transmission of a PDU.

*File Description*

PduR\_Sec OC.h

PduR\_Sec OC.h

PduR\_Sec OC.h

PduR\_Sec

⌋ (SRS\_SecOC\_00005)

**[SWS\_SecOC\_00178]**⌈

⌋ (SRS\_SecOC\_00025)

**[SWS\_SecOC\_00179]**⌈

⌋ (SRS\_SecOC\_00025)

**[SWS\_SecOC\_00180]**⌈

⌋ (SRS\_SecOC\_00025)

<span id="page-86-1"></span><span id="page-86-0"></span>**8.7 Expected Interfaces**

functionality of the module.

*API Function Header* 

**[SWS\_SecOC\_00137]**⌈

Det\_ReportRuntime-

PduR\_SecOC-CancelTransmit

Indication

PduR\_SecOCIfRx-

PduR\_SecOCIfTx-Confirmation

⌋(SRS\_BSW\_00384)

PduR\_SecOC-Transmit

**8.7.1 Mandatory Interfaces**

PduR.

SecOCMainFunctionPeriodTx.

87 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

**8.7.2 Optional Interfaces**

PduR\_ Sec OC.h

PduR\_ Sec OC.h

PduR\_ Sec OC.h

PduR\_ Sec OC.h

PduR\_ Sec OC.h

PduR\_ Sec OC.h

**8.7.3 Configurable Interfaces**

or not.

*File Description*

given data.

the given data.

Error Det.h Service to report development errors.

Generate Csm.h Uses the given data to perform a MAC generation and stores the MAC

Csm\_MacVerify Csm.h Verifies the given MAC by comparing if the MAC is generated with the

Generate Csm.h Uses the given data to perform the signature calculation and stores the

Verify Csm.h Verifies the given MAC by comparing if the signature is generated with

layer transport protocol module.

with TpSduLength equal to 0.

in the memory location pointed to by the MAC pointer.

signature in the memory location pointed by the result pointer.

Requests cancellation of an ongoing reception of a PDU in a lower

segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is

This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by availableDataPtr.

Called after an I-PDU has been received via the TP API, the result

This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked

This function is called after the I-PDU has been transmitted on its network, the result indicates whether the transmission was successful

indicates whether the transmission was successful or not.

This function is called to provide the received data of an I-PDU

written to the position indicated by bufferSizePtr.

<span id="page-87-0"></span>**[SWS\_SecOC\_00138]**⌈

*API Function Header* 

Csm\_Mac-

Csm\_Signature-

Csm\_Signature-

Det\_Report-

PduR\_SecOC-CancelReceive

PduR\_SecOC-TpCopyRxData

PduR\_SecOC-TpCopyTxData

PduR\_SecOC-TpRxIndication

PduR\_SecOC-TpStartOf-Reception

PduR\_SecOC-

<span id="page-87-1"></span>⌋(SRS\_BSW\_00384)

TpTx-Confirmation

88 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Data structure to bundle the status of a verification attempt for a

If configured by SecOCVerificationStatusCallout (see ECUC\_SecOC\_00004), the SecOC module shall invoke a callout function to notify other modules on the verification status of the most recently received Secured I-PDU.

SecOC\_VerificationStatusType verificationStatus

*Reentrancy* Non Reentrant for the same FreshnessValueID. Reentrant for different Freshness

specific Freshness Value and Data ID

Service is used to propagate the status of each verification attempt from the Sec

Both: "True" and "False" Verification Status are propagated to modules

OC module to other modules. This service can be configured such that:

Only: "False" Verification Status is propagated to modules

Note: The argument freshnessValueID allows for unambiguously identifying the Secured I-PDU that was subject of the verification attempt. Since each Secured I-PDU has at least one but possibly two related Freshness Value IDs (i.e. a Secured I-PDU may have a Secondary Freshness Value ID), SecOC\_VerificationStatusCallout is able to indicate for which of the freshness values the

Note: Any module that is configured to be notified by the means of SecOC\_VerificationStatusCallout has to implement a target function that is conforming to the above signature. The name of the target function listed above are not fixed. The name could be

configured by means of the parameter SecOCVerificationStatusCallout.

None: No Verification Status is propagated

void SecOC\_VerificationStatusCallout (

**8.7.3.1 SecOC\_VerificationStatusCallout**

*Service Name* SecOC\_VerificationStatusCallout

**[SWS\_SecOC\_00119]**⌈

*[hex]* 0x50

*Sync/Async* Synchronous

)

ValueIDs

verification Status

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* None

*Available via* SecOC\_Externals.h

verification attempt has been carried out.

⌋(SRS\_BSW\_00359, SRS\_SecOC\_00017)

*(in)*

89 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

This chapter defines the AUTOSAR Interfaces of the SecOC Service (<MA>).

The definitions in this section are interpreted to be in ARPackage

This chapter is an addition to the specification of the SecOC module. Whereas the other parts of the specification define the behavior and the C-interfaces of the corresponding basic software module, this chapter formally specifies the corresponding AUTOSAR service in terms of the SWC template. The interfaces described here will be visible on the VFB and are used to generate the Rte between

> This service realizes a notification service that is used to propagate the status of each authentication attempt from the SecOC module to the application layer. This service

Both "True" and "False" Verification Status are propagated to the application

Only "False" Verification Status is propagated to the application layer

No Verification Status is propagated to the application layer

*Type* SecOC\_VerificationStatusType

<span id="page-89-0"></span>**8.8 Service Interfaces**

<span id="page-89-1"></span>AUTOSAR/Services/<MA>.

**8.8.1 Overview**

<span id="page-89-2"></span>application software and the SecOC module.

**8.8.2 Sender Receiver Interfaces**

can be configured such that:

layer

verificationStatus

*Variation* --

an attack flood and react with adequate dynamic countermeasures.

**8.8.2.1 Verification Status Service**

**[SWS\_SecOC\_00141]**⌈

*Comment*

*IsService* true

⌋(SRS\_SecOC\_00022)

**[SWS\_SecOC\_00148]**⌈

*Variation* --

*Data Elements*

*Name* VerificationStatus

90 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Note: The SecOC\_VerificationStatusService is used to propagate the status of each verification attempt from the SecOC module to an arbitrary number of application software components. It can be used to continuously monitor the number of failed verification attempts and would allow setting up a security management system/intrusion detection system that is able to detect

SecOC shall define a provide port for the SecOC\_VerificationStatusService interface and call the generated Rte function as configured by the parameter SecOCVerificationStatusPropagationMode. The sender/receiver interface

0 E\_OK Operation successful

This service provides the ability to force specific behaviour of SecOc: accept or drop an I-PDU with or without performing the verification of authenticator or independent of

Option SECOC\_OVERRIDE\_PASS\_UNTIL\_NOTICE, SECOC\_OVERRIDE\_SKIP\_ UNTIL\_LIMIT, SECOC\_OVERRIDE\_PASS\_UNTIL\_LIMIT or SECOC\_OVERRIDE\_ SKIP\_UNTIL\_NOTICE are available only if SecOCEnableForcedPassOverride is set

Identifier of the Value ID where override shall be applied to. If

configuration option SecOCOverrideStatusWithDataId is set to TRUE, this value shall provide the DataID of the secured I-PDU. If Sec OCOverrideStatusWithDataId is set to FALSE, this parameter shall

1 E\_NOT\_OK Operation failed

the authenticator verification result, and to force a specific result for SecOC\_ VerificationResultType allowing additional fault handling in the application.

shall be defined as standard interface.

**8.8.3 Client Server Interfaces**

**8.8.3.1 Verification Status Configuration Service**

*Comment* Verify Status Configuration Service of SecOC

*Name* VerifyStatusConfiguration

<span id="page-90-0"></span>⌋(SRS\_SecOC\_00022)

**[SWS\_SecOC\_00142]**⌈

*IsService* true

*Operation* VerifyStatusOverride

to TRUE.

ValueId

*Type* uint16

*Direction* IN

*Comment*

*Variation* --

overrideStatus

*Direction* IN

*Variation* --

*Possible Errors*

*Comment*

*Variation* --

*Parameters*

91 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Comment* Defines whether verification is executed and whether the I-PDU is

provide the freshness value ID.

*Type* SecOC\_OverrideStatusType

passed on, and for how long the override is active.

Number of sequential VerifyStatus to override when using a specific counter for authentication verification. This is only considered when OverrideStatus is equal to SECOC\_OVERRIDE\_DROP\_UNTIL\_LIMIT, SECOC\_OVERRIDE\_SKIP\_UNTIL\_LIMIT or SECOC\_OVERRIDE\_

<sup>2</sup> E\_BUSY Operation temporary failed, a freshness cannot be provided at the

*Variation* --

*Type* uint8

*Direction* IN

*Comment*

*Variation* --

E\_OK E\_NOT\_OK

**8.8.3.2 FreshnessManagement**

1

*Operation* GetRxFreshness

FALSE)

freshnessValueId

*Type* uint16

*Direction* IN

*Name* FreshnessManagement

*Comment* Freshness Management for SecOC

E\_NOT\_

⌋(SRS\_SecOC\_00017)

**[SWS\_SecOC\_91002]**⌈

*IsService* true

*Variation* --

*Possible Errors*

*Parameters*

*Possible Errors*

numberOfMessagesToOverride

PASS\_UNTIL\_LIMIT.

0 E\_OK Operation successful

OK Operation failed

moment.

*Comment* Identifier of the freshness

92 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Comment* This interface is used by the SecOC to obtain the current freshness value. This operation provides also a part of the Authentic-PDU data if configured.

*Variation* ({ecuc(SecOC/SecOCRxPduProcessing/SecOCUseAuthDataFreshness)} ==

*Variation* --

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

authVerifyAttempts

*Direction* IN

*Variation* --

*Direction* OUT

*Variation* --

freshnessValueLength

*Type* uint32

*Direction* INOUT

*Variation* --

E\_OK E\_NOT\_OK E\_BUSY

*Operation* GetRxFreshnessAuthData

*Possible Errors*

freshnessValue

*Type* uint16

truncatedFreshnessValueLength

truncatedFreshnessValue

*Type* SecOC\_FreshnessArrayType

*Type* SecOC\_FreshnessArrayType

*Comment* The freshness value for this PDU

*Comment* The freshness value length in bits.

*Comment* The truncated freshness value from the received Secured-IPDU

*Comment* The number of authentication verify attempts for the current PDU

*Comment* Length in bits of the truncated freshness value

93 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Comment* This interface is used by the SecOC to obtain the current freshness value. This operation provides also a part of the Authentic-PDU data if configured.

*Variation* ({ecuc(SecOC/SecOCRxPduProcessing/SecOCUseAuthDataFreshness)} == TRUE)

*Comment* The truncated freshness value from the received Secured-IPDU

*Comment* Length in bits of the truncated freshness value

freshnessValueId

*Type* uint16

*Comment* Identifier of the freshness

*Type* SecOC\_FreshnessArrayType

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Type* uint16

*Direction* IN

*Variation* --

authVerifyAttempts

*Direction* IN

*Variation* --

*Type* uint16

truncatedFreshnessValueLength

authenticDataFreshnessValue

authenticDataFreshnessValueLength

*Type* SecOC\_FreshnessArrayType

*Comment* The selected part of the authentic data.

*Comment* The length in bits of the authentic data part.

truncatedFreshnessValue

*Parameters*

94 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Comment* The number of authentication verify attempts for this PDU

freshnessValue

*Direction* OUT

*Variation* --

freshnessValueLength

*Type* uint32

*Direction* INOUT

*Variation* --

Value)} == FALSE)

freshnessValueId

freshnessValue

*Type* uint16

*Direction* IN

*Variation* --

*Direction* OUT

*Variation* --

*Type* uint32

*Direction* INOUT

freshnessValueLength

*Comment* Freshness value

E\_OK E\_NOT\_OK E\_BUSY

*Operation* GetTxFreshness

*Possible Errors*

*Parameters*

*Type* SecOC\_FreshnessArrayType

*Comment* The freshness value for this PDU

*Comment* The freshness value length in bits.

*Comment* Returns the freshness value from the Most Significant Bits in the first byte in the

*Variation* ({ecuc(SecOC/SecOCTxPduProcessing/SecOCProvideTxTruncatedFreshness

array (SecOCFreshnessValue), in big endian format.

*Comment* Identifier of the freshness

*Type* SecOC\_FreshnessArrayType

95 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Comment* Length in bits of the freshness value

This operation is used by the SecOC to obtain the freshness that corresponds to the freshnessValueId. The operation provides the freshness and also the truncated

freshness that shall be placed into the Secured-IPDU.

*Comment* Identifier of the freshness

*Type* SecOC\_FreshnessArrayType

*Comment* Length in bits of the freshness value

*Type* SecOC\_FreshnessArrayType

Secured-IPDU

*Variation* ({ecuc(SecOC/SecOCTxPduProcessing/SecOCProvideTxTruncatedFreshness

*Variation* --

E\_OK E\_NOT\_OK E\_BUSY

*Operation* GetTxFreshnessTruncData

Value)} == TRUE)

freshnessValueId

*Type* uint16

*Direction* IN

*Variation* --

*Direction* OUT

*Variation* --

freshnessValueLength

*Type* uint32

*Direction* INOUT

truncatedFreshnessValue

*Direction* OUT

*Variation* --

*Type* uint32

truncatedFreshnessValueLength

*Variation* --

*Comment* Freshness value

freshnessValue

*Possible Errors*

*Comment*

*Parameters*

96 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Comment* The truncated freshness value that has to be placed into the

*Direction* INOUT

initiated for transmission.

*Type* uint16

*Direction* IN

*Variation* --

freshnessValueId

*Name* VerifyStatusConfiguration

*Variation* --

E\_OK E\_NOT\_OK E\_BUSY

*Operation* SPduTxConfirmation

*Possible Errors*

*Variation* --

*Parameters*

*Possible* 

*Errors* E\_OK

**[SWS\_SecOC\_00142]**⌈

*IsService* true

*Operation* VerifyStatusOverride

to TRUE.

*Variation* --

*Possible Errors*

*Comment*

*Comment* The length in bits for the truncated freshness.

*Comment* This operation is used by the SecOC to indicate that the Secured I-PDU has been

*Comment* Identifier of the freshness

⌋(SRS\_SECOC\_00003, SRS\_SECOC\_00021, SRS\_SECOC\_00022)

*Comment* Verify Status Configuration Service of SecOC

**8.8.3.3 Sending Default Authentication Information configuration service**

97 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

0 E\_OK Operation successful

This service provides the ability to force specific behaviour of SecOc: accept or drop an I-PDU with or without performing the verification of authenticator or independent of

Option SECOC\_OVERRIDE\_PASS\_UNTIL\_NOTICE, SECOC\_OVERRIDE\_SKIP\_ UNTIL\_LIMIT, SECOC\_OVERRIDE\_PASS\_UNTIL\_LIMIT or SECOC\_OVERRIDE\_ SKIP\_UNTIL\_NOTICE are available only if SecOCEnableForcedPassOverride is set

1 E\_NOT\_OK Operation failed

the authenticator verification result, and to force a specific result for SecOC\_ VerificationResultType allowing additional fault handling in the application.

Identifier of the Value ID where override shall be applied to. If

*Comment* Defines whether verification is executed and whether the I-PDU is passed on, and for how long the override is active.

> Number of sequential VerifyStatus to override when using a specific counter for authentication verification. This is only considered when OverrideStatus is equal to SECOC\_OVERRIDE\_DROP\_UNTIL\_LIMIT, SECOC\_OVERRIDE\_SKIP\_UNTIL\_LIMIT or SECOC\_OVERRIDE\_

provide the freshness value ID.

*Type* SecOC\_OverrideStatusType

PASS\_UNTIL\_LIMIT.

numberOfMessagesToOverride

configuration option SecOCOverrideStatusWithDataId is set to TRUE, this value shall provide the DataID of the secured I-PDU. If Sec OCOverrideStatusWithDataId is set to FALSE, this parameter shall

*Variation* --

ValueId

*Type* uint16

*Direction* IN

*Comment*

*Variation* --

overrideStatus

*Direction* IN

*Variation* --

*Type* uint8

*Direction* IN

*Comment*

*Variation* --

E\_OK E\_NOT\_OK

**8.8.4.1 Freshness Management**

*Name* FreshnessManagement

*Description* Port for the provision of freshness for SecOC.

<span id="page-97-0"></span>⌋(SRS\_SecOC\_00017)

**8.8.4 Ports**

**[SWS\_SecOC\_91001]**⌈

*Parameters*

*Possible Errors*

98 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Kind* RequiredPort *Interface* SendDefaultAuthenticationInformation

*Variation* ({ecuc(SecOC/SecOCGeneral/SecOCQueryFreshnessValue)} == RTE)

<span id="page-98-0"></span>⌋(SRS\_SECOC\_00003)

**[SWS\_SecOC\_91012]**⌈

*Description* --

*Variation* --

**[SWS\_SecOC\_00149]**⌈

*Kind* Enumeration

*Range*

*Variation* --

*via* Rte\_SecOC\_Type.h

⌋(SRS\_SecOC\_00022)

*Available* 

**8.8.5 Implementation Data Types**

*Name* SecOC\_FreshnessArrayType

*Size* SECOC\_MAX\_FRESHNESS\_SIZE Elements

⌋(SRS\_SECOC\_00003, SRS\_SECOC\_00021, SRS\_SECOC\_00022)

SECOC\_NO\_VERIFICATION 0x04

OVERWRITTEN 0x05

SECOC\_VERIFICATIONFAILURE\_

*Description* Enumeration to indicate verification results.

SECOC\_VERIFICATIONSUCCESS 0x00 Verification successful

SECOC\_VERIFICATIONFAILURE 0x01 Verification not successful

SECOC\_FRESHNESSFAILURE 0x02 Verification not successful because of

AUTHENTICATIONBUILDFAILURE 0x03 Verification not successful because of

wrong freshness value.

Override is used)

wrong build authentication codes

Verification has been skipped and the data has been provided to upper layer "as is". (only possible when SecOC\_ VerifyStatusOverride is used)

Verification failed, but the I-PDU was passed on to the upper layer due to the override status for this PDU. ( only possible when SecOC\_VerifyStatus

*Kind* Array *Element type* uint8

**8.8.5.1 SecOC\_FreshnessArrayType**

*Available via* Rte\_SecOC\_Type.h

**8.8.5.2 SecOC\_VerificationResultType**

*Name* SecOC\_VerificationResultType

SECOC\_

99 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Comment* Identifier of the Freshness Value which resulted in the Verification Status

successful because of wrong freshness value SECOC\_

upper layer due to the override status for this PDU.

*Description* Data structure to bundle the status of a verification attempt for a specific Freshness

Result of verification attempt: SECOC\_VERIFICATIONSUCCESS = Verification successful SECOC\_VERIFICATIONFAILURE = Verification not successful SECOC\_FRESHNESSFAILURE = Verification not

AUTHENTICATIONBUILDFAILURE = Verification not successful because of wrong build authentication codes SECOC\_NO\_VERIFICATION = No verification attempt was performed on this I-PDU and the I-PDU was passed on to the upper layer "as is". SECOC\_VERIFICATIONFAILURE\_ OVERWRITTEN = Verification failed, but the I-PDU was passed on to the

> Until further notice, authenticator verification is not performed (no CSM call) I-PDU is dropped, verification

Until NumberOfMessagesToOverride is reached,

authenticator verification is not performed (no CSM call) I-PDU is dropped, verification result is set to SECOC\_NO\_

result is set to SECOC\_NO\_VERIFICATION.

**8.8.5.3 SecOC\_VerificationStatusType**

*Name* SecOC\_VerificationStatusType

freshnessValueID

*Type* uint16

verificationStatus

*Comment*

secOCDataId

*Type* uint16

Value and Data ID

**8.8.5.4 SecOC\_OverrideStatusType**

*Name* SecOC\_OverrideStatusType

SECOC\_ OVERRIDE\_ DROP\_UNTIL\_ NOTICE

SECOC\_ OVERRIDE\_ DROP\_UNTIL\_

*via* Rte\_SecOC\_Type.h

⌋(SRS\_SecOC\_00022)

**[SWS\_SecOC\_00991]**⌈

*Kind* Enumeration

*Comment* Data ID of SecOCDataId

0x00

0x01

*Type* SecOC\_VerificationResultType

**[SWS\_SecOC\_00160]**⌈

*Kind* Structure

*Elements*

*Variation* --

*Available* 

*Range*

100 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Until further notice, authenticator verification is performed, I-PDU is sent to upper layer independent of verification result,

VERIFICATIONFAILURE\_OVERWRITTEN in case of failed

authenticator verification is not performed, I-PDU is sent to upper layer, verification result is set to SECOC\_NO\_ VERIFICATION. If SecOCRxSecuredPduCollection is configured, SecOc shall process the SecOCRxAuthenticPdu

Until NumberOfMessagesToOverride is reached,

without waiting for SecOCRxCryptographicPdu.

Until NumberOfMessagesToOverride is reached, authenticator verification is performed, I-PDU is sent to upper layer independent of verification result, verification result is set to SECOC\_VERIFICATIONFAILURE\_ OVERWRITTEN in case of failed verification.

Until further notice, authenticator verification is not

OCRxAuthenticPdu without waiting for SecOCRx

performed, I-PDU is sent to upper layer, verification result is set to SECOC\_NO\_VERIFICATION. If SecOCRxSecured PduCollection is configured, SecOc shall process the Sec

LIMIT VERIFICATION.

0x40

0x41

0x42

0x43

*Description* Defines possibilities to override the verification status.

0x02 Cancel Override of VerifyStatus.

verification.

CryptographicPdu.

verification result is set to SECOC\_

SECOC\_ OVERRIDE\_ CANCEL

SECOC\_ OVERRIDE\_ PASS\_UNTIL\_ NOTICE

SECOC\_ OVERRIDE\_ SKIP\_UNTIL\_

SECOC\_ OVERRIDE\_ PASS\_UNTIL\_

SECOC\_ OVERRIDE\_ SKIP\_UNTIL\_ NOTICE

*via* Rte\_SecOC\_Type.h

⌋(SRS\_SecOC\_00017)

*Variation* --

*Available* 

LIMIT

LIMIT

101 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

The sequence diagrams in the following sections show interactions between the SecOC module, the PduR and the upper layer and lower layer communication modules. These sequences serve as examples to express the different kinds of interactions that are served by the SecOC module for authentication and verification.

Note: The examples show the interaction with distinct bus interface (e.g FrIf), transport protocol module (e.g. CanTp) or upper layer communication module (e.g. COM) only. However, they are valid for other bus interfaces, transport protocol modules and upper layer communication modules as well.

<span id="page-101-0"></span>**9 Sequence diagrams**

102 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

scheduled main task

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_CanIfTxConfirmation(PduIdType, Std\_ReturnType)

copyBuffer()

prepare()

authenticate()

«module» SecOC

<span id="page-102-1"></span><span id="page-102-0"></span>**9.1 Authentication of outgoing PDUs**

«module» Com

> PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

**Scheduled main task:** Checks first if messages need to be processed: if yes it does the processing, if not it returns.

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

**Figure 8: Authentication during direct transmission**

**9.1.1 Authentication during direct transmission**

SecOC\_IfTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

«module» PduR

103 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SecOC\_TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_SecOCTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_SecOCIfTxConfirmation(PduIdType,

Std\_ReturnType)

AUTOSAR CP R19-11

«module» CanIf

copyBuffer()

prepare()

copyBuffer()

authenticate()

copyBuffer()

scheduled main task

FrIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType \*)

PduR\_FrIfTriggerTransmit(Std\_ReturnType,

PduR\_FrIfTxConfirmation(PduIdType, Std\_ReturnType)

PduIdType, PduInfoType\*)

«module» SecOC

<span id="page-103-0"></span>**9.1.2 Authentication during triggered transmission**

SecOC\_IfTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_SecOCTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

«module» PduR

«module» Com

> PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

**Scheduled main task:** Checks first if messages need to be processed: if yes it does the processing, if not it returns.

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

104 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

PduR\_SecOCIfTxConfirmation(PduIdType,

SecOC\_TxConfirmation(PduIdType, Std\_ReturnType)

SecOC\_TriggerTransmit(Std\_ReturnType,

PduIdType, PduInfoType\*)

Std\_ReturnType)

**Figure 9: Authentication during Triggered Transmission**

AUTOSAR CP R19-11

«module» FrIf

Please note, triggered transmission has to be mapped to normal transmission for the upper layer. SecOC buffers and authenticates the data and serves the LL when trans data request are handled by the

SOC

<span id="page-104-0"></span>**9.1.3 Authentication during transport protocol transmission**

105 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

copy()

authenticate()

prepare()

scheduled main task

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*,

PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

PduLengthType\*)

SecOC\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*,

SecOC\_IfTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_SecOCTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

copyData()

«module» SecOC

«module» Com

> PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

**Scheduled main task:** Checks first if messages need to be processed: if yes it does the processing, if not it returns.

«module» PduR

loop

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

106 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

PduR\_SecOCIfTxConfirmation(PduIdType,

SecOC\_TpTxConfirmation(PduIdType,

Std\_ReturnType)

Std\_ReturnType)

PduLengthType\*)

AUTOSAR CP R19-11

«module» CanTp

prepare()

authenticate()

copyData()

scheduled main task

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*,

PduLengthType\*)

SecOC\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*,

PduLengthType\*)

SecOC\_TpTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_SecOCTpTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_SecOCTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_SecOCTpCopyTxData()

SecOC\_TpTransmit()

«module» SecOC

<span id="page-106-0"></span>**Figure 10:Authentication during TP transmission**

«module» Com

loop

**Scheduled main task:** Checks first if messages need to be processed: if yes it does the processing, if not it returns.

Copy()

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

Com\_CopyTxData()

**9.1.4 Authentication with upper layer transport protocol**

«module» PduR

loop

Com\_TpTxConfirmation(PduIdType, Std\_ReturnType)

**Figure 11: Authentication with upper layer TP**

107 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

AUTOSAR CP R19-11

«module» CanTp

verify()

prepare()

copy()

«module» SecOC

PduR\_CanIfRxIndication(PduIdType,

const PduInfoType\*)

<span id="page-107-1"></span><span id="page-107-0"></span>**9.2 Verification of incoming PDUs**

«module» Com

opt verification successful

**Scheduled main task:** Checks first if messages need

Com\_RxIndication(PduIdType, const PduInfoType\*)

**Figure 12: Verification during direct reception**

copyData()

to be processed: if yes it does the processing, if not it returns.

**9.2.1 Verification during direct reception**

«module» PduR

scheduled main task

const PduInfoType\*)

PduR\_SecOCIfRxIndication(PduIdType,

SecOC\_RxIndication(PduIdType,

const PduInfoType\*)

108 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

AUTOSAR CP R19-11

«module» CanIf

prepare()

copyData()

verify()

«module» SecOC

PduR\_CanTpStartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

SecOC\_StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

PduR\_CanTpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_CanTpRxIndication(PduIdType, Std\_ReturnType)

SecOC\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

<span id="page-108-0"></span>**9.2.2 Verification during transport protocol reception**

«module» PduR

loop

«module» Com

opt verification successful

copyData()

Com\_RxIndication(PduIdType, const PduInfoType\*)

**Figure 13: Verification during transport protocol reception**

109 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

PduR\_SecOCIfRxIndication(PduIdType,

SecOC\_TpRxIndication(PduIdType,

Std\_ReturnType)

scheduled main task

const PduInfoType\*)

AUTOSAR CP R19-11

«module» CanTp

**Scheduled main task:** Checks first if messages need to be processed: if yes it does the processing, if not it returns.

prepare()

copyData()

BUFREQ\_OK()

PduR\_CanTpRxIndication(PduIdType, Std\_ReturnType)

verify()

«module» SecOC

PduR\_CanTpStartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

<span id="page-109-0"></span>**9.2.3 Verification with upper layer transport protocol**

«module» PduR

loop

Com\_StartOfReception()

opt

«module» Com

opt

loop

opt

[all data copied]

BUFREQ\_OK

[successful verification]

[while all data copied] Com\_CopyRxData()

copyData()

Com\_TpRxIndication()

**Figure 14: Verification with upper layer TP**

scheduled main task

BUFREQ\_OK

Std\_ReturnType)

SecOC\_TpRxIndication(PduIdType,

PduR\_SecOCTpCopyRxData()

PduR\_SecOCTpRxIndication()

PduR\_CanTpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

SecOC\_StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

SecOC\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

BUFREQ\_OK()

PduR\_SecOCTpStartOfReception()

110 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

AUTOSAR CP R19-11

«module» CanTp

**Scheduled main task:** Checks first if messages need to be processed: if yes it does the processing, if not it returns.

<span id="page-110-0"></span>**9.3 Re-authentication Gateway**

«module» PduR

«module» Com

opt verification successful

Com\_RxIndication(PduIdType, const PduInfoType\*)

copyBuffer()

111 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

scheduled main task

verify()

prepare()

copyBuffer()

copyBuffer()

prepare()

authenticate()

SecOC\_RxIndication(PduIdType, const PduInfoType\*)

«module» SecOC

PduR\_CanIfRxIndication(PduIdType,

const PduInfoType\*)

scheduled main task

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_SecOCTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

SecOC\_TpTransmit

const PduInfoType\*)

PduInfoType\*)

**Figure 15: Verification and authentication in a gateway situation**

(Std\_ReturnType, PduIdType, const

PduR\_SecOCIfRxIndication(PduIdType,

AUTOSAR CP R19-11

«module» CanIf

copyBuffer()

FreshnessManager

<span id="page-111-0"></span>**9.4 Freshness Handling**

SecOC\_RxIndication()

**Figure 16:Freshness Handling**

«module» PduR

«module» SecOC

loop Authentication verify attempts [MAC verification failed]

loop authentication build attempts

SecOC\_MainFunctionRx()

[GetRxFreshness()==E\_BUSY || CsmMacVerify()==E\_BUSY]

«module» SchM

GetRxFreshness()

Csm\_MacVerify()

VerificationStatus()

112 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

AUTOSAR CP R19-11

«module» Csm

<span id="page-112-0"></span>**10 Configuration specification**

<span id="page-112-1"></span>meanings of the parameters are described in the Chaptersbelow.

**10.1Containers and configuration parameters**

**For an overview of the AUTOSAR SecOC module's configuration, see**

The following chapters summarize all configuration parameters. The detailed

113 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SecOCVersionInfoApi: EcucBooleanParamDef defaultValue = false

lowerMultiplicity = 0 upperMultiplicity = 1

SecOCEcucPartitionRef: EcucReferenceDef

SecOCMainFunctionPeriodRx: EcucFloatParamDef min = 0 max = INF

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

SecOCMaxAlignScalarType: EcucStringParamDef

SecOCIgnoreVerificationResult: EcucBooleanParamDef defaultValue = false

SecOCQueryFreshnessValue: EcucEnumerationParamDef defaultValue = CFUNC

SecOCDefaultAuthenticationInformationPattern: EcucIntegerParamDef

+parameter

+parameter

+parameter

+parameter

SecOCSameBufferPduRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

SecOCBufferLength: EcucIntegerParamDef min = 0 max = 4294967295

min = 0 max = 255 lowerMultiplicity = 0

SecOC: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

SecOCGeneral: EcucParamConfContainerDef

SecOCTxPduProcessing: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

SecOCRxPduProcessing: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

**Figure 17: The AUTOSAR SecOC module's Configuration Overview**

SecOCSameBufferPduCollection: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

+parameter

+reference

+reference

+container

+container

+container

+container

114 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

AUTOSAR CP R19-11

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SecOCVerificationStatusCallout: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = \*

SecOCMainFunctionPeriodTx: EcucFloatParamDef min = 0 max = INF

+destination

SecOCDevErrorDetect: EcucBooleanParamDef defaultValue = false

SecOCEnableForcedPassOverride: EcucBooleanParamDef defaultValue = false

> RTE: EcucEnumerationLiteralDef CFUNC: EcucEnumerationLiteralDef

> > EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

upperMultiplicity = 1 SecOCOverrideStatusWithDataId:

+parameter

+literal

+literal

SecOCAuthPduHeaderLength: EcucIntegerParamDef min = 0 max = 4 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

+parameter

+reference

+parameter

+parameter

+parameter

SecOCFreshnessValueLength: EcucIntegerParamDef min = 0 max = 64

SecOCRxSecuredPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

min = 1 max = 65535

SecOCRxSecuredPduCollection: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

SecOCFreshnessValueId: EcucIntegerParamDef min = 0 max = 65535

SecOCFreshnessValueTruncLength: EcucIntegerParamDef min = 0

max = 64 SecOCAuthInfoTruncLength: EcucIntegerParamDef

+parameter

+parameter

+destination

+choice

+choice

SecOCRxAuthServiceConfigRef: EcucReferenceDef requiresSymbolicNameValue = true

SecOCRxSecuredPduLayer: EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+reference

+parameter

+parameter

+parameter

+subContainer

+subContainer

SecOCRxAuthenticPduLayer: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

SecOCReceptionOverflowStrategy: EcucEnumerationParamDef

SecOCReceptionQueueSize: EcucIntegerParamDef min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

> EcucIntegerParamDef min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

SecOCRxPduSecuredArea: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

SecOCUseAuthDataFreshness: EcucBooleanParamDef defaultValue = false

SecOCAuthenticationVerifyAttempts: upperMultiplicity = 1

+parameter

SecOCAuthDataFreshnessLen: upperMultiplicity = 1

**Figure 18: The AUTOSAR SecOC Rx Pdu Configuration**

+parameter

+parameter

+parameter

SecOCDataId: EcucIntegerParamDef min = 0 max = 65535

SecOCRxPduProcessing: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

115 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SecOCVerificationStatusPropagationMode: EcucEnumerationParamDef

SECOC\_IFPDU: EcucEnumerationLiteralDef SECOC\_TPPDU: EcucEnumerationLiteralDef

SecOCRxSecuredLayerPduRef: EcucReferenceDef

CsmJobId: EcucIntegerParamDef min = 0 max = 4294967295 symbolicNameValue = true

> SecOCRxAuthenticPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

+subContainer

+subContainer

+reference

+parameter

+parameter +parameter

SecOCSecuredRxPduVerification: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

SecOCRxCryptographicPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

SecOCUseMessageLink: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

SecOCRxAuthenticLayerPduRef: EcucReferenceDef

SecOCPduType: EcucEnumerationParamDef

REPLACE: EcucEnumerationLiteralDef REJECT: EcucEnumerationLiteralDef

+parameter

+literal +literal

QUEUE: EcucEnumerationLiteralDef

SecOCAuthenticationBuildAttempts: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0

+literal

+literal

+literal

+parameter

+reference

SecOCAuthDataFreshnessStartPosition: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0

> SecOCSecuredRxPduOffset: EcucIntegerParamDef min = 0 max = 4294967295 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1 SecOCSecuredRxPduLength: EcucIntegerParamDef min = 0 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

NONE: EcucEnumerationLiteralDef FAILURE\_ONLY: EcucEnumerationLiteralDef BOTH: EcucEnumerationLiteralDef

+literal

+literal

+literal

AUTOSAR CP R19-11

SecOCRxSecuredLayerPduId: EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

SecOCRxCryptographicPduId: EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true SecOCRxCryptographicPduRef: EcucReferenceDef

SecOCMessageLinkPos: EcucIntegerParamDef min = 0 max = 65535 SecOCMessageLinkLen: EcucIntegerParamDef min = 0 max = 65535

+destination

+destination

+destination

SecOCRxAuthenticPduId: EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true SecOCRxAuthenticPduRef: EcucReferenceDef

> Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

+destination

PduLength: EcucIntegerParamDef min = 0 max = 4294967295

SECOC\_IFPDU: EcucEnumerationLiteralDef SECOC\_TPPDU: EcucEnumerationLiteralDef

SecOCTxPduProcessing: EcucParamConfContainerDef upperMultiplicity = \*

lowerMultiplicity = 0 SecOCFreshnessValueLength:

+parameter

+parameter

+parameter

+subContainer

SecOCFreshnessValueTruncLength: EcucIntegerParamDef min = 0

max = 64 SecOCAuthInfoTruncLength:

+parameter

+parameter

+reference +parameter

+reference

+parameter

+destination

+choice

+choice

SecOCDataId: EcucIntegerParamDef min = 0 max = 65535

SecOCFreshnessValueId: EcucIntegerParamDef min = 0 max = 65535

SecOCTxAuthServiceConfigRef: EcucReferenceDef requiresSymbolicNameValue = true

SecOCTxAuthenticPduLayer: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

SecOCTxSecuredPduLayer: EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

SecOCAuthenticationBuildAttempts: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

<span id="page-115-0"></span>**Figure 19: The AUTOSAR SecOC Tx Pdu Configuration**

*SWS Item* **ECUC\_SecOC\_00001 :** 

SecOCUseTxConfirmation: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+subContainer

**10.1.1 SecOC**

*Module Name SecOC*

*Post-Build Variant Support* true

+subContainer

SecOCTxPduSecuredArea: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucIntegerParamDef min = 0 max = 64

EcucIntegerParamDef min = 1 max = 65535

SecOCTxAuthenticLayerPduRef: EcucReferenceDef

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+parameter

SecOCTxAuthenticLayerPduId: EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

SecOCTxSecuredPduCollection: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

SecOCProvideTxTruncatedFreshnessValue: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

SecOCSecuredTxPduOffset: EcucIntegerParamDef min = 0 max = 4294967295 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1 SecOCSecuredTxPduLength: EcucIntegerParamDef min = 0 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

SecOCTxSecuredPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

SecOCTxSecuredLayerPduRef: EcucReferenceDef

+literal

+literal

CsmJobId: EcucIntegerParamDef min = 0 max = 4294967295 symbolicNameValue = true

SecOCPduType: EcucEnumerationParamDef

+reference

+parameter

SecOCTxSecuredLayerPduId: EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

> SecOCTxAuthenticPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

> SecOCTxCryptographicPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

+subContainer

+subContainer

SecOCUseMessageLink: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

116 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

*Module Description* Configuration of the SecOC (SecureOnboardCommunication) module.

AUTOSAR CP R19-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SecOCTxAuthenticPduId: EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

SecOCAuthPduHeaderLength: EcucIntegerParamDef min = 0 max = 4 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+destination

+destination

SecOCTxCryptographicPduId: EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

SecOCTxCryptographicPduRef: EcucReferenceDef

SecOCMessageLinkPos: EcucIntegerParamDef min = 0 max = 65535

+parameter

+parameter

+parameter

+reference

+reference

+parameter

+parameter

+parameter

SecOCMessageLinkLen: EcucIntegerParamDef min = 0 max = 65535

SecOCTxAuthenticPduRef: EcucReferenceDef

PduLength: EcucIntegerParamDef min = 0 max = 4294967295

+parameter

+destination

*Included Containers* 

n

SecOCSameBufferPduCollectio

*Container Name Multiplicity Scope / Dependency* 

SecOCGeneral 1 Contains the general configuration parameters of the SecOC module. SecOCRxPduProcessing 0..\* Contains the parameters to configure the RxPdus to be

SecOCTxPduProcessing 0..\* Contains the parameters to configure the TxPdus to be

verified by the SecOC module.

secured by the SecOC module.

collection of Pdus.

0..\* SecOCBuffer configuration that may be used by a

117 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

<span id="page-117-0"></span>**10.1.2 SecOCGeneral**

*Parent Container* SecOC

*Configuration Parameters* 

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* 0 .. 255 *Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* SecOCGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SecOC\_00007 :**  *Name* SecOCDevErrorDetect

*Type* EcucBooleanParamDef

*Multiplicity Configuration* 

*Container Name* SecOCGeneral

*Parent Container* SecOCGeneral

*SWS Item* **ECUC\_SecOC\_00002 :** 

*SWS Item* **ECUC\_SecOC\_00098 :** 

*Type* EcucIntegerParamDef

*Name* SecOCDefaultAuthenticationInformationPattern

request

*Description* Contains the general configuration parameters of the SecOC module.

*Description* The parameter describes the behaviour of SecOC when authentication

build counter has reached the configuration value

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

SecOCAuthenticationBuildAttempts, or the query of the freshness function returns E\_NOT\_OK or the calculation of the authenticator has returned a non-recoverable error such as returning E\_NOT\_OK or KEY\_FAILURE. If the configuration parameter is not present, SecOC module shall remove the Authentic I-PDU from its internal buffer and cancel the transmission

If the configuration parameter is present, SecOC will use this value for each byte of Freshness Value and Authenticator when building the Authentication Information, and will not cancel the transmission request.

118 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Link time* -- *Post-build time* --

the function SecOC\_VerifyStatusOverride to send I-PDUs to upper layer

the first try and the SecOC proceeds like the result was a success. The calculation of the authenticator is still done, only its result will be ignored.

*SWS Item* **ECUC\_SecOC\_00051 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SecOC\_00052 :**  *Name* SecOCIgnoreVerificationResult

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SecOC\_00053 :**  *Name* SecOCMainFunctionPeriodRx

*Parent Container* SecOCGeneral

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* ]0 .. INF[

*Scope / Dependency* scope: ECU

*Parent Container* SecOCGeneral

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* SecOCGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_SecOC\_00054 :**  *Name* SecOCMainFunctionPeriodTx

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* SecOCGeneral

*Name* SecOCEnableForcedPassOverride

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

seconds).

seconds).

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Allows to configure the time for the MainFunction of the Rx path (as float in

*Link time* -- *Post-build time* --

*Description* When this configuration option is set to TRUE then the functionality inside

*Description* The result of the authentication process (e.g. MAC Verify) is ignored after

 true: enabled (verification result is ignored). false: disabled (verification result is NOT ignored).

independent of the verification result is enabled.

119 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description* Allows to configure the time for the MainFunction of the Tx path (as float in

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_SecOC\_00047 :**  *Name* SecOCMaxAlignScalarType

*Type* EcucStringParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* This option defines if the parameter "ValueId" of the function

individual Secured I-PDUs.

as parameter.

*Link time* -- *Post-build time* --

function (CD) or a software component (SW-C).

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* The scalar type which has the maximum alignment restrictions on the

given platform. This type can be e.g. uint8, uint16 or uint32.

SecOC\_VerifyStatusOverride() accepts the freshness value (as a collection of one or more Secured I-PDUs to freshness) or the dataID for

false: Function SecOC\_VerifyStatusOverride accepts

SecOCFreshnessValueId as parameter.

true: Function SecOC\_VerifyStatusOverride accepts SecOCDataId

*Range* ]0 .. INF[

*Scope / Dependency* scope: ECU

*Parent Container* SecOCGeneral

*Scope / Dependency* scope: local

*Parent Container* SecOCGeneral

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* SecOCGeneral

*Multiplicity* 1

*SWS Item* **ECUC\_SecOC\_00078 :**  *Name* SecOCQueryFreshnessValue

*Type* EcucEnumerationParamDef

*SWS Item* **ECUC\_SecOC\_00099 :** 

*Type* EcucBooleanParamDef

*Name* SecOCOverrideStatusWithDataId

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

120 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Range* CFUNC The SecOC queries the freshness for every

*Description* This parameter specifies if the freshness value shall be determined through a C-

FreshnessManagement

RTE The SecOC queries the freshness for every

*Pre-compile time* X All Variants

*Description* Entry address of the customer specific call out routine which shall be invoked in case of a verification attempt.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to EcucPartition, where SecOC module is assigned to.

*Value Configuration Class Pre-compile time* X All Variants

*Description* If true the SecOC\_GetVersionInfo API is available.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Default value* CFUNC

*SWS Item* **ECUC\_SecOC\_00004 :** 

*Type* EcucFunctionNameDef

*Parent Container* SecOCGeneral

*Multiplicity* 0..\*

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SecOC\_00003 :**  *Name* SecOCVersionInfoApi *Parent Container* SecOCGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SecOC\_00100 :**  *Name* SecOCEcucPartitionRef

**Tags:**

*Type* Reference to [ EcucPartition ]

atp.Status=draft

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Parent Container* SecOCGeneral

*Post-Build Variant* 

*Class* 

*Name* SecOCVerificationStatusCallout

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency*  PDU to process using C function API

PDU to process using the Rte service port

121 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This option defines if the parameter "ValueId" of the function

individual Secured I-PDUs.

*Value Configuration Class Pre-compile time* X All Variants

as parameter.

*Link time* -- *Post-build time* --

SecOC\_VerifyStatusOverride() accepts the freshness value (as a collection of one or more Secured I-PDUs to freshness) or the dataID for

false: Function SecOC\_VerifyStatusOverride accepts

SecOCFreshnessValueId as parameter.

true: Function SecOC\_VerifyStatusOverride accepts SecOCDataId

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant* 

*Class* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* SecOCGeneral

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Value* false

<span id="page-121-0"></span>*Scope / Dependency* scope: local

*Parent Container* SecOC

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_SecOC\_00094 :** 

*Type* EcucBooleanParamDef

**10.1.3 SecOCSameBufferPduCollection**

*Container Name* SecOCSameBufferPduCollection

*SWS Item* **ECUC\_SecOC\_00009 :** 

*SWS Item* **ECUC\_SecOC\_00008 :**  *Name* SecOCBufferLength

*Parent Container* SecOCSameBufferPduCollection

*Name* SecOCOverrideStatusWithDataId

*Multiplicity Configuration* 

*No Included Containers* 

122 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description* This parameter defines the Buffer in bytes that is used by the SecOC

*Description* SecOCBuffer configuration that may be used by a collection of Pdus.

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

module.

*Value Configuration Class Pre-compile time* X All Variants

SecOC module.

*Value Configuration Class Pre-compile time* X All Variants

*Name* SecOCAuthDataFreshnessStartPosition

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Contains the parameters to configure the RxPdus to be verified by the

*Description* The length of the external authentic PDU data in bits (uint16).

*Link time* -- *Post-build time* --

*Description* This value determines the start position in bits (uint16) of the Authentic

counting from the MSB of the first byte of the PDU.

PDU that shall be passed on to the Freshness SWC. The bit position starts

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

**10.1.4 SecOCRxPduProcessing**

*SWS Item* **ECUC\_SecOC\_00011 :**  *Container Name* SecOCRxPduProcessing

*SWS Item* **ECUC\_SecOC\_00082 :**  *Name* SecOCAuthDataFreshnessLen *Parent Container* SecOCRxPduProcessing

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00081 :** 

*Parent Container* SecOCRxPduProcessing

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00079 :** 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

<span id="page-122-0"></span>*No Included Containers* 

*Scope / Dependency* scope: local

*Parent Container* SecOC

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

123 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Name* SecOCAuthenticationBuildAttempts

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This parameter specifies the number of authentication build attempts.

*Link time* -- *Post-build time* --

*Description* This parameter specifies the number of authentication verify attempts that

authentication verification attempt is done.

*Description* This parameter defines the length in bits of the authentication code to be included in the payload of the Secured I-PDU.

> *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

are to be carried out when the verification of the authentication information

failed for a given Secured I-PDU. If zero is set, then only one

*Parent Container* SecOCRxPduProcessing

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00080 :** 

*Parent Container* SecOCRxPduProcessing

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00095 :**  *Name* SecOCAuthInfoTruncLength *Parent Container* SecOCRxPduProcessing

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00030 :** 

*Parent Container* SecOCRxPduProcessing

*Type* EcucIntegerParamDef

PDU.

*Name* SecOCAuthenticationVerifyAttempts

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* 0 *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*Name* SecOCDataId

*Range* 0 .. 65535

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

124 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This parameter defines a unique numerical identifier for the Secured I-

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

The Freshness Value might be a normal counter or a time value.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

As long as the key doesn't change the counter shall not overflow. The length of the counter shall be determined based on the expected life time

included in the payload of the Secured I-PDU. This length is specific to the least significant bits of the complete Freshness Counter. If the parameter is

of the corresponding key and frequency of usage of the counter.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

0 no Freshness Value is included in the Secured I-PDU.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: SecOCFreshnessCounterTxLength ≤

*Description* This parameter defines the complete length in bits of the Freshness Value.

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 64 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SecOC\_00076 :** 

*Range* 0 .. 64 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SecOC\_00038 :**  *Name* SecOCFreshnessValueId *Parent Container* SecOCRxPduProcessing

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00031 :**  *Name* SecOCFreshnessValueLength *Parent Container* SecOCRxPduProcessing

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00094 :** 

*Parent Container* SecOCRxPduProcessing

*Type* EcucIntegerParamDef

*Name* SecOCFreshnessValueTruncLength

*Description* This parameter defines the Id of the Freshness Value.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This parameter defines the length in bits of the Freshness Value to be

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

SecOCFreshnessCounterLength

125 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

queued

discarded

message

passed on to the SWC that verifies and generates the Freshness. If it is set

SecOCAuthDataFreshnessLen must be set to specify the bit position and

to TRUE, the values SecOCAuthDataFreshnessStartPosition and

replace the currently processed

REJECT Subsequent received message will be

REPLACE Subsequent received message will

*Name* SecOCReceptionOverflowStrategy

*Description* This parameter defines the overflow strategy for receiving PDUs

*Range* QUEUE Subsequent received message will be

*Pre-compile time* X All Variants

*Description* This parameter defines the queue size in case the overflow strategy for

receiving PDUs is set to QUEUE.

*Link time* -- *Post-build time* --

*Description* A Boolean value that indicates if a part of the Authentic-PDU shall be

length within the Authentic-PDU.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Parent Container* SecOCRxPduProcessing

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_SecOC\_00077 :**  *Name* SecOCReceptionQueueSize *Parent Container* SecOCRxPduProcessing

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00083 :**  *Name* SecOCUseAuthDataFreshness *Parent Container* SecOCRxPduProcessing

*Type* EcucBooleanParamDef

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_SecOC\_00046 :** 

*Parent Container* SecOCRxPduProcessing

*Name* SecOCVerificationStatusPropagationMode

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

126 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description* This parameter is used to describe the propagation of the status of each verification

propagated to SWC

SWC

to SWC

If PDUs with a dynamic length are used (e.g. CanTP or Dynamic Length PDUs) a MAC algorithm has to be chosen, that is not vulnerable to length

SecOC module to the PduR after the Mac was verified.

This container specifies an area in the Authentic I-Pdu that will be the input to the Authenticator verification algorithm. If this container does not exist in the configuration the complete Authentic I-Pdu will be the input to the Authenticator

FAILURE\_ONLY Only "False" AuthenticationStatus is

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* This reference is used to define which crypto service function is called for

extension attack (e.g. CMAC/HMAC).

*Description* This reference is used to collect Pdus that are using the same SecOC

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

NONE No AuthenticationStatus is propagated

attempt from the SecOC module to SWCs.

*Range* BOTH Both "True" and "False"

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 1

*Scope / Dependency* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

*Post-Build Variant Value* false

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

SecOCRxPduSecuredArea 0..1

*Multiplicity Configuration* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_SecOC\_00048 :** 

*SWS Item* **ECUC\_SecOC\_00049 :**  *Name* SecOCSameBufferPduRef *Parent Container* SecOCRxPduProcessing

*Name* SecOCRxAuthServiceConfigRef *Parent Container* SecOCRxPduProcessing

authentication.

*Type* Symbolic name reference to [ CsmJob ]

buffer.

*Container Name Multiplicity Scope / Dependency* 

*Type* Reference to [ SecOCSameBufferPduCollection ]

*Value Configuration Class Pre-compile time* X All Variants

127 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SecOCRxAuthenticPduLayer 1 This container specifies the Pdu that is transmitted by the

AUTOSAR CP R19-11

AuthenticationStatus is propagated to

This container specifies the Pdu that is received by the SecOC module from the PduR. For this Pdu the Mac verification is

This container specifies the Pdu that is received by the SecOC module from the PduR. For this Pdu the Mac

This container specifies two Pdus that are received by the SecOC module from the PduR and a message linking

SecOCRxAuthenticPdu contains the original Authentic I-

SecOCRxCryptographicPdu contains the Authenticator, i.e.

verification algorithm.

*Description* This container specifies the Pdu that is received by the SecOC module

from the PduR. For this Pdu the Mac verification is provided.

PDU, i.e. the secured data, and the

the actual Authentication Information.

from the PduR. For this Pdu the Mac verification is provided.

Header in the Secured I-PDU. The length of zero means there's no header

verification is provided.

between them.

*Description* This container specifies the Pdu that is received by the SecOC module

*Description* This parameter indicates the length (in bytes) of the Secured I-PDU

provided.

SecOCRxSecuredPduLayer 1

SecOCRxSecuredPdu 0..1

<span id="page-127-1"></span>**10.1.6 SecOCRxSecuredPdu**

*SWS Item* **ECUC\_SecOC\_00069 :**  *Container Name* SecOCRxSecuredPdu *Parent Container* SecOCRxSecuredPduLayer

*SWS Item* **ECUC\_SecOC\_00093 :**  *Name* SecOCAuthPduHeaderLength

*Parent Container* SecOCRxSecuredPdu

*Type* EcucIntegerParamDef

in the PDU.

*Value Configuration Class Pre-compile time* X All Variants

SecOCRxSecuredPduCollectio

*Configuration Parameters* 

*Multiplicity* 0..1

*Range* 0 .. 4 *Default value* 0 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Container Choices* 

n

<span id="page-127-0"></span>**10.1.5 SecOCRxSecuredPduLayer**

*SWS Item* **ECUC\_SecOC\_00041 :**  *Choice container Name* SecOCRxSecuredPduLayer *Parent Container* SecOCRxPduProcessing

*Container Name Multiplicity Scope / Dependency* 

0..1

128 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*SWS Item* **ECUC\_SecOC\_00043 :**  *Name* SecOCRxSecuredLayerPduId

*Parent Container* SecOCRxSecuredPdu

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SecOC\_00092 :** 

*Parent Container* SecOCRxSecuredPdu

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SecOC\_00042 :**  *Name* SecOCRxSecuredLayerPduRef

*Parent Container* SecOCRxSecuredPdu *Description* Reference to the global Pdu.

*Type* Reference to [ Pdu ]

<span id="page-128-0"></span>**10.1.7 SecOCRxAuthenticPduLayer**

*SWS Item* **ECUC\_SecOC\_00044 :**  *Container Name* SecOCRxAuthenticPduLayer *Parent Container* SecOCRxPduProcessing

*Name* SecOCSecuredRxPduVerification

*Description* PDU identifier assigned by SecOC module. Used by PduR for SecOC\_[If|Tp]RxIndication.

> *Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

without verification.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* This parameter defines whether the signature authentication or MAC

verification shall be performed on this Secured I-PDU. If set to false, the SecOC module extracts the Authentic I-PDU from the Secured I-PDU

129 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description* This container specifies the Pdu that is transmitted by the SecOC module to the PduR after the Mac was verified.

*Range* SECOC\_IFPDU SECOC\_IFPDU Interface communication

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

API

communication API

SECOC\_TPPDU SECOC\_TPPDU Transport Protocol

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

from the PduR and a message linking between them.

Authenticator, i.e. the actual Authentication Information.

This container specifies two Pdus that are received by the SecOC module

SecOCRxAuthenticPdu contains the original Authentic I-PDU, i.e. the secured data, and the SecOCRxCryptographicPdu contains the

*Description* This parameter defines API Type to use for communication with PduR.

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 1

<span id="page-129-0"></span>*No Included Containers* 

*Description* 

*Configuration Parameters* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency*

*SWS Item* **ECUC\_SecOC\_00075 :** 

*Parent Container* SecOCRxAuthenticPduLayer

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_SecOC\_00045 :** 

*Type* Reference to [ Pdu ]

*Name* SecOCRxAuthenticLayerPduRef *Parent Container* SecOCRxAuthenticPduLayer *Description* Reference to the global Pdu.

**10.1.8 SecOCRxSecuredPduCollection**

*Container Name* SecOCRxSecuredPduCollection *Parent Container* SecOCRxSecuredPduLayer

*SWS Item* **ECUC\_SecOC\_00067 :** 

*SWS Item* **ECUC\_SecOC\_00092 :** 

*Name* SecOCSecuredRxPduVerification *Parent Container* SecOCRxSecuredPduCollection

*Name* SecOCPduType

130 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description* This parameter defines whether the signature authentication or MAC

verification shall be performed on this Secured I-PDU. If set to false, the SecOC module extracts the Authentic I-PDU from the Secured I-PDU

> This container specifies the PDU (that is received by the SecOC module from the PduR) which contains the Secured I-

SecOC links an Authentic I-PDU and Cryptographic I-PDU together by repeating a specific part (Message Linker) of the

PDU Header and the Authentic I-PDU.

by the SecOC module from the PduR.

Authentic I-PDU in the Cryptographic I-PDU.

SecOCRxCryptographicPdu 1 This container specifies the Cryptographic Pdu that is received

Within the same configured SecOCRxPduProcessing, if SecOCReceptionOverflowStrategy is set to QUEUE, then

*Description* This container specifies the Cryptographic Pdu that is received by the

*Description* PDU identifier of the Cryptographic I-PDU assigned by SecOC module. Used by PduR for SecOC\_IfRxIndication.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

SecOC module from the PduR.

without verification.

*Value Configuration Class Pre-compile time* X All Variants

SecOCRxSecuredPduCollection shall have multiplicity of 0.

*Value Configuration Class Pre-compile time* X All Variants

**10.1.9 SecOCRxCryptographicPdu**

*SWS Item* **ECUC\_SecOC\_00064 :**  *Container Name* SecOCRxCryptographicPdu *Parent Container* SecOCRxSecuredPduCollection

*SWS Item* **ECUC\_SecOC\_00065 :**  *Name* SecOCRxCryptographicPduId *Parent Container* SecOCRxCryptographicPdu

*Container Name Multiplicity Scope / Dependency* 

*Link time* -- *Post-build time* --

*Multiplicity* 1

*Included Containers* 

<span id="page-130-0"></span>⌋ ()

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

SecOCRxAuthenticPdu 1

SecOCUseMessageLink 0..1

**[SWS\_SecOC\_CONSTR\_00265]**⌈

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

131 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*SWS Item* **ECUC\_SecOC\_00066 :**  *Name* SecOCRxCryptographicPduRef *Parent Container* SecOCRxCryptographicPdu *Description* Reference to the global Pdu.

*Type* Reference to [ Pdu ]

**10.1.10 SecOCRxAuthenticPdu**

*SWS Item* **ECUC\_SecOC\_00061 :**  *Container Name* SecOCRxAuthenticPdu

*SWS Item* **ECUC\_SecOC\_00093 :**  *Name* SecOCAuthPduHeaderLength *Parent Container* SecOCRxAuthenticPdu

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00062 :**  *Name* SecOCRxAuthenticPduId *Parent Container* SecOCRxAuthenticPdu

*Parent Container* SecOCRxSecuredPduCollection

Authentic I-PDU.

in the PDU.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter indicates the length (in bytes) of the Secured I-PDU

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This container specifies the PDU (that is received by the SecOC module from the PduR) which contains the Secured I-PDU Header and the

Header in the Secured I-PDU. The length of zero means there's no header

*Multiplicity* 1

<span id="page-131-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Range* 0 .. 4 *Default value* 0 *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Description* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

132 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description* PDU identifier of the Authentic I-PDU assigned by SecOC module. Used

by PduR for SecOC\_IfRxIndication.

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* SecOC

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 1 .. 65535

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SecOC\_00063 :**  *Name* SecOCRxAuthenticPduRef *Parent Container* SecOCRxAuthenticPdu *Description* Reference to the global Pdu.

*Type* Reference to [ Pdu ]

<span id="page-132-0"></span>**10.1.11 SecOCTxPduProcessing**

*SWS Item* **ECUC\_SecOC\_00012 :**  *Container Name* SecOCTxPduProcessing

*SWS Item* **ECUC\_SecOC\_00079 :** 

*Parent Container* SecOCTxPduProcessing

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00097 :**  *Name* SecOCAuthInfoTruncLength *Parent Container* SecOCTxPduProcessing

*Type* EcucIntegerParamDef

*Name* SecOCAuthenticationBuildAttempts

SecOC module.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Contains the parameters to configure the TxPdus to be secured by the

*Description* This parameter specifies the number of authentication build attempts.

*Link time* -- *Post-build time* --

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

133 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This parameter defines the length in bits of the authentication code to be included in the payload of the Secured I-PDU.

*Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

The Freshness Value might be a normal counter or a time value.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

As long as the key doesn't change the counter shall not overflow. The length of the counter shall be determined based on the expected life time

included in the payload of the Secured I-PDU. This length is specific to the least significant bits of the complete Freshness Counter. If the parameter is

of the corresponding key and frequency of usage of the counter.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* This parameter defines the complete length in bits of the Freshness Value.

*Description* This parameter defines a unique numerical identifier for the Secured I-

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This parameter defines the Id of the Freshness Value.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Scope / Dependency* scope: local

*Name* SecOCDataId

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 0 .. 64 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SecOC\_00014 :** 

*Parent Container* SecOCTxPduProcessing

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00021 :**  *Name* SecOCFreshnessValueId *Parent Container* SecOCTxPduProcessing

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00015 :**  *Name* SecOCFreshnessValueLength *Parent Container* SecOCTxPduProcessing

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00096 :** 

*Parent Container* SecOCTxPduProcessing

*Name* SecOCFreshnessValueTruncLength

PDU.

134 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description* This parameter defines the length in bits of the Freshness Value to be

0 no Freshness Value is included in the Secured I-PDU.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

truncated freshness info instead of generating this by SecOC In this case, SecOC shall add this data to the Authentic PDU instead of truncating the

dependency: SecOCFreshnessCounterTxLength ≤

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

SecOCFreshnessCounterLength

*Link time* -- *Post-build time* --

shall be called for this PDU.

*Link time* -- *Post-build time* --

*Description* This parameter specifies if the Tx query freshness function provides the

*Description* A Boolean value that indicates if the function SecOC\_SPduTxConfirmation

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Range* 0 .. 64 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00084 :** 

*Parent Container* SecOCTxPduProcessing

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SecOC\_00085 :**  *Name* SecOCUseTxConfirmation *Parent Container* SecOCTxPduProcessing

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SecOC\_00010 :**  *Name* SecOCSameBufferPduRef *Parent Container* SecOCTxPduProcessing

buffer.

*Name* SecOCProvideTxTruncatedFreshnessValue

freshness value.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ SecOCSameBufferPduCollection ]

135 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* This reference is used to collect Pdus that are using the same SecOC

If PDUs with a dynamic length are used (e.g. CanTP or Dynamic Length PDUs) a MAC algorithm has to be chosen, that is not vulnerable to length

> This container specifies the Pdu that is received by the SecOC module from the PduR. For this Pdu the Mac generation is

> This container specifies an area in the Authentic I-Pdu that will be the input to the Authenticator generation algorithm. If this container does not exist in the configuration the complete Authentic I-Pdu will be the input to the Authenticator

SecOC module to the PduR after the Mac was generated.

*Value Configuration Class Pre-compile time* X All Variants

authentication.

*Type* Symbolic name reference to [ CsmJob ]

*Container Name Multiplicity Scope / Dependency* 

<span id="page-135-0"></span>**10.1.12 SecOCTxAuthenticPduLayer**

*SWS Item* **ECUC\_SecOC\_00023 :**  *Container Name* SecOCTxAuthenticPduLayer *Parent Container* SecOCTxPduProcessing

*SWS Item* **ECUC\_SecOC\_00075 :** 

*Parent Container* SecOCTxAuthenticPduLayer

*Type* EcucEnumerationParamDef

*Name* SecOCPduType

*Scope / Dependency* scope: local

*Multiplicity* 1

*Scope / Dependency* 

*Included Containers* 

*Post-Build Variant Value* false

SecOCTxAuthenticPduLayer 1

SecOCTxPduSecuredArea 0..1

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*SWS Item* **ECUC\_SecOC\_00013 :** 

*Name* SecOCTxAuthServiceConfigRef *Parent Container* SecOCTxPduProcessing

*Link time* -- *Post-build time* --

*Description* This reference is used to define which crypto service function is called for

extension attack (e.g. CMAC/HMAC).

provided.

generation algorithm. SecOCTxSecuredPduLayer 1 This container specifies the Pdu that is transmitted by the

*Description* This container specifies the Pdu that is received by the SecOC module

*Description* This parameter defines API Type to use for communication with PduR.

*Value Pre-compile time* X All Variants

from the PduR. For this Pdu the Mac generation is provided.

API

communication API

SECOC\_TPPDU SECOC\_TPPDU Transport Protocol

136 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Range* SECOC\_IFPDU SECOC\_IFPDU Interface communication

*Link time* -- *Post-build time* --

*Description* PDU identifier assigned by SecOC module. Used by PduR for

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

SecOC\_[If|Tp]Transmit.

*Value Configuration Class Pre-compile time* X All Variants

scope: local

*SWS Item* **ECUC\_SecOC\_00026 :**  *Name* SecOCTxAuthenticLayerPduId *Parent Container* SecOCTxAuthenticPduLayer

*Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

<span id="page-136-0"></span>*No Included Containers* 

*Container Choices* 

n

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

SecOCTxSecuredPdu 0..1

SecOCTxSecuredPduCollectio

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SecOC\_00025 :** 

*Type* Reference to [ Pdu ]

**10.1.13 SecOCTxSecuredPduLayer**

*Container Name Multiplicity Scope / Dependency* 

0..1

*SWS Item* **ECUC\_SecOC\_00024 :**  *Choice container Name* SecOCTxSecuredPduLayer *Parent Container* SecOCTxPduProcessing

*Name* SecOCTxAuthenticLayerPduRef *Parent Container* SecOCTxAuthenticPduLayer *Description* Reference to the global Pdu.

*Class* 

*Scope / Dependency* 

137 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description* This container specifies the Pdu that is transmitted by the SecOC module to the PduR after the Mac was generated.

> This container specifies one Pdu that is transmitted by the SecOC module to the PduR after the Mac was generated.

> This container specifies the Pdu that is transmitted by the SecOC module to the PduR after the Mac was generated.

This Pdu contains the cryptographic information.

Two separate Pdus are transmitted to the PduR: Authentic I-PDU and Cryptographic I-PDU.

This container specifies one Pdu that is transmitted by the SecOC module

Header in the Secured I-PDU. The length of zero means there's no header

Used by PduR for confirmation (SecOC\_[If|Tp]TxConfirmation) and for

to the PduR after the Mac was generated. This Pdu contains the

**10.1.14 SecOCTxSecuredPdu**

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Range* 0 .. 4 *Default value* 0 *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SecOC\_00027 :**  *Name* SecOCTxSecuredLayerPduRef

*Parent Container* SecOCTxSecuredPdu *Description* Reference to the global Pdu.

*Type* Reference to [ Pdu ]

*Scope / Dependency* scope: local

<span id="page-137-0"></span>*SWS Item* **ECUC\_SecOC\_00070 :**  *Container Name* SecOCTxSecuredPdu *Parent Container* SecOCTxSecuredPduLayer

*SWS Item* **ECUC\_SecOC\_00093 :**  *Name* SecOCAuthPduHeaderLength

in the PDU.

*Value Configuration Class Pre-compile time* X All Variants

*Description* PDU identifier assigned by SecOC module.

TriggerTransmit.

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* SecOCTxSecuredPdu

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00028 :**  *Name* SecOCTxSecuredLayerPduId

*Parent Container* SecOCTxSecuredPdu

cryptographic information.

*Description* This parameter indicates the length (in bytes) of the Secured I-PDU

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

138 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This container specifies the Pdu that is transmitted by the SecOC module to the PduR after the Mac was generated. Two separate Pdus are

PDU Header and the Authentic I-PDU.

Authentic I-PDU in the Cryptographic I-PDU.

This container specifies the PDU (that is transmitted by the SecOC module to the PduR) which contains the Secured I-PDU Header and the Authentic

Header in the Secured I-PDU. The length of zero means there's no header

This container specifies the PDU (that is transmitted by the SecOC module to the PduR) which contains the Secured I-

SecOC links an Authentic I-PDU and Cryptographic I-PDU together by repeating a specific part (Message Linker) of the

This container specifies the Cryptographic Pdu that is transmitted by the SecOC module to the PduR after the Mac

<span id="page-138-0"></span>**10.1.15 SecOCTxSecuredPduCollection**

*Container Name* SecOCTxSecuredPduCollection *Parent Container* SecOCTxSecuredPduLayer

*Container Name Multiplicity Scope / Dependency* 

transmitted to the PduR:

Authentic I-PDU and Cryptographic I-PDU.

was generated.

*SWS Item* **ECUC\_SecOC\_00071 :** 

*Description* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Range* 0 .. 4 *Default value* 0 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Configuration Parameters* 

SecOCTxAuthenticPdu 1

SecOCTxCryptographicPdu 1

SecOCUseMessageLink 0..1

<span id="page-138-1"></span>**10.1.16 SecOCTxAuthenticPdu**

*SWS Item* **ECUC\_SecOC\_00072 :**  *Container Name* SecOCTxAuthenticPdu

*SWS Item* **ECUC\_SecOC\_00093 :**  *Name* SecOCAuthPduHeaderLength *Parent Container* SecOCTxAuthenticPdu

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00055 :** 

*Parent Container* SecOCTxSecuredPduCollection

I-PDU.

in the PDU.

*Value Configuration Class Pre-compile time* X All Variants

*Included Containers* 

139 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description* This parameter indicates the length (in bytes) of the Secured I-PDU

*Link time* -- *Post-build time* --

*Name* SecOCTxAuthenticPduId *Parent Container* SecOCTxAuthenticPdu

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

<span id="page-139-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SecOC\_00056 :**  *Name* SecOCTxAuthenticPduRef *Parent Container* SecOCTxAuthenticPdu *Description* Reference to the global Pdu.

*Type* Reference to [ Pdu ]

**10.1.17 SecOCTxCryptographicPdu**

*SWS Item* **ECUC\_SecOC\_00073 :**  *Container Name* SecOCTxCryptographicPdu *Parent Container* SecOCTxSecuredPduCollection

*SWS Item* **ECUC\_SecOC\_00057 :**  *Name* SecOCTxCryptographicPduId *Parent Container* SecOCTxCryptographicPdu

TriggerTransmit.

*Value Configuration Class Pre-compile time* X All Variants

*Description* PDU identifier of the Authentic I-PDU assigned by SecOC module. Used

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

by PduR for confirmation (SecOC\_IfTxConfirmation) and for

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

140 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description* This container specifies the Cryptographic Pdu that is transmitted by the

*Description* PDU identifier of the Cryptographic I-PDU assigned by SecOC module.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

TriggerTransmit.

*Value Configuration Class Pre-compile time* X All Variants

SecOC module to the PduR after the Mac was generated.

Used by PduR for confirmation (SecOC\_IfTxConfirmation) and for

*SWS Item* **ECUC\_SecOC\_00058 :**  *Name* SecOCTxCryptographicPduRef *Parent Container* SecOCTxCryptographicPdu *Description* Reference to the global Pdu.

*Type* Reference to [ Pdu ]

<span id="page-140-0"></span>**10.1.18 SecOCUseMessageLink**

*SWS Item* **ECUC\_SecOC\_00074 :**  *Container Name* SecOCUseMessageLink

*SWS Item* **ECUC\_SecOC\_00060 :**  *Name* SecOCMessageLinkLen *Parent Container* SecOCUseMessageLink

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00059 :**  *Name* SecOCMessageLinkPos *Parent Container* SecOCUseMessageLink

*Type* EcucIntegerParamDef

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Parent Container* SecOCRxSecuredPduCollection, SecOCTxSecuredPduCollection

*Description* Length of the Message Linker inside the Authentic I-PDU in bits.

*Link time* -- *Post-build time* --

Cryptographic I-PDU.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

SecOC links an Authentic I-PDU and Cryptographic I-PDU together by repeating a specific part (Message Linker) of the Authentic I-PDU in the

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

141 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* The position of the Message Linker inside the Authentic I-PDU in bits.

This container specifies an area in the Authentic I-Pdu that will be the input to the Authenticator generation algorithm. If this container does not exist in the configuration the complete Authentic I-Pdu will be the input to the

Authenticator generation algorithm.

*Description* This parameter defines the length (in bytes) of the area within the Pdu

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* This parameter defines the start position (offset in bytes) of the area within

which shall be secured

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

the Pdu which shall be secured

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

<span id="page-141-0"></span>*No Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* 0 *Post-Build Variant Value* true

<span id="page-141-1"></span>*No Included Containers* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

**10.1.19 SecOCTxPduSecuredArea**

*SWS Item* **ECUC\_SecOC\_00086 :**  *Container Name* SecOCTxPduSecuredArea *Parent Container* SecOCTxPduProcessing

*SWS Item* **ECUC\_SecOC\_00088 :**  *Name* SecOCSecuredTxPduLength *Parent Container* SecOCTxPduSecuredArea

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_SecOC\_00087 :**  *Name* SecOCSecuredTxPduOffset *Parent Container* SecOCTxPduSecuredArea

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

**10.1.20 SecOCRxPduSecuredArea**

*SWS Item* **ECUC\_SecOC\_00089 :**  *Container Name* SecOCRxPduSecuredArea

142 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

This container specifies an area in the Authentic I-Pdu that will be the input to the Authenticator verification algorithm. If this container does not exist in the configuration the complete Authentic I-Pdu will be the input to the

Authenticator verification algorithm.

*Description* This parameter defines the length (in bytes) of the area within the Pdu

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* This parameter defines the start position (offset in bytes) of the area within

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

the Pdu which is secured

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

which is secured

*Parent Container* SecOCRxPduProcessing

*SWS Item* **ECUC\_SecOC\_00091 :**  *Name* SecOCSecuredRxPduLength *Parent Container* SecOCRxPduSecuredArea

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_SecOC\_00090 :**  *Name* SecOCSecuredRxPduOffset *Parent Container* SecOCRxPduSecuredArea

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* 0 *Post-Build Variant Value* true

*No Included Containers* 

*Scope / Dependency* scope: local

<span id="page-142-0"></span>**10.2Published Information**

*Scope / Dependency* scope: local

143 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

For details, refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

<span id="page-143-0"></span>**11 Annex A: Application hints for the development of SW-**

The freshness value is provided to SecOC either by a SW-C or CD. SecOC specification provides the required interfaces to request the freshness value either for transmission or for reception of a Secured I-PDU and the required interfaces to propagate the information of a failed or successful transmission or reception. There

This chapter specifies three use cases (UC\_SecOC\_00200, UC\_SecOC\_00201, UC\_SecOC\_00202) that describe different ways how a freshness value shall be

The Software Component Freshness Value Manager (FVM) shall provide the

The FV construction is based on Freshness Counters realized by means of individual

The FVM shall provide a Freshness Counter for each configured Freshness Value ID

When using a Freshness Counter instead of a Timestamp, the Freshness Counter is incremented prior to providing the authentication information to SecOC on the

To properly ensure freshness, the Freshness Counter on both sides of the

The Freshness Counter has to be incremented for each outgoing message that is intended to be recognized as an individual incoming message on the receiver side. On the receiver side, the MAC verification of each received message including the

The FVM shall increment the Freshness Counter corresponding to SecOCFreshnessValueID by 1 (CNT ++) only if SecOC has started the transmission

communication channel should be incremented synchronically.

of the Secured I-PDU by calling the PduR for further routing.

counter update shall be performed exactly once.

(parameter SecOCFreshnessValueId and SecOCSecondaryFreshnessValueId).

are several ways to construct and synchronize freshness value across ECUs.

<span id="page-143-2"></span>**11.2Freshness Value Based on Single Freshness Counter**

**C Freshness Value Manager**

constructed.

**[UC\_SecOC\_00200]**⌈

message counters.⌋ ()

Construction

receiver side.

Freshness Value (FV) to SecOC.

<span id="page-143-1"></span>**11.1Overview of freshness value construction**

144 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

increment the Freshness Counter corresponding to SecOCFreshnessValueID.

If the transmission of the Secured I-PDU has been cancelled before, FVM should not

Please note that when Freshness Counters are used as a FV, the FVM may allow

The FVM module shall construct Freshness Verify Value (i.e. the Freshness Value to be used for Verification) and provide it to SecOC. In the event the complete Freshness Value is transmitted in the secured I-PDU, it needs to be verified that the constructed FreshnessVerifyValue is larger than the last stored notion of the Freshness Value. If it is not larger than the last stored notion of the Freshness Value,

Otherwise, constructing the Authentication Verify Counter is defined as outlined by

the FVM shall stop the verification and drop the Secured I-PDU.

FreshnessVerifyValue = FreshnessValue parsed from Secured I-PDU;

If (FreshnessValue parsed from Secured I-PDU > least significant bits of

SecOCFreshnessValueID | FreshnessValue parsed from Secured I-PDU;

SecOCFreshnessValueID + 1 | FreshnessValue parsed from payload;

FreshnessVerifyValue = most significant bits of FreshnessValue corresponding to

FreshnessVerifyValue = most significant bits of FreshnessValue corresponding to

<span id="page-144-0"></span>**11.3Freshness Value Based on Single Freshness Timestamp**

If (SecOCFreshnessValueTruncLength = FreshnessValueLength)

FreshnessValue corresponding to SecOCFreshnessValueID)

the usage of second Freshness Values.

Verification of I-PDUs

the following pseudo code.

{

} Else {

{

 } Else {

 } }

Attempts = 0;

Attempts = 0;

**[UC\_SecOC\_00201]**⌈

Timestamps. ⌋ ()

Freshness Value (FV) to SecOC.

Source of global time values

145 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

it does not need to be transmitted for every sender and receiver individually.

The Software Component Freshness Value Manager (FVM) shall provide the

The FV construction is based on Freshness Counters realized by means of

The global synchronized time can be used as base for the Freshness Timestamp,. This global synchronized time will have the same value at the sender and all receivers. Therefore its value can be used as Freshness Value with the advantage that it does not necessarily need to be transmitted within the Secured PDU itself and

Resolution and precision of global time values

the usage of an Acceptance Window mechanism.

If (SecOCFreshnessValueTruncLength = FreshnessValueLength)

FreshnessVerifyValue = FreshnessValue parsed from Secured I-PDU;

Verification of I-PDUs

following pseudo code.

PDU.

{

} Else {

{

 } Else {

}

}

Attempts = 0;

Attempts = 0;

SecOCFreshnessValueID + 1;

SecOCFreshnessValueID;

The FVM has to consider the resolution and precision of the used global time values.

Please note that when Freshness Timestamps are used as a FV, the FVM may allow

The SecOC module shall construct Freshness Verify Value (i.e. the Freshness Value to be used for Verification) and provide it to SecOC. In case of complete Freshness Value transmission, it needs to be verified that the constructed FreshnessVerifyValue is within the acceptance window defined by SecOCRxAcceptanceWindow. If it is not in that window, the SecOC module shall stop the verification and drop the Secured I-

Otherwise, constructing the Authentication Verify Value is defined as outlined by the

 If ((most significant bits of FreshnessValue corresponding to SecOCFreshnessValueID | FreshnessValue parsed from Secured I-PDU) < (max(0: (most significant bits of FreshnessValue corresponding to SecOCFreshnessValueID | least significant bits of FreshnessValue corresponding to SecOCFreshnessValueID) – SecOCRxAcceptanceWindow)))

FreshnessVerifyBaseValue = most significant bits of FreshnessValue corresponding to

FreshnessVerifyBaseValue = most significant bits of FreshnessValue corresponding to

FreshnessVerifyValue = FreshnessVerifyUpperValue = FreshnessVerifyLowerValue =

FreshnessVerifyBaseValue | FreshnessValue parsed from Secured I-PDU;

146 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

<span id="page-146-0"></span>**11.4Freshness Value Based on Multiple Freshness Counters**

The Freshness Value Manager (FVM) (SW-C or CDD) provide the Freshness Value (FV) to SecOC. FVM supports a master-slave synchronization mechanism for FV.

The figure below shows the relationship between FV management master ECU and

FV management master ECU

Master (FVMaster)

Sender ECU Receiver ECU

**Figure 19: FvMaster Relationship Sender/Receiver ECU**

Sends a Secured I-PDU to the receiver ECU.

Receives a Secured I-PDU.

all of the sender and receiver ECUs.

**Table 1 - FvMaster Relationship Sender/Receiver ECU**

FVM shall have a master synchronization function and a slave-transmission synchronization function. This will make it possible to implement the following two FV

Receives the synchronization message (TripResetSyncMsg) from the FV management master ECU and constructs the freshness value required to send the Secured I-PDU.

Slave ECU

Receives the synchronization message (TripResetSyncMsg) from the FV management master ECU and constructs the freshness value required to verify the received Secured I-

Sends the synchronization message (TripResetSyncMsg) to

Construction of Freshness value from decoupled counters.

**[UC\_SecOC\_00202]** ⌈

slave (Sender / Receiver) ECU.

*Entity Description*

PDU.

Sender ECU (Sender)

Receiver ECU (Receiver)

FV management master ECU (FvMaster)

management master methods.

1. Single FV management master method

⌋ ()

147 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

In this configuration, the system has only one FV management master ECU. For the

system configuration and the entity list, see Figure 19 and Table 1, respectively.

In this configuration, the system has multiple FV management master ECUs for the same number of sender ECUs. It means that a Sender ECU doubles as the FV management master entity ECU for secured I-PDUs which the Sender ECU manages. The system configuration and the entity list of the multi FV management

**Figure 20: System Configuration for Multi FV Manager Master Method**

**Table 2 - Entity List for Multi FV Manager Master Method**

A receiver ECU receives a synchronization message from a Sender ECU which sends secured I-PDUs which the receiver wants to get. If it receives messages from multiple sender ECUs, then it

the receiver ECU.

Sender ECU and FV management master ECU M

Sender ECU and FV management master ECU 1

receives synchronization messages from the multiple sender ECUs.

Receives a Secured I-PDU.

Sends a Secured I-PDU to the receiver ECU.

Sends the synchronization message (TripResetSyncMsg) to

Receiver ECU 1

Receiver ECU N

Receives the synchronization message(TripResetSyncMsg).

2. Multi FV management master method

master method are as follows.

Entity Description

Sender ECU and FV management master

(Sender&FvMaster)

Receiver ECU (Receiver)

ECU

Note:

148 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

<span id="page-148-0"></span>**11.4.1 Definition of Freshness Value**

Software Component FVM provides the FV to SecOC constructed from separate

**Figure 21: Structure of FreshnessValue**

FV management master ECU sends a new TripCnt as the

receiver ECU. The receiver ECU maintains this value.

master ECU on the cycle configured by ResetCycle. With the single FV management master method, the FV management master ECU sends a new ResetCnt as the

This counter is incremented in units of trips by the FV management master ECU. With the single FV management master method, the

synchronization message (TripResetSyncMsg) to the sender ECU and receiver ECU. All the sender and receiver ECUs maintain this value. With the multi FV management master method, the sender ECU sends a new TripCnt as the synchronization message to the

This counter is incremented periodically by the FV management

synchronization message (TripResetSyncMsg) to the sender ECU and receiver ECU. All of the sender and receiver ECUs maintain

With the multi FV management master method, the sender ECU sends a new ResetCnt as the synchronization message to the

This counter is incremented with every message transmission by the sender ECU. It is managed for each secure message by the

**11.4.1.1 Structure of Freshness Value**

counters in the following structure:

*Data Description*

this value.

sender ECU.

Trip Counter (TripCnt)

Reset counter (ResetCnt)

Message counter (MsgCnt)

149 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

receiver ECU. The receiver ECU maintains this value.

"MsgCntLower" refers to the range that is included in the truncated

This flag is updated in synchronization with the reset counter. It is the ResetFlagLength(bit) value from the lower end of the reset

> trip counter reaches the maximum value. Under the erroneous situation such as miss-synchronous counter between FV master and slave around upper limit of trip counter, this window parameter would work

effectively to recover the situation as a robustness. To understand further mechanism, see clause 11.4.1.2.

*Initial value Counter length*

Slave ECU: 0 MsgCntLength

TripCntLength Max 24 bit

ResetCntLength Max 24bit

Max 48 bit

FV management master ECU: 1 Slave ECU: 0

FV management master ECU: 1 Slave ECU: 0

freshness value for Message Counter transmission (inside

"MsgCntUpper" refers to the range that is not included in the truncated freshness value for Message Counter transmission

**Table 3 - Structure of Freshness Value**

ClearAcceptanceWindow Permissible range for a counter initialization when the

**Table 4 – Abbreviation of FVM variable**

*condition*

counter.

The increment conditions occur at the maximum value of the trip

The trip counter is incremented or initialized.

The reset counter is incremented or

**11.4.1.2 Specification of counters used to construct Freshness Value**

SecOCFreshnessValueTxLength).

ResetCycle Reset counter increment cycle TripCntLength Full length of the trip counter (bit) ResetCntLength Full length of the reset counter (bit) MsgCntLength Full length of the message counter (bit)

ResetFlagLength Length of the reset flag (bit)

*Counter Increment condition Initialization* 

management master

- When the power status changes: "IG-OFF⇒IG-ON", incremented by 1

Incremented by 1 at regular time intervals

Increment 1 value for each message transmission

(ResetCycle)

- When the FV

ECU starts - On wakeup - On reset

Reset Flag (ResetFlag)

Trip counter (TripCnt)

Reset counter (ResetCnt )

Message counter (MsgCnt)

counter.

*Abbreviation Description*

(outside SecOCFreshnessValueTxLength).

150 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

initialized.

(It follows the reset counter, as it is the ResetFlagLength(bit)

**Table 5 - Behavior of counters used to construct freshness value** Note: The Length of Freshness Value (SecOCFreshnessValueLength) cannot exceed 64 bits, so the lengths of each of the three counters (Trip Counter, Reset Counter, Message Counter) and reset flag must be adopted individually, to match this requirement that their total length does not exceed 64 bits.

value from the lower end of the reset counter.)

Reset Flag (ResetFlag)

Note:

attacks such as replay.

counter value has reached the maximum value.

1. FV management master ECU

returned to the initial value.

value, it may still be desirable to continue the communication.

At the maximum value of the trip counter

-

151 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

values. The synchronization message is sent even after the trip counter is

When an increment condition of the trip counter occurs at the maximum value of the trip counter, the trip counter and the reset counter are returned to their initial

**Figure 22: Behavior example of freshness value (TripCnt, RstCnt, MsgCnt, ResetFlag)**

Figure 22 shows an example of the case where "ResetFlagLength is 2 bits, and MsgCntLower is 2 bits". Be careful to design the counter values whose maximum is never reached in order to prevent

If each of the counters that constitute the freshness value reaches its maximum value, the following procedures are taken. In addition, the slave ECU notifies the upstream module that the message

[Reason] Even when one of the counters that constitute the freshness value reaches its maximum

[Reason] When any counter reaches its maximum value, replay attacks can no longer be detected.

AUTOSAR CP R19-11

Max 2bit

ResetFlagLength

When an increment condition of the reset counter occurs at the maximum value

The synchronization message is sent even at the maximum value of the reset counter. Even though FV is still overflowed notifying to upper layer application or

communicate with other ECUs under limited circumstance. For the purpose of synchronization with the Slave ECU, FV Master is fixing the counter value on the upper limit to wait for re-sync from Slave ECU side, thus master ECU periodically

If both Conditions 1 and 2 below are established, the synchronization message is

If the verification result is OK, the latest values of the trip counter and reset counter are updated with the received trip counter and reset counter values. In addition, the previously sent value and previously received value of each

"Maximum value of the trip counter" – "ClearAcceptanceWindow" ≤ "Latest value of the trip counter maintained by the slave ECU"

of the reset counter, the reset counter is fixed to the maximum value.

diagnostic system, there are some use case which wants to continue to

try to send TripResetSyncMsg with fixed RstCnt until re-sync succeeds.

At the maximum value of the reset counter

At the maximum value of the trip counter

counter are returned to the initial values.

≤ "Maximum value of the trip counter"

"Initial value of the trip counter"

FV management master ECU.

maximum value.

with the maximum value.

At the maximum value of the reset counter

received and authenticator verification is performed.

≤ "Trip counter value in the synchronization message"

≤ "Initial value of the trip counter" + "ClearAcceptanceWindow"

[Reason] This is to provide a permissible range (ClearAcceptanceWindow), taking into consideration cases where the trip counters of the FV management master ECU and slave ECU deviate from each other around the maximum value. The initial value of the trip counter in Condition 2 refers to the initial value of the

2. Slave ECU

Condition 1:

Condition 2:

152 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

The sender ECU generates an authenticator by fixing the message counter to the

The receiver ECU verifies the authenticator by overwriting the message counter

The sender ECU generates an authenticator by fixing the message counter to the

The receiver ECU verifies the authenticator by overwriting the message counter

The FV management master ECU and slave ECU handle the synchronization

The message used to synchronize the trip counter with the reset counter is sent from the FV management master ECU to the slave ECU. It is desirable to use the same

**Figure 23: Format of the synchronization message (TripResetSyncMsg)**

The FV management master ECU performs the following processes at ECU startup,

At the maximum value of the message counter

<span id="page-152-0"></span>**11.4.2 Synchronization Message Format**

messages that comply with the following format.

message for the trip counter and reset counter.

<span id="page-152-1"></span>**11.4.3 Processing of FV Management Master**

Set the trip counter to the initial value at the first startup.

Obtain the trip counter value that is stored in the nonvolatile memory.

**11.4.3.1 Processing of Initialization**

Set the reset counter to the initial value.

on wakeup or ECU reset.

counter update.

maximum value.

Note:

with the maximum value.

153 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

When the trip counter value cannot be read from the non-volatile memory, any failsafe value can be used as the trip counter and reset counter until the next trip

When the trip counter is incremented, the FV management master ECU stores the incremented value to the nonvolatile memory. It might be better that the trip counter is stored in secure flash to prevent from malicious manipulation as an option, using RAM buffering. However, storing the failsafe value into the non-volatile memory shall

Even when the trip counter changes from the maximum value to the initial value (see

The FV management master ECU sends the trip counter and reset counter that it manages to the slaveECU periodically (every ResetCycle). However, if they can be

> Send synchronization message

**Figure 24: Transmission Timing of Synchronization Message**

Software Component Freshness Value Manager [FVM] shall implement and store the

*Design Value Description Update condition*

successfully from FV management master

successfully from FV management master

The structure of FV is according to Figure

Latest Trip Counter value received

Latest Reset Counter value received

Freshness Value maintained for each

Before a Secured I-PDU is sent (when SecOC requests FV to be provided), it

message to be secured.

Transmission message:

clause 11.4.1.2), it is treated as an increment and is stored in the non-volatile

Send synchronization message

Complete transmission preparation

**11.4.3.2 Sending of Synchronization Message**

sent at startup, it sends them immediately.

<span id="page-153-0"></span>**11.4.4 Processing of Slave ECUs**

Complete reception preparation

following design values for counters:

ECU.

ECU

21.

Trip Counter (TripCnt)

Reset Counter (ResetCnt)

Freshness Value (FV)

not be implemented.

Communication power ON

Note:

memory.

154 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

AUTOSAR CP R19-11

Send synchronization message

Successful reception

TripResetSyncMsg

TripResetSyncMsg

SecOC notification of the start of Secured I-PDU transmission or, SecOC notification of successful MAC

verification

Successful reception

of

of

holds the value used in the transmission of the previous Secured I-PDU. After it is sent (when SecOC sends a notification of the transmission of the Secured I-PDU), the value is updated with the value provided to

Before a Secured I-PDU is received (when SecOC requests FV to be provided), it holds the value used for verification at the reception of the previous Secured I-PDU. After it is received (when SecOC sends a notification of successful MAC verification),

**Table 6 - Design Value for Counter**

Latest Trip Counter or Reset Counter refers to the values received from FV

 Received Reset Flag or Message Counter refers to truncated freshness value used to build the Authentication Information as described by SecOC.

> Reset Counter [ResetCnt] **Latest**

> > Message Counter

Reset Flag [ResetFlag] **Previous**

[MsgCnt] **Previous**

 Previous Trip Counter, Reset Counter, Message Counter and Reset Flag refers to the individual freshness values used for previous authentication

Trip Counter and Reset Counter provided by FV management master ECU and

**Figure 25: Trip Counter and Reset Counter**

Freshness Value for each secured I-PDU that is provided to SecOC by FVM and it

Trip Counter [TripCnt] **Latest**

consists of Trip Counter, Reset Counter, Message Counter, Reset Flag.

Freshness Value [FV] For each secured message. It holds the value used for

Reset Counter [ResetCntPdu] **Previous**

previous transmission or reception of a secured I-PDU.

the value is updated with the value provided to SecOC for reception.

SecOC for transmission.

Reception message:

.

**Explanation:**

stored by FVM.

Trip Counter [TripCntPdu] **Previous**

management master ECU

generation or verification.

155 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

**Table 7 – Freshness Value for each secured message**

The slave ECU performs the following processes at ECU startup, on wakeup or ECU

Obtain the trip counter value that is stored in the non-volatile memory, and then

Set the initial value to the latest value of the trip counter at the first startup, or when the trip counter value cannot be read from the non-volatile memory.

Set all the previously sent values and previously received values to the initial

The latest value of the trip counter has been saved in the non-volatile memory. Both latest and previous trip value in volatile memory are initialized based on the trip counter in the non-volatile memory. In this context, the previous value refers to the previously sent value for the sender ECU, or

When the synchronization message is received, the slave ECU performs the

1. SecOC obtains the freshness value for verification from FVM. FVM compares the freshness value in the method described in [UC\_SecOC\_00200], and constructs the freshness value for verification, because it is assumed that the trip counter value and reset counter value in the synchronization message

2. SecOC constructs the authentication data, which consists of "Message ID |

Set the latest value of the reset counter to the initial value.

**11.4.4.1 Processing of Initialization**

the previously received value for the receiver ECU.

**11.4.4.2 Receiving of Synchronization Message**

following processes to complete the synchronization process.

(TripResetSyncMsg) are sent and received at full length.

set it to the latest value.

reset.

Note:

values.

Freshness value".

156 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

**Figure 26: Example of Authentication Data Structure of Synchronization Message (TripResetSyncMsg)**

Add 0-padding to the free space to achieve a full byte unit (4 bits in the case above)

3. SecOC verifies the authenticator and notifies FVM of the verification result. If the verification result is OK, FVM updates the received trip counter value and reset

Message Counter Reset Flag

Inittial Value +1 The

The

ResetFlagLength(bit) value from the lower end of the reset counter (previously sent value)

ResetFlagLength(bit) value from the lower end of the reset counter

(latest value)

Reset Counter Message Counter (Upper) (\*1) Message Counter (Lower) (\*2)

Previously sent value +1

counter value as the latest values. SecOC also notifies the application of the

4. If the verification result fails (NG), SecOC does not perform re-verification, but

When the trip counter is incremented, the application stores the incremented value to the non-volatile memory. It is preferable that the value is stored securely. However, storing the failsafe value into the

maximum value to the initial value (see clause 11.4.1.2), it is treated as an increment and is stored in

Construction of Freshness Value for Transmission

\*1 - Compare the latest values and previously sent values of the trip counter and reset counter.

**Table 8 - Construction of Freshness Value (FV) for Tx**

When SecOC sends a transmission start notification, FVM maintains the constructed freshness value for transmission (trip counter, reset counter, message counter) as

When SecOC requests to obtain the freshness value for verification, FVM constructs the freshness value for verification according to Table 9, based on the following three

non-volatile memory shall not be implemented. Even when the trip counter changes from the

When SecOC requests to obtain the freshness value for transmission, FVM

received trip counter value and reset counter value.

Note:

(\*1)

the non-volatile memory.

Trip Counter | Reset Counter comparison

Latest value= Previously sent value

Latest value ≠ Previously sent value

results.

(1) Reset flag comparison

Construction Format

Trip Counter

Previously sent value

Latest value

1. Reset flag comparison (see Figure 29) 2. Trip counter and reset counter comparison 3. Message counter (lower end) comparison

> (2) Trip counter | reset counter comparison

The "|" symbol means a connection.

the previously sent value.

notifies the application and discards the reception message.

**11.4.4.3 Construction of Freshness Value for Transmission**

constructs the freshness value for transmission according to Table 8.

Reset Counter

Latest value

**11.4.4.4 Construction of Freshness Value for Reception**

Previously sent value

157 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Format 1 Latest value = Latest value = Previously received value < Previously Previously Previously Received

(3) Message counter (lower end) comparison (\*3)

Condition Construction of freshness value for verification

Trip Counter

value

Previously Received value

> Latest value

Previously Received value

Previously Received value

> Latest value

Previously Received value

Previously Received value

> Latest value

Previously Received value

Previously Received value

> Latest value

Previously Received value

Previously Received value

> Latest value

Received value (no carry) Received

Received value (with carry)

-

Previously received value < Received value (no carry)

Received value (with carry)

-

Previously received value < Received value (no carry)

Received value (with carry)

-

Previously received value < Received value (no carry)

Received value (with carry)

-

Previously received value < Received value (no carry)

Received value (with carry)

-

(\*1) "Message counter (Upper)" refers to the range that is not included in the freshness value of the message counter for transmission. (\*2) "Message counter (Lower)" refers to the range that is included in the freshness value of the message counter for transmission. (\*3) Compare the previously received value of the "message counter (Lower)" with the received value, and determine if carry was

**Table 9 - Construction of Freshness Value (FV) for Rx**

The sequence for constructing the freshness value for verification, and the reset flag

Received value Previously

Format 3 Latest value >

Received value

Format 3 Latest value-1 >

Format 3 Latest value+1 >

Format 3 Latest value-2 >

Format 3 Latest value+2 >

Received value

Received value

Received value

Format 1 Latest value-1 =

Format 1 Latest value+1 =

Format 1 Latest value-2 =

Format 1 Latest value+2 =

Note:

produced.

received value

Format 2 Previously received value >=

Previously received value

Latest value-1 = Previously received value

Format 2 Previously received value >=

Previously received value

Latest value+1 = Previously received value

Format 2 Previously received value >=

Previously received value

Latest value-2 = Previously received value

Format 2 Previously received value >=

Previously received value

Latest value+2 = Previously received value

Format 2 Previously received value >=

Previously received value

comparison method are as follows.

158 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

AUTOSAR CP R19-11

value <sup>0</sup>

Received value

Previously received value+1

Previously Received value

Previously received value+1

0

Previously Received value

Previously received value+1

Previously Received value

Previously received value+1

0

Previously Received value

Previously received value+1

value

Received value

Received value

Received value

Received value

Received value

Received value

Received value

Received value

Received value

Received value

Received value

Received value

Received value

Received value

Received value

Previously Received value

Latest

Previously Received value

Previously Received value

> Latest value-1

Previously Received value

Previously Received value

Latest

Previously Received value

Previously Received value

> Latest value-2

Previously Received value

Previously Received value

Latest

value+2 <sup>0</sup>

value+1 <sup>0</sup>

Use X = 0 to perform the flow in Figure 28"

Use X = -1 to perform the flow in Figure 28"

Use X = +1 to perform the flow in Figure 28"

Use X = -2 to perform the flow in Figure 28"

Use X = +2 to perform the flow in Figure 28"

159 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

**Figure 27: Construction Order of Freshness Value for Verification 1**

Latest value +X >

Previously received value Latest value +X <

Construct freshness value for verification (Format 3)

Previously received value

> Return to "Figure 27" and perform the succeeding process

(1) Reset flag comparison (Latest value = Received value)

(1) Reset flag comparison (Latest value -1 = Received value)

(1) Reset flag comparison (Latest value +1 = Received value)

(1) Reset flag comparison (Latest value -2 = Received value)

(1) Reset flag comparison (Latest value +2 = Received value)

Failed to obtain freshness value for verification

> Previously received value < Received value

> > Construct freshness value for verification (Format 2)

(2) Trip and reset counter comparison

(3) Message counter (Lower) comparison

Construct freshness value for verification (Format 1)

Latest value +X = Previously received value

Previously received value >= Received value

**Figure 28: Construction Order of Freshness Value for Verification 2**

Value comparison

Received value

160 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

**Figure 29: Reset Flag Comparison Method** 

(1) Add +X to the latest value of the reset counter and construct the value for verification

SecOC uses the obtained freshness value for verification to construct authentication data and perform authenticator verification. If the verification result fails (NG), SecOC

re-constructs the freshness value for verification and performs re-verification. For the method of constructing the freshness value for verification, see Figure 27. When SecOC sends a notification of the verification result (verification = OK), FVM maintains the constructed freshness value for verification as the previously received

(2) Take the bit length specified in [ResetFlagLength] from the LSB of the latest value of the reset counter +X, and compare it with the received value of the reset flag.

value.

<span id="page-160-0"></span>**A Not applicable requirements**

SRS\_BSW\_00470, SRS\_BSW\_00471, SRS\_BSW\_00472)

**[SWS\_SecOC\_00999]**⌈These requirements are not applicable to this specification. ⌋(SRS\_BSW\_00004, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00158, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00172, SRS\_BSW\_00300, SRS\_BSW\_00302, SRS\_BSW\_00304, SRS\_BSW\_00305, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00310, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_00318, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00327, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00346, SRS\_BSW\_00347, SRS\_BSW\_00360, SRS\_BSW\_00361, SRS\_BSW\_00371, SRS\_BSW\_00374, SRS\_BSW\_00375, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00379, SRS\_BSW\_00380, SRS\_BSW\_00383, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00401, SRS\_BSW\_00405, SRS\_BSW\_00406, SRS\_BSW\_00408, SRS\_BSW\_00409, SRS\_BSW\_00410, SRS\_BSW\_00411, SRS\_BSW\_00412, SRS\_BSW\_00413, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00439, SRS\_BSW\_00440, SRS\_BSW\_00441, SRS\_BSW\_00447, SRS\_BSW\_00448, SRS\_BSW\_00451, SRS\_BSW\_00452, SRS\_BSW\_00453, SRS\_BSW\_00454, SRS\_BSW\_00456, SRS\_BSW\_00458, SRS\_BSW\_00459, SRS\_BSW\_00460, SRS\_BSW\_00461, SRS\_BSW\_00462, SRS\_BSW\_00463, SRS\_BSW\_00464, SRS\_BSW\_00465, SRS\_BSW\_00466, SRS\_BSW\_00467, SRS\_BSW\_00469,

161 of 161 Document ID 654:AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -