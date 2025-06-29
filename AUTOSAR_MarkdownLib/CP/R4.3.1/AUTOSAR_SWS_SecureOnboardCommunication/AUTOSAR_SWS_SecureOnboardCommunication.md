Clarify new authentication data layout with optional parameters.

Clarified the details for SW-C

Handle freshness in external

freshness manager

an additional message

Increase minimum value of

keyID of the interface

Initial Release

Minor corrections / clarifications /

Freshness Value Manager (Section

editorial changes; For details please refer to the Change Documentation.

New feature to send authenticator in

Secured diagnostic communication

parameter AuthInfoTxLength to 1 Changed the type of the parameter

SecOC\_AssociateKey() to uint16

editorial changes; For details please refer to the ChangeDocumentation

Minor corrections / clarifications /

Onboard Communication

**Document Title** Specification of Secure

**Document Change History**

11).

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release

Management

**Document Identification No** 654

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

1 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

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

2 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

1 [Introduction and functional overview................................................................](#page-6-0) 7 2 [Acronyms, abbreviations and definitions..........................................................](#page-8-0) 9

2.1 Acronyms and abbreviations [.........................................................................](#page-8-1) 9 2.2 [Definitions......................................................................................................](#page-8-2) 9

3 Related documentation [..................................................................................](#page-10-0) 11

4 [Constraints and assumptions.........................................................................](#page-12-0) 13

5 Dependencies to other modules [....................................................................](#page-13-0) 14

6 [Requirements traceability...............................................................................](#page-16-0) 17 7 [Functional specification..................................................................................](#page-28-0) 29

7.1 [Specification of the security solution............................................................](#page-28-1) 29 7.1.1 [Basic entities of the security solution](#page-29-0) .................................................... 30 7.1.2 [Authentication of I-PDUs.......................................................................](#page-37-0) 38 7.1.3 [Verification of I-PDUs............................................................................](#page-38-0) 39 7.1.4 [Adaptation in case of asymmetric approach](#page-42-0) ......................................... 43 7.2 [Relationship to PduR...................................................................................](#page-42-1) 43 7.3 [Initialization..................................................................................................](#page-43-0) 44 7.4 [Authentication of outgoing PDUs.................................................................](#page-43-1) 44 7.4.1 [Authentication during direct transmission](#page-46-0) ............................................. 47 7.4.2 [Authentication during triggered transmission](#page-47-0) ........................................ 48 7.4.3 [Authentication during transport protocol transmission](#page-49-0) .......................... 50 7.4.4 [Error handling and cancelation of transmission](#page-50-0) .................................... 51 7.5 Verification of incoming PDUs [.....................................................................](#page-51-0) 52 7.5.1 [Verification during bus interface reception](#page-53-0) ............................................ 54 7.5.2 [Verification during transport protocol reception.....................................](#page-54-0) 55 7.5.3 [Skipping Authentication for Secured I-PDUs at SecOC........................](#page-56-0) 57 7.5.4 [Error handling and discarding of reception](#page-57-0) ........................................... 58 7.6 Gateway functionality [..................................................................................](#page-58-0) 59 7.7 Error Classification [......................................................................................](#page-58-1) 59 7.7.1 Development Errors [..............................................................................](#page-58-2) 59 7.7.2 [Runtime Errors......................................................................................](#page-58-3) 59 7.7.3 Transient Faults [....................................................................................](#page-59-0) 60 7.7.4 Production Errors [..................................................................................](#page-59-1) 60 7.7.5 [Extended Production Errors..................................................................](#page-59-2) 60

4.1 Applicability to car domains [.........................................................................](#page-12-1) 13

5.1 [Dependencies to PduR................................................................................](#page-13-1) 14 5.2 [Dependencies to CSM.................................................................................](#page-13-2) 14 5.3 Dependencies to the RTE [...........................................................................](#page-13-3) 14 5.4 [File structure................................................................................................](#page-14-0) 15 5.4.1 [Header file structure..............................................................................](#page-14-1) 15

3.1 [Input documents..........................................................................................](#page-10-1) 11 3.2 Related standards and norms [.....................................................................](#page-11-0) 12 3.3 Related specification [...................................................................................](#page-11-1) 12

**Table of contents**

3 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

8.7.3 [Configurable Interfaces.........................................................................](#page-81-0) 82 8.8 [Service Interfaces........................................................................................](#page-82-0) 83 8.8.1 [Overview...............................................................................................](#page-82-1) 83 8.8.2 Sender Receiver Interfaces [..................................................................](#page-82-2) 83 8.8.3 Client Server Interfaces [........................................................................](#page-83-0) 84 8.8.4 Ports [.....................................................................................................](#page-91-0) 92 8.8.5 Implementation Data Types [..................................................................](#page-91-1) 92

9 Sequence diagrams [.......................................................................................](#page-94-0) 95

10 [Configuration specification...........................................................................](#page-103-0) 104

10.1 [Containers and configuration parameters](#page-103-1) .............................................. 104 10.1.1 [SecOC.............................................................................................](#page-106-0) 107 10.1.2 SecOCGeneral [................................................................................](#page-108-0) 109 10.1.3 [SecOCSameBufferPduCollection](#page-111-0) .................................................... 112 10.1.4 [SecOCRxPduProcessing.................................................................](#page-111-1) 112 10.1.5 [SecOCRxSecuredPduLayer............................................................](#page-116-0) 117 10.1.6 [SecOCRxSecuredPdu.....................................................................](#page-116-1) 117 10.1.7 SecOCRxSecuredPduCollection [.....................................................](#page-117-0) 118 10.1.8 SecOCRxCryptographicPdu [............................................................](#page-118-0) 119 10.1.9 SecOCRxAuthenticPduLayer [..........................................................](#page-119-0) 120 10.1.10 SecOCRxAuthenticPdu [...................................................................](#page-120-0) 121 10.1.11 [SecOCTxPduProcessing.................................................................](#page-121-0) 122 10.1.12 [SecOCTxAuthenticPduLayer...........................................................](#page-124-0) 125 10.1.13 SecOCTxSecuredPduLayer [............................................................](#page-125-0) 126 10.1.14 SecOCTxSecuredPdu [.....................................................................](#page-125-1) 126 10.1.15 [SecOCTxSecuredPduCollection......................................................](#page-126-0) 127 10.1.16 [SecOCTxAuthenticPdu....................................................................](#page-127-0) 128 10.1.17 SecOCTxCryptographicPdu [............................................................](#page-128-0) 129 10.1.18 [SecOCUseMessageLink..................................................................](#page-129-0) 130 10.1.19 [SecOCTxPduSecuredArea..............................................................](#page-129-1) 130 10.1.20 SecOCRxPduSecuredArea [.............................................................](#page-130-0) 131 10.2 [Published Information.............................................................................](#page-131-0) 132

9.1 [Authentication of outgoing PDUs.................................................................](#page-95-0) 96 9.1.1 [Authentication during direct transmission](#page-95-1) ............................................. 96 9.1.2 [Authentication during triggered transmission](#page-96-0) ........................................ 97 9.1.3 [Authentication during transport protocol transmission](#page-97-0) .......................... 98 9.2 Verification of incoming PDUs [...................................................................](#page-99-0) 100 9.2.1 [Verification during direct reception......................................................](#page-99-1) 100 9.2.2 [Verification during transport protocol reception...................................](#page-100-0) 101 9.3 Re-authentication Gateway [.......................................................................](#page-101-0) 102 9.4 [Freshness Handling...................................................................................](#page-102-0) 103

5 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

11 [Annex A: Application hints for the development of SW-C Freshness Value](#page-132-0) 

[Manager.......................................................................................................](#page-132-0) 133

11.1 [Overview of freshness value construction..............................................](#page-132-1) 133 11.2 [Freshness Value Based on Single Freshness Counter..........................](#page-132-2) 133 11.3 [Freshness Value Based on Single Freshness Timestamp.....................](#page-133-0) 134 11.4 [Freshness Value Based on Multiple Freshness Counters......................](#page-135-0) 136 11.4.1 [Definition of Freshness Value..........................................................](#page-137-0) 138 11.4.2 [Synchronization Message Format](#page-141-0) ................................................... 142

11.4.3 [Processing of FV Management Master............................................](#page-141-1) 142 11.4.4 [Processing of Slave ECUs...............................................................](#page-142-0) 143

[A Not applicable requirements................................................................................](#page-149-0) 150

6 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

<span id="page-6-0"></span>**1 Introduction and functional overview**

module.

This specification is the AUTOSAR Secure Onboard Communication (SecOC) module Software Specification. It is based on AUTOSAR SecOC [\[5\]](#page-10-2) and specifies how the requirements of the AUTOSAR SecOC SRS shall be realized. It describes the basic security features, the functionality and the API of the AUTOSAR SecOC

The SecOC module aims for resource-efficient and practicable authentication mechanisms for critical data on the level of PDUs. The authentication mechanisms shall be seamlessly integrated with the current AUTOSAR communication systems. The impact with respect to resource consumption should be as small as possible in order to allow protection as add-on for legacy systems. The specification is based on the assumption that mainly symmetric authentication approaches with message authentication codes (MACs) are used. They achieve the same level of security with much smaller keys than asymmetric approaches and can be implemented compactly and efficiently in software and in hardware. However, the specification provides the

necessary level of abstraction so that both, symmetric approaches as well as

The SecOC module integrates on the level of the AUTOSAR PduR. **[Figure 1](#page-6-1)** shows the integration of the SecOC module as part of the Autosar communication stack.

asymmetric authentication approaches can be used.

7 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

<span id="page-6-1"></span>**Figure 1: Integration of the SecOC BSW**

In this setting, PduR is responsible to route incoming and outgoing security related I-PDUs to the SecOC module. The SecOC module shall then add or process the security relevant information and shall propagate the results in the form of an I-PDU back to the PduR. PduR is then responsible to further route the I-PDUs. Moreover, the SecOC module makes use of the cryptographic services provided by the CSM and interacts with the Rte to allow key and counter management. The SecOC

module shall support all kind of communication paradigms and principles that are supported by PduR, especially Multicast communications, Transport Protocols and the PduR Gateway. The following sections provide a detailed specification of SecOC

interfaces, functionality and configuration.

8 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

<span id="page-8-0"></span>**2 Acronyms, abbreviations and definitions**

<span id="page-8-1"></span>**2.1 Acronyms and abbreviations**

FV Freshness Value FM Freshness Manager

*Description:*

SecOC Secure Onboard Communication MAC Message Authentication Code

Secured I-PDU.

PDU.

CSM The AUTOSAR Crypto Service Manager

*Abbreviation / Acronym:*

<span id="page-8-2"></span>**2.2 Definitions**

from [\[14\]](#page-10-3) are used:

Authentication Information

*Term: Description:*

9 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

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

Note: Entity authentication means to prove presence and operational readiness of a communication endpoint. This is for example often done by proving access to a cryptographic key and knowledge of a secret. It is necessary to do this without disclosing either key or secret. Entity authentication can be used to prevent record-and-replay attacks. Freshness of messages only complicates them by the need to record a lifetime and corrupt either senders or receivers (real-time) clock. Entity authentication is triggered by the receiver, i.e. the one to

Record and replay attacks on entity authentication are usually prevented by allowing the receiver some control over the authentication process. In order to prevent the receiver from using this control for steering the sender to malicious purposes or from determining a key or a secret ("oracle attack"), the sender can add more randomness. If not only access to a key (implying membership to a privileged group) but also individuality is to be proven, the sender additionally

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

10 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Secured I-PDU A Secured I-PDU is an AUTOSAR I-PDU that contains Payload of

be convinced, while the sender has to react by convincing.

adds and authenticates its unique identification.

and timeliness guarantees).

Information.

replay).

<span id="page-10-0"></span>**3 Related documentation**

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

<span id="page-10-4"></span>[3] AUTOSAR General Specification for Basic Software Modules

AUTOSAR\_SWS\_COM - Specification of Communication

<span id="page-10-2"></span>[5] AUTOSAR SecOC Software Requirements Specification AUTOSAR\_SRS\_SecureOnboardCommunication.pdf

<span id="page-10-1"></span>**3.1 Input documents** 

11 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

<span id="page-10-3"></span>[14] A. J. Menezes, P. C. van Oorschot, and S. A. Vanstone. Handbook of Applied

[https://svn3.autosar.org/repos2/work/24\\_Sources/branches/R4.0/TPS\\_SystemTe](https://svn3.autosar.org/repos2/work/24_Sources/branches/R4.0/TPS_SystemTemplate_063/AUTOSAR_TPS_SystemTemplate.pdf)

[https://svn3.autosar.org/repos2/work/24\\_Sources/branches/R4.0/TPS\\_SoftwareC](https://svn3.autosar.org/repos2/work/24_Sources/branches/R4.0/TPS_SoftwareComponentTemplate_062/AUTOSAR_TPS_SoftwareComponentTemplate.pdf) [omponentTemplate\\_062/AUTOSAR\\_TPS\\_SoftwareComponentTemplate.pdf](https://svn3.autosar.org/repos2/work/24_Sources/branches/R4.0/TPS_SoftwareComponentTemplate_062/AUTOSAR_TPS_SoftwareComponentTemplate.pdf)

[11] Koscher et al: Experimental Security Analysis of a Modern Automobile, 2010

[12] Checkoway et al: Comprehensive Experimental Analyses of Automotive Attack

[13] Auguste Kerckhoffs, 'La cryptographie militaire', Journal des sciences

militaires, vol. IX, pp. 5–38, Jan. 1883, pp. 161–191, Feb. 1883.

[15] Danny Dolev and Andrew C. Yao: On the security of public key protocols, In

<span id="page-11-2"></span>[16] M. Dworkin: Recommendation for Block Cipher Modes of Operation: The CMAC Mode for Authentication, U.S. Department of Commerce, Information Technology Laboratory (ITL), National Institute of Standards and Technology (NIST), Gaithersburg, MD, USA, NIST Special Publication 800-38B, 2005

[18] National Institute of Standards and Technology (NIST): FIPS-180-4, Secure

<span id="page-11-3"></span>[19] FIPS Pub 197: Advanced Encryption Standard (AES), U.S. Department of Commerce, Information Technology Laboratory (ITL), National Institute of

Processing Standards Publication, 2001, electronically available at

<http://csrc.nist.gov/publications/fips/fips197/fips-197.pdf>

Standards and Technology (NIST), Gaithersburg, MD, USA, Federal Information

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

Thus, the SWS BSW General specification [\[3\]](#page-10-4) shall be considered as an additional

Hash Standard (SHS), March 2012, available electronically at <http://csrc.nist.gov/publications/fips/fips180-4/fips-180-4.pdf>

Foundations of Computer Science, SFCS 1981

[17] IEC 7498-1 The Basic Model, IEC Norm, 1994

<span id="page-11-0"></span>**3.2 Related standards and norms**

<span id="page-11-1"></span>**3.3 Related specification**

[\[3\],](#page-10-4) which is also valid for SecOC module

set of requirements for the AUTOSAR SecOC module.

12 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

<span id="page-12-0"></span>**4 Constraints and assumptions**

<span id="page-12-1"></span>**4.1 Applicability to car domains**

This document is applicable for AUTOSAR release 4.3.

The SecOC module is used in all ECUs where secure communication is necessary.

The SecOC module has not been specified to work with MOST and LIN communication networks. With MOST not being specifically supported, the

applicability to multimedia and telematic car domains may be limited.

13 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

<span id="page-13-0"></span>**5 Dependencies to other modules**

<span id="page-13-1"></span>configuration items are consistent between the modules.

the API of the communication interface modules,

the API of the Transport Protocol Modules,

<span id="page-13-2"></span>requires the respective API function of the PduR.

the MAC-generate interface (Csm\_MacGenerate),

the Signature-verify interface (Csm\_SignatureVerify),

the Signature-generate interface (Csm\_SignatureGenerate),

The API functions are specified in more detail in Section [0.](#page-62-1)

scheduler calling the functions SecOC\_MainFunctionRx and

the MAC-verify interface (Csm\_MacVerify),

<span id="page-13-3"></span>**5.3 Dependencies to the RTE**

 SecOC\_AssociateKey, SecOC\_VerificationStatus, SecOC\_VerifyStatusOverride.

**5.1 Dependencies to PduR**

interface modules.

**5.2 Dependencies to CSM**

namely

This chapter lists all the features from other modules that are used by the AUTOSAR

The SecOC module depends on the API and capabilities of the PduR. It provides the

the API of the upper layer modules which process I-PDUs originating from communication

To serve the PduR with the results of the security processing, the SecOC module

The SecOC module depends on cryptographic algorithms that are provided in AUTOSAR by the CSM module. The SecOC module requires API functions to generate and verify Cryptographic Signatures or Message Authentication Codes,

the key management Interface (Csm\_KeyElementSet and Csm\_KeySetValid)

SecOC module and functionalities that are provided by the AUTOSAR SecOC module to other modules. Because the SecOC module deals with I-PDUs that are

either sourced or sunk by other modules, care should be taken that shared

upper and lower layer API functions required by the PDU Router, namely

the API of the upper layer modules which use transport protocol modules,

14 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

The Rte includes the BSW-Scheduler. The SecOC module relies on the BSW-

The SecOC module provides an API with management functions. This API contains the following API functions that are provided as Service Interfaces by the RTE.

SecOC\_MainFunctionTx at a period as configured in SecOCMainFunctionPeriodRx

<span id="page-14-0"></span>and SecOCMainFunctionPeriodTx.

**5.4.1 Header file structure**

<span id="page-14-1"></span>**5.4 File structure**

**[SWS\_SecOC\_00001]**⌈

15 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

General SecOC module definitions shall be defined in SecOC.h.

**Figure 2: SecOC header file structure**

⌋ (SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00381, SRS\_BSW\_00415)

⌋ (SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00381, SRS\_BSW\_00415)

Type definitions of the SecOC module shall be defined in SecOC\_Types.h.

**[SWS\_SecOC\_00002]**⌈

16 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

<span id="page-16-0"></span>**6 Requirements traceability**

SRS\_BSW\_00003 All software modules shall provide version and identification information

SRS\_BSW\_00004 All Basic SW Modules shall perform a pre-processor

SRS\_BSW\_00005 Modules of the µC Abstraction Layer (MCAL) may not have hard coded horizontal interfaces

SRS\_BSW\_00006 The source code of software modules above the µC

SRS\_BSW\_00007 All Basic SW Modules written in C language shall

to a common standard.

supported platforms.

function

modules

checks

compile-time

SRS\_BSW\_00009 All Basic SW Modules shall be documented according

SRS\_BSW\_00010 The memory consumption of all Basic SW Modules

SRS\_BSW\_00101 The Basic Software Module shall be able to initialize

SRS\_BSW\_00158 All modules of the AUTOSAR Basic Software shall

SRS\_BSW\_00160 Configuration files of AUTOSAR Basic SW module shall be readable for human beings

SRS\_BSW\_00161 The AUTOSAR Basic Software shall provide a

SRS\_BSW\_00162 The AUTOSAR Basic Software shall provide a hardware abstraction layer

SRS\_BSW\_00164 The Implementation of interrupt service routines shall

SRS\_BSW\_00167 All AUTOSAR Basic Software Modules shall provide

SRS\_BSW\_00168 SW components shall be tested by a function defined in a common API in the Basis-SW

SRS\_BSW\_00171 Optional functionality of a Basic-SW component that is

SRS\_BSW\_00170 The AUTOSAR SW Components shall provide

qualities, driver demands

conform to the MISRA C 2012 Standard.

compiler dependent.

the fulfillment of these.

The following table references the requirements specified in [\[3\]](#page-10-4) and [\[5\]](#page-10-2) and links to

**Requirement Description Satisfied by**

check of the versions of all imported include files

Abstraction Layer (MCAL) shall not be processor and

shall be documented for a defined configuration for all

variables and hardware in a separate initialization

strictly separate configuration from implementation

microcontroller abstraction layer which provides a standardized interface to higher software layers

be done by the Operating System, complex drivers or

configuration rules and constraints to enable plausibility

information about their dependency from faults, signal

not required in the ECU shall be configurable at pre-

17 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SRS\_BSW\_00172 The scheduling strategy that is built inside the Basic SWS\_SecOC\_00999

AUTOSAR CP Release 4.3.1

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

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

Software Modules shall be compatible with the strategy

used in the system

SRS\_BSW\_00300 All AUTOSAR Basic Software Modules shall be

SRS\_BSW\_00301 All AUTOSAR Basic Software Modules shall only import the necessary information

SRS\_BSW\_00302 All AUTOSAR Basic Software Modules shall only

SRS\_BSW\_00304 All AUTOSAR Basic Software Modules shall use the

SRS\_BSW\_00306 AUTOSAR Basic Software Modules shall be compiler and platform independent

SRS\_BSW\_00308 AUTOSAR Basic Software Modules shall not define

SRS\_BSW\_00309 All AUTOSAR Basic Software Modules shall indicate

assigning the const keyword

SRS\_BSW\_00314 All internal driver modules shall separate the interrupt

SRS\_BSW\_00318 Each AUTOSAR Basic Software Module file shall

SRS\_BSW\_00321 The version numbers of AUTOSAR Basic Software

SRS\_BSW\_00323 All AUTOSAR Basic Software Modules shall check passed API parameters for validity

SRS\_BSW\_00325 The runtime of interrupt service routines and functions

frame definition from the service routine

provide version numbers in the header file

identified by an unambiguous name

export information needed by other modules

following data types instead of native C data types

SRS\_BSW\_00305 Data types naming convention SWS\_SecOC\_00999

SRS\_BSW\_00307 Global variables naming convention SWS\_SecOC\_00999

global data in their header files, but in the C file

all global data with read-only purposes by explicitly

SRS\_BSW\_00310 API naming convention SWS\_SecOC\_00999 SRS\_BSW\_00312 Shared code shall be reentrant SWS\_SecOC\_00999

Modules shall be enumerated according specific rules

18 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SRS\_BSW\_00327 Error values naming convention SWS\_SecOC\_00999

that are running in interrupt context shall be kept short

AUTOSAR CP Release 4.3.1

SWS\_SecOC\_00999

SWS\_SecOC\_00103

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00106, SWS\_SecOC\_00107, SWS\_SecOC\_00112, SWS\_SecOC\_00113, SWS\_SecOC\_00116, SWS\_SecOC\_00117, SWS\_SecOC\_00118, SWS\_SecOC\_00122, SWS\_SecOC\_00124, SWS\_SecOC\_00125, SWS\_SecOC\_00126, SWS\_SecOC\_00127, SWS\_SecOC\_00128, SWS\_SecOC\_00129, SWS\_SecOC\_00130, SWS\_SecOC\_00152, SWS\_SecOC\_00157, SWS\_SecOC\_00161, SWS\_SecOC\_91008, SWS\_SecOC\_91009

SRS\_BSW\_00328 All AUTOSAR Basic Software Modules shall avoid the

SRS\_BSW\_00330 It shall be allowed to use macros instead of functions

SRS\_BSW\_00331 All Basic Software Modules shall strictly separate error

SRS\_BSW\_00333 For each callback function it shall be specified if it is called from interrupt context or not

SRS\_BSW\_00334 All Basic Software Modules shall provide an XML file that contains the meta data

SRS\_BSW\_00341 Module documentation shall contains all needed

SRS\_BSW\_00342 It shall be possible to create an AUTOSAR ECU out of

SRS\_BSW\_00343 The unit of time for specification and configuration of

SRS\_BSW\_00346 All AUTOSAR Basic Software Modules shall provide at least a basic set of module files

SRS\_BSW\_00347 A Naming seperation of different instances of BSW drivers shall be in place

SRS\_BSW\_00348 All AUTOSAR standard types and constants shall be

SRS\_BSW\_00350 All AUTOSAR Basic Software Modules shall allow the

development errors.

single type header

type shall be defined

SRS\_BSW\_00353 All integer type definitions of target and compiler

SRS\_BSW\_00357 For success/failure of an API call a standard return

provided as object code, even mixed

informations

unit

where source code is used and runtime is critical

SRS\_BSW\_00335 Status values naming convention SWS\_SecOC\_00999 SRS\_BSW\_00336 Basic SW module shall be able to shutdown SWS\_SecOC\_00999 SRS\_BSW\_00337 Classification of development errors SWS\_SecOC\_00101,

SRS\_BSW\_00339 Reporting of production relevant error status SWS\_SecOC\_00999

Basic SW modules shall be preferably in physical time

placed and organized in a standard type header file

enabling/disabling of detection and reporting of

specific scope shall be placed and organized in a

modules provided as source code and modules

duplication of code

and status information

19 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00102, SWS\_SecOC\_00114, SWS\_SecOC\_00164, SWS\_SecOC\_00166

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00001, SWS\_SecOC\_00002

SWS\_SecOC\_00102, SWS\_SecOC\_00164, SWS\_SecOC\_00166

SWS\_SecOC\_00001, SWS\_SecOC\_00002

SWS\_SecOC\_00112, SWS\_SecOC\_00113, SWS\_SecOC\_00116, SWS\_SecOC\_00117, SWS\_SecOC\_00118, SWS\_SecOC\_00122, SWS\_SecOC\_00127, SWS\_SecOC\_00128, SWS\_SecOC\_00129, SWS\_SecOC\_00130, SWS\_SecOC\_91008, SWS\_SecOC\_91009

SRS\_BSW\_00358 The return type of init() functions implemented by

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules callback

SRS\_BSW\_00360 AUTOSAR Basic Software Modules callback functions are allowed to have parameters

SRS\_BSW\_00361 All mappings of not standardized keywords of compiler

SRS\_BSW\_00369 All AUTOSAR Basic Software Modules shall not return

SRS\_BSW\_00371 The passing of function pointers as API parameter is

SRS\_BSW\_00374 All Basic Software Modules shall provide a readable module vendor identification

SRS\_BSW\_00377 A Basic Software Module can return a module specific

SRS\_BSW\_00379 All software modules shall provide a module identifier

SRS\_BSW\_00380 Configuration parameters being stored in memory shall be placed into separate c-files

SRS\_BSW\_00381 The pre-compile time parameters shall be placed into a separate configuration header file

SRS\_BSW\_00383 The Basic Software Module specifications shall specify

SRS\_BSW\_00384 The Basic Software Module specifications shall specify

use at least in the description

convention

types

file.

require

SRS\_BSW\_00373 The main processing function of each AUTOSAR Basic

possible

AUTOSAR Basic Software Modules shall be void

functions shall avoid return types other than void if

specific scope shall be placed and organized in a compiler specific type and keyword header

forbidden for all AUTOSAR Basic Software Modules

Software Module shall be named according the defined

SRS\_BSW\_00375 Basic Software Modules shall report wake-up reasons SWS\_SecOC\_00999

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_SecOC\_00999

in the header file and in the module XML description

which other configuration files from other modules they

at least in the description which other modules they

SRS\_BSW\_00385 List possible error notifications SWS\_SecOC\_00077,

specific development error codes via the API

20 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

SWS\_SecOC\_00106

SWS\_SecOC\_00106, SWS\_SecOC\_00107, SWS\_SecOC\_00119, SWS\_SecOC\_00124, SWS\_SecOC\_00125, SWS\_SecOC\_00126, SWS\_SecOC\_00152, SWS\_SecOC\_00161

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00107, SWS\_SecOC\_00112, SWS\_SecOC\_91008

SWS\_SecOC\_00999

SWS\_SecOC\_00171, SWS\_SecOC\_00176

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00001, SWS\_SecOC\_00002

SWS\_SecOC\_00999

SWS\_SecOC\_00137, SWS\_SecOC\_00138

SWS\_SecOC\_00089, SWS\_SecOC\_00101, SWS\_SecOC\_00102, SWS\_SecOC\_00108, SWS\_SecOC\_00109, SWS\_SecOC\_00114, SWS\_SecOC\_00121, SWS\_SecOC\_00151,

21 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SRS\_BSW\_00410 Compiler switches shall have defined values SWS\_SecOC\_00999 SRS\_BSW\_00411 All AUTOSAR Basic Software Modules shall apply a SWS\_SecOC\_00999

SRS\_BSW\_00386 The BSW shall specify the configuration for detecting

SRS\_BSW\_00394 The Basic Software Module specifications shall specify

SRS\_BSW\_00395 The Basic Software Module specifications shall list all

SRS\_BSW\_00396 The Basic Software Module specifications shall specify

SRS\_BSW\_00397 The configuration parameters in pre-compile time are fixed before compilation starts

SRS\_BSW\_00398 The link-time configuration is achieved on object code

SRS\_BSW\_00399 Parameter-sets shall be located in a separate segment and shall be loaded after the code

SRS\_BSW\_00400 Parameter shall be selected from multiple sets of

SRS\_BSW\_00401 Documentation of multiple instances of configuration parameters shall be available

SRS\_BSW\_00406 A static status variable denoting if a BSW module is

APIs of the BSW module is called

SRS\_BSW\_00407 Each BSW module shall provide a function to read out

SRS\_BSW\_00408 All AUTOSAR Basic Software Modules configuration

SRS\_BSW\_00409 All production code error ID symbols are defined by the

modules from Dem configuration

implementation

naming rule

the scope of the configuration parameters

the supported configuration classes for changing values and multiplicities for each parameter/container

basis in the stage after compiling and before linking

parameters after code has been loaded and started

SRS\_BSW\_00402 Each module shall provide version information SWS\_SecOC\_00107 SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets SWS\_SecOC\_00999

initialized shall be initialized with value 0 before any

the version information of a dedicated module

parameters shall be named according to a specific

Dem module and shall be retrieved by the other BSW

configuration parameter dependencies

parameters that are defined for the same object

SRS\_BSW\_00389 Containers shall have names SWS\_SecOC\_00999 SRS\_BSW\_00390 Parameter content shall be unique within the module SWS\_SecOC\_00999 SRS\_BSW\_00392 Parameters shall have a type SWS\_SecOC\_00999 SRS\_BSW\_00393 Parameters shall have a range SWS\_SecOC\_00999

SRS\_BSW\_00388 Containers shall be used to group configuration

an error

AUTOSAR CP Release 4.3.1

SWS\_SecOC\_00155, SWS\_SecOC\_00164, SWS\_SecOC\_00166, SWS\_SecOC\_00213, SWS\_SecOC\_00263, SWS\_SecOC\_00264, SWS\_SecOC\_00265

SWS\_SecOC\_00101, SWS\_SecOC\_00114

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

SWS\_SecOC\_00107

SWS\_SecOC\_00999

naming rule for enabling/disabling the existence of the

module shall be separated into a dedicated header file

error events only after the DEM is fully operational.

implemented as "const" it should be placed into a

describable with the means of the SW-C Template

means to model the defined trigger conditions of

function(s) has to be executed in a specific order or

SRS\_BSW\_00429 Access to OS is restricted SWS\_SecOC\_00999

functions for read/receive and write/transmit data path

from task bodies provided by the BSW Scheduler

RAM segments which are not to be initialized during

shall follow the signature provided by RTE to invoke

SRS\_BSW\_00438 Configuration data shall be defined in a structure SWS\_SecOC\_00999 SRS\_BSW\_00439 Enable BSW modules to handle interrupts SWS\_SecOC\_00999

API

SRS\_BSW\_00412 References to c-configuration parameters shall be placed into a separate h-file

SRS\_BSW\_00413 An index-based accessing of the instances of BSW modules shall be done

SRS\_BSW\_00414 Init functions shall have a pointer to a configuration structure as single parameter

SRS\_BSW\_00415 Interfaces which are provided exclusively for one

SRS\_BSW\_00416 The sequence of modules to be initialized shall be

SRS\_BSW\_00417 Software which is not part of the SW-C shall report

SRS\_BSW\_00422 Pre-de-bouncing of error status information is done

SRS\_BSW\_00423 BSW modules with AUTOSAR interfaces shall be

SRS\_BSW\_00424 BSW module main processing functions shall not be allowed to enter a wait state

SRS\_BSW\_00425 The BSW module description template shall provide

SRS\_BSW\_00426 BSW Modules shall ensure data consistency of data

SRS\_BSW\_00427 ISR functions shall be defined and documented in the BSW module description template

SRS\_BSW\_00428 A BSW module shall state if its main processing

SRS\_BSW\_00432 Modules should have separate main processing

SRS\_BSW\_00433 Main processing functions are only allowed to be called

SRS\_BSW\_00437 Memory mapping shall provide the possibility to define

SRS\_BSW\_00440 The callback function invocation by the BSW module

servers via Rte\_Call API

sequence

startup

which is shared between BSW modules

schedulable objects

SRS\_BSW\_00419 If a pre-compile time configuration parameter is

configurable

separate c-file

within the DEM

22 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SRS\_BSW\_00441 Naming convention for type, macro and function SWS\_SecOC\_00999 SRS\_BSW\_00447 Standardizing Include file structure of BSW Modules SWS\_SecOC\_00999

AUTOSAR CP Release 4.3.1

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00106

SWS\_SecOC\_00001, SWS\_SecOC\_00002

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00171, SWS\_SecOC\_00176

SWS\_SecOC\_00110, SWS\_SecOC\_00111

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

SWS\_SecOC\_00999

Implementing Autosar Service SRS\_BSW\_00448 Module SWS shall not contain requirements from Other

SRS\_BSW\_00450 A Main function of a un-initialized module shall return

SRS\_BSW\_00451 Hardware registers shall be protected if concurrent access to these registers occur

SRS\_BSW\_00454 An alternative interface without a parameter of

SRS\_BSW\_00456 - A Header file shall be defined in order to harmonize

SRS\_BSW\_00459 It shall be possible to concurrently execute a service

SRS\_BSW\_00461 Modules called by generic modules shall satisfy all

SRS\_BSW\_00464 File names shall be considered case sensitive

or EcuM

SRS\_BSW\_00465 It shall not be allowed to name any two files so that

SRS\_BSW\_00467 The init / deinit services shall only be called by BswM

SRS\_BSW\_00469 Fault detection and healing of production errors and extended production errors

SRS\_BSW\_00471 Do not cause dead-locks on detection of production

production errors

SRS\_BSW\_00462 All Standardized Autosar Interfaces shall have unique requirement Id / number

SRS\_BSW\_00452 Classification of runtime errors SWS\_SecOC\_00999 SRS\_BSW\_00453 BSW Modules shall be harmonized SWS\_SecOC\_00999

category DATA\_REFERENCE shall be available.

components shall be invoked by the Basis SW

offered by a BSW module in different partitions

interfaces requested by the generic module

they only differ by the cases of their letters

SRS\_BSW\_00458 Classification of production errors SWS\_SecOC\_00999

SRS\_BSW\_00460 Reentrancy Levels SWS\_SecOC\_00999

SRS\_BSW\_00463 Naming convention of callout prototypes SWS\_SecOC\_00999

SRS\_BSW\_00466 Classification of extended production errors SWS\_SecOC\_00999

regardless of the filesystem in which they are used

Software shall return a Std\_ReturnType

SRS\_BSW\_00449 BSW Service APIs used by Autosar Application

Modules

immediately

BSW Modules

SRS\_BSW\_00457 - Callback functions of Application software

23 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SRS\_BSW\_00470 Execution frequency of production error detection SWS\_SecOC\_00999

errors - the ability to heal from previously detected

AUTOSAR CP Release 4.3.1

SWS\_SecOC\_00999

SWS\_SecOC\_00112, SWS\_SecOC\_00113, SWS\_SecOC\_00116, SWS\_SecOC\_00117, SWS\_SecOC\_00118, SWS\_SecOC\_00122, SWS\_SecOC\_00125, SWS\_SecOC\_00127, SWS\_SecOC\_00152, SWS\_SecOC\_91008, SWS\_SecOC\_91009

SWS\_SecOC\_00102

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

SRS\_BSW\_00472 Avoid detection of two production errors with the same

[open/proposed/conflicts/approved/rejected]

[open/proposed/conflicts/approved/rejected]

[open/proposed/conflicts/approved/rejected]

[open/proposed/conflicts/approved/rejected]

SRS\_SECOC\_00002 - SWS\_SecOC\_91005

SRS\_SECOC\_00003 - SWS\_SecOC\_91001,

root cause.

SRS\_SecOC\_00002 Range of verification retry by the receiver

SRS\_SecOC\_00003 Configuration of different security properties /

requirements

SRS\_SecOC\_00005 Initialisation of security information

SRS\_SecOC\_00001 Selection of Authentic I-PDU

24 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SRS\_SECOC\_00006 - SWS\_SecOC\_91003,

SRS\_SecOC\_00006 Creation of a Secured I-PDU from an Authentic I-PDU SWS\_SecOC\_00011,

AUTOSAR CP Release 4.3.1

SWS\_SecOC\_00999

SWS\_SecOC\_00104

SWS\_SecOC\_00047, SWS\_SecOC\_00094, SWS\_SecOC\_00117, SWS\_SecOC\_00118, SWS\_SecOC\_00140, SWS\_SecOC\_00232, SWS\_SecOC\_00233

SWS\_SecOC\_91002, SWS\_SecOC\_91003, SWS\_SecOC\_91004, SWS\_SecOC\_91005, SWS\_SecOC\_91006, SWS\_SecOC\_91007, SWS\_SecOC\_91012

SWS\_SecOC\_00012, SWS\_SecOC\_00104, SWS\_SecOC\_00116, SWS\_SecOC\_00139, SWS\_SecOC\_00190, SWS\_SecOC\_00191, SWS\_SecOC\_00192, SWS\_SecOC\_00193, SWS\_SecOC\_00194, SWS\_SecOC\_00230, SWS\_SecOC\_00231, SWS\_SecOC\_00232, SWS\_SecOC\_00244, SWS\_SecOC\_00245, SWS\_SecOC\_00246, SWS\_SecOC\_00247, SWS\_SecOC\_00249, SWS\_SecOC\_00250

SWS\_SecOC\_00054, SWS\_SecOC\_00105, SWS\_SecOC\_00154, SWS\_SecOC\_00162, SWS\_SecOC\_00172, SWS\_SecOC\_00177, SWS\_SecOC\_00226, SWS\_SecOC\_00235

SWS\_SecOC\_91004

SWS\_SecOC\_00031, SWS\_SecOC\_00033, SWS\_SecOC\_00034, SWS\_SecOC\_00035, SWS\_SecOC\_00036, SWS\_SecOC\_00037, SWS\_SecOC\_00040,

25 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SRS\_SecOC\_00012 Support of Automotive BUS Systems SWS\_SecOC\_00060,

receiver[open/proposed/conflicts/approved/rejected]

SRS\_SecOC\_00007 Verification retry by the

SRS\_SecOC\_00010 Communication security is available for all

communication paradigms of AUTOSAR [open/proposed/conflicts/approved/rejected]

AUTOSAR CP Release 4.3.1

SWS\_SecOC\_00042, SWS\_SecOC\_00046, SWS\_SecOC\_00057, SWS\_SecOC\_00058, SWS\_SecOC\_00106, SWS\_SecOC\_00146, SWS\_SecOC\_00157, SWS\_SecOC\_00161, SWS\_SecOC\_00219, SWS\_SecOC\_00230, SWS\_SecOC\_00231, SWS\_SecOC\_00243, SWS\_SecOC\_00261, SWS\_SecOC\_00262

SWS\_SecOC\_00047, SWS\_SecOC\_00094, SWS\_SecOC\_00234, SWS\_SecOC\_00235, SWS\_SecOC\_00236, SWS\_SecOC\_00237, SWS\_SecOC\_00238, SWS\_SecOC\_00239, SWS\_SecOC\_00240, SWS\_SecOC\_00241, SWS\_SecOC\_00242, SWS\_SecOC\_00243

SWS\_SecOC\_00060, SWS\_SecOC\_00061, SWS\_SecOC\_00062, SWS\_SecOC\_00063, SWS\_SecOC\_00064, SWS\_SecOC\_00065, SWS\_SecOC\_00066, SWS\_SecOC\_00067, SWS\_SecOC\_00068, SWS\_SecOC\_00069, SWS\_SecOC\_00070, SWS\_SecOC\_00071, SWS\_SecOC\_00072, SWS\_SecOC\_00073, SWS\_SecOC\_00074, SWS\_SecOC\_00075, SWS\_SecOC\_00078, SWS\_SecOC\_00079, SWS\_SecOC\_00080, SWS\_SecOC\_00081, SWS\_SecOC\_00082, SWS\_SecOC\_00083, SWS\_SecOC\_00084, SWS\_SecOC\_00085, SWS\_SecOC\_00086, SWS\_SecOC\_00088, SWS\_SecOC\_00150

SWS\_SecOC\_00061, SWS\_SecOC\_00062, SWS\_SecOC\_00063, SWS\_SecOC\_00064,

26 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SRS\_SecOC\_00013 Support for end-to-end and point-to-point protection SWS\_SecOC\_00060,

AUTOSAR CP Release 4.3.1

SWS\_SecOC\_00065, SWS\_SecOC\_00066, SWS\_SecOC\_00067, SWS\_SecOC\_00068, SWS\_SecOC\_00069, SWS\_SecOC\_00070, SWS\_SecOC\_00071, SWS\_SecOC\_00072, SWS\_SecOC\_00073, SWS\_SecOC\_00074, SWS\_SecOC\_00075, SWS\_SecOC\_00078, SWS\_SecOC\_00079, SWS\_SecOC\_00080, SWS\_SecOC\_00081, SWS\_SecOC\_00082, SWS\_SecOC\_00083, SWS\_SecOC\_00084, SWS\_SecOC\_00085, SWS\_SecOC\_00086, SWS\_SecOC\_00088, SWS\_SecOC\_00113, SWS\_SecOC\_00124, SWS\_SecOC\_00125, SWS\_SecOC\_00126, SWS\_SecOC\_00127, SWS\_SecOC\_00128, SWS\_SecOC\_00129, SWS\_SecOC\_00130, SWS\_SecOC\_00150, SWS\_SecOC\_00152, SWS\_SecOC\_91009

SWS\_SecOC\_00061, SWS\_SecOC\_00062, SWS\_SecOC\_00063, SWS\_SecOC\_00064, SWS\_SecOC\_00065, SWS\_SecOC\_00066, SWS\_SecOC\_00067, SWS\_SecOC\_00068, SWS\_SecOC\_00069, SWS\_SecOC\_00070, SWS\_SecOC\_00071, SWS\_SecOC\_00072, SWS\_SecOC\_00073, SWS\_SecOC\_00074, SWS\_SecOC\_00075, SWS\_SecOC\_00078, SWS\_SecOC\_00079, SWS\_SecOC\_00080, SWS\_SecOC\_00081, SWS\_SecOC\_00082, SWS\_SecOC\_00083, SWS\_SecOC\_00084, SWS\_SecOC\_00085, SWS\_SecOC\_00086, SWS\_SecOC\_00088, SWS\_SecOC\_00150

SRS\_SecOC\_00017 PDU security information override

SRS\_SecOC\_00020 Security operational information

SRS\_SecOC\_00022 Received PDU verification failure

SRS\_SecOC\_00025 Authentication and verification processing time

SRS\_SecOC\_00026 Capability to transmit data and authentication information separately

[open/proposed/conflicts/approved/rejected]

SRS\_SecOC\_00021 Transmitted PDU authentication failure handling

[open/proposed/conflicts/approved/rejected]

[open/proposed/conflicts/approved/rejected]

persistency[open/proposed/conflicts/approved/rejected]

SRS\_SECOC\_00021 - SWS\_SecOC\_91002,

SRS\_SECOC\_00022 - SWS\_SecOC\_91002,

handling[open/proposed/conflicts/approved/rejected]

27 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

SWS\_SecOC\_00119, SWS\_SecOC\_00122, SWS\_SecOC\_00142

SWS\_SecOC\_00161

SWS\_SecOC\_91012

SWS\_SecOC\_00076, SWS\_SecOC\_00087, SWS\_SecOC\_00151, SWS\_SecOC\_00214, SWS\_SecOC\_00215, SWS\_SecOC\_00216, SWS\_SecOC\_00217, SWS\_SecOC\_00218, SWS\_SecOC\_00225, SWS\_SecOC\_00226, SWS\_SecOC\_00227, SWS\_SecOC\_00228, SWS\_SecOC\_00229

SWS\_SecOC\_91012

SWS\_SecOC\_00047, SWS\_SecOC\_00048, SWS\_SecOC\_00050, SWS\_SecOC\_00087, SWS\_SecOC\_00121, SWS\_SecOC\_00141, SWS\_SecOC\_00148, SWS\_SecOC\_00149, SWS\_SecOC\_00160, SWS\_SecOC\_00214, SWS\_SecOC\_00215, SWS\_SecOC\_00216, SWS\_SecOC\_00236, SWS\_SecOC\_00237, SWS\_SecOC\_00238, SWS\_SecOC\_00239, SWS\_SecOC\_00240, SWS\_SecOC\_00241, SWS\_SecOC\_00248, SWS\_SecOC\_00251

SWS\_SecOC\_00173, SWS\_SecOC\_00174, SWS\_SecOC\_00175, SWS\_SecOC\_00178, SWS\_SecOC\_00179, SWS\_SecOC\_00180

SWS\_SecOC\_00201, SWS\_SecOC\_00202, SWS\_SecOC\_00203, SWS\_SecOC\_00204, SWS\_SecOC\_00205, SWS\_SecOC\_00206, SWS\_SecOC\_00207, SWS\_SecOC\_00208

SRS\_SecOC\_00028 Properly match up data and authentication information

[open/proposed/conflicts/approved/rejected]

when verifying

SRS\_SecOC\_00029 Flexible freshness construction

28 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SWS\_BSW\_00242 Access to Meta Data SWS\_SecOC\_00212

AUTOSAR CP Release 4.3.1

SWS\_SecOC\_00203, SWS\_SecOC\_00209, SWS\_SecOC\_00210, SWS\_SecOC\_00211

SWS\_SecOC\_00219, SWS\_SecOC\_00220, SWS\_SecOC\_00221, SWS\_SecOC\_00222, SWS\_SecOC\_00223, SWS\_SecOC\_00224, SWS\_SecOC\_00225, SWS\_SecOC\_00226, SWS\_SecOC\_00227, SWS\_SecOC\_00228, SWS\_SecOC\_00229, SWS\_SecOC\_00230, SWS\_SecOC\_00231, SWS\_SecOC\_00232, SWS\_SecOC\_00233, SWS\_SecOC\_00234, SWS\_SecOC\_00235, SWS\_SecOC\_00236, SWS\_SecOC\_00237, SWS\_SecOC\_00238, SWS\_SecOC\_00239, SWS\_SecOC\_00240, SWS\_SecOC\_00241, SWS\_SecOC\_00242, SWS\_SecOC\_00243, SWS\_SecOC\_00244, SWS\_SecOC\_00245, SWS\_SecOC\_00246, SWS\_SecOC\_00247, SWS\_SecOC\_00248, SWS\_SecOC\_00249, SWS\_SecOC\_00250, SWS\_SecOC\_00251

<span id="page-28-0"></span>**7 Functional specification**

properties and constraints.

<span id="page-28-1"></span>are separately given in section [7.1.4.](#page-42-0)

**7.1 Specification of the security solution**

Secured I-PDU, i.e. for each secured communication link.

providing the authentication information to the receiver side.

comes from the right ECU and has the correct value.

**Authentication and integrity protection** of sensitive data is necessary to protect correct and safe functionality of the vehicle systems – this ensures that received data

mechanisms of sensitive data on the level of PDUs. The approach proposed in this specification generally supports the use of symmetric and asymmetric methods for authenticity and integrity protection. Both methods roughly aim at the same goal and show major similarities in the concept, but there are also some differences due to differing technical properties of the underlying primitives. In addition, the commonly

In order to ease presentation and improve legibility, the following approach is taken: The subsequent section describes the technical approach using symmetric mechanisms in some detail. Here also the common terms for symmetric primitives are used. The adaptations that need to be done in case of an asymmetric approach

The SecOC module as described in this document provides functionality necessary to verify the authenticity and freshness of PDU based communication between ECUs within the vehicle architecture. The approach requires both the sending ECU and the receiving ECU to implement a SecOC module. Both SecOC modules are integrated providing the upper and lower layer PduR APIs on the sender and receiver side. The

To provide message freshness, the SecOC module on the sending and receiving side get freshness from an external Freshness Manager for each uniquely identifiable

On the sender side, the SecOC module creates a Secured I-PDU by adding authentication information to the outgoing Authentic I-PDU. The authentication information comprises of an Authenticator (e.g. Message Authentication Code) and optionally a Freshness Value. Regardless if the Freshness Value is or is not included in the Secure I-PDU payload, the Freshness Value is considered during generation of the Authenticator. When using a Freshness Counter instead of a Timestamp, the Freshness Counter should be incremented by the Freshness Manager prior to

SecOC modules on both sides generally interact with the PduR module.

The SecOC module aims for resource-efficient and practicable authentication

used terms for Authenticator are different. In general, the term Message Authentication Code (MAC) is used for symmetric approaches while the term signature or digital signature refers to asymmetric approaches having different

29 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

On the receiver side, the SecOC module checks the freshness and authenticity of the Authentic I-PDU by verifying the authentication information that has been appended by the sending side SecOC module. To verify the authenticity and freshness of an Authentic I-PDU, the Secured I-PDU provided to the receiving side SecOC should be

the same Secured I-PDU provided by the sending side SecOC and the receiving side SecOC should have knowledge of the Freshness Value used by the sending side

**Figure 3: Message Authentication and Freshness Verification**

The main purpose of the SecOC module is the realization of the security functionality

The term Authentic I-PDU refers to an AUTOSAR I-PDU that requires protection

The payload of a Secured I-PDU consists of the Authentic I-PDU and an Authenticator (e.g. Message Authentication Code). The payload of a Secured I-PDU may optionally include the Freshness Value used to create the Authenticator (e.g. MAC). The order in which the contents are structured in the Secured I-PDU is

SecOC during creation of the Authenticator.

<span id="page-29-0"></span>described throughout this specification.

compliant with **[Figure 4](#page-29-1)**.

**7.1.1.1 Authentic I-PDU and Secured I-PDU**

**7.1.1 Basic entities of the security solution**

against unauthorized manipulation and replay attacks.

30 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

<span id="page-29-1"></span>The length of the Authentic I-PDU, the Freshness Value and the Authenticator within a Secured I-PDU may vary from one uniquely indefinable Secured I-PDU to another.

**Figure 4: Secured I-PDU contents** 

The Authenticator (e.g. MAC) refers to a unique authentication data string generated using a Key, Data Identifier of the Secured I-PDU, Authentic Payload, and Freshness Value. The Authenticator provides a high level of confidence that the data in an Authentic I-PDU is generated by a legitimate source and is provided to the receiving

SecOCTxAuthServiceConfigRef or SecOCRxAuthServiceConfigRef ) used to

generate the Authenticator, it may be possible to truncate the resulting Authenticator (e.g. in case of a MAC) generated by the authentication algorithm. Truncation may be desired when the message payload is limited in length and does not have sufficient

The Authenticator length contained in a Secured I-PDU (parameter SecOCAuthInfoTxLength) is specific to a uniquely identifiable Secured I-PDU. This allows provision of flexibility across the system (i.e. two independent unique Secured I-PDUs may have different Authenticator lengths included in the payload of the Secure I-PDU) by providing fine grain configuration of the MAC truncation length for

If truncation is possible, the Authenticator should only be truncated down to the most significant bits of the resulting Authenticator generated by the authentication algorithm. Figure 5 shows an example of the truncation of the Authenticator and the Freshness Values respecting the parameter SecOCFreshnessValueTxLength and

**Feshness Value Authenticator**

MSB LSB MSB LSB

SecOCFreshnessValueTxLength SecOCAuthInfoTxLength

ECU at the time in which it is intended for.

space to include the full Authenticator.

each Secured I-PDU.

SecOCAuthInfoTxLength.

[\[19\]](#page-11-3) with an adequate key length).

Depending on the authentication algorithm (parameter

31 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

**Figure 5: An example of Secured I-PDU contents with truncated Freshness Counter and** 

**Freshness Value**

**Truncated Authenticator**

Note: For the resource constraint embedded use case with static participants, we propose using Message Authentication Codes (MACs) as a basis for authentication (e.g. a CMAC [\[16\]](#page-11-2) based on AES

Note: In case a MAC is used, it is possible to transmit and compare only parts of the MAC. This is known as MAC truncation. However, this results in a lower security level at least for forgery of single MACs. While we propose to always use a key length of at least 128 bit, a MAC truncation can be beneficial. Of course, the actual length of the MAC for each use case has to be chosen carefully. For

**truncated Authenticator (without Secured I-PDU Header)**

**Authentic I-PDU Truncated** 

**Secured I-PDU**

some guidance, we refer to appendix A of [\[16\].](#page-11-2) In general, MAC sizes of 64 bit and above are considered to provide sufficient protection against guessing attacks by NIST. Depending on the use case, different MAC sizes can be appropriate, but this requires careful judgment by a security expert.

All SecOC data (i.e. Freshness Value, Authenticator, Data Identifier) that is directly or indirectly transmitted to the other side of a communication link shall be encoded in Big Endian byte order so that each SecOC module interprets the data in the same

The Secured I-PDU Header shall indicate the length of the Authentic I-PDU in bytes.

The data that the Authenticator is calculated on consists of the Data Identifier of the Secured I-PDU (parameter SecOCDataId), Authentic I-PDU data, and the Complete Freshness Value. The Data Identifier of the Secured I-PDU (parameter SecOCDataId), the secured part of the Authentic I-PDU, and the complete Freshness Value are concatenated together respectively to make up the bit array that is passed

Each Secured I-PDU is configured with at least one Freshness Value. The Freshness Value refers to a monotonic counter that is used to ensure freshness of the Secured I-PDU. Such a monotonic counter could be realized by means of individual message counters, called Freshness Counter, or by a time stamp value called Freshness

into the authentication algorithm for Authenticator generation/verification.

**DataToAuthenticator** = Data Identifier | secured part of the Authentic I-PDU |

Timestamp. Freshness Values are to be derived from a Freshness Manager.

freshness value shall not be included in the secured I-PDU.

Note: the SecOC supports combined usage of authentication data in a separate message (secured PDU collection) and Secured I-PDU Header. Also the SecOC

The length of the Header shall be configurable by the parameter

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

way.

32 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

If the parameter SecOCFreshnessValueTxLength is configured to 0, the

If the parameter SecOCFreshnessValueTxLength is configured to a smaller length than the actual freshness value, SecOC shall include only the least significant bits of the freshness value up to SecOCFreshnessValueTxLength within the

Note: The larger number of bits of the complete Freshness Value included in the authenticated message payload results in a larger window where the receiver remains synchronized with the

Note: When including part of the Freshness Value in the authenticated message payload, the Freshness Value is referred to as two parts, the most significant bits and the least significant bits. The part of the counter included in the Secured I-PDU payload is referred to as the least significant bits of the Freshness Value and the remaining part of the counter is referred to as the most significant bits of

If SecOCUseAuthDataFreshness is set to TRUE, SecOC shall use a part of the Authentic I-PDU as freshness. In this case, SecOCAuthDataFreshnessStartPosition determines the start position in bits of the freshness inside the Authentic I-PDU and SecOCAuthDataFreshnessLen

Note: This allows reusing existing freshness values from the payload which are guaranteed to be unique within the validity period of a Freshness Timestamp, e.g. a 4 bit E2E counter. In this case

If SecOCUseAuthDataFreshness is set to TRUE, SecOCAuthDataFreshnessStartPosition is set to '11' and SecOCAuthDataFreshnessLen is set to '4', the following part of the PDU would be

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 …

The Freshness Manager provides or receives freshness information in interface functions as byte arrays. The freshness is always aligned to the MSB of the first byte in the array. The 8th bit of the freshness is the MSB of the 2nd byte and so on. Unused bits of the freshness array must be set to 0. The associated length

The 10-bit freshness "001101011" (bin) can be located in a 2 byte array and corresponds to the value:

If SecOCQueryFreshnessValue = CFUNC AND SecOCProvideTxTruncatedFreshnessValue = TRUE for a PDU configuration, the SecOC calls the interface function SecOC\_GetTxFreshnessTruncData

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

33 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

whenever the DataToAuthenticator is constructed for the respective PDU.

If SecOCQueryFreshnessValue = CFUNC AND SecOCProvideTxTruncatedFreshnessValue = FALSE for a PDU configuration, the SecOC calls the interface function SecOC\_GetTxFreshness whenever the

If SecOCQueryFreshnessValue = RTE AND SecOCProvideTxTruncatedFreshnessValue = TRUE for a PDU configuration, the SecOC calls the service operation FreshnessManagement\_GetTxFreshnessTruncData whenever the

If SecOCQueryFreshnessValue = RTE AND SecOCProvideTxTruncatedFreshnessValue = FALSE for a PDU configuration, the SecOC calls the service operation FreshnessManagement\_GetTxFreshness

For every transmission request that is queued to SecOC an authentication build

Upon the initial processing of a transmission request of a secured I-PDU SecOC

If either the query of the freshness function (e.g. SecOC\_GetTxFreshness()) returns E\_BUSY or the calculation of the authenticator (e.g. Csm\_MacGenerate()) returns E\_BUSY, QUEUE\_FULL or any other recoverable error, the authentication

⌋ (SRS\_SecOC\_00005, SRS\_SecOC\_00021, SRS\_SecOC\_00029)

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

⌋ (SRS\_SecOC\_00021, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00021, SRS\_SecOC\_00029)

34 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

If building the authentication has failed and the authentication build counter has not yet reached the configuration value SecOCAuthenticationBuildAttempts, the freshness attempt and authenticator calculation shall be retried in the next call to the

If the authentication build counter has reached the configuration value SecOCAuthenticationBuildAttempts, or the query of the freshness function returns E\_NOT\_OK or the calculation of the authenticator has returned a nonrecoverable error such as returning E\_NOT\_OK or KEY\_FAILURE, the SecOC module shall remove the Authentic I-PDU from its internal buffer and cancel the transmission

SecOCProvideTxTruncatedFreshnessValue = TRUE for a PDU configuration, SecOC calls a function named SecOC\_GetTxFreshnessTruncData, to get the

SecOCProvideTxTruncatedFreshnessValue = FALSE for a PDU configuration,

If SecOCQueryFreshnessValue = CFUNC for a PDU configuration, SecOC calls a function with the signature described in SWS\_SecOC\_91005 to indicate that the

Note: It is not intended, that this function is called after the message has appeared on the bus. It is considered to be more secure calling this function after the successful transmission request to the

If SecOCQueryFreshnessValue = RTE for a PDU configuration, SecOC calls the service operation FreshnessManagement\_SPduTxConfirmation to indicate that

For every processed secured I-PDU within SecOC an authentication build counter

SecOC calls a function named SecOC\_GetTxFreshness, to get the current

⌋ (SRS\_SecOC\_00003, SRS\_SecOC\_00006, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00003, SRS\_SecOC\_00006, SRS\_SecOC\_00029)

Secured I-PDU has been successfully initiated for transmission. ⌋ (SRS\_SecOC\_00002, SRS\_SecOC\_00003, SRS\_SecOC\_00029)

the Secured I-PDU has been successfully initiated for transmission.

and an authentication verify attempt counter shall be maintained.

counter and the authentication verify attempt counter shall be set to 0. ⌋ (SRS\_SecOC\_00005, SRS\_SecOC\_00007, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00002, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00007, SRS\_SecOC\_00029)

**[SWS\_SecOC\_00229]**⌈

**[SWS\_SecOC\_00230]**⌈

**[SWS\_SecOC\_00231]**⌈

freshness for TX messages.

**[SWS\_SecOC\_00232]**⌈

**[SWS\_SecOC\_00233]**⌈

**[SWS\_SecOC\_00234]**⌈

**[SWS\_SecOC\_00235]**⌈

PduR.

current freshness for TX messages.

⌋ (SRS\_SecOC\_00021, SRS\_SecOC\_00029)

If SecOCQueryFreshnessValue = CFUNC AND

If SecOCQueryFreshnessValue = CFUNC AND

request.

35 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Upon the initial processing of a received secured I-PDU, the authentication build

If the query of the freshness function (e.g. SecOC\_GetRxFreshness()) returns E\_BUSY the authentication build counter shall be incremented and no attempt for

If the verification of the authenticator (e.g. Csm\_MacVerify()) returns E\_BUSY, QUEUE\_FULL or any other recoverable error, the authentication build counter shall be

If the authentication build attempts have failed and the authentication build counter has not yet reached the configuration value SecOCAuthenticationBuildAttempts, the freshness attempt and the

If the verification of the authenticator could be successfully executed but the verification failed (e.g. the MAC verification has failed or the key was invalid), the authentication verify attempt counter shall be incremented and the authentication

Note: Resetting the authentication build counter shall prevent to drop the authentication process too

If the authentication build counter has reached the configuration value SecOCAuthenticationBuildAttempts or the query of the freshness function returns E\_NOT\_OK the SecOC module shall remove the Authentic I-PDU from its internal buffer and shall drop the received message. The VerificationResultType shall be set to

authenticator verification shall be retried in the next call to the Rx main function.

⌋ (SRS\_SecOC\_00007, SRS\_SecOC\_00022, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00007, SRS\_SecOC\_00022, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00007, SRS\_SecOC\_00022, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00007, SRS\_SecOC\_00022, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00007, SRS\_SecOC\_00022, SRS\_SecOC\_00029)

early even though authentication verify attempts are still possible.

SECOC\_AUTHENTICATIONBUILDFAILURE.

Note: The return value E\_NOT\_OK is not considered as a recoverable error.

**[SWS\_SecOC\_00236]**⌈

**[SWS\_SecOC\_00237]**⌈

**[SWS\_SecOC\_00238]**⌈

**[SWS\_SecOC\_00239]**⌈

**[SWS\_SecOC\_00240]**⌈

**[SWS\_SecOC\_00241]**⌈

SECOC\_VERIFICATIONFAILURE.

build counter shall be set to 0.

incremented.

verification of authentication shall be executed.

36 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

If the authentication verify attempt counter has reached the configuration value SecOCAuthenticationVerifyAttempts or the verification of the authenticator has returned a non-recoverable error such as returning E\_NOT\_OK or KEY\_FAILURE, the SecOC module shall remove the Authentic I-PDU from its internal buffer and shall drop the received message. The VerificationResultType shall be set to

⌋ (SRS\_SecOC\_00007, SRS\_SecOC\_00022, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00006, SRS\_SecOC\_00007, SRS\_SecOC\_00029)

If the verification of the authenticator was successful, the

The Freshness Management shall use the verification status callout function (SWS\_SECOC\_00119) to get the result of the verification of a secured I-PDU. This notification can be used as example to synchronize additional freshness attempts or

Note: SecOC allows to overwrite the status (see SWS\_SECOC\_00142). Therefore, care must be taken if the Freshness Management relies on the status callout while status overwrite function is also used. This can lead to conflicts in the Freshness Management and may lead to incorrect freshness

If SecOCQueryFreshnessValue = RTE AND SecOCUseAuthDataFreshness = TRUE for a PDU configuration and the secured PDU is received completely, the SecOC calls the Rte service FreshnessManagement\_GetRxFreshnessAuthData to query the current freshness. A part of the received PDU data are passed to this service operation as configured by the configuration SecOCAuthDataFreshnessStartPosition and

If SecOCQueryFreshnessValue = RTE AND SecOCUseAuthDataFreshness = FALSE for a PDU configuration and the secured PDU is received completely, the SecOC calls the Rte service FreshnessManagement\_GetRxFreshness to query

If SecOCQueryFreshnessValue = CFUNC AND SecOCUseAuthDataFreshness = TRUE for a PDU configuration and the secured PDU is received completely, the SecOC calls the interface function SecOC\_GetRxFreshnessAuthData to query the current freshness. A part of the received PDU data are passed to this function as configured by the configuration SecOCAuthDataFreshnessStartPosition and

VerificationResultType shall be set to SECOC\_VERIFICATIONSUCCESS.

Note: The sequence diagram in [9.4](#page-102-0) illustrates this behavior.

⌋ (SRS\_SecOC\_00007, SRS\_SecOC\_00029)

can be used for counter increments.

SecOCAuthDataFreshnessLen.

SecOCAuthDataFreshnessLen.

⌋ (SRS\_SecOC\_00003, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00003, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00003, SRS\_SecOC\_00029)

**[SWS\_SecOC\_00242]**⌈

**[SWS\_SecOC\_00243]**⌈

**[SWS\_SecOC\_00244]**⌈

**[SWS\_SecOC\_00245]**⌈

the current freshness.

**[SWS\_SecOC\_00246]**⌈

**[SWS\_SecOC\_00247]**⌈

values.

37 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

If SecOCQueryFreshnessValue = CFUNC AND SecOCUseAuthDataFreshness = FALSE for a PDU configuration and the secured PDU is received completely, the SecOC calls the interface function SecOC\_GetRxFreshness to query the current

If the Rx freshness request function returns E\_NOT\_OK, the verification of an Authentic I-PDU is considered to be failed and the authentication retry counter for this PDU shall be incremented. If the number of authentication attempts has reached SecOCAuthenticationVerifyAttempts, the SecOC module shall remove the Authentic I-PDU from its internal buffer. The failure SECOC\_E\_RE\_FRESHNESS\_FAILURE

If SecOCQueryFreshnessValue = CFUNC AND SecOCUseAuthDataFreshness = TRUE for a PDU configuration, SecOC queries a function named SecOC\_GetRxFreshnessAuthData, to get the current freshness for RX messages.

If SecOCQueryFreshnessValue = CFUNC AND SecOCUseAuthDataFreshness = FALSE for a PDU configuration, SecOC queries a function named

The creation of a Secured I-PDU and thus the authentication of an Authentic I-PDU

SecOC\_GetRxFreshness, to get the current freshness for RX messages.

freshness.

**[SWS\_SecOC\_00248]**⌈

**[SWS\_SecOC\_00249]**⌈

**[SWS\_SecOC\_00250]**⌈

**[SWS\_SecOC\_00031]**⌈

⌋ (SRS\_SecOC\_00006)

**[SWS\_SecOC\_00033]**⌈

authentication process. ⌋ (SRS\_SecOC\_00006)

**[SWS\_SecOC\_00034]**⌈

consists of the following six steps: 1. Prepare Secured I-PDU

3. Generate Authenticator 4. Construct Secured I-PDU 5. Increment Freshness Counter 6. Broadcast Secured I-PDU

2. Construct Data for Authenticator

⌋ (SRS\_SecOC\_00003, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00022, SRS\_SecOC\_00029)

⌋ (SRS\_SecOC\_00003, SRS\_SecOC\_00029)

<span id="page-37-0"></span>⌋ (SRS\_SecOC\_00003, SRS\_SecOC\_00029)

**7.1.2 Authentication of I-PDUs**

shall be reported to the DET module.

38 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

The SecOC module shall prepare the Secured I-PDU. During preparation, SecOC shall allocate the necessary buffers to hold the intermediate and final results of the

The SecOC module shall construct the DataToAuthenticator, i.e. the data that is used to calculate the Authenticator. DataToAuthenticator is formed by concatenating the full 16 bit representation of the Data Id (parameter SecOCDataId), the secured part

SecOCFreshnessValueID in the given order. The Data Id and the Freshness Value

DataToAuthenticator, length of DataToAuthenticator into the Authentication

The SecOC module shall truncate the resulting Authenticator down to the number of

The SecOC module shall construct the Secured I-PDU by adding the Secured I-PDU

Header (optional), the Freshness Value (optional) and the Authenticator to the

The scheme for the Secured I-PDU (includes the order in which the contents are

SecuredPDU = SecuredIPDUHeader (optional) | AuthenticIPDU | FreshnessValue

<span id="page-38-0"></span>Note: The Freshness Counter and the Authenticator included as part of the Secured I-PDU may be truncated per configuration specific to the identifier of the Secured I-PDU. Also, Freshness Value may be a part of Authentic I-PDU (see [SWS\_SecOC\_00219]).

of the Authentic I-PDU and the complete Freshness Value corresponding to

shall be encoded in Big Endian byte order for that purpose.

bits specified by SecOCAuthInfoTxLength.

The SecOC module shall generate the Authenticator by passing

Algorithm corresponding to SecOCTxAuthServiceConfigRef.

structured in the Secured I-PDU) shall be compliant with below:

[SecOCFreshnessValueTxLength] (optional) | Authenticator

The verification of a Secured I-PDU consists of the following six steps:

Parse Authentic I-PDU, Freshness Value and Authenticator

Get Freshness Value from Freshness Manager

Send Confirmation to Freshness Manager

⌋(SRS\_SecOC\_00006)

**[SWS\_SecOC\_00035]**⌈

⌋ (SRS\_SecOC\_00006)

**[SWS\_SecOC\_00036]**⌈

⌋ (SRS\_SecOC\_00006)

**[SWS\_SecOC\_00037]**⌈

[SecOCAuthInfoTxLength] ⌋ (SRS\_SecOC\_00006)

**[SWS\_SecOC\_00040]**⌈

⌋ (SRS\_SecOC\_00006)

**7.1.3 Verification of I-PDUs**

 Construct Data to Authentication Verify Authentication Information

Pass Authentic I-PDU to upper layer

Authentic I-PDU.

39 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

If SecOCTxSecuredPduCollection is used then SecOC shall not perform any

further distinction made throughout this document to avoid duplication and clutter.

verification until it has received both the Authentic I-PDU and Cryptographic I-PDU which make up the Secured I-PDU. Only after both have been received SecOC shall attempt to

Note: This applies to all instances when a Secured I-PDU is received by SecOC from the PduR, which happens in parts as described above when SecOCTxSecuredPduCollection is used. There is no

If SecOCTxSecuredPduCollection is used then SecOC shall not attempt to verify the Secured I-PDU until it has received and buffered an Authentic I-PDU and Cryptographic

Note: If SecOCUseMessageLink has 0 multiplicity, it means SecOCMessageLinkLen is 0 and that

Upon reception of a secured I-PDU, SecOC shall parse the Authentic I-PDU, the

**[SWS\_SecOC\_00203]**⌈

**[SWS\_SecOC\_00211]**⌈

(SRS\_SecOC\_00028)

**[SWS\_SecOC\_00042]**⌈

⌋ (SRS\_SecOC\_00006)

⌋

⌋

verify the resulting Secure I-PDU.

(SRS\_SecOC\_00026, SRS\_SecOC\_00028)

I-PDU with matching Message Linker values.

Freshness Value and the Authenticator from it.

Message Linker Values are always matching.

40 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

**FreshnessVerifyBaseValue := most significant bits of FreshnessValue corresponding to SecOCFreshnessValueID | FreshnessValue parsed from Secured I-PDU**

[FreshnessValue parsed from Secured I-PDU > least significant bits of FreshnessValue corresponding to SecOCFreshnessValueID]

41 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Authenticator parsed from Secured I-PDU, and SecOCAuthInfoTxLength into the authentication algorithm corresponding to SecOCRxAuthServiceConfigRef.

The SecOC module shall construct the data that is used to calculate the Authenticator (DataToAuthenticator) on the receiver side. This data is

**FreshnessVerifyValue := most significant bits of (FreshnessValue corresponding to SecOCFreshnessValueID + 1) | FreshnessValue parsed from Secured I-PDU** 

The SecOC module shall verify the Authenticator by passing

The verification process is repeated as outlined in chapter [9.4.](#page-102-0)

DataToAuthenticator, length of DataToAuthenticator, the

⌋ ( SRS\_SecOC\_00002, SRS\_SecOC\_00007, SRS\_SecOC\_00022)

comprised of SecOCDataId | AuthenticIPDU | FreshnessVerifyValue

**Attempts = 0**

**[true] [false]**

**Figure 6: Construction of Freshness Value**

**[SWS\_SecOC\_00046]**⌈

**FreshnessVerifyValue = FreshnessValue parsed from Secured I-PDU**

**[true]**

**[SecOCFreshnessValueTxLength ==**

**FreshnessValueLength]**

**[false]**

**act Construct Freshness\_Counter**

**FreshnessValue parsed from Secured I-PDU > least significant bits of FreshnessValue parsed from Secured I-PDU > least significant bits ofFreshnessValue parsed from Secured**

**FreshnessValue parsed from Secured I-PDU > least significant bits of FreshnessValue corresponding to SecOCFreshnessValueID**

**I-PDU > least significant bits of**

⌋ (SRS\_SecOC\_00006)

**[SWS\_SecOC\_00047]**⌈

**Drop message**

**[Attempts >= SecOCFreshnessValueSyncAttempts]**

42 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

The SecOC module shall report each individual verification status (the final one as

**MAC Verification**

**fails &&**

**passes**

**step back continue abort**

SecOC\_VerificationStatusCallout and the SecOC\_VerificationStatus

Note: If the Freshness Manager requires the status of a secured PDU if it was

verified successfully or not, e.g. to synchronize time or counter, then this status shall

Only if the verification of a Secured I-PDU was successful, the SecOC module shall pass the Authentic I-PDU to the upper layer communication modules using the

Note: In case the verification has eventually failed, the SecOC module must not pass the Authentic I-

well as all intermediate ones) by serving the call out function

interface according to its current configuration (see parameter

be taken from the VerificationStatus service provided by SecOC."

SecOCVerificationStatusPropagationMode).

**7.1.3.1 Successful verification of I-PDUs**

**Figure 7: Verification of MAC [SWS\_SecOC\_00048]**⌈

**Attempts++**

**[Attempts < SecOCFreshnessValueSyncAttempts]**

**most significant bits of FreshnessVerifyValue ++1**

**act Verify MAC**

**fails &&**

⌋ (SRS\_SecOC\_00022)

**[SWS\_SecOC\_00050]**⌈

⌋ (SRS\_SecOC\_00022)

lower layer interfaces of the PduR.

PDU to the PduR for further routing.

**7.1.4 Adaptation in case of asymmetric approach**

key and it shall not be assessable by the receivers.

as proposed in the MAC case is NOT possible. The parameter

document, some adaptations have to be made:

verification passed or failed.

**Upper Layer SW Module (e.g. COM)**

**PDUR**

**Lower Layer Communication Modules (e.g. CanIf, CanTp)**

<span id="page-42-1"></span>**7.2 Relationship to PduR**

AUTOSAR; see [Figure 8.](#page-42-2)

<span id="page-42-0"></span>Although this document consequently uses the terms and concepts from symmetric cryptography, the SecOC module can be configured to use both, symmetric as well as asymmetric cryptographic algorithms. In case of an asymmetric approach using digital signatures instead of the MAC-approach described throughout the whole

1. Instead of a shared secret between sender and (all) receivers, a key pair consisting of public key and secret key is used. The secret (or private) key is used by the sender to generate the signature, the corresponding public keys is used by (all) receiver(s) to verify the signature. The private key must not be feasibly computable from the public

2. In order to verify a message, the receiver needs access to the complete signature

/output of the signature generation algorithm. Therefore, a truncation of the signature

SecOCAuthInfoTxLength has to be set to the complete length of the signature. 3. The signature verification uses a different algorithm then the signature generation. So instead of "rebuilding" the MAC on receiver side and comparing it with the received (truncated) MAC as given above, the receiver / verifier performs the verification algorithm using the DataToAuthenticator (including full counter) and the

signature as inputs and getting a Boolean value as output, determining whether the

The SecOC module is arranged next to the PDU-Router in the layered architecture of

Authentic I-PDU

Secured I-PDU Authentic I-PDU Authentication

43 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

<span id="page-42-2"></span>**Figure 8: Transformation of an Authentic I-PDU in a Secured I-PDU by SecOC** 

AUTOSAR CP Release 4.3.1

**SecOC (Secure Onboard Communication)**

Information

The SecOC module shall be implemented so that no other modules depend on it and that it is possible to build a system without the SecOC module if it is not needed.

SecOC shall forward MetaData received in an authentic PDU unchanged to the

The SecOC module provides an initialization function (SecOC\_Init) as defined in SWS\_SecOC\_00106. This function initializes all internal global variables and the buffers to store the SecOC I-PDUs and all intermediate results. The environment of the SecOC shall call SecOC\_Init before calling any other function of the SecOC module except SecOC\_GetVersionInfo. The implementer has to ensure that

SecOC\_E\_UNINIT is returned in development mode in case an API function is called

For the I-PDU data transmission pathway through the SecOC module, a buffer is allocated inside the SecOC module. This buffer needs to be initialized because it might be transmitted before it has been fully populated with data by the upper layer of

Within SecOC\_Init, the module shall initialize all internal global variables and the

The term authentication describes the creation of a Secured I-PDU by adding Authentication Information to an Authentic I-PDU. This process is described in general terms in Section [7.1.2.](#page-37-0) This section refines the general description with respect to requirements arising from the integration with the PduR module considering different bus interfaces and transport protocols. In general, the interaction with the PduR module and the authentication of Authentic I-PDUs are

**[SWS\_SecOC\_00153]**⌈

⌋ (SRS\_BSW\_00171)

**[SWS\_SecOC\_00212]**⌈

⌋ (SWS\_BSW\_00242)

<span id="page-43-0"></span>**7.3 Initialization**

before the module is initialized.

**[SWS\_SecOC\_00054]**⌈

<span id="page-43-1"></span>⌋ (SRS\_SecOC\_00005)

buffers of the SecOC I-PDUs.

lower layer communication modules.

**7.4 Authentication of outgoing PDUs**

organized according to the following scheme:

SecOC\_[If|Tp]Transmit.

corresponding secured PDU, and vice versa.

44 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

3. The SecOC module copies the Authentic I-PDU to its own memory and returns.

1. For each transmission request of an Authentic I-PDU, the upper layer communication

module shall call the PduR module through PduR\_<Up>Transmit.

2. The PduR routes this request to the SecOC module and calls

4. During the next scheduled call of its main function, the SecOC module creates the Secured I-PDU by calculating the Authentication Information and initiates the

the PduR module.

Secured I-PDU.

the whole message.

**[SWS\_SecOC\_00201]**⌈

⌋(SRS\_SecOC\_00026)

**[SWS\_SecOC\_00202]**⌈

⌋(SRS\_SecOC\_00026)

**[SWS\_SecOC\_00209]**⌈

⌋(SRS\_SecOC\_00028)

within the same main function cycle.

Cryptographic I-PDU shall be constructed as

transmission of the Secured I-PDU by notifying the respective lower layer module via

5. Thereafter, the SecOC module takes the role of an upper layer communication module and thus serves all lower layer requests to provide information on or to copy data of the

6. Finally, the confirmation of the successful or unsuccessful transmission of the Secured I-PDU are provided to the upper layer communication module as confirmation of the

Note: For each Authentic I-PDU, the upper layer communication module shall be configured in such a way that it calls the PduR module as it normally does for a direct transmission request. In this case, the upper layer is decoupled from TriggerTransmit and TP behavior by means of the SecOC module.

The SecOC module decouples the interaction between upper layer modules and lower layer modules. It gets all transmission relevant information to be transmitted and thus could manage the interaction with lower layer module on its own and

without affecting the upper layer module. An exception is diagnostic communication where every part of the message is passed through to the lower layer without storing

To initiate the transmission of an Authentic I-PDU, the upper layer module always (and independent of the bus interface that is used for the concrete transmission) calls the PduR module through PduR\_<Up>Transmit. The PduR routes this request to

If SecOCTxSecuredPduCollection is used, then SecOC shall transmit the Secured I-PDU as two messages: The original Authentic I-PDU and a separate Cryptographic I-PDU. The Cryptographic I-PDU shall contain all Authentication Information of the Secured I-PDU, so that the Authentic I-PDU and the Cryptographic I-PDU contain all

Note: This applies to all instances when a Secured I-PDU is transmitted by SecOC to the PduR. There

SecOC shall transmit an Authentic I-PDU and its corresponding Cryptographic I-PDU

If SecOCTxSecuredPduCollection is used then SecOC shall repeat a part of the

Authentic I-PDU inside the Cryptographic I-PDU as Message Linker and the

Cryptographic I-PDU = Authentication Data | Message Linker

is no further distinction made throughout this document to avoid duplication and clutter.

the SecOC module so that the SecOC module has immediate access to the Authentic I-PDU in the buffer of the upper layer communication module.

information necessary to reconstruct the Secured I-PDU.

successful or unsuccessful transmission of the Authentic I-PDU

45 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

If SecOCUseMessageLink is used then SecOC shall use the value at bit position

The SecOC module shall provide sufficient buffer capacities to store the incoming Authentic I-PDU, the outgoing Secured I-PDU and all intermediate data of the authentication process according to the process described in SWS\_SecOC\_00031.

The SecOC module shall provide separate buffers for the Authentic I-PDU and the

Any transmission request from the upper layer communication module shall overwrite

Thus, upper layer updates for Authentic I-PDUs could be processed without affecting

For a Tx Secured I-PDU with SecOCAuthPduHeaderLength > 0, the SecOC module shall add the Secured I-PDU Header to the Secured I-PDU with the length of the Authentic I-PDU within the Secured I-PDU, to handle dynamic Authentic I-PDU.

Note: Primary purpose of this Header is to indicate the position of Freshness Value and Authenticator in Secured I-PDUs with dynamic length Authentic I-PDU. Also some buses which cannot select arbitrary length of L-PDU (e.g. CAN FD and FlexRay) require this Header, because the position of Freshness Value and

Authenticator is not always at the end of the Secured I-PDU, as lower layer modules (e.g. CanIf and FrIf) may add bus-specific padding bytes after processing at SecOC (then the L-PDU containing the Secured I-PDU with padding will be: Secured I-PDU = Secured I-PDU Header | Authentic I-PDU | Freshness Value | Authenticator | Bus-

the buffer that contains the Authentic I-PDU without affecting the buffer of the

ongoing transmission activities of Secured I-PDUs with the lower layer

SecOCMessageLinkPos of length SecOCMessageLinkLen bits inside the

Note: "|" denotes concatenation.

Authentic I-PDU as the Message Linker.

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

specific padding).

⌋ (SRS\_SecOC\_00006)

respective Secured I-PDU.

Secured I-PDU.

46 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

**7.4.1 Authentication during direct transmission**

location. Afterwards it returns from SecOC\_[If|Tp]Transmit.

**[SWS\_SecOC\_00058]**⌈

⌋ (SRS\_SecOC\_00006)

**[SWS\_SecOC\_00060]**⌈

SWS\_SecOC\_00031.

**[SWS\_SecOC\_00061]**⌈

**[SWS\_SecOC\_00062]**⌈

PduR\_SecOCTransmit.

**[SWS\_SecOC\_00063]**⌈

**[SWS\_SecOC\_00064]**⌈

the scheduled main function.

<span id="page-46-0"></span>For transmission of an Authentic I-PDU using bus interfaces that allow ad-hoc transmission (e.g. CanIf), the PDU Router module triggers the transmit operation of the SecOC module for an Authentic I-PDU. In this case, the SecOC module prepares

the creation of a Secured I-PDU on basis of the Authentic I-PDU by allocating internal buffer capacities and by copying the Authentic I-PDU to a local buffer

PDU and the Authentication Information in a consecutive memory location.

lower layer module by calling PduR\_SecOCTransmit at the PduR.

For transmission of Authentic I-PDUs using bus interfaces that allow ad-hoc

For transmission of Authentic I-PDUs using bus interfaces that allow ad-hoc

The SecOC module shall provide the complete Secured I-PDU for further

communication (e.g. CanIf), the SecOC module shall create the Secured I-PDU in

scheduled main function according to the overall approach specified in

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

layer module by calling PduR\_SecOC[IfTp]TxConfirmation. ⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

transmission to the destination lower layer module by triggering

transmission (e.g. CanIf), the SecOC module shall calculate the Authenticator in the

The SecOC module shall allocate internal buffer capacities to store the Authentic I-

The actual creation of the Secured I-PDU is processed during the next subsequent call of the scheduled main function. This includes calculating the Authentication Information according to SWS\_SecOC\_00031 and adding the Authentication Information (i.e. the Authenticator and the possibly truncated Freshness Value) consecutively to the buffer location directly behind the Authentic I-PDU. Thereafter, SecOC module triggers the transmission of the Secured I-PDU to the destination

47 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

If the PDU Router module notifies the SecOC module that the destination lower layer module has either confirmed the transmission of the Secured I-PDU or reported an error during transmission by calling SecOC\_[If|Tp]TxConfirmation, the SecOC module shall pass the received result of the respective Authentic I-PDU to the upper

For transmission of Authentic I-PDUs using bus interfaces that allow ad-hoc

Secured I-PDU if SecOC\_TxConfirmation is called for the Secured I-PDU.

For transmission of an Authentic I-PDU using bus interfaces that allow triggered transmission (e.g. FrIf), the upper layer is configured in such a way that it calls the PduR module like it normally does for a direct transmission. Thus, the upper layer module immediately provides access to the Authentic I-PDU by providing the

required buffer information through PduR\_<Up>Transmit. The PduR forwards this transmission request to the SecOC module by calling SecOC\_TriggerTransmit.

Note: Authentication for triggered transmission is only supported, if the upper layer initiates the transmission by explicitly calling PduR\_<Up>Transmit in before. Triggered transmission in mode

In turn, the SecOC module allocates sufficient buffer capacities to store the Authentic I-PDU, the Secured I-PDU and all intermediate data of the authentication process. The SecOC module copies the Authentic I-PDU into its own buffer and returns (see

The actual creation of the Secured I-PDU is processed during the subsequent call of the scheduled main function. This includes calculating the Authentication Information according to SWS\_SecOC\_00031 and adding the Authentication Information (i.e. the

Authenticator and the possibly truncated Freshness Value) consecutively to the buffer location directly behind the Authentic I-PDU. Thereafter, SecOC module triggers the transmission of the Secured I-PDU to the destination lower layer module

For transmission of Authentic I-PDUs using bus interfaces that allow triggered transmission (e.g. FrIf), the SecOC module shall calculate the Authenticator in the

For transmission of Authentic I-PDUs using bus interfaces that allow triggered transmission (e.g. FrIf), the SecOC module shall create the Secured I-PDU in the

In the following, the SecOC module serves as a data provider for the subsequent transmission request from the lower layer module. Thus, the SecOC module holds the complete Secured I-PDU and acts as the upper layer module. The upper layer

module does not expect any further call back that request the copying of the

scheduled main function according to the overall approach specified in

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

<span id="page-47-0"></span>⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

**7.4.2 Authentication during triggered transmission**

SWS\_SecOC\_00057, SWS\_SecOC\_00058, SWS\_SecOC\_00059).

by calling PduR\_SecOCTransmit at the PduR.

Authentic I-PDU to the lower layer module.

AlwaysTransmit shall not be used.

**[SWS\_SecOC\_00065]**⌈

SWS\_SecOC\_00031.

**[SWS\_SecOC\_00066]**⌈

scheduled main function.

communication (e.g. CanIf), the SecOC module shall free the buffer that contains the

48 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

For transmission of Authentic I-PDUs using bus interfaces that allow triggered

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

the role of the upper layer and copies the complete Secured I-PDU to the lower layer.

shall copy the Secured I-PDU to the lower layer destination module. ⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

available), the SecOC module shall return the call with E\_NOT\_OK. ⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

transmission (e.g. FrIf), the SecOC module shall indicate the transmission request for the complete Secured I-PDU by triggering PduR\_SecOCTransmit at the PduR. The PduR is responsible to further process the request and to notify the respective lower

The destination lower layer module calls PduR\_<Lo>TriggerTransmit when it is ready to transmit the Secured I-PDU. PduR forwards this request to the SecOC module and the SecOC module copies the complete Secured I-PDU to the lower

Note: The SecOc module must not forward the trigger transmit call to the upper layer but takes itself

When SecOC\_TriggerTransmit is called by the PduR module, the SecOC module

When SecOC\_TriggerTransmit is called by the PduR module and the SecOC module is not able to provide a Secured I-PDU to the lower layer (no Secured I-PDU

Finally, when the lower layer confirms the processing of the Secured I-PDU via PduR\_<Lo>TxConfirmation (the result can be positive, if the PDU was

at the PduR module so that the PduR module could forward the result via

successfully sent or negative if a transmission was not possible), the confirmation is forwarded to the SecOC module by calling SecOC\_TxConfirmation. In turn, the SecOC module passes the result of the transmission process of the Authentic I-PDU

<Up>\_TxConfirmation to the upper layer module which was the source of the

During triggered transmission, the update rates of the upper layer modules and the lower layer modules might be different. Thus, the lower layer module might request a new transmission of a Secured I-PDU while the upper layer has not updated the Authentic I-PDU. In this case, the SecOC module supports the repeated transmission

transmission has been confirmed by a means of SecOC\_TxConfirmation. In this

of the Authentic I-PDU by means of an updated Secure I-PDU. Thus, it has to preserve the Authentic I-PDU until the Secured I-PDU has been sent and its

case, the SecOC module treats the existing Authentic I-PDU as new and reauthenticates it during the subsequent call to the SecOC\_MainFunctionTx.

For transmission of Authentic I-PDUs using bus interfaces that allow triggered transmission (e.g. FrIf) and after having successfully sent the Secured I-PDU, the SecOC module shall free the buffer that contain Authentication Information and

**[SWS\_SecOC\_00067]**⌈

layer. Afterwards it returns.

**[SWS\_SecOC\_00068]**⌈

**[SWS\_SecOC\_00150]**⌈

**[SWS\_SecOC\_00069]**⌈

original I-PDU (see SWS\_SecOC\_00063).

layer module.

49 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

preserve the buffer that contain the Authentic I-PDU. The Authentic I-PDU shall be

authentication procedure with the subsequent call of the SecOC\_MainFunctionTx.

For transmission of an Authentic I-PDU using transport protocol transmission (e.g. CanTP, FrTp), the PDU Router module triggers the transmit operation of the SecOC

The actual creation of the Secured I-PDU is processed during the next following call

For transmission of Authentic I-PDUs using transport protocol, the SecOC module shall calculate the Authenticator in the scheduled main function according to the overall approach specified in SWS\_SecOC\_00031. In case SecOCPduType is configured to SECOC\_TPPDU the freshness value shall be retrieved as late as possible i.e. just in time when this part of the message will transmitted next to the

Note: The late freshness value retrieval is necessary to have an up-to-date value for the case that the

For transmission of Authentic I-PDUs using transport protocol, the SecOC module

Thereafter, SecOC module triggers the transmission of the Secured I-PDU to the destination lower layer module by calling PduR\_SecOCStartOfReception at the PduR. Thus, it notifies the lower level module about its transmission request for the

For transmission of Authentic I-PDUs using transport protocol, the SecOC module shall indicate the transmission request for the complete Secured I-PDU by triggering PduR\_SecOCTransmit at the PduR. The PduR is responsible to further process the

treated as if it has been set by the upper layer and thus shall undergo a new

**7.4.3 Authentication during transport protocol transmission**

module for an Authentic I-PDU. In this case, the SecOC module prepares the creation of a Secured I-PDU on basis of the Authentic I-PDU by allocation internal buffer capacities and by copying the Authentic I-PDU to a local buffer location.

of the scheduled main function. This includes calculating the Authentication Information according to SWS\_SecOC\_00031 and adding the Authentication Information (i.e. the Authenticator and the possibly truncated Freshness Value)

consecutively to the buffer location directly behind the Authentic I-PDU.

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

shall create the Secured I-PDU in the scheduled main function. ⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

request and to notify the respective lower layer module.

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

<span id="page-49-0"></span>⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

Afterwards it returns from SecOC\_[If|Tp]Transmit.

**[SWS\_SecOC\_00070]**⌈

TP transmission took a while

**[SWS\_SecOC\_00071]**⌈

Secured I-PDU.

**[SWS\_SecOC\_00072]**⌈

bus.

50 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

In the following, the SecOC module serves as a data provider for the subsequent transmission request from the lower layer module. Thus, the SecOC module holds

the complete Secured I-PDU and acts as the upper layer module. The upper layer

module does not expect any further call back that request the copying of the

SecOC\_CopyTxData to effectively transmit the Secured I-PDU to a lower layer module, the SecOC module copies the NPDUs for the Secured I-PDU to the lower

For transmission of Authentic I-PDUs using transport protocol, the SecOC module shall copy the NPDUs addressed by SecOC\_CopyTxData into the buffer of the

Finally, when the lower layer confirms the processing of the Secured I-PDU via PduR\_<Lo>TxConfirmation (the result can be positive, if the PDU was successfully sent or negative if a transmission was not possible), the result is forwarded to the SecOC module and the SecOC module in turn confirms the

processing of the Authentic I-PDU, so that the PduR module could forward the result

For transmission of Authentic I-PDUs using transport protocol and when the lower layer either confirms the transmission of the Secured I-PDU or signals an error during transmission by calling SecOC\_TpTxConfirmation, the SecOC module shall in

SECOC\_IFPDU or by PduR\_SecOCTpTxConfirmation in case SecOCPduType is

For transmission of Authentic I-PDUs using transport protocol, the SecOC module

If the upper layer module requests a cancelation of an ongoing transmission of the Authentic I-PDU by calling SecOC\_[If|Tp]CancelTransmit, the SecOC module shall immediately inform the lower layer transport protocol module to cancel the ongoing transmission of the Secured I-PDU, stop all internal actions related to the

PduR\_SecOCIfTxConfirmation in case SecOCPduType is configured to

When the PduR iteratively polls the SecOC module by means of

transport protocol module. After each copy process, it returns from

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

Authentic I-PDU to the lower layer module.

via <Up>\_TxConfirmation to the upper layer.

turn pass the received result of the Authentic I-PDU either by

shall free the buffer that contains the Secured I-PDU only, if SecOC\_TpTxConfirmation is called for the Secured I-PDU. ⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

<span id="page-50-0"></span>**7.4.4 Error handling and cancelation of transmission** 

layer transport protocol module.

**[SWS\_SecOC\_00073]**⌈

SecOC\_CopyTxData.

**[SWS\_SecOC\_00074]**⌈

configured to SECOC\_TPPDU.

**[SWS\_SecOC\_00075]**⌈

**[SWS\_SecOC\_00076]**⌈

⌋ (SRS\_SecOC\_00021)

Authentic I-PDU, and free all related buffers.

51 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

If the lower layer transport protocol module reports an error during transmission of a Secured I-PDU using the return value E\_NOT\_OK, the SecOC module shall not perform any error handling other than skipping the confirmation of the transmission

request for the corresponding Authentic I-PDU to the upper layer module.

If the CSM module reports an error during authentication of an Authentic I-PDU (authentication attempt returns E\_NOT\_OK), the SecOC module shall not provide a

authentication with the next call of the scheduled main function until the number of additional authentication attempts for that Authentic I-PDU has reached its limits.

SecOCAuthenticationBuildAttempts that defines the maximum number of freshness values provided by the freshness manager, the SecOC module shall remove the

If the SecOC module is not able to serve any upper layer or lower layer request during transmission of an Authentic I-PDU due to an arbitrary internal error, it shall

If the upper layer module requests a cancelation of an ongoing reception of the Authentic I-PDU by calling SecOC\_CancelReceive, the SecOC module shall immediately inform the lower layer transport protocol module to cancel the ongoing reception of the Secured I-PDU, stop all internal actions related to the Authentic I-

Authentic I-PDU by calling SecOC\_ChangeParameter, the SecOC module shall

If the upper layer module requests a change of parameters of the

immediately inform the lower layer transport protocol module.

Secured I-PDU to the lower layer. It shall keep that Authentic I-PDU (if not overwritten by an incoming Authentic I-PDU of the same type) to start the

If the number of attempts for an Authentic I-PDU has reached the limit

**[SWS\_SecOC\_00077]**⌈

⌋ (SRS\_BSW\_00385)

**[SWS\_SecOC\_00151]**⌈

**[SWS\_SecOC\_00155]**⌈

⌋ (SRS\_BSW\_00385)

**[SWS\_SecOC\_00108]**⌈

⌋ (SRS\_BSW\_00385)

[**SWS\_SecOC\_00217**]⌈

⌋ (SRS\_SecOC\_00021)

[**SWS\_SecOC\_00218**]⌈

<span id="page-51-0"></span>⌋ (SRS\_SecOC\_00021)

return this request with E\_NOT\_OK.

PDU, and free all related buffers.

**7.5 Verification of incoming PDUs**

⌋ (SRS\_SecOC\_00021, SRS\_BSW\_00385)

Authentic I-PDU from its internal buffer and shall report SECOC\_E\_CRYPTO\_FAILURE to the DET module.

52 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

The term verification describes the process of comparing the Authentication Information contained in a Secured I-PDU with the Authentication Information

calculated on basis of the local Data Identifier, the local Freshness Value and the

The process of verifying incoming Secured I-PDUs is described in general terms in

requirements arising from the integration with the PduR module considering different bus interfaces and transport protocols. The overall interaction with the PduR module and the verification of Secured I-PDUs is organized as described in the following

1. For each indication of an incoming Secured I-PDU from a lower layer bus interface or transport protocol module, the SecOC module takes the role of an upper layer

scheduled call of its main function, the SecOC module verifies the contents of the

4. If the verification fails and the parameter SecOcIgnoreVerificationResult is

SecOcIgnoreVerificationResult is configured to TRUE, the SecOC module

communication module and thus serves all lower layer requests that are necessary to

Section [7.1.3.](#page-38-0) This section refines the general description with respect to

2. The SecOC module copies the Secured I-PDU into its own memory.

configured to FALSE, the SecOC module drops the Secured I-PDU. 5. If the verification succeeds or the verification fails and the parameter

6. The SecOC reports the verification results according to SWS\_SecOC\_00048.

Thus, SecOC decouples the interaction between upper layer modules and lower layer modules. The SecOC module manages the interaction with lower layer module until it has copied the complete Secured I-PDU into its own buffer. It does so without affecting the upper layer module. Thereafter, it verifies the contents of the Secured I-PDU and, dependent on the verification results, initiates the transmission of the

Any reception process initiated from the lower layer communication module shall overwrite the buffer that contains the Secured I-PDU without affecting the buffer of

Thus, lower layer updates of Secured I-PDUs could be processed without affecting ongoing deliveries of an Authentic I-PDU to the upper layer communication modules.

SecOC shall provide separate buffers for the incoming Authentic I-PDU, Cryptographic I-

takes the role of a lower layer communication module and calls PduR\_SecOC[If|Tp]RxIndication for the Authentic I-PDU.

Secured I-PDU according to SWS\_SecOC\_00040.

Authentic I-PDU to the upper layer communication module.

**[SWS\_SecOC\_00111]**⌈

⌋ (SRS\_BSW\_00426)

**[SWS\_SecOC\_00204]**⌈

⌋(SRS\_SecOC\_00026)

**[SWS\_SecOC\_00205]**⌈

the respective Authentic I-PDU.

PDU and the resulting Secured I-PDU.

3. Thereafter, when the complete Secured I-PDU is available and during the next

Authentic I-PDU contained in the Secured I-PDU.

receive the complete Secured I-PDU.

scheme:

53 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

For each Secured I-PDU SecOC shall buffer only the last Authentic I-PDU and

PDU, the previous I-PDU is overwritten.

dependent on the underlying bus system.

respective Authentic I-PDU and Cryptographic I-PDU.

⌋(SRS\_SecOC\_00026)

**[SWS\_SecOC\_00206]**⌈

⌋(SRS\_SecOC\_00026)

**[SWS\_SecOC\_00207]**⌈

<span id="page-53-0"></span>⌋(SRS\_SecOC\_00026)

**[SWS\_SecOC\_00078]**⌈

SecOC\_RxIndication.

**[SWS\_SecOC\_00079]**⌈

the scheduled main function.

buffer.

Cryptographic I-PDU it has received. If a buffer has already been filled with a previous I-

Note: An Authentic I-PDU and its corresponding Cryptographic I-PDU must be received in direct succession but their order does not matter. This can be realized for example via priority handling

SecOC shall construct and the Secured I-PDU immediately after it has received both the

If the subsequent verification of the resulting Secured I-PDU is successful, then SecOC

When a Secured I-PDU is received by means of a lower layer bus interface (e.g. CanIf, FrIf), the PduR module calls SecOC\_RxIndication to inform the SecOC

SecOC\_RxIndication, the SecOC module copies the Authentic I-PDU to its own

During reception of a Secured I-PDU that is received by means of a lower layer bus interface and when SecOC\_RxIndication has been called, the SecOC module shall copy the complete Secured I-PDU into its own buffer. Afterwards it returns from

Thereafter, the actual verification of an incoming Secured I-PDU is initiated during the next call of the scheduled main function. The SecOC module extracts the

Authentic I-PDU, the Authentication Information from the Secured I-PDU. The SecOC module verifies the authenticity and freshness of the Authentic I-PDU according to SecOC\_SWS\_0040. If the verification is successful, the SecOC indicates the reception of the Authentic I-PDU by calling PduR\_SecOC[If|Tp]RxIndication for the Authentic I-PDU. If the verification fails, the SecOC drops the PDU and does

shall clear the buffers of both the Authentic and Cryptographic I-PDU.

**7.5.1 Verification during bus interface reception**

module for each incoming Secured I-PDU. During the processing of

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

not call PduR\_SecOC[If|Tp]RxIndication.

54 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

During reception of a Secured I-PDU that is received by means of a lower layer bus interface, the SecOC module shall verify the Authenticator according to the overall approach specified in SWS\_SecOC\_00040. The verification shall be processed in

During reception of a Secured I-PDU that is received by means of a lower layer bus interface and if the verification eventually succeeds, the SecOC module shall call PduR\_SecOC[If|Tp]RxIndication referencing the Authentic I-PDU that is

During reception of a Secured I-PDU that is received by means of a lower layer bus interface and if the verification fails and the SecOcIgnoreVerificationResult is

Note: if the verification eventually fails, the SecOC module does not call PduR\_SecOC[If|Tp]RxIndicationfor the Authentic I-PDU that is contained in the Secured I-

PduR\_SecOC[If|Tp]RxIndication referencing the Authentic I-PDU that is

When a Secured I-PDU is received by means of a lower layer transport protocol interface (e.g. CanTp, FrTp), the PduR module calls SecOC\_StartOfReception to notify the SecOC module that the reception process of the respective Secured I-PDU

During reception of a Secured I-PDU that is received by means of a lower layer transport protocol interface and when SecOC\_StartOfReception is called, the

PduR\_SecOCStartOfReception in case SecOCPduType is configured to

module shall provide buffer capacities to store the complete Secured I-PDU. Further

Note: In case the upper layer does not accept the reception, SecOC should not accept the reception

When the lower layer iteratively indicates the reception of the individual NPDUs that constitute the Secured I-PDU (i.e. when SecOC\_CopyRxData is called), the SecOC

During reception of a Secured I-PDU that is received by means of a lower layer transport protocol interface and when SecOC\_CopyRxData is called, the SecOC module shall copy the NPDUs addressed by SecOC\_CopyRxData into its own

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

**7.5.2 Verification during transport protocol reception**

it shall forward the SecOC\_StartOfReception call by calling

module copies the NPDUs to its own buffer.

buffers. Finally, it returns from SecOC\_CopyRxData.

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

configured to TRUE, the SecOC module shall call

**[SWS\_SecOC\_00080]**⌈

**[SWS\_SecOC\_00081]**⌈

<span id="page-54-0"></span>PDU.

will start.

SecOC

as well.

SECOC\_TPPDU.

**[SWS\_SecOC\_00082]**⌈

**[SWS\_SecOC\_00083]**⌈

contained in the Secured I-PDU.

contained in the Secured I-PDU.

55 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

⌋ (SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

transport protocol interface and when the verification fails and the

next scheduled call of its main function.

**[SWS\_SecOC\_00084]**⌈

**[SWS\_SecOC\_00085]**⌈

**[SWS\_SecOC\_00086]**⌈

configured to SECOC\_IFPDU.

contained in the Secured I-PDU.

contained in the Secured I-PDU.

**[SWS\_SecOC\_00088]**⌈

shall call

contained in the

process described in Section [7.1.3.](#page-38-0)

processing.

Finally, when the lower layer confirms the complete reception of the Secured I-PDU via SecOC\_TpRxIndication and thus the complete Secured I-PDU is available in the buffer of the SecOC module for further processing, the SecOC module starts the verification of the Authentication Information according to Section [7.1.3](#page-38-0) during its

During reception of a Secured I-PDU that is received by means of a lower layer transport protocol interface and when SecOC\_TpRxIndication is called, the SecOC module shall returns SecOC\_TpRxIndication without any further

During reception of a Secured I-PDU that is received by means of a lower layer transport protocol interface and when SecOC\_TpRxIndication has been called, the SecOC module shall verify the contents of the Secured I-PDU according to the

During reception of a Secured I-PDU that is received by means of a lower layer transport protocol interface and when the verification eventually succeeds, the SecOC module shall call PduR\_SecOCIfRxIndication with references to the Authentic I-PDU contained in the Secured I-PDU in case SecOCPduType is

In case SecOCPduType is configured to SECOC\_TPPDU SecOC shall forward in advance all data to the upper layer by first calling PduR\_SecOCTpCopyRxData and afterwards PduR\_SecOCTpRxIndication with references to the Authentic I-PDU

During reception of a Secured I-PDU that is received by means of a lower layer

PduR\_SecOC[If|Tp]RxIndication with references to the Authentic I-PDU

In case SecOCPduType is configured to SECOC\_TPPDU SecOC shall forward in advance all data to the upper layer by first calling PduR\_SecOCTpCopyRxData and afterwards PduR\_SecOCTpRxIndication with references to the Authentic I-PDU

Secured I-PDU in case SecOCPduType is configured to SECOC\_IFPDU.

⌋(SRS\_SecOC\_00010, SRS\_SecOC\_00012, SRS\_SecOC\_00013)

SecOcIgnoreVerificationResult is configured to TRUE, the SecOC module

56 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

[**SWS\_SecOC\_00213**]⌈

⌋ (SRS\_BSW\_00385)

**[SWS\_SecOC\_00087]**⌈

[**SWS\_SecOC\_00214**]⌈

[**SWS\_SecOC\_00215**]⌈

[**SWS\_SecOC\_00216**]⌈

**[SWS\_SecOC\_00265]**⌈

⌋ (SRS\_BSW\_00385)

PDU Header without Authentication.

PduR\_SecOCTpRxIndication).

layer.

SecOC\_StartOfReception.

⌋ (SRS\_SecOC\_00021, SRS\_SecOC\_00022)

⌋ (SRS\_SecOC\_00021, SRS\_SecOC\_00022)

subsequent call of SecOC\_StartOfReception. ⌋ (SRS\_SecOC\_00021, SRS\_SecOC\_00022)

<span id="page-56-0"></span>⌋ (SRS\_SecOC\_00021, SRS\_SecOC\_00022)

PDU with the same Pdu Identifier has been initiated via

In case the SecOC frees buffers related to a Secured I-PDU (see

SecOC shall cancel the reception in the upper layer (negative

SWS\_SecOC\_00087) and SecOCPduType is configured to SECOC\_TPPDU the

The SecOC module shall free all buffer related to a Secured I-PDU either if

2. the verification of a Secured I-PDU eventually failed,

1. it has passed the respective authenticated I-PDU to the PduR via

In case the SecOCReceptionOverflowStrategy is set to REPLACE, the SecOC module shall free all buffer related to a Secured I-PDU if the reception of a Secured I-

In case the SecOCReceptionOverflowStrategy is set to REJECT and SecOC is currently busy with the same Secured I-PDU, the SecOC module shall reject any

In case the SecOCReceptionOverflowStrategy is set to QUEUE and SecOC is currently busy with the same Secured I-PDU, the SecOC module shall additionally receive the Secured I-PDU and queue them for a subsequent processing after the currently processed Secured I-PDU is finalized. In case the limit which is given by SecOCReceptionQueueSize is reach any further reception shall be rejected.

**7.5.3 Skipping Authentication for Secured I-PDUs at SecOC**

PduR\_SecOCIfRxIndication or PduR\_SecOCTpRxIndication,

3. the transmission of a Secured I-PDU has been canceled by the upper or lower

57 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

For a Rx Secured I-PDU with SecOCSecuredRxPduVerification=false, the SecOC module shall extract the Authentic I-PDU using the length specified by the Secured I-

**7.5.4 Error handling and discarding of reception**

else than E\_OK during reception of a Secured I-PDU using

If the lower layer transport protocol module reports an error by returning something

SecOC\_TpRxIndication, the SecOC module shall drop the Secured I-PDU and

If the CSM module reports an error during verification (verification attempt returns E\_NOT\_OK) of a Secured I-PDU, the SecOC module shall not provide the Authentic I-PDU. It shall keep the Secured I-PDU (if not overwritten by an incoming Secured I-PDU of the same type) and start the verification with the next call of the scheduled

If SecOC has received both an Authentic I-PDU and a Cryptographic PDU and the verification of the resulting Secured I-PDU fails, both the Authentic and Cryptographic I-PDU shall remain buffered and verification shall be reattempted each time new data

Note: This and the above requirement ensure that even if either an Authentic I-PDU or a Cryptographic I-PDU is lost in transit, SecOC will still function as expected as soon as an Authentic I-

If the SecOC module is not able to serve any upper layer or lower layer request during reception of A Secured I-PDU due to an arbitrary internal error, it shall return

For a Rx Secured I-PDU with SecOCAuthPduHeaderLength > 0 and the length of Authentic I-PDU in the Header is longer than configured length (in case of dynamic

maximum data length) of the Authentic I-PDU, the SecOC module shall discard the I-PDU. In such case with SecOC\_StartOfReception, BUFREQ\_E\_NOT\_OK shall be

length IPdus (containing a dynamical length signal), this value indicates the

PDU and its corresponding Cryptographic I-PDU are received in direct succession.

<span id="page-57-0"></span>**[SWS\_SecOC\_00089]**⌈

⌋ (SRS\_BSW\_00385)

**[SWS\_SecOC\_00121]**⌈

**[SWS\_SecOC\_00208]**⌈

for any of them is received.

⌋(SRS\_SecOC\_00026)

**[SWS\_SecOC\_00109]**⌈

⌋ (SRS\_BSW\_00385)

**[SWS\_SecOC\_00263]**⌈

⌋ (SRS\_BSW\_00385)

**[SWS\_SecOC\_00264]**⌈

this request with E\_NOT\_OK.

returned (see [SWS\_COMTYPE\_00012]).

Note: SecOC\_RxIndication has no return value.

of bytes in the Secured I-PDU shall be discarded.

main function.

free all corresponding buffers.

⌋ (SRS\_SecOC\_00022, SRS\_BSW\_00385)

58 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

For a Rx Secured I-PDU with SecOCAuthPduHeaderLength > 0, the SecOC module shall process Secured I-PDU Header, Authentic I-PDU (with the length specified by the Header), Freshness Value and Authenticator of the Rx Secured I-PDU. The rest

The SecOC module supports authentication and verification for I-PDUs that are routed from one source bus to one or more destination busses. This allows for the realization of re-authentication gateways that can be used to realize networks with different security zones or properties. The actions necessary to support the required gateway functionality can be simply derived from the authentication and verification scenarios in Sections [7.4](#page-43-1) and [7.5.](#page-51-0) Each authentication or verification process for a

 re-authentication gateways, i.e. the verification of incoming I-PDUs in combination of their immediate re-authentication, when the I-PDU is routed to another lower layer

given I-PDU need to be configured separately. This functionality includes:

*Type or error Related error code Value [hex]*

Crypto service failed SECOC\_E\_CRYPTO\_FAILURE 0x04

<span id="page-58-3"></span>⌋ (SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00386)

SECOC\_E\_PARAM\_POINTER 0x01

SECOC\_E\_UNINIT 0x02

SECOC\_E\_INVALID\_PDU\_SDU\_ID 0x03

SECCOC\_E\_INIT\_FAILED 0x07

<span id="page-58-0"></span>⌋ (SRS\_BSW\_00385)

module.

⌈

⌈

<span id="page-58-2"></span><span id="page-58-1"></span>**7.7 Error Classification**

An API service was called with a NULL

API service used without module initialization

Invalid I-PDU identifier

initialization of SecOC failed

**7.7.2 Runtime Errors**

**[SWS\_SecOC\_00114]** Runtime Error Types

pointer

**7.7.1 Development Errors**

**7.6 Gateway functionality**

 authentication of outgoing I-PDUs, verification of incoming I-PDUs,

Note: "Gatewaying-on-the-fly" is not supported by SecOC

**[SWS\_SecOC\_00101]** Development Error Types

59 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Type or error Related error code Value [hex]*

<span id="page-59-0"></span>⌋ (SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00386)

SECOC\_E\_FRESHNESS\_FAILURE 0x08

NO freshness value available from the Freshness Manager

**7.7.3 Transient Faults**

**7.7.4 Production Errors**

**7.7.5 Extended Production Errors**

The detection of development errors is configurable (see Section 10.2,

The SecOC module checks the initialization state when one of its API functions is called, and reports the DET error SECOC\_E\_UNINIT in case an API call other than SecOC\_Init or SecOC\_GetVersionInfo occurs. If the initialization of the SecOC failed, the SecOC module reports the DET error SECCOC\_E\_INIT\_FAILED. Besides this, the SecOC module performs parameter checks for all called APIs. It reports the DET error SECOC\_E\_PARAM\_POINTER when a call provides a NULL pointer and SECOC\_E\_INVALID\_PDU\_SDU\_ID when a check of a I-PDU ID fails. It reports

SECOC\_E\_CRYPTO\_FAILURE when the use of CSM function finally lead to a situation

If DET reporting is enabled via SecOCDevErrorDetect and if the SecOC module

⌋ (SRS\_BSW\_00337, SRS\_BSW\_00350, SRS\_BSW\_00385, SRS\_BSW\_00450)

If DET reporting is enabled via SecOCDevErrorDetect, the SecOC module shall check the I-PDU Id parameters of its API functions against its configuration and shall

has not been initialized, all functions except SecOC\_Init and

SecOC\_GetVersionInfo shall report the error SECOC\_E\_UNINIT.

<span id="page-59-3"></span>There are no extended production errors.

<span id="page-59-1"></span>There are no transient faults.

<span id="page-59-2"></span>There are no production errors.

**7.8 Error detection**

<span id="page-59-4"></span>SecOcDevErrorDetect).

**7.9 Error notification**

that PDUs can't be authenticated or.

**[SWS\_SecOC\_00102]**⌈

**[SWS\_SecOC\_00164]**⌈

60 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

report the DET error SECOC\_E\_INVALID\_PDU\_SDU\_ID when an unknown I-PDU Id

If DET reporting is enabled via SecOCDevErrorDetect, the SecOC module shall report the DET error SECOC\_E\_CRYPTO\_FAILURE when it is finally not able to get

SECOC\_E\_RE\_FRESHNESS\_FAILURE when it is finally not able to get the required

**[SWS\_SecOC\_00311]** ⌈If the parameter SecOCSecuredTxPduOffset or SecOCSecuredRxPduOffset is available, the applied Security Profile shall only

**[SWS\_SecOC\_00312]** ⌈If the parameter SecOCSecuredTxPduLength or SecOCSecuredRxPduLength is available, the applied Security Profile shall only

**[SWS\_SecOC\_00313]** ⌈If the sum of configured value of SecOCSecuredTxPduLength and SecOCSecuredTxPduOffset is longer than the PduInfoPtr->SduLength provided to SecOC\_IfTransmit or SecOC\_TpTransmit, this

**[SWS\_SecOC\_00314]** ⌈If the sum of configured value of SecOCSecuredRxPduLength and SecOCSecuredRxPduOffset are longer than the

freshness services for authentication/verification from the Freshness Manager.

the required security services for authentication/verification from the CSM.

⌋ (SRS\_BSW\_00337, SRS\_BSW\_00350, SRS\_BSW\_00385)

⌋ (SRS\_BSW\_00337, SRS\_BSW\_00350, SRS\_BSW\_00385)

The SecOC module shall report the DET error

⌋ (SRS\_SecOC\_00022, SRS\_SecOC\_00029)

**7.10.1 Secured area within a Pdu**

consider the bytes starting with the configured offset.⌋ ()

Pdu shall be discarded and E\_NOT\_OK shall be returned. ⌋ ()

received Pdu length itself, this Pdu shall be discarded. ⌋ ()

<span id="page-60-2"></span>**7.10.2 Overview of security profiles** 

is referenced by the call.

**[SWS\_SecOC\_00166]**⌈

**[SWS\_SecOC\_00251]**⌈

<span id="page-60-1"></span><span id="page-60-0"></span>**7.10 Security Profiles**

consider the configured length. ⌋ ()

61 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

The specification of the module Secure Onboard Communication allows different configurations for which cryptographic algorithms and modes to use for the MAC calculation and how the truncation of the MAC and freshness value (if applicable) shall be done. The security profiles provide a consistent set of values for a subset of

configuration parameters that are relevant for the configuration of Secure Onboard

Each Security Profile shall provide the configuration values for the authentication algorithm (parameter authAlgorithm), length of freshness Value, if applicable (parameter SecOCFreshnessValueLength), length of truncated Freshness Value

(parameter SecOCFreshnessValueTxLength), length of truncated MAC (parameter SecOCAuthInfoTxLength), and a description of the profile.

A security profile shall be defined by the following mandatory parameters in the

Using the CMAC algorithm based on AES-128 according to NIST SP 800-38B to calculate the MAC, use the eight least significant bit of the freshness value as truncated freshness value and use the 24 most significant bits of the MAC as

*Parameter Configuration value* Algorithm CMAC/AES-128

Communication.

**[SWS\_SecOC\_00190]**⌈

⌋(SRS\_SecOC\_00003)

**[SWS\_SecOC\_00191]**⌈

<span id="page-61-0"></span>⌋(SRS\_SecOC\_00003)

**[SWS\_SecOC\_00192]**⌈

⌋(SRS\_SecOC\_00003)

Length of Freshness Value (parameter SecOCFreshnessValueLength)

SecOCFreshnessValueTxLength

length of truncated MAC (parameter

<span id="page-61-1"></span>SecOCAuthInfoTxLength)

**[SWS\_SecOC\_00193]**⌈

⌋(SRS\_SecOC\_00003)

length of truncated Freshness Value (parameter

significant bits of the MAC as truncated MAC.

There is no restriction to a special bus.

**7.10.4 SecOC Profile 2 (or 24Bit-CMAC-No-FV)**

truncated MAC.

+ authAlgorithm :String [0..1]

+ authInfoTxLength :PositiveInteger + freshnessValueLength :PositiveInteger + freshnessValueTxLength :PositiveInteger

**7.10.3 SecOC Profile 1 (or 24Bit-CMAC-8Bit-FV)**

System Template:

62 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Using the CMAC algorithm based on AES-128 according to NIST SP 800-38B to calculate the MAC, don't use any freshness value at all and use the 24 most

The profile shall only be used if no synchronized freshness value is established.

AUTOSAR CP Release 4.3.1

Not Specified

8 bits

24 bits

0

0 bits

24 bits

64 bits

4 bits

28 bits

*Parameter Configuration value* Algorithm CMAC/AES-128

This profile depicts one configuration and usage of the JasPar counter base FV with

It uses the CMAC algorithm based on AES-128 according to NIST SP 800-38B Appendix-A to calculate the MAC. Use the 4 least significant bits of the freshness value as truncated freshness value, and use the 28 most significant bits of the MAC

Freshness Value provided to SecOC shall be constructed as described in the

*Parameter Configuration value* Algorithm CMAC/AES-128

Length of Freshness Value (parameter SecOCFreshnessValueLength)SecOC

SecOCFreshnessValueTxLength

length of truncated MAC (parameter

Master-Slave Synchronization method.

Length of Freshness Value (parameter SecOCFreshnessValueLength)

SecOCFreshnessValueTxLength

length of truncated MAC (parameter

<span id="page-62-1"></span>SecOCAuthInfoTxLength)

length of truncated Freshness Value (parameter

<span id="page-62-0"></span>SecOCAuthInfoTxLength)

**[SWS\_SecOC\_00194]**⌈

as truncated MAC.

⌋(SRS\_SecOC\_00003)

length of truncated Freshness Value (parameter

**7.10.5 SecOC Profile 3 (or JASPAR)**

[UC\_SecOC\_00202]. The profile shall be used for CAN.

63 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

The content of the configuration data structure is

implementation specific.

<span id="page-63-0"></span>**8 API specification**

In this chapter, all types included from the following files are listed:

<span id="page-63-1"></span>**8.1 Imported types** 

**[SWS\_SecOC\_00103]** ⌈

⌋ (SRS\_BSW\_00301)

<span id="page-63-3"></span><span id="page-63-2"></span>**8.2 Type definitions**

**[SWS\_SecOC\_00104]** ⌈

**[SWS\_SecOC\_00162]** ⌈

<span id="page-63-5"></span>⌋ (SRS\_SecOC\_00005)

<span id="page-63-6"></span>**8.3 Function definitions**

**8.3.1 SecOC\_Init**

**[SWS\_SecOC\_00106]** ⌈

*Type:* Structure

*Module Imported Type* ComStack\_Types BufReq\_ReturnType

Std\_Types Std\_ReturnType

**8.2.1 SecOC\_ConfigType**

*Name:* SecOC\_ConfigType

*Range:* implementation

**8.2.2 SecOC\_StateType**

*Name:* SecOC\_StateType *Type:* Enumeration

*Description:* States of the SecOC module

specific

<span id="page-63-4"></span>⌋ (SRS\_SecOC\_00001, SRS\_SecOC\_00003)

*Description:* Configuration data structure of SecOC module

*Range:* SECOC\_UNINIT -- SecOC module is not initialized

SECOC\_INIT -- SecOC module is initialized

PduIdType PduInfoType PduLengthType RetryInfoType TPParameterType

Std\_VersionInfoType

64 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Service name:* SecOC\_Init

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Syntax:* void SecOC\_Init(

)

None

SecOC\_INIT.

<span id="page-64-0"></span>SRS\_BSW\_00414, , SRS\_SecOC\_00006)

**8.3.2 SecOC\_DeInit**

*Service name:* SecOC\_DeInit

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void SecOC\_DeInit(

None

called.

<span id="page-64-1"></span>⌋ (SRS\_BSW\_00323, SRS\_SecOC\_00006)

**8.3.3 SecOC\_GetVersionInfo**

*Service name:* SecOC\_GetVersionInfo

)

*Syntax:* void SecOC\_GetVersionInfo(

)

void

**[SWS\_SecOC\_00161]** ⌈

*Service ID[hex]:* 0x05

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

**[SWS\_SecOC\_00157]**⌈

**[SWS\_SecOC\_00107]** ⌈

buffers of the SecOC I-PDUs.

*Parameters (inout):*

const SecOC\_ConfigType\* config

*Description:* Initializes the the SecOC module. Successful initialization leads to state

⌋ (SRS\_BSW\_00101, SRS\_BSW\_00323, SRS\_BSW\_00358, SRS\_BSW\_00359,

*Description:* This service stops the secure onboard communication. All buffered I-PDU are

⌋ (SRS\_BSW\_00323, SRS\_BSW\_00359, SRS\_SecOC\_00006, SRS\_SecOC\_00020)

Within SecOC\_DeInit the module shall clear all internal global variables and the

initialized state (SecOC\_UNINIT).

removed and have to be obtained again, if needed, after SecOC\_Init has been

By a call to SecOC\_DeInit the AUTOSAR SecOC module is put into a not

*Parameters (in):* config Pointer to a selected configuration structure

65 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Std\_VersionInfoType\* versioninfo

*Service ID[hex]:* 0x02

*Return value:* None

**[SWS\_SecOC\_00112]** ⌈

*Service ID[hex]:* 0x49

*Parameters (out):* None

**[SWS\_SecOC\_91008]** ⌈

*Service ID[hex]:* 0x49

*Parameters (inout):*

*Sync/Async:* Synchronous

*Parameters (inout):*

*Sync/Async:* Synchronous

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

None

<span id="page-65-0"></span>SRS\_BSW\_00003, SRS\_BSW\_00402)

**8.3.4 SecOC\_IfTransmit**

*Service name:* SecOC\_IfTransmit

)

None

*Description:* Requests transmission of a PDU.

*Syntax:* Std\_ReturnType SecOC\_TpTransmit(

PduIdType TxPduId,

*Parameters (in):* TxPduId Identifier of the PDU to be transmitted

const PduInfoType\* PduInfoPtr

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

<span id="page-65-1"></span>For detailed description, see Section [7.4.](#page-43-1)

**8.3.5 SecOC\_TpTransmit**

*Service name:* SecOC\_TpTransmit

)

None

*Description:* Returns the version information of this module.

*Syntax:* Std\_ReturnType SecOC\_IfTransmit(

PduIdType TxPduId,

*Parameters (in):* TxPduId Identifier of the PDU to be transmitted

const PduInfoType\* PduInfoPtr

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

*Return value:* Std\_ReturnType E\_OK: Transmit request has been accepted.

⌋ (SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_BSW\_00369, SRS\_BSW\_00449)

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

⌋ (SRS\_BSW\_00323, SRS\_BSW\_00359, SRS\_BSW\_00407, SRS\_BSW\_00369,

66 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

*Parameters (out):* None

**[SWS\_SecOC\_91010]** ⌈

*Service ID[hex]:* 0x4c

*Parameters (out):* None

**[SWS\_SecOC\_00113]** ⌈

*Service ID[hex]:* 0x4a

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous

*Parameters (inout):*

*Return value:*

<span id="page-66-1"></span>⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Return value:* Std\_ReturnType E\_OK: Transmit request has been accepted.

⌋ (SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_BSW\_00369, SRS\_BSW\_00449)

*Description:* Requests transmission of a PDU.

<span id="page-66-0"></span>For detailed description, see Section [7.4.](#page-43-1)

**8.3.6 SecOC\_CancelReceive**

*Service name:* SecOC\_CancelReceive

)

None

protocol module.

**8.3.7 SecOC\_IfCancelTransmit**

*Syntax:* Std\_ReturnType SecOC\_IfCancelTransmit( PduIdType TxPduId

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in):* TxPduId Identification of the PDU to be cancelled.

module.

*Service name:* SecOC\_IfCancelTransmit

None

)

*Syntax:* Std\_ReturnType SecOC\_CancelReceive( PduIdType RxPduId

*Parameters (in):* RxPduId Identification of the PDU to be cancelled.

Std\_ReturnType E\_OK: Cancellation was executed successfully by the

E\_NOT\_OK: Cancellation was rejected by the destination

destination module.

*Description:* Requests cancellation of an ongoing reception of a PDU in a lower layer transport

module.

67 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

destination module.

Std\_ReturnType E\_OK: Cancellation was executed successfully by the

E\_NOT\_OK: Cancellation was rejected by the destination

*Description:* Requests cancellation of an ongoing transmission of a PDU in a lower layer

<span id="page-67-0"></span>⌋ (SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_BSW\_00449, SRS\_SecOC\_00012)

communication module.

*Syntax:* Std\_ReturnType SecOC\_TpCancelTransmit( PduIdType TxPduId

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in):* TxPduId Identification of the PDU to be cancelled.

module.

TPParameterType parameter,

communication module.

*Syntax:* Std\_ReturnType SecOC\_ChangeParameter( PduIdType id,

uint16 value

**8.3.9 SecOC\_ChangeParameter**

*Service name:* SecOC\_ChangeParameter

)

None

Std\_ReturnType E\_OK: Cancellation was executed successfully by the

E\_NOT\_OK: Cancellation was rejected by the destination

id Identification of the PDU which the parameter change shall affect.

E\_NOT\_OK: The parameter change was rejected.

destination module.

*Description:* Requests cancellation of an ongoing transmission of a PDU in a lower layer

<span id="page-67-1"></span>⌋ (SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_BSW\_00449, SRS\_SecOC\_00012)

**8.3.8 SecOC\_TpCancelTransmit**

*Service name:* SecOC\_TpCancelTransmit

None

)

**[SWS\_SecOC\_91009]** ⌈

*Service ID[hex]:* 0x4a

*Parameters (out):* None

**[SWS\_SecOC\_91011]** ⌈

*Service ID[hex]:* 0x4b

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous

68 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

parameter ID of the parameter that shall be changed.

value The new value of the parameter.

*Return value:* Std\_ReturnType E\_OK: The parameter was changed successfully.

*Description:* Request to change a specific transport protocol parameter (e.g. block size).

**8.3.10 SecOC\_AssociateKey**

)

None

**Tags:**

)

None

**Tags:**

*Service name:* SecOC\_AssociateKey (obsolete)

*Syntax:* Std\_ReturnType SecOC\_AssociateKey( uint16 keyID,

*Parameters (in):* keyID Identifier of a local key slot

*Return value:* Std\_ReturnType E\_OK: request successful

SecOCKeyID).

**8.3.11 SecOC\_FreshnessValueRead**

*Service name:* SecOC\_FreshnessValueRead (obsolete)

FreshnessValueIDs

SecOC module.

**8.3.12 SecOC\_FreshnessValueWrite**

*Service name:* SecOC\_FreshnessValueWrite (obsolete)

*Syntax:* Std\_ReturnType SecOC\_FreshnessValueWrite(

atp.Status=obsolete

*Syntax:* Std\_ReturnType SecOC\_FreshnessValueRead(

uint16 freshnessValueID, uint64\* counterValue

*Reentrancy:* Non Reentrant for the same FreshnessValueID. Reentrant for different

*Description:* This service is used to read a specific Freshness Value value residing in the

<span id="page-68-2"></span>⌋ (SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_BSW\_00449, SRS\_SecOC\_00002)

*Parameters (in):* freshnessValueID Identifier of a specific Freshness Value

*Parameters (out):* counterValue Holds the current value of the counter

*Return value:* Std\_ReturnType E\_OK: request successful

atp.Status=obsolete

const SecOC\_KeyType\* keyPtr

keyPtr This element points to the key data or a key handle

E\_NOT\_OK: request failed

*Description:* Service associates a given key value to a given key id (see also parameter

<span id="page-68-1"></span>⌋ (SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_BSW\_00449, SRS\_SecOC\_00003)

<span id="page-68-0"></span>**[SWS\_SecOC\_00116]** ⌈

*Service ID[hex]:* 0x07

*Parameters (out):* None

**[SWS\_SecOC\_00117]** ⌈

*Service ID[hex]:* 0x08

**[SWS\_SecOC\_00118]** ⌈

*Parameters (inout):*

*Sync/Async:* Synchronous

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

69 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

E\_NOT\_OK: request failed

uint16 freshnessValueID, uint64 counterValue

*Reentrancy:* Non Reentrant for the same FreshnessValueID. Reentrant for different

counterValue Holds the counter value to be written

*Description:* This service is used to write a specific Freshness Value residing in the SecOC

<span id="page-69-0"></span>⌋ (SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_BSW\_00449, SRS\_SecOC\_00002)

This chapter defines all external interfaces that are required to fulfil an optional

uint8 numberOfMessagesToOverride

*Reentrancy:* Non Reentrant for the same FreshnessValueID. Reentrant for different

*Syntax:* Std\_ReturnType SecOC\_VerifyStatusOverride( uint16 freshnessValueID, uint8 overrideStatus,

E\_NOT\_OK: request failed

freshnessValueID ID of the Freshness Value which when used to

overrideStatus 0 = Override VerifyStatus to "Fail" until further

set to TRUE numberOfMessagesToOverride Number of sequential VerifyStatus to override

notice

authentication status.

authenticate data, results in SecOC\_VerifyStatus equal to OverrideStatus independent of the actual

when using a specific counter for authentication verification. This is only considered when

1 = Override VerifyStatus to "Fail" until NumberOfMessagesToOverride is reached

2 = Cancel Override of VerifyStatus 41 = Override VerifyStatus to "Pass" until NumberOfMessagesToOverride is reached; only available if SecOCEnableForcedPassOverride is

OverrideStatus is equal to 1 or 41.

*Parameters (in):* freshnessValueID Identifier of a specific Freshness Value

*Return value:* Std\_ReturnType E\_OK: request successful

)

None

module. **Tags:**

**8.3.13 Optional Interfaces**

*Service name:* SecOC\_VerifyStatusOverride

FreshnessValueIDs

)

None

functionality of the module.

**[SWS\_SecOC\_00122]** ⌈

*Service ID[hex]:* 0x0b

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

FreshnessValueIDs

atp.Status=obsolete

*Service ID[hex]:* 0x09

*Parameters (out):* None

*Parameters (inout):*

*Sync/Async:* Synchronous

70 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

E\_NOT\_OK: request failed

when using a specific Freshness Value to verify authenticity of data making up an

2. For a number of sequentially received I-PDUs which use the specific Freshness

1. Indefinitely for received I-PDUs which use the specific Freshness Value for

Note: When overriding the VerifyStatus, the CSM shall still be used to validate authentication of the data making up an I-PDU. This service is optional.

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer to a

buffer (SduDataPtr) containing the PDU, and the MetaData related to

*Parameters (out):* None

<span id="page-70-1"></span>**8.4 Call-back notifications**

**[SWS\_SecOC\_00124]** ⌈

*Service ID[hex]:* 0x42

*Parameters (out):* None *Return value:* None

**[SWS\_SecOC\_00125]** ⌈

*Service ID[hex]:* 0x45

*Parameters* None

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

**8.4.1 SecOC\_RxIndication**

*Syntax:* void SecOC\_RxIndication(

*Service name:* SecOC\_RxIndication

)

None

**8.4.2 SecOC\_TpRxIndication**

*Syntax:* void SecOC\_TpRxIndication(

*Service name:* SecOC\_TpRxIndication

)

*Return value:* Std\_ReturnType E\_OK: request successful

Value for authentication verification.

PduIdType RxPduId,

RxPduId ID of the received PDU.

this PDU.

<span id="page-70-2"></span>⌋ (SRS\_BSW\_00323, SRS\_BSW\_00359, SRS\_SecOC\_00012)

PduIdType id,

*Parameters (in):* id Identification of the received I-PDU.

result Result of the reception.

Std\_ReturnType result

const PduInfoType\* PduInfoPtr

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

authentication verification

*Description:* This service provides the ability to override the VerifyStatus with "Fail" or "Pass"

I-PDU. Using this interface, VerifyStatus may be overridden

<span id="page-70-0"></span>⌋ (SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_BSW\_00449, SRS\_SecOC\_00017)

71 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description:* Indication of a received PDU from a lower layer communication interface module.

*Description:* Called after an I-PDU has been received via the TP API, the result indicates

<span id="page-71-0"></span>⌋ (SRS\_BSW\_00323, SRS\_BSW\_00359, SRS\_BSW\_00449, SRS\_SecOC\_00012)

whether the transmission was successful or not.

*(inout):*

*Parameters (out):* None *Return value:* None

**[SWS\_SecOC\_00126]** ⌈

*Service ID[hex]:* 0x40

*Parameters (out):* None *Return value:* None

**[SWS\_SecOC\_00152]** ⌈

*Service ID[hex]:* 0x48

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

**8.4.3 SecOC\_TxConfirmation**

*Syntax:* void SecOC\_TxConfirmation(

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU, or the failure to transmit a PDU. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00359, SRS\_SecOC\_00012)

result E\_OK: The PDU was transmitted.

TxPduId ID of the PDU that has been transmitted.

*Description:* The lower layer communication interface module confirms the transmission of a

E\_NOT\_OK: Transmission of the PDU failed.

*Service name:* SecOC\_TxConfirmation

)

None

<span id="page-71-1"></span>**8.4.4 SecOC\_TpTxConfirmation**

*Syntax:* void SecOC\_TpTxConfirmation(

PduIdType id,

*Parameters (in):* id Identification of the transmitted I-PDU.

Std\_ReturnType result

result Result of the transmission of the I-PDU.

*Service name:* SecOC\_TpTxConfirmation

)

None

72 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description:* This function is called after the I-PDU has been transmitted on its network, the result indicates whether the transmission was successful or not. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00359, SRS\_BSW\_00449, SRS\_SecOC\_00012)

**8.4.5 SecOC\_TriggerTransmit**

*Syntax:* Std\_ReturnType SecOC\_TriggerTransmit( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in):* TxPduId ID of the SDU that is requested to be transmitted.

data.

data in SduLength.

number of copied bytes.

*Description:* Within this API, the upper layer module (called module) shall check whether the

<span id="page-72-1"></span>If not, it returns E\_NOT\_OK without changing PduInfoPtr. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_BSW\_00449, SRS\_SecOC\_00012)

PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength.

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

*Service name:* SecOC\_TriggerTransmit

)

**8.4.6 SecOC\_CopyRxData**

*Syntax:* BufReq\_ReturnType SecOC\_CopyRxData( PduIdType id,

> const PduInfoType\* info, PduLengthType\* bufferSizePtr

*Service name:* SecOC\_CopyRxData

)

None

to the upper layer.

<span id="page-72-0"></span>**[SWS\_SecOC\_00127]** ⌈

*Service ID[hex]:* 0x41

*Parameters (out):* None

**[SWS\_SecOC\_00128]** ⌈

*Service ID[hex]:* 0x44

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous

73 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

BufReq\_ReturnTypeBUFREQ\_OK: Data copied successfully

error occurred. *Description:* This function is called to provide the received data of an I-PDU segment (N-PDU)

id Identification of the received I-PDU.

*Parameters (out):* bufferSizePtr Available receive buffer after data has been copied.

info Provides the source buffer (SduDataPtr) and the number of bytes to be copied (SduLength).

SduDataPtr may be a NULL\_PTR.

An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the

BUFREQ\_E\_NOT\_OK: Data was not copied because an

Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by

bufferSizePtr.

**8.4.7 SecOC\_CopyTxData**

*Service name:* SecOC\_CopyTxData

)

**[SWS\_SecOC\_00129]** ⌈

*Service ID[hex]:* 0x43

*Parameters (in):*

*Parameters (inout):*

*Parameters (out):*

*Return value:*

None

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-73-0"></span>⌋ (SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_SecOC\_00012)

*Syntax:* BufReq\_ReturnType SecOC\_CopyTxData( PduIdType id,

> const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

id Identification of the transmitted I-PDU.

info Provides the destination buffer (SduDataPtr) and the number of bytes to be copied (SduLength).

The lower layer module may retry the call.

to retransmit data after transmission problems.

must point to a valid RetryInfoType element.

SduDataPtr may be a NULL\_PTR. retry This parameter is used to acknowledge transmitted data or

If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned.

An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for

TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will

TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

the upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp) to determine the size of the following CFs.

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower

74 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

error recovery.

be confirmed later.

current data copy position.

completely as requested.

availableDataPtr Indicates the remaining number of bytes that are available in

BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

layer module may retry this call later on. No data has been

BUFREQ\_E\_NOT\_OK: Data has not been copied. Request

copied.

failed.

by availableDataPtr.

**8.4.8 SecOC\_StartOfReception**

*Service name:* SecOC\_StartOfReception

)

None

**[SWS\_SecOC\_00130]** ⌈

*Service ID[hex]:* 0x46

*Parameters (in):*

*Parameters (inout):*

*Parameters (out):*

*Return value:*

**[SWS\_SecOC\_00181]** ⌈

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-74-0"></span>⌋ (SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_SecOC\_00012)

*Syntax:* BufReq\_ReturnType SecOC\_StartOfReception( PduIdType id,

> const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

id Identification of the I-PDU.

*Description:* This function is called to acquire the transmit data of an I-PDU segment (N-PDU).

Each call to this function provides the next part of the I-PDU data unless retry- >TpDataState is TP\_DATARETRY. In this case the function restarts to copy the

>TxTpDataCnt. The size of the remaining data is written to the position indicated

info Pointer to a PduInfoType structure containing the payload

parameter is set to NULL\_PTR.

bufferSizePtr Available receive buffer in the receiving module. This

BufReq\_ReturnTypeBUFREQ\_OK: Connection has been accepted. bufferSizePtr

fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available

size of 0 shall be indicated by bufferSizePtr.

transport protocol module.

TpSduLength Total length of the N-SDU to be received.

data (without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this

parameter will be used to compute the Block Size (BS) in the

indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is aborted. bufferSizePtr remains unchanged. BUFREQ\_E\_OVFL: No buffer of the required length can be provided; reception is aborted. bufferSizePtr remains

data beginning at the offset from the current position indicated by retry-

75 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

maximum buffer size when invoked with TpSduLength equal to 0.

unchanged. *Description:* This function is called at the start of receiving an N-SDU. The N-SDU might be

⌋ (SRS\_BSW\_00323, SRS\_BSW\_00357, SRS\_SecOC\_00012)

In case SecOC\_StartOfReception is called with TpSduLength equal to 0, the SecOC module shall return BUFREQ\_E\_NOT\_OK and no further action shall be taken.

If the SecOC module uses the Csm module asynchronously to calculate or verify the

authenticator, SecOC shall provide callback functions according to

<span id="page-75-2"></span>integration. The content of most callouts is hand-written code.

*Syntax:* Std\_ReturnType SecOC\_GetRxFreshness(

Callouts are pieces of code that have to be added to the SecOC during ECU

uint16 SecOCFreshnessValueID,

uint16 SecOCAuthVerifyAttempts, uint8\* SecOCFreshnessValue,

uint32\* SecOCFreshnessValueLength

const uint8\* SecOCTruncatedFreshnessValue, uint32 SecOCTruncatedFreshnessValueLength,

SecOCFreshnessValueID Holds the identifier of the freshness

SecOCTruncatedFreshnessValueLength Holds the length in bits of the truncated

SecOCAuthVerifyAttempts Holds the number of authentication verify

SecOCFreshnessValueLength Holds the length in bits of the freshness value.

value. SecOCTruncatedFreshnessValue Holds the truncated freshness value that

freshness value.

was contained in the Secured I-PDU.

attempts of this PDU since the last reception. The value is 0 for the first attempt and incremented on every unsuccessful verification attempt.

the calculation of the authenticator.

issues for freshness or this

FreshnessValueId.

E\_NOT\_OK: request failed, a freshness value cannot be provided due to general

<span id="page-75-0"></span>⌋ ()

**8.4.9 CSM callback interfaces**

<span id="page-75-1"></span>⌋ (SRS\_BSW\_00457, SRS\_SecOC\_00003)

**8.5.1 SecOC\_GetRxFreshness**

*Service name:* SecOC\_GetRxFreshness

)

**[SWS\_SecOC\_00012]** ⌈

Csm\_CallbackType.

**8.5 Callout Definitions**

**[SWS\_SecOC\_91007]** ⌈

*Service ID[hex]:* 0x4f

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

76 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Parameters (out):* SecOCFreshnessValue Holds the freshness value to be used for

Std\_ReturnType E\_OK: request successful

*Description:* This interface is used by the SecOC to obtain the current freshness value.

**8.5.2 SecOC\_GetRxFreshnessAuthData**

*Syntax:* Std\_ReturnType SecOC\_GetRxFreshnessAuthData(

uint16 SecOCFreshnessValueID,

uint16 SecOCAuthVerifyAttempts, uint8\* SecOCFreshnessValue,

uint32\* SecOCFreshnessValueLength

const uint8\* SecOCTruncatedFreshnessValue, uint32 SecOCTruncatedFreshnessValueLength, const uint8\* SecOCAuthDataFreshnessValue, uint16 SecOCAuthDataFreshnessValueLength,

SecOCFreshnessValueID Holds the identifier of the freshness

SecOCTruncatedFreshnessValueLength Holds the length in bits of the truncated

SecOCAuthDataFreshnessValueLength This is the length value in bits that holds

SecOCAuthVerifyAttempts Holds the number of authentication verify

SecOCFreshnessValueLength Holds the length in bits of the freshness value.

SecOCAuthDataFreshnessValue The parameter holds a part of the

value. SecOCTruncatedFreshnessValue Holds the truncated freshness value that

freshness value.

description)

description).

*Service name:* SecOC\_GetRxFreshnessAuthData

)

<span id="page-76-0"></span>⌋ (SRS\_SECOC\_00003)

**[SWS\_SecOC\_91006]** ⌈

*Service ID[hex]:* 0x4e

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ (SRS\_SECOC\_00003)

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

temporarily not be provided.

77 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description:* This interface is used by the SecOC to obtain the current freshness value.

*Parameters (out):* SecOCFreshnessValue Holds the freshness value to be used for

Std\_ReturnType E\_OK: request successful

AUTOSAR CP Release 4.3.1

E\_BUSY: The freshness information can

was contained in the Secured I-PDU.

received, not yet authenticated PDU. The parameter is optional (see

the freshness from the authentic PDU.

The parameter is optional (see

attempts of this PDU since the last reception. The value is 0 for the first attempt and incremented on every unsuccessful verification attempt.

the calculation of the authenticator.

issues for freshness or this

temporarily not be provided.

FreshnessValueId.

E\_NOT\_OK: request failed, a freshness value cannot be provided due to general

E\_BUSY: The freshness information can

E\_NOT\_OK: request failed, a freshness value cannot be provided due to general issues for

freshness or this FreshnessValueId. E\_BUSY: The freshness information can

temporarily not be provided.

value.

SecOCTruncatedFreshnessValueLength Provides the truncated freshness length

freshness in bits.

parameter is optional.

configured for this freshness. The

function may adapt the value if needed or can leave it unchanged if the configured length and provided length is the same.

included into the Secured I-PDU. The

**8.5.3 SecOC\_GetTxFreshness**

*Syntax:* Std\_ReturnType SecOC\_GetTxFreshness(

uint16 SecOCFreshnessValueID, uint8\* SecOCFreshnessValue,

uint32\* SecOCFreshnessValueLength

*Parameters (in):* SecOCFreshnessValueID Holds the identifier of the freshness value.

Std\_ReturnType E\_OK: request successful

*Description:* This API returns the freshness value from the Most Significant Bits in the first byte in the array (SecOCFreshnessValue), in big endian format.

*Parameters (out):* SecOCFreshnessValue Holds the current freshness value

SecOCFreshnessValueLength Holds the length of the provided freshness in bits.

*Service name:* SecOC\_GetTxFreshness

)

<span id="page-77-1"></span>⌋ (SRS\_SECOC\_00003, SRS\_SECOC\_00006)

*Service name:* SecOC\_GetTxFreshnessTruncData

)

**8.5.4 SecOC\_GetTxFreshnessTruncData**

*Syntax:* Std\_ReturnType SecOC\_GetTxFreshnessTruncData(

uint16 SecOCFreshnessValueID, uint8\* SecOCFreshnessValue,

uint32\* SecOCFreshnessValueLength, uint8\* SecOCTruncatedFreshnessValue,

*Parameters (in):* SecOCFreshnessValueID Holds the identifier of the freshness

uint32\* SecOCTruncatedFreshnessValueLength

SecOCFreshnessValueLength Holds the length of the provided

SecOCFreshnessValue Holds the current freshness value. SecOCTruncatedFreshnessValue Holds the truncated freshness to be

<span id="page-77-0"></span>**[SWS\_SecOC\_91004]** ⌈

*Service ID[hex]:* 0x52

**[SWS\_SecOC\_91003]** ⌈

*Service ID[hex]:* 0x51

*Parameters (inout):*

*Parameters (out):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

78 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Return value:* Std\_ReturnType E\_OK: request successful

issues for freshness or this

temporarily not be provided.

FreshnessValueId.

interface function provides also the truncated freshness transmitted in the secured

*Description:* This interface is used by the SecOC to obtain the current freshness value. The

uint16 SecOCFreshnessValueID

*Parameters (in):* SecOCFreshnessValueID Holds the identifier of the freshness value.

*Description:* This interface is used by the SecOC to indicate that the Secured I-PDU has been

I-PDU.

**[SWS\_SecOC\_91005]** ⌈

*Service ID[hex]:* 0x4d

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-78-2"></span><span id="page-78-1"></span>**8.6 Scheduled functions**

**[SWS\_SecOC\_00171]** ⌈

*Service ID[hex]:* 0x06

**[SWS\_SecOC\_00172]** ⌈

⌋ (SRS\_SecOC\_00005)

**[SWS\_SecOC\_00173]** ⌈

<span id="page-78-0"></span>⌋ (SRS\_SECOC\_00003, SRS\_SECOC\_00006)

**8.5.5 SecOC\_SPduTxConfirmation**

*Syntax:* void SecOC\_SPduTxConfirmation(

initiated for transmission.

⌋ (SRS\_SECOC\_00002, SRS\_SECOC\_00003)

**8.6.1 SecOC\_MainFunctionRx**

*Syntax:* void SecOC\_MainFunctionRx( void

call to SecOC\_MainFunctionRx shall simply return.

*Service name:* SecOC\_MainFunctionRx

)

⌋ (SRS\_BSW\_00373, SRS\_BSW\_00425)

*Service name:* SecOC\_SPduTxConfirmation

)

None

79 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

If the SecOC module was not previously initialized with a call to SecOC\_Init, then a

*Description:* This function performs the processing of the SecOC module's authentication and

verification processing for the Rx path.

AUTOSAR CP Release 4.3.1

E\_NOT\_OK: request failed, a freshness value cannot be provided due to general

E\_BUSY: The freshness information can

The cycle time of the SecOC\_MainFunctionRx is configured by the parameter

If SecOC\_MainFunctionRx is scheduled, the SecOC shall firstly check if there are new Secured I-PDUs to be verified. If yes the SecOC module shall process the verification of each of the IPDUs identified as new subsequently in the very same

For each newly successfully verified Secured I-PDU, the SecOC module shall

calling PduR\_SecOC[If|Tp]RxIndication for the Authentic I-PDU.

verification processing for the Tx path.

immediately pass the Authentic I-PDU to the upper layer communication module by

*Description:* This function performs the processing of the SecOC module's authentication and

If the SecOC module was not previously initialized with a call to SecOC\_Init, then a

The cycle time of the SecOC\_MainFunctionTx is configured by the parameter

If SecOC\_MainFunctionTx is scheduled, the SecOC shall firstly check if there are new Authentic I-PDUs to be authenticated. If yes the SecOC module shall process the authentication of each of the IPDUs identified as new subsequently in the very

SecOCMainFunctionPeriodRx.

⌋ (SRS\_SecOC\_00025)

**[SWS\_SecOC\_00174]** ⌈

⌋ (SRS\_SecOC\_00025)

**[SWS\_SecOC\_00175]** ⌈

<span id="page-79-0"></span>⌋ (SRS\_SecOC\_00025)

**[SWS\_SecOC\_00176]** ⌈

*Service ID[hex]:* 0x03

**[SWS\_SecOC\_00177]** ⌈

⌋ (SRS\_SecOC\_00005)

**[SWS\_SecOC\_00178]** ⌈

⌋ (SRS\_SecOC\_00025)

**[SWS\_SecOC\_00179]** ⌈

same main function call. ⌋ (SRS\_SecOC\_00025)

**[SWS\_SecOC\_00180]** ⌈

SecOCMainFunctionPeriodTx.

**8.6.2 SecOC\_MainFunctionTx**

*Syntax:* void SecOC\_MainFunctionTx( void

call to SecOC\_MainFunctionTx shall simply return.

*Service name:* SecOC\_MainFunctionTx

)

⌋ (SRS\_BSW\_00373, SRS\_BSW\_00425)

main function call.

80 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

For each newly authenticated Authentic I-PDU, the SecOC module shall immediately trigger the transmission of the Secured I-PDU at the lower layer module by calling the

PduR.

⌋ (SRS\_SecOC\_00025)

<span id="page-80-1"></span><span id="page-80-0"></span>**8.7 Expected Interfaces**

functionality of the module.

**[SWS\_SecOC\_00137]** ⌈

<span id="page-80-2"></span>⌋ (SRS\_BSW\_00384)

**[SWS\_SecOC\_00138]** ⌈

**8.7.1 Mandatory Interfaces**

*API function Description*

**8.7.2 Optional Interfaces**

*API function Description*

This chapter defines all external interfaces that are required to fulfill the core

this callout shall be called.

interface module.

Det\_ReportError Service to report development errors.

PduR\_SecOCTransmit Requests transmission of a PDU.

layer communication module. PduR\_SecOCIfRxIndication Indication of a received PDU from a lower layer communication

PduR\_SecOCIfTxConfirmation The lower layer communication interface module confirms the

Det\_ReportRuntimeError Service to report runtime errors. If a callout has been configured then

PduR\_SecOCCancelTransmit Requests cancellation of an ongoing transmission of a PDU in a lower

PduR\_SecOCCancelReceive Requests cancellation of an ongoing reception of a PDU in

PduR\_SecOCChangeParameter(obsolete) Request to change a specific transport protocol parameter (e.g. block size). PduR\_SecOCCopyRxData This function is called to provide the received data of an I-

PduR\_SecOCCopyTxData This function is called to acquire the transmit data of an I-

indicated by bufferSizePtr.

PDU segment (N-PDU).

data.

transmission of a PDU, or the failure to transmit a PDU.

a lower layer transport protocol module.

PDU segment (N-PDU) to the upper layer.

Each call to this function provides the next part of the I-PDU

Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the

>TxTpDataCnt. The size of the remaining data is written to

The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single

offset from the current position indicated by retry-

N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with

the position indicated by availableDataPtr.

The size of the remaining buffer is written to the position

81 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

TpSduLength equal to 0.

PduR\_SecOCStartOfReception This function is called at the start of receiving an N-SDU.

result indicates whether the transmission was successful or

on its network, the result indicates whether the transmission

PduR\_SecOCTpRxIndication Called after an I-PDU has been received via the TP API, the

PduR\_SecOCTpTxConfirmation This function is called after the I-PDU has been transmitted

ECUC\_SecOC\_00004), the SecOC module shall invoke a callout function to notify other modules on the verification status of the most recently received Secured I-PDU.

*Reentrancy:* Non Reentrant for the same FreshnessValueID. Reentrant for different

*Parameters (in):* verificationStatus Data structure to bundle the status of a verification attempt for

*Description:* Service is used to propagate the status of each verification attempt from the

None: No Verification Status is propagated

Note: The argument freshnessValueID allows for unambiguously identifying the Secured I-PDU that was subject of the verification attempt. Since each Secured I-PDU has at least one but possibly two related Freshness Value IDs (i.e. a Secured I-PDU may have a Secondary Freshness Value ID), SecOC\_VerificationStatusCallout is able to indicate for which of the freshness values the

SecOC\_VerificationStatusType verificationStatus

a specific Freshness Value and Data ID

SecOC module to other modules. This service can be configured such that:

Both: "True" and "False" Verification Status are propagated to modules

Only: "False" Verification Status is propagated to modules

was successful or not.

not.

<span id="page-81-0"></span>⌋ (SRS\_BSW\_00384)

**[SWS\_SecOC\_00119]** ⌈

*Service ID[hex]:* 0x50

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous

**8.7.3 Configurable Interfaces**

**8.7.3.1 SecOC\_VerificationStatusCallout**

*Service name:* SecOC\_VerificationStatusCallout

FreshnessValueIDs

)

None

⌋ (SRS\_BSW\_00359, SRS\_SecOC\_00017)

Note: Any module that is configured to be notified by the means of

configured by means of the parameter SecOCVerificationStatusCallout.

verification attempt has been carried out.

If configured by SecOCVerificationStatusCallout (see

*Syntax:* void SecOC\_VerificationStatusCallout(

82 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SecOC\_VerificationStatusCallout has to implement a target function that is conforming to the above signature. The name of the target function listed above are not fixed. The name could be

This chapter defines the AUTOSAR Interfaces of the SecOC Service (<MA>).

The definitions in this section are interpreted to be in ARPackage

This chapter is an addition to the specification of the SecOC module. Whereas the other parts of the specification define the behavior and the C-interfaces of the corresponding basic software module, this chapter formally specifies the corresponding AUTOSAR service in terms of the SWC template. The interfaces described here will be visible on the VFB and are used to generate the Rte between

> This service realizes a notification service that is used to propagate the status of each authentication attempt from the SecOC module to the application layer. This service can be

Only "False" Verification Status is propagated to the application layer

No Verification Status is propagated to the application layer

Type SecOC\_VerificationStatusType

Both "True" and "False" Verification Status are propagated to the application

<span id="page-82-0"></span>**8.8 Service Interfaces**

<span id="page-82-1"></span>AUTOSAR/Services/<MA>.

**8.8.1 Overview**

<span id="page-82-2"></span>application software and the SecOC module.

**8.8.2 Sender Receiver Interfaces**

**8.8.2.1 Verification Status Service**

configured such that:

layer

verificationStatus

Variation --

an attack flood and react with adequate dynamic countermeasures.

**[SWS\_SecOC\_00141]** ⌈

Comment

IsService true

⌋ (SRS\_SecOC\_00022)

**[SWS\_SecOC\_00148]**⌈

Variation --

Data Elements

Name VerificationStatus

83 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Note: The SecOC\_VerificationStatusService is used to propagate the status of each verification attempt from the SecOC module to an arbitrary number of application software

components. It can be used to continuously monitor the number of failed verification attempts and would allow setting up a security management system/intrusion detection system that is able to detect

SecOC shall define a provide port for the SecOC\_VerificationStatusService interface and call the generated Rte function as configured by the parameter SecOCVerificationStatusPropagationMode. The sender/receiver interface

shall be defined as standard interface.

**8.8.3 Client Server Interfaces**

Name VerifyStatusConfiguration

**8.8.3.1 Verification Status Configuration Service**

Comment Verify Status Configuration Service of SecOC

0 E\_OK

interface, VerifyStatus may be overridden

1 E\_NOT\_OK

of the data making up an I-PDU. This service is optional.

overrideStatus Comment

This service provides the ability to override the VerifyStatus with "Fail" or "Pass" when using a

1. Indefinitely for received I-PDUs which use the specific Freshness Value for authentication

2. For a number of sequentially received I-PDUs which use the specific Freshness Value for

Note: When overriding the VerifyStatus, the CSM shall still be used to validate authentication

Type uint16

Variation --

Direction IN

Comment Identifier of the Freshness Value which resulted in the AuthenticationStatus

further notice

reached

0 = Override VerifyStatus to "Fail" until

1 = Override VerifyStatus to "Fail" until NumberOfMessagesToOverride is

2 = Cancel Override of VerifyStatus 41 = Override VerifyStatus to "Pass" until NumberOfMessagesToOverride is

specific Freshness Value to verify authenticity of data making up an I-PDU. Using this

<span id="page-83-0"></span>⌋(SRS\_SecOC\_00022)

**[SWS\_SecOC\_00142]** ⌈

IsService true

Variation --

Possible Errors

VerifyStatusOverride

verification

authentication verification.

freshnessValueId

Operations

Comments

Variation --

Parameters

84 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

reached; only available if

to TRUE

to 1 or 41.

Type uint8

Variation --

Direction IN

Type uint8

Variation --

Direction IN

Counter Management Service of SecOC

E\_OK Operation successful

atp.Status=obsolete

0 E\_OK

1 E\_NOT\_OK

Comment

numberOfMessagesToOverride

E\_NOT\_OK --

Name CounterManagement (obsolete)

**Tags:**

Possible Errors

Comment

Possible Errors

FreshnessValueRead

Variation --

Operations

⌋ (SRS\_SecOC\_00017)

**[SWS\_SecOC\_00140]** ⌈

**8.8.3.2 CounterManagement**

IsService true

module.

Parameters freshnessValueId

Variation --

85 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Variation --

Type uint16

Comments This service is used to read a specific Freshness Value value residing in the SecOC

Comment Identifier of a specific Freshness Value

AUTOSAR CP Release 4.3.1

SecOCEnableForcedPassOverride is set

Number of sequential VerifyStatus to override when using a specific counter for authentication verification. This is only considered when OverrideStatus is equal

Comment Holds the current value of the counter

Comment Identifier of a specific Freshness Value

Comment Holds the counter value to be written

Direction IN

Type uint64

Variation --

Comments This service is used to write a specific Freshness Value residing in the SecOC

Type uint16

Variation --

Direction IN

Type uint64

Variation --

Direction IN

E\_OK Operation successful

E\_OK Operation successful

Direction OUT

counterValue

module.

freshnessValueId

counterValue

E\_NOT\_OK --

Name FreshnessManagement

Comment Freshness Management for SecOC

E\_NOT\_OK --

Possible Errors

FreshnessValueWrite

Variation --

Parameters

Possible Errors

⌋ (SRS\_SecOC\_00002)

**[SWS\_SecOC\_91002]** ⌈

**8.8.3.3 FreshnessManagement**

IsService true

Variation --

Possible Errors

86 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

0 E\_OK

1 E\_NOT\_OK

Comment Identifier of the freshness

Comment The truncated freshness value

Type SecOC\_FreshnessArrayType

Comment Length in bits of the truncated freshness value

from the received Secured-IPDU

The number of authentication verify attempts for the current

Comment The freshness value for this PDU

Type SecOC\_FreshnessArrayType

Comment The freshness value length in

bits.

Type uint16

Variation --

Direction IN

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Type uint16

Variation --

Direction IN

Variation --

Direction OUT

Type uint32

PDU

Comment

2 E\_BUSY

Comments This interface is used by the SecOC to obtain the current freshness value. This operation provides also a part of the Authentic-PDU data if configured.

Variation ({ecuc(SecOC/SecOCRxPduProcessing/SecOCUseAuthDataFreshness)} == FALSE)

Operations

Parameters

GetRxFreshness

freshnessValueId

truncatedFreshnessValue

truncatedFreshnessValueLength

authVerifyAttempts

freshnessValue

freshnessValueLength

87 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

cannot be provided at the moment.

Comment Identifier of the freshness

Comment The truncated freshness value

Type SecOC\_FreshnessArrayType

Comment Length in bits of the truncated freshness value

Comment The selected part of the authentic

Comment The length in bits of the authentic

data part.

Type SecOC\_FreshnessArrayType

data.

from the received Secured-IPDU

Type uint16

Variation --

Direction IN

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Variation --

Direction IN

Type uint16

Variation --

Variation --

E\_BUSY Operation temporary failed, a freshness

E\_OK Operation successful

Comments This interface is used by the SecOC to obtain the current freshness value. This operation provides also a part of the Authentic-PDU data if configured.

Variation ({ecuc(SecOC/SecOCRxPduProcessing/SecOCUseAuthDataFreshness)} == TRUE)

E\_NOT\_OK --

Possible Errors

Parameters

GetRxFreshnessAuthData

freshnessValueId

truncatedFreshnessValue

truncatedFreshnessValueLength

authenticDataFreshnessValue

authenticDataFreshnessValueLength

Direction INOUT

88 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Comment The number of authentication

Comment The freshness value for this PDU

Type SecOC\_FreshnessArrayType

Comment The freshness value length in

bits.

cannot be provided at the moment.

Comment Identifier of the freshness

Type SecOC\_FreshnessArrayType

Type uint16

Variation --

Direction IN

Variation --

Direction OUT

Comment Freshness value

verify attempts for this PDU

Direction IN

Type uint16

Variation --

Direction IN

Variation --

Direction OUT

Type uint32

Direction INOUT

Variation --

E\_BUSY Operation temporary failed, a freshness

Comments Returns the freshness value from the Most Significant Bits in the first byte in the array

Variation ({ecuc(SecOC/SecOCTxPduProcessing/SecOCProvideTxTruncatedFreshnessValue)}

E\_OK Operation successful

E\_NOT\_OK --

(SecOCFreshnessValue), in big endian format.

authVerifyAttempts

freshnessValue

freshnessValueLength

Possible Errors

GetTxFreshness

Parameters

== FALSE)

freshnessValueId

freshnessValue

89 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

value

cannot be provided at the moment.

Comment Identifier of the freshness

Type SecOC\_FreshnessArrayType

Comment Length in bits of the freshness

Secured-IPDU

Type SecOC\_FreshnessArrayType

The truncated freshness value that has to be placed into the

Type uint16

Variation --

Direction IN

Variation --

Direction OUT

Type uint32

Direction INOUT

Variation --

Comment

Variation --

Direction OUT

Comment Freshness value

value

Type uint32

Direction INOUT

Variation --

E\_BUSY Operation temporary failed, a freshness

This operation is used by the SecOC to obtain the freshness that corresponds to the freshnessValueId. The operation provides the freshness and also the truncated

Variation ({ecuc(SecOC/SecOCTxPduProcessing/SecOCProvideTxTruncatedFreshnessValue)}

E\_OK Operation successful

freshness that shall be placed into the Secured-IPDU.

E\_NOT\_OK --

Comment Length in bits of the freshness

freshnessValueLength

Possible Errors

Comments

Parameters

GetTxFreshnessTruncData

== TRUE)

freshnessValueId

freshnessValue

freshnessValueLength

truncatedFreshnessValue

90 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Comment The length in bits for the truncated freshness.

cannot be provided at the moment.

Comment Identifier of the freshness

Type uint16

Variation --

Direction IN

Type uint32

Direction INOUT

Variation --

E\_BUSY Operation temporary failed, a freshness

truncatedFreshnessValueLength

initiated for transmission.

E\_NOT\_OK --

Errors E\_OK Operation successful

Name KeyManagement (obsolete)

**Tags:**

⌋ (SRS\_SECOC\_00003, SRS\_SECOC\_00021, SRS\_SECOC\_00022)

atp.Status=obsolete

0 E\_OK

1 E\_NOT\_OK

E\_OK Operation successful

Comments This operation is used by the SecOC to indicate that the Secured I-PDU has been

Possible Errors

SPduTxConfirmation

Parameters freshnessValueId

**8.8.3.4 KeyManagement [SWS\_SecOC\_00139]** ⌈

IsService true

Variation --

Variation --

Possible

Comment

Possible Errors

Operations

AssociateKey

91 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Key Management Service of SecOC

Comment Comment This element points to the key data or a key

Comments Associates a given key value to a given key id (see also parameter SecOCKeyID).

Comment Identifier of a local key slot

handle

Type SecOC\_KeyType

Type uint16

Variation --

Direction IN

Variation --

Direction IN

Kind RequiredPort Interface FreshnessManagement

Variation ({ecuc(SecOC/SecOCGeneral/SecOCQueryFreshnessValue)} == RTE)

Description Port for the provision of freshness for SecOC.

**8.8.5 Implementation Data Types**

E\_OK Operation successful

Variation --

keyId

keyPtr

E\_NOT\_OK --

Parameters

Possible Errors

<span id="page-91-0"></span>⌋ (SRS\_SecOC\_00003)

**8.8.4 Ports**

**[SWS\_SecOC\_91001]** ⌈

<span id="page-91-1"></span>⌋ (SRS\_SECOC\_00003)

**8.8.5.1 SecOC\_AlignType [SWS\_SecOC\_00154]** ⌈

Kind Type

Derived

Name SecOC\_AlignType (obsolete)

from <maxAlignScalarType>

**8.8.4.1 Freshness Management**

Name FreshnessManagement

92 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Description A scalar type which has maximum alignment restrictions on the given platform.

This value is configured by "SecOCMaxAlignScalarType".

<maxAlignScalarType> can be e.g. uint8, uint16 or uint32.

is used).

**Tags:**

Variation --

⌋ (SRS\_SecOC\_00005)

**8.8.5.2 SecOC\_KeyType [SWS\_SecOC\_00105]** ⌈

data

**Tags:**

⌋ (SRS\_SecOC\_00005)

**[SWS\_SecOC\_91012]** ⌈

Description --

Variation --

**[SWS\_SecOC\_00149]** ⌈

Kind Enumeration

atp.Status=obsolete

**8.8.5.3 SecOC\_FreshnessArrayType**

Name SecOC\_FreshnessArrayType

**8.8.5.4 SecOC\_VerificationResultType**

Name SecOC\_VerificationResultType

Size SECOC\_MAX\_FRESHNESS\_SIZE Elements

Kind Structure

Elements

Description

Variation --

Name SecOC\_KeyType (obsolete)

atp.Status=obsolete

This type shall be consistent with Csm\_AlignType (if CSM is used) or Cal\_AlignType (if CAL

length uint32 This element contains the length of the key stored in element 'data'.

Array of SecOC\_AlignType This element contains the key data or a key handle.

Size SECOC\_KEY\_MAX\_SIZE

Data structure to refer to key data or a key handle.

Kind Array Element type uint8

⌋ (SRS\_SECOC\_00003, SRS\_SECOC\_00021, SRS\_SECOC\_00022)

93 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Range SECOC\_VERIFICATIONSUCCESS 0x00 Verification successful

value.

SECOC\_VERIFICATIONFAILURE 0x01 Verification not successful

Note: SECOC\_FRESHNESSFAILURE is only applicable if the complete freshness value has been

SecOC\_VerificationResultT

secOCDataId uint16 Data ID of SecOCDataId

Data structure to bundle the status of a verification attempt for a specific Freshness

ype

ID uint16 Identifier of the Freshness Value which

SECOC\_FRESHNESSFAILURE 0x02

SECOC\_AUTHENTICATIONBUILDFAILURE 0x03

Description Enumeration to indicate verification results.

**8.8.5.5 SecOC\_VerificationStatusType**

Name SecOC\_VerificationStatusType

freshnessValue

verificationStat

Value and Data ID

us

⌋ (SRS\_SecOC\_00022)

Variation --

transmitted.

Elements

Descriptio

Variation --

n

⌋ (SRS\_SecOC\_00022)

**[SWS\_SecOC\_00160]** ⌈

Kind Structure

94 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

Verification not successful because of wrong freshness

Verification not successful because of wrong build authentication codes

resulted in the Verification Status

SECOC\_VERIFICATIONSUCCESS =

SECOC\_VERIFICATIONFAILURE =

SECOC\_FRESHNESSFAILURE = Verification not successful because of

SECOC\_AUTHENTICATIONBUILDFAIL URE = Verification not successful because of wrong build authentication

Result of verification attempt:

Verification successful

Verification not successful

wrong freshness value

codes

<span id="page-94-0"></span>**9 Sequence diagrams**

the SecOC module for authentication and verification.

The sequence diagrams in the following sections show interactions between the SecOC module, the PduR and the upper layer and lower layer communication modules. These

sequences serve as examples to express the different kinds of interactions that are served by

Note: The examples show the interaction with distinct bus interface (e.g FrIf), transport protocol module (e.g. CanTp) or upper layer communication module (e.g. COM) only. However, they are valid for other bus interfaces, transport protocol modules and upper layer communication modules as well.

95 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

scheduled main task

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_CanIfTxConfirmation(PduIdType, Std\_ReturnType)

prepare()

copyBuffer()

authenticate()

«module» SecOC

<span id="page-95-1"></span><span id="page-95-0"></span>**9.1 Authentication of outgoing PDUs**

«module» Com

> PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

**Scheduled main task:** Checks first if messages need to be processed: if yes it does the processing, if not it returns.

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

**Figure 9: Authentication during direct transmission**

**9.1.1 Authentication during direct transmission**

SecOC\_IfTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_SecOCTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

SecOC\_TxConfirmation(PduIdType, Std\_ReturnType) PduR\_SecOCIfTxConfirmation(PduIdType,

Std\_ReturnType)

«module» PduR

96 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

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

<span id="page-96-0"></span>**9.1.2 Authentication during triggered transmission**

SecOC\_IfTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_SecOCTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

SecOC\_TriggerTransmit(Std\_ReturnType,

SecOC\_TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_SecOCIfTxConfirmation(PduIdType,

Std\_ReturnType)

**Figure 10: Authentication during Triggered Transmission**

PduIdType, PduInfoType\*)

«module» PduR

«module» Com

> PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

**Scheduled main task:** Checks first if messages need to be processed: if yes it does the processing, if not it returns.

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

97 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

«module» FrIf

Please note, triggered transmission has to be mapped to normal transmission for the upper layer. SecOC buffers and authenticates the data and serves the LL when trans data request are handled by the

SOC

<span id="page-97-0"></span>**9.1.3 Authentication during transport protocol transmission**

98 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

prepare()

copy()

authenticate()

copyData()

scheduled main task

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*,

PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

«module» SecOC

«module» Com

> **Scheduled main task:** Checks first if messages need to be processed: if yes it does the processing, if not it returns.

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

«module» PduR

> SecOC\_IfTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_SecOCTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduLengthType\*)

SecOC\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*,

SecOC\_TpTxConfirmation(PduIdType,

PduR\_SecOCIfTxConfirmation(PduIdType,

PduLengthType\*)

Std\_ReturnType)

Std\_ReturnType)

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

loop

99 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

«module» CanTp

«module» SecOC

prepare()

copy()

verify()

PduR\_CanIfRxIndication(PduIdType,

const PduInfoType\*)

SecOC\_RxIndication(PduIdType,

const PduInfoType\*)

**Figure 11: Authentication during TP transmission**

<span id="page-99-1"></span><span id="page-99-0"></span>**9.2 Verification of incoming PDUs**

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

PduR\_SecOCRxIndication(PduIdType,

100 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

«module» CanIf

prepare()

copyData()

verify()

«module» SecOC

PduR\_CanTpStartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

PduR\_CanTpRxIndication(PduIdType, Std\_ReturnType)

SecOC\_StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

PduR\_CanTpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

SecOC\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

SecOC\_TpRxIndication(PduIdType,

PduR\_SecOCRxIndication(PduIdType,

const PduInfoType\*)

Std\_ReturnType)

<span id="page-100-0"></span>**9.2.2 Verification during transport protocol reception**

«module» PduR

loop

«module» Com

opt verification successful

Com\_RxIndication(PduIdType, const PduInfoType\*)

**Figure 13: Verification during transport protocol reception**

copyData()

101 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

scheduled main task

AUTOSAR CP Release 4.3.1

«module» CanTp

**Scheduled main task:** Checks first if messages need to be processed: if yes it does the processing, if not it returns.

<span id="page-101-0"></span>**9.3 Re-authentication Gateway**

«module» PduR

«module» Com

opt verification successful

Com\_RxIndication(PduIdType, const PduInfoType\*)

copyBuffer()

102 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

scheduled main task

PduR\_SecOCRxIndication(PduIdType,

SecOC\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_SecOCTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

**Figure 14: Verification and authentication in a gateway situation**

const PduInfoType\*)

«module» SecOC

PduR\_CanIfRxIndication(PduIdType,

prepare()

copyBuffer()

verify()

prepare()

copyBuffer()

authenticate()

copyBuffer()

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

const PduInfoType\*)

SecOC\_RxIndication(PduIdType, const PduInfoType\*)

scheduled main task

AUTOSAR CP Release 4.3.1

«module» CanIf

FreshnessManager

<span id="page-102-0"></span>**9.4 Freshness Handling**

SecOC\_RxIndication()

**Figure 15: Freshness Handling**

«module» PduR

«module» SecOC

loop Authentication verify attempts [MAC verification failed]

loop authentication build attempts

SecOC\_MainFunctionRx()

[GetRxFreshness()==E\_BUSY || CsmMacVerify()==E\_BUSY]

«module» SchM

GetRxFreshness()

VerificationStatus()

Csm\_MacVerify()

103 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

«module» Csm

SecOCVersionInfoApi : EcucBooleanParamDef defaultValue = false

SecOCMainFunctionPeriodRx : EcucFloatParamDef

> SecOCMaxAlignScalarType : EcucStringParamDef

+parameter

+parameter

+parameter

+parameter

[SecOcIgnoreVerificationResult :](#page-104-0) EcucBooleanParamDef defaultValue = false

min = 0 max = INF

SecOCSameBufferPduRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

SecOCBufferLength : EcucIntegerParamDef

SecOCQueryFreshnessValue : EcucEnumerationParamDef defaultValue = CFUNC

> min = 0 max = 4294967295

<span id="page-103-0"></span>**10 Configuration specification**

SecOC :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

The following chapters summarize all configuration parameters. The detailed

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-103-1"></span>meanings of the parameters are described in the Chapters below.

**10.1Containers and configuration parameters**

**For an overview of the AUTOSAR SecOC module's configuration, see** 

SecOCGeneral : EcucParamConfContainerDef

SecOCTxPduProcessing : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+container

+container

+container

+container

[Figure 16.](#page-104-0)

SecOCRxPduProcessing : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

SecOCSameBufferPduCollection : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

104 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

+destination

+reference

+reference

AUTOSAR CP Release 4.3.1

SecOCVerificationStatusCallout : EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = \*

SecOCMainFunctionPeriodTx : EcucFloatParamDef

> min = 0 max = INF

SecOCDevErrorDetect : EcucBooleanParamDef defaultValue = false

SecOCEnableForcedPassOverride : EcucBooleanParamDef defaultValue = false

> RTE : EcucEnumerationLiteralDef CFUNC : EcucEnumerationLiteralDef

+literal

+literal

SecOCVersionInfoApi : EcucBooleanParamDef defaultValue = false

SecOCMainFunctionPeriodRx : EcucFloatParamDef

> SecOCMaxAlignScalarType : EcucStringParamDef

+parameter

+parameter

+parameter

+parameter

SecOcIgnoreVerificationResult : EcucBooleanParamDef defaultValue = false

min = 0 max = INF

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

SecOCSameBufferPduRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

SecOCBufferLength : EcucIntegerParamDef

SecOCQueryFreshnessValue : EcucEnumerationParamDef defaultValue = CFUNC

> min = 0 max = 4294967295

+destination

+reference

+reference

<span id="page-104-0"></span>SecOC :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

SecOCGeneral : EcucParamConfContainerDef

SecOCTxPduProcessing : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+container

+container

+container

+container

SecOCRxPduProcessing : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

**Figure 16: The AUTOSAR SecOC module's Configuration Overview**

SecOCSameBufferPduCollection : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

105 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

min = 0 max = INF

SecOCVerificationStatusCallout : EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = \*

SecOCMainFunctionPeriodTx : EcucFloatParamDef

> SecOCDevErrorDetect : EcucBooleanParamDef defaultValue = false

SecOCEnableForcedPassOverride : EcucBooleanParamDef defaultValue = false

> RTE : EcucEnumerationLiteralDef CFUNC : EcucEnumerationLiteralDef

+literal

+literal

SecOCAuthPduHeaderLength : EcucIntegerParamDef min = 0 max = 4 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+reference

+parameter

+reference

+parameter

+parameter

SecOCFreshnessValueLength : EcucIntegerParamDef min = 0

EcucIntegerParamDef min = 1 max = 65535

CsmJob : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination +parameter

SecOCRxSecuredPdu : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

SecOCRxSecuredPduCollection :EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

SecOCRxAuthenticLayerPduRef : EcucReferenceDef

SecOCPduType : EcucEnumerationParamDef

REPLACE : EcucEnumerationLiteralDef REJECT : EcucEnumerationLiteralDef

QUEUE : EcucEnumerationLiteralDef

SecOCAuthenticationBuildAttempts : EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0

+literal +literal +literal

+reference

+choice

+choice

+parameter

SecOCAuthDataFreshnessStartPosition : EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

> SecOCSecuredRxPduOffset : EcucIntegerParamDef min = 0 max = 4294967295 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1 SecOCSecuredRxPduLength : EcucIntegerParamDef min = 0 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

max = 64 SecOCFreshnessValueTxLength :

max = 64 SecOCAuthInfoTxLength :

+parameter

+parameter

EcucIntegerParamDef min = 0

+parameter

+parameter

+parameter

+reference

SecOCDataId : EcucIntegerParamDef min = 0 max = 65535

SecOCRxPduProcessing : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

> SecOCFreshnessValueId : EcucIntegerParamDef min = 0 max = 65535

SecOCRxAuthServiceConfigRef : EcucSymbolicNameReferenceDef

SecOCRxSecuredPduLayer : EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

SecOCRxAuthenticPduLayer : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

SecOCReceptionOverflowStrategy : EcucEnumerationParamDef

SecOCReceptionQueueSize : EcucIntegerParamDef min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

+subContainer

+parameter

+parameter

+parameter

+subContainer

+parameter

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

SecOCAuthDataFreshnessLen : EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

SecOCRxPduSecuredArea : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

SecOCUseAuthDataFreshness : EcucBooleanParamDef defaultValue = false

upperMultiplicity = 1 SecOCAuthenticationVerifyAttempts : EcucIntegerParamDef

+parameter

+parameter

**Figure 17: The AUTOSAR SecOC Rx Pdu Configuration**

+parameter

+parameter

106 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SecOCVerificationStatusPropagationMode : EcucEnumerationParamDef

+literal

+subContainer

+subContainer

+literal

+parameter

SECOC\_IFPDU : EcucEnumerationLiteralDef SECOC\_TPPDU : EcucEnumerationLiteralDef

SecOCRxSecuredLayerPduRef : EcucReferenceDef

CsmJobId : EcucIntegerParamDef min = 0 max = 4294967295 symbolicNameValue = true

+parameter

+parameter

+subContainer

+reference

SecOCRxAuthenticPdu : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

SecOCSecuredRxPduVerification : EcucBooleanParamDef defaultValue = false

+parameter

+parameter

SecOCRxCryptographicPdu : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

SecOCUseMessageLink : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

> NONE : EcucEnumerationLiteralDef FAILURE\_ONLY : EcucEnumerationLiteralDef BOTH : EcucEnumerationLiteralDef

+literal

+literal

+literal

AUTOSAR CP Release 4.3.1

SecOCRxSecuredLayerPduId : EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

SecOCRxCryptographicPduId : EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true SecOCRxCryptographicPduRef : EcucReferenceDef

SecOCMessageLinkPos : EcucIntegerParamDef min = 0 max = 65535 SecOCMessageLinkLen : EcucIntegerParamDef min = 0 max = 65535

SecOCRxAuthenticPduId : EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true SecOCRxAuthenticPduRef : EcucReferenceDef

> Pdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter +destination

+destination

+destination

+destination

PduLength : EcucIntegerParamDef min = 0 max = 4294967295

SECOC\_IFPDU : EcucEnumerationLiteralDef SECOC\_TPPDU : EcucEnumerationLiteralDef

SecOCFreshnessValueLength : EcucIntegerParamDef min = 0 max = 64

+parameter

+parameter

+reference

+parameter

+choice

+choice

SecOCAuthInfoTxLength : EcucIntegerParamDef min = 1 max = 65535

SecOCDataId : EcucIntegerParamDef min = 0 max = 65535

+parameter

+parameter

+reference

+subContainer

+parameter

+subContainer

SecOCFreshnessValueId : EcucIntegerParamDef min = 0 max = 65535

SecOCTxAuthServiceConfigRef : EcucSymbolicNameReferenceDef

SecOCTxAuthenticPduLayer : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

SecOCTxSecuredPduLayer : EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

SecOCAuthenticationBuildAttempts : EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

SecOCUseTxConfirmation : EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

<span id="page-106-0"></span>**Figure 18: The AUTOSAR SecOC Tx Pdu Configuration**

*SWS Item* **ECUC\_SecOC\_00001 :** 

SecOCTxPduSecuredArea : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

**10.1.1 SecOC**

*Module Name SecOC*

*Post-Build Variant Support* true

+parameter

+parameter

SecOCFreshnessValueTxLength : EcucIntegerParamDef min = 0 max = 64

CsmJob : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* *(from Csm)*

+destination +parameter

+parameter

SecOCTxAuthenticLayerPduRef : EcucReferenceDef

SecOCTxAuthenticLayerPduId : EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

SecOCTxSecuredPduCollection :EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

SecOCProvideTxTruncatedFreshnessValue : EcucBooleanParamDef defaultValue = false

+parameter

+parameter

SecOCSecuredTxPduOffset : EcucIntegerParamDef min = 0 max = 4294967295 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1 SecOCSecuredTxPduLength : EcucIntegerParamDef min = 0 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

SecOCTxSecuredPdu : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

SecOCTxSecuredLayerPduRef : EcucReferenceDef

+literal +literal

CsmJobId : EcucIntegerParamDef min = 0 max = 4294967295 symbolicNameValue = true *(from Csm)*

SecOCPduType : EcucEnumerationParamDef

+reference

+parameter

+subContainer

+subContainer

+subContainer

SecOCTxSecuredLayerPduId : EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

> SecOCTxAuthenticPdu : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

> SecOCTxCryptographicPdu : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

> SecOCUseMessageLink : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

SecOCTxPduProcessing : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

107 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

*Module Description* Configuration of the SecOC (SecureOnboardCommunication) module.

AUTOSAR CP Release 4.3.1

Pdu :EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

PduLength : EcucIntegerParamDef min = 0 max = 4294967295 *(from EcucPdu)*

+parameter

*(from EcucPdu)*

+destination +destination

SecOCTxAuthenticPduId : EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

SecOCAuthPduHeaderLength : EcucIntegerParamDef min = 0 max = 4 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+destination +destination

SecOCTxCryptographicPduId : EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

SecOCTxCryptographicPduRef : EcucReferenceDef

SecOCMessageLinkPos : EcucIntegerParamDef min = 0 max = 65535 SecOCMessageLinkLen : EcucIntegerParamDef min = 0 max = 65535

SecOCTxAuthenticPduRef : EcucReferenceDef

+reference

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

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

108 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

<span id="page-108-0"></span>**10.1.2 SecOCGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* SecOCGeneral

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* SecOCGeneral

*Container Name* SecOCGeneral

*Parent Container* SecOCGeneral

*SWS Item* **ECUC\_SecOC\_00002 :** 

*SWS Item* **ECUC\_SecOC\_00007 :**  *Name* SecOCDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SecOC\_00051 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SecOC\_00052 :**  *Name* SecOcIgnoreVerificationResult

*Type* EcucBooleanParamDef

*Name* SecOCEnableForcedPassOverride

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

VerifyStatus to "Pass" is enabled.

*Link time* -- *Post-build time* --

*Description* When this configuration option is set to TRUE then the functionality inside

the function SecOC\_VerifyStatusOverride to forcibly override the

the first try and the SecOC proceeds like the result was a success. The calculation of the authenticator is still done, only its result will be ignored.

*Description* Contains the general configuration parameters of the SecOC module.

*Description* Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

109 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description* The result of the authentication process (e.g. MAC Verify) is ignored after

true: enabled (verification result is ignored).

- false: disabled (verification result is NOT ignored).

*Value Configuration Class Pre-compile time* X All Variants

seconds).

seconds).

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* The scalar type which has the maximum alignment restrictions on the

given platform. This type can be e.g. uint8, uint16 or uint32.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Scope / Dependency* scope: local

*Parent Container* SecOCGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_SecOC\_00054 :**  *Name* SecOCMainFunctionPeriodTx

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Range* ]0 .. INF[

*Scope / Dependency* scope: ECU

*Parent Container* SecOCGeneral

*Scope / Dependency* scope: local

*Parent Container* SecOCGeneral

*SWS Item* **ECUC\_SecOC\_00078 :**  *Name* SecOCQueryFreshnessValue

*Range* ]0 .. INF[

*Scope / Dependency* scope: ECU

*Parent Container* SecOCGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_SecOC\_00047 :**  *Name* SecOCMaxAlignScalarType

*Type* EcucStringParamDef

*SWS Item* **ECUC\_SecOC\_00053 :**  *Name* SecOCMainFunctionPeriodRx

*Link time* -- *Post-build time* --

*Description* Allows to configure the time for the MainFunction of the Rx path (as float in

*Description* Allows to configure the time for the MainFunction of the Tx path (as float in

110 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description* This parameter specifies if the freshness value shall be determined through a C-

FreshnessManagement

function (CD) or a software component (SW-C).

*Range* CFUNC The SecOC queries the freshness for every

*Pre-compile time* X All Variants

*Description* Entry address of the customer specific call out routine which shall be invoked in case of a verification attempt.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* If true the SecOC\_GetVersionInfo API is available.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

RTE The SecOC queries the freshness for every

*Multiplicity* 1

*Default value* CFUNC

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Type* EcucEnumerationParamDef

*SWS Item* **ECUC\_SecOC\_00004 :** 

*Type* EcucFunctionNameDef

*Parent Container* SecOCGeneral

*Multiplicity* 0..\*

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SecOC\_00003 :**  *Name* SecOCVersionInfoApi *Parent Container* SecOCGeneral

*Type* EcucBooleanParamDef

*Multiplicity Configuration* 

*Multiplicity* 1

*No Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

*Name* SecOCVerificationStatusCallout

111 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

PDU to process using C function API

PDU to process using the Rte service port

**10.1.3 SecOCSameBufferPduCollection**

*Container Name* SecOCSameBufferPduCollection

*Parent Container* SecOCSameBufferPduCollection

module.

*Value Configuration Class Pre-compile time* X All Variants

SecOC module.

*Value Configuration Class Pre-compile time* X All Variants

*Name* SecOCAuthDataFreshnessStartPosition

*Description* SecOCBuffer configuration that may be used by a collection of Pdus.

*Description* This parameter defines the Buffer in bytes that is used by the SecOC

*Link time* -- *Post-build time* --

*Description* Contains the parameters to configure the RxPdus to be verified by the

*Description* The length of the external authentic PDU data in bits (uint16).

*Link time* -- *Post-build time* --

<span id="page-111-0"></span>*SWS Item* **ECUC\_SecOC\_00009 :** 

*SWS Item* **ECUC\_SecOC\_00008 :**  *Name* SecOCBufferLength

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

**10.1.4 SecOCRxPduProcessing**

*SWS Item* **ECUC\_SecOC\_00011 :**  *Container Name* SecOCRxPduProcessing

*SWS Item* **ECUC\_SecOC\_00082 :**  *Name* SecOCAuthDataFreshnessLen *Parent Container* SecOCRxPduProcessing

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00081 :** 

*Parent Container* SecOCRxPduProcessing

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

<span id="page-111-1"></span>*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: local

112 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

counting from the MSB of the first byte of the PDU.

*Description* This value determines the start position in bits (uint16) of the Authentic

PDU that shall be passed on to the Freshness SWC. The bit position starts

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00079 :** 

*Parent Container* SecOCRxPduProcessing

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00080 :** 

*Parent Container* SecOCRxPduProcessing

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00034 :**  *Name* SecOCAuthInfoTxLength *Parent Container* SecOCRxPduProcessing

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00030 :** 

*Name* SecOCAuthenticationVerifyAttempts

*Name* SecOCAuthenticationBuildAttempts

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* -- *Post-build time* --

*Description* This parameter specifies the number of authentication build attempts.

*Link time* -- *Post-build time* --

*Description* This parameter specifies the number of authentication verify attempts that

authentication verification attempt is done.

are to be carried out when the verification of the authentication information

failed for a given Secured I-PDU. If zero is set, then only one

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* 0 *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

113 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* This parameter defines the length in bits of the authentication code to be included in the payload of the Secured I-PDU.

*Name* SecOCDataId

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 64

*Range* 0 .. 64 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Parent Container* SecOCRxPduProcessing

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00038 :**  *Name* SecOCFreshnessValueId *Parent Container* SecOCRxPduProcessing

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00031 :**  *Name* SecOCFreshnessValueLength *Parent Container* SecOCRxPduProcessing

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00032 :** 

*Parent Container* SecOCRxPduProcessing

*Type* EcucIntegerParamDef

*Name* SecOCFreshnessValueTxLength

PDU.

*Description* This parameter defines a unique numerical identifier for the Secured I-

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

The Freshness Value might be a normal counter or a time value.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

As long as the key doesn't change the counter shall not overflow. The length of the counter shall be determined based on the expected life time

included in the payload of the Secured I-PDU. This length is specific to the least significant bits of the complete Freshness Counter. If the parameter is

of the corresponding key and frequency of usage of the counter.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

0 no Freshness Value is included in the Secured I-PDU.

*Description* This parameter defines the complete length in bits of the Freshness Value.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This parameter defines the Id of the Freshness Value.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

114 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description* This parameter defines the length in bits of the Freshness Value to be

queued

discarded

message

passed on to the SWC that verifies and generates the Freshness. If it is set

SecOCAuthDataFreshnessLen must be set to specify the bit position and

to TRUE, the values SecOCAuthDataFreshnessStartPosition and

replace the currently processed

REJECT Subsequent received message will be

REPLACE Subsequent received message will

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

SecOCFreshnessCounterLength

*Description* This parameter defines the overflow strategy for receiving PDUs

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: SecOCFreshnessCounterTxLength ≤

*Range* QUEUE Subsequent received message will be

*Pre-compile time* X All Variants

*Description* This parameter defines the queue size in case the overflow strategy for

receiving PDUs is set to QUEUE.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SecOC\_00076 :** 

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

*Default value* false

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*Name* SecOCReceptionOverflowStrategy

115 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description* A Boolean value that indicates if a part of the Authentic-PDU shall be

length within the Authentic-PDU.

SWC

to SWC

propagated to SWC

FAILURE\_ONLY Only "False" AuthenticationStatus is

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* This reference is used to define which crypto service function is called for

*Description* This reference is used to collect Pdus that are using the same SecOC

NONE No AuthenticationStatus is propagated

*Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 1

*Scope / Dependency* 

*Post-Build Variant* 

*Class* 

*Post-Build Variant Value* false

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_SecOC\_00046 :** 

*Parent Container* SecOCRxPduProcessing

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_SecOC\_00048 :** 

*Parent Container* SecOCRxPduProcessing

*SWS Item* **ECUC\_SecOC\_00049 :**  *Name* SecOCSameBufferPduRef *Parent Container* SecOCRxPduProcessing

*Name* SecOCRxAuthServiceConfigRef

authentication.

*Type* Symbolic name reference to [ CsmJob ]

buffer.

*Type* Reference to [ SecOCSameBufferPduCollection ]

*Value Configuration Class Pre-compile time* X All Variants

*Name* SecOCVerificationStatusPropagationMode

*Value Configuration Class Pre-compile time* X All Variants

attempt from the SecOC module to SWCs.

*Range* BOTH Both "True" and "False"

*Link time* -- *Post-build time* --

*Description* This parameter is used to describe the propagation of the status of each verification

116 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* -- AUTOSAR CP Release 4.3.1

AuthenticationStatus is propagated to

SecOC module to the PduR after the Mac was verified.

This container specifies an area in the Authentic I-Pdu that will be the input to the Authenticator verification algorithm. If this container does not exist in the configuration the complete Authentic I-Pdu will be the input to the Authenticator

This container specifies the Pdu that is received by the SecOC module from the PduR. For this Pdu the Mac verification is

This container specifies the Pdu that is received by the SecOC module from the PduR. For this Pdu the Mac

This container specifies two Pdus that are received by the SecOC module from the PduR and a message linking

SecOCRxAuthenticPdu contains the original Authentic I-

SecOCRxCryptographicPdu contains the Authenticator, i.e.

*Included Containers* 

*Container Choices* 

n

SecOCRxPduSecuredArea 0..1

SecOCRxSecuredPduLayer 1

SecOCRxSecuredPdu 0..1

<span id="page-116-1"></span>**10.1.6 SecOCRxSecuredPdu**

*SWS Item* **ECUC\_SecOC\_00069 :**  *Container Name* SecOCRxSecuredPdu

*SWS Item* **ECUC\_SecOC\_00093 :**  *Name* SecOCAuthPduHeaderLength

*Parent Container* SecOCRxSecuredPdu

*Type* EcucIntegerParamDef

in the PDU.

SecOCRxSecuredPduCollectio

*Configuration Parameters* 

*Multiplicity* 0..1

*Range* 0 .. 4 *Default value* 0 *Post-Build Variant Value* false

*Container Name Multiplicity Scope / Dependency* 

<span id="page-116-0"></span>**10.1.5 SecOCRxSecuredPduLayer**

*SWS Item* **ECUC\_SecOC\_00041 :**  *Choice container Name* SecOCRxSecuredPduLayer

*Container Name Multiplicity Scope / Dependency* 

0..1

SecOCRxAuthenticPduLayer 1 This container specifies the Pdu that is transmitted by the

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

117 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

without verification.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

<span id="page-117-0"></span>*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SecOC\_00092 :** 

*Parent Container* SecOCRxSecuredPdu

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SecOC\_00042 :** 

*Parent Container* SecOCRxSecuredPdu *Description* Reference to the global Pdu.

*Type* Reference to [ Pdu ]

*Name* SecOCRxSecuredLayerPduRef

**10.1.7 SecOCRxSecuredPduCollection**

*SWS Item* **ECUC\_SecOC\_00067 :** 

*Name* SecOCSecuredRxPduVerification

*SWS Item* **ECUC\_SecOC\_00043 :**  *Name* SecOCRxSecuredLayerPduId

*Parent Container* SecOCRxSecuredPdu

*Link time* -- *Post-build time* --

*Description* PDU identifier assigned by SecOC module. Used by PduR for SecOC\_PduRRxIndication.

> *Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* This parameter defines whether the signature authentication or MAC

verification shall be performed on this Secured I-PDU. If set to false, the SecOC module extracts the Authentic I-PDU from the Secured I-PDU

118 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

This container specifies two Pdus that are received by the SecOC module

SecOCRxAuthenticPdu contains the original Authentic I-PDU, i.e. the secured data, and the SecOCRxCryptographicPdu contains the

verification shall be performed on this Secured I-PDU. If set to false, the SecOC module extracts the Authentic I-PDU from the Secured I-PDU

> This container specifies the PDU (that is received by the SecOC module from the PduR) which contains the Secured I-

SecOC links an Authentic I-PDU and Cryptographic I-PDU together by repeating a specific part (Message Linker) of the

PDU Header and the Authentic I-PDU.

by the SecOC module from the PduR.

Authentic I-PDU in the Cryptographic I-PDU.

SecOCRxCryptographicPdu 1 This container specifies the Cryptographic Pdu that is received

*Description* This container specifies the Cryptographic Pdu that is received by the

*Description* PDU identifier of the Cryptographic I-PDU assigned by SecOC module. Used by PduR for SecOC\_PduRRxIndication.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

SecOC module from the PduR.

from the PduR and a message linking between them.

Authenticator, i.e. the actual Authentication Information.

*Description* This parameter defines whether the signature authentication or MAC

*Container Name* SecOCRxSecuredPduCollection

*SWS Item* **ECUC\_SecOC\_00092 :** 

*Type* EcucBooleanParamDef

*Name* SecOCSecuredRxPduVerification *Parent Container* SecOCRxSecuredPduCollection

without verification.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

**10.1.8 SecOCRxCryptographicPdu**

*SWS Item* **ECUC\_SecOC\_00064 :**  *Container Name* SecOCRxCryptographicPdu

*SWS Item* **ECUC\_SecOC\_00065 :**  *Name* SecOCRxCryptographicPduId *Parent Container* SecOCRxCryptographicPdu

*Link time* -- *Post-build time* --

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Included Containers* 

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

SecOCRxAuthenticPdu 1

<span id="page-118-0"></span>SecOCUseMessageLink 0..1

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

119 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* This container specifies the Pdu that is transmitted by the SecOC module to the PduR after the Mac was verified.

*Range* SECOC\_IFPDU SECOC\_IFPDU Interface communication

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

API

communication API

SECOC\_TPPDU SECOC\_TPPDU Transport Protocol

*Description* This parameter defines API Type to use for communication with PduR.

*Scope / Dependency* scope: local

*Multiplicity* 1

<span id="page-119-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SecOC\_00066 :**  *Name* SecOCRxCryptographicPduRef *Parent Container* SecOCRxCryptographicPdu *Description* Reference to the global Pdu.

*Type* Reference to [ Pdu ]

**10.1.9 SecOCRxAuthenticPduLayer**

*SWS Item* **ECUC\_SecOC\_00044 :**  *Container Name* SecOCRxAuthenticPduLayer

*SWS Item* **ECUC\_SecOC\_00075 :** 

*Parent Container* SecOCRxAuthenticPduLayer

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_SecOC\_00045 :** 

*Type* Reference to [ Pdu ]

*Name* SecOCRxAuthenticLayerPduRef *Parent Container* SecOCRxAuthenticPduLayer *Description* Reference to the global Pdu.

*Name* SecOCPduType

120 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

This container specifies the PDU (that is received by the SecOC module from the PduR) which contains the Secured I-PDU Header and the

Header in the Secured I-PDU. The length of zero means there's no header

*Scope / Dependency* scope: local

**10.1.10 SecOCRxAuthenticPdu**

*SWS Item* **ECUC\_SecOC\_00061 :**  *Container Name* SecOCRxAuthenticPdu

*SWS Item* **ECUC\_SecOC\_00093 :**  *Name* SecOCAuthPduHeaderLength *Parent Container* SecOCRxAuthenticPdu

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00062 :**  *Name* SecOCRxAuthenticPduId *Parent Container* SecOCRxAuthenticPdu

Authentic I-PDU.

in the PDU.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter indicates the length (in bytes) of the Secured I-PDU

*Link time* -- *Post-build time* --

*Description* PDU identifier of the Authentic I-PDU assigned by SecOC module. Used by PduR for SecOC\_PduRRxIndication.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

<span id="page-120-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Range* 0 .. 4 *Default value* 0 *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* true

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SecOC\_00063 :**  *Name* SecOCRxAuthenticPduRef *Parent Container* SecOCRxAuthenticPdu *Description* Reference to the global Pdu.

*Type* Reference to [ Pdu ]

*Scope / Dependency* scope: local

*Description* 

121 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Contains the parameters to configure the TxPdus to be secured by the

*Description* This parameter specifies the number of authentication build attempts.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This parameter defines the length in bits of the authentication code to be included in the payload of the Secured I-PDU.

> *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Scope / Dependency* scope: local

<span id="page-121-0"></span>**10.1.11 SecOCTxPduProcessing**

*SWS Item* **ECUC\_SecOC\_00012 :**  *Container Name* SecOCTxPduProcessing

*SWS Item* **ECUC\_SecOC\_00079 :** 

*Parent Container* SecOCTxPduProcessing

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00018 :**  *Name* SecOCAuthInfoTxLength *Parent Container* SecOCTxPduProcessing

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00014 :** 

*Parent Container* SecOCTxPduProcessing

*Type* EcucIntegerParamDef

PDU.

*Name* SecOCAuthenticationBuildAttempts

SecOC module.

*Value Configuration Class Pre-compile time* X All Variants

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*Name* SecOCDataId

*Range* 0 .. 65535

*Range* 0 .. 65535

*Scope / Dependency* scope: local

122 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description* This parameter defines a unique numerical identifier for the Secured I-

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This parameter defines the Id of the Freshness Value.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This parameter defines the length in bits of the Freshness Value to be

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

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 64 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 64 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SecOC\_00021 :**  *Name* SecOCFreshnessValueId *Parent Container* SecOCTxPduProcessing

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00015 :**  *Name* SecOCFreshnessValueLength *Parent Container* SecOCTxPduProcessing

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00016 :** 

*Parent Container* SecOCTxPduProcessing

*Type* EcucIntegerParamDef

*Name* SecOCFreshnessValueTxLength

123 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

truncated freshness info instead of generating this by SecOC In this case, SecOC shall add this data to the Authentic PDU instead of truncating the

SecOCFreshnessCounterLength

*Link time* -- *Post-build time* --

shall be called for this PDU.

*Link time* -- *Post-build time* --

*Description* This reference is used to collect Pdus that are using the same SecOC

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter specifies if the Tx query freshness function provides the

*Description* A Boolean value that indicates if the function SecOC\_SPduTxConfirmation

*SWS Item* **ECUC\_SecOC\_00084 :** 

*Parent Container* SecOCTxPduProcessing

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SecOC\_00085 :**  *Name* SecOCUseTxConfirmation *Parent Container* SecOCTxPduProcessing

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_SecOC\_00010 :**  *Name* SecOCSameBufferPduRef *Parent Container* SecOCTxPduProcessing

buffer.

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SecOC\_00013 :** 

*Name* SecOCTxAuthServiceConfigRef *Parent Container* SecOCTxPduProcessing

*Multiplicity Configuration* 

*Multiplicity* 1

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Name* SecOCProvideTxTruncatedFreshnessValue

freshness value.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ SecOCSameBufferPduCollection ]

*Value Configuration Class Pre-compile time* X All Variants

authentication.

124 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description* This reference is used to define which crypto service function is called for

This container specifies the Pdu that is received by the SecOC module from the PduR. For this Pdu the Mac generation is

This container specifies an area in the Authentic I-Pdu that will be the input to the Authenticator generation algorithm. If this container does not exist in the configuration the complete Authentic I-Pdu will be the input to the Authenticator

SecOC module to the PduR after the Mac was generated.

*Type* Symbolic name reference to [ CsmJob ]

*Container Name Multiplicity Scope / Dependency* 

<span id="page-124-0"></span>**10.1.12 SecOCTxAuthenticPduLayer**

*SWS Item* **ECUC\_SecOC\_00023 :**  *Container Name* SecOCTxAuthenticPduLayer

*SWS Item* **ECUC\_SecOC\_00075 :** 

*Parent Container* SecOCTxAuthenticPduLayer

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_SecOC\_00026 :**  *Name* SecOCTxAuthenticLayerPduId *Parent Container* SecOCTxAuthenticPduLayer

*Name* SecOCPduType

provided.

generation algorithm. SecOCTxSecuredPduLayer 1 This container specifies the Pdu that is transmitted by the

*Description* This container specifies the Pdu that is received by the SecOC module

*Range* SECOC\_IFPDU SECOC\_IFPDU Interface communication

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* PDU identifier assigned by SecOC module. Used by PduR for

SecOC\_PduRTransmit.

*Description* This parameter defines API Type to use for communication with PduR.

from the PduR. For this Pdu the Mac generation is provided.

API

communication API

SECOC\_TPPDU SECOC\_TPPDU Transport Protocol

*Post-Build Variant Value* false

SecOCTxAuthenticPduLayer 1

SecOCTxPduSecuredArea 0..1

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Scope / Dependency* 

*Included Containers* 

125 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

This container specifies one Pdu that is transmitted by the SecOC module to the PduR after the Mac was generated.

This container specifies the Pdu that is transmitted by the SecOC module to the PduR after the Mac was generated.

This Pdu contains the cryptographic information.

Two separate Pdus are transmitted to the PduR: Authentic I-PDU and Cryptographic I-PDU.

This container specifies one Pdu that is transmitted by the SecOC module

Header in the Secured I-PDU. The length of zero means there's no header

to the PduR after the Mac was generated. This Pdu contains the

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Multiplicity* 1

<span id="page-125-0"></span>*No Included Containers* 

*Container Choices* 

<span id="page-125-1"></span>n

*Description* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

SecOCTxSecuredPdu 0..1

**10.1.14 SecOCTxSecuredPdu**

*SWS Item* **ECUC\_SecOC\_00070 :**  *Container Name* SecOCTxSecuredPdu

*SWS Item* **ECUC\_SecOC\_00093 :**  *Name* SecOCAuthPduHeaderLength

in the PDU.

*Parent Container* SecOCTxSecuredPdu

SecOCTxSecuredPduCollectio

*Configuration Parameters* 

*SWS Item* **ECUC\_SecOC\_00025 :** 

*Type* Reference to [ Pdu ]

**10.1.13 SecOCTxSecuredPduLayer**

*Container Name Multiplicity Scope / Dependency* 

0..1

cryptographic information.

*SWS Item* **ECUC\_SecOC\_00024 :**  *Choice container Name* SecOCTxSecuredPduLayer

*Name* SecOCTxAuthenticLayerPduRef *Parent Container* SecOCTxAuthenticPduLayer *Description* Reference to the global Pdu.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* This container specifies the Pdu that is transmitted by the SecOC module to the PduR after the Mac was generated.

126 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description* This parameter indicates the length (in bytes) of the Secured I-PDU

*Multiplicity* 0..1

*Range* 0 .. 4 *Default value* 0 *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

<span id="page-126-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Included Containers* 

*Description* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SecOC\_00027 :**  *Name* SecOCTxSecuredLayerPduRef

*Parent Container* SecOCTxSecuredPdu *Description* Reference to the global Pdu.

*Type* Reference to [ Pdu ]

**10.1.15 SecOCTxSecuredPduCollection**

*Container Name* SecOCTxSecuredPduCollection

*Container Name Multiplicity Scope / Dependency* 

transmitted to the PduR:

*SWS Item* **ECUC\_SecOC\_00071 :** 

*Scope / Dependency* scope: local

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00028 :**  *Name* SecOCTxSecuredLayerPduId

*Parent Container* SecOCTxSecuredPdu

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* PDU identifier assigned by SecOC module. Used by PduR for confirmation

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

(SecOC\_PduRTxConfirmation) and for TriggerTransmit.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This container specifies the Pdu that is transmitted by the SecOC module to the PduR after the Mac was generated. Two separate Pdus are

SecOC module to the PduR) which contains the Secured I-

127 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SecOCTxAuthenticPdu 1 This container specifies the PDU (that is transmitted by the

Authentic I-PDU and Cryptographic I-PDU.

This container specifies the Cryptographic Pdu that is transmitted by the SecOC module to the PduR after the Mac

SecOC links an Authentic I-PDU and Cryptographic I-PDU together by repeating a specific part (Message Linker) of the

PDU Header and the Authentic I-PDU.

Authentic I-PDU in the Cryptographic I-PDU.

This container specifies the PDU (that is transmitted by the SecOC module to the PduR) which contains the Secured I-PDU Header and the Authentic

Header in the Secured I-PDU. The length of zero means there's no header

was generated.

*Description* This parameter indicates the length (in bytes) of the Secured I-PDU

*Link time* -- *Post-build time* --

SecOCTxCryptographicPdu 1

SecOCUseMessageLink 0..1

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Range* 0 .. 4 *Default value* 0 *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SecOC\_00056 :**  *Name* SecOCTxAuthenticPduRef *Parent Container* SecOCTxAuthenticPdu

*Scope / Dependency* scope: local

<span id="page-127-0"></span>**10.1.16 SecOCTxAuthenticPdu**

*SWS Item* **ECUC\_SecOC\_00072 :**  *Container Name* SecOCTxAuthenticPdu

*SWS Item* **ECUC\_SecOC\_00093 :**  *Name* SecOCAuthPduHeaderLength *Parent Container* SecOCTxAuthenticPdu

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00055 :**  *Name* SecOCTxAuthenticPduId *Parent Container* SecOCTxAuthenticPdu

I-PDU.

in the PDU.

*Value Configuration Class Pre-compile time* X All Variants

TriggerTransmit.

*Value Configuration Class Pre-compile time* X All Variants

128 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description* PDU identifier of the Authentic I-PDU assigned by SecOC module. Used

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

by PduR for confirmation (SecOC\_PduRTxConfirmation) and for

*Description* Reference to the global Pdu.

**10.1.17 SecOCTxCryptographicPdu**

*SWS Item* **ECUC\_SecOC\_00073 :**  *Container Name* SecOCTxCryptographicPdu

*SWS Item* **ECUC\_SecOC\_00057 :**  *Name* SecOCTxCryptographicPduId *Parent Container* SecOCTxCryptographicPdu

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This container specifies the Cryptographic Pdu that is transmitted by the

*Description* PDU identifier of the Cryptographic I-PDU assigned by SecOC module.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

TriggerTransmit.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

SecOC module to the PduR after the Mac was generated.

Used by PduR for confirmation (SecOC\_PduRTxConfirmation) and for

*Type* Reference to [ Pdu ]

*Multiplicity* 1

<span id="page-128-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SecOC\_00058 :**  *Name* SecOCTxCryptographicPduRef *Parent Container* SecOCTxCryptographicPdu *Description* Reference to the global Pdu.

*Type* Reference to [ Pdu ]

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

129 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

SecOC links an Authentic I-PDU and Cryptographic I-PDU together by repeating a specific part (Message Linker) of the Authentic I-PDU in the

**10.1.18 SecOCUseMessageLink**

<span id="page-129-0"></span>*SWS Item* **ECUC\_SecOC\_00074 :**  *Container Name* SecOCUseMessageLink

*SWS Item* **ECUC\_SecOC\_00060 :**  *Name* SecOCMessageLinkLen *Parent Container* SecOCUseMessageLink

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SecOC\_00059 :**  *Name* SecOCMessageLinkPos *Parent Container* SecOCUseMessageLink

*Type* EcucIntegerParamDef

**10.1.19 SecOCTxPduSecuredArea**

*SWS Item* **ECUC\_SecOC\_00086 :**  *Container Name* SecOCTxPduSecuredArea

*SWS Item* **ECUC\_SecOC\_00088 :**  *Name* SecOCSecuredTxPduLength *Parent Container* SecOCTxPduSecuredArea

Cryptographic I-PDU.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Length of the Message Linker inside the Authentic I-PDU in bits.

*Link time* -- *Post-build time* --

*Description* The position of the Message Linker inside the Authentic I-PDU in bits.

*Link time* -- *Post-build time* --

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

<span id="page-129-1"></span>*No Included Containers* 

*Configuration Parameters* 

*Description* 

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

130 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Description* This parameter defines the length (in bytes) of the area within the Pdu

Authenticator generation algorithm.

This container specifies an area in the Authentic I-Pdu that will be the input to the Authenticator generation algorithm. If this container does not exist in the configuration the complete Authentic I-Pdu will be the input to the

which shall be secured

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

the Pdu which shall be secured

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

Authenticator verification algorithm.

*Description* This parameter defines the length (in bytes) of the area within the Pdu

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

which is secured

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This container specifies an area in the Authentic I-Pdu that will be the input to the Authenticator verification algorithm. If this container does not exist in the configuration the complete Authentic I-Pdu will be the input to the

*Description* This parameter defines the start position (offset in bytes) of the area within

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* 0 *Post-Build Variant Value* true

<span id="page-130-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Description* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_SecOC\_00087 :**  *Name* SecOCSecuredTxPduOffset *Parent Container* SecOCTxPduSecuredArea

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

**10.1.20 SecOCRxPduSecuredArea**

*SWS Item* **ECUC\_SecOC\_00089 :**  *Container Name* SecOCRxPduSecuredArea

*SWS Item* **ECUC\_SecOC\_00091 :**  *Name* SecOCSecuredRxPduLength *Parent Container* SecOCRxPduSecuredArea

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

131 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* This parameter defines the start position (offset in bytes) of the area within

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

the Pdu which is secured

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

For details, refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

*SWS Item* **ECUC\_SecOC\_00090 :**  *Name* SecOCSecuredRxPduOffset *Parent Container* SecOCRxPduSecuredArea

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Multiplicity* 1

*Default value* 0 *Post-Build Variant Value* true

*No Included Containers* 

*Scope / Dependency* scope: local

<span id="page-131-0"></span>**10.2Published Information**

132 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

<span id="page-132-0"></span>**11 Annex A: Application hints for the development of SW-**

specification provides the required interfaces to request the freshness value either for

The freshness value is provided to SecOC either by a SW-C or CD. SecOC

transmission or for reception of a Secured I-PDU and the required interfaces to propagate the information of a failed or successful transmission or reception. There

are several ways to construct and synchronize freshness value across ECUs.

<span id="page-132-2"></span>**11.2Freshness Value Based on Single Freshness Counter**

The Software Component Freshness Value Manager (FVM) shall provide the

The FV construction is based on Freshness Counters and maps the concept described (primarily) in Chapter 7.1.1.3 of the specification of module Secure

AUTOSAR Release 4.2.2 ("AUTOSAR\_SWS\_SecureOnboardCommunication.pdf").

The FVM shall provide a Freshness Counter for each configured Freshness Value ID

When using a Freshness Counter instead of a Timestamp, the Freshness Counter is

(parameter SecOCFreshnessValueId and SecOCSecondaryFreshnessValueId).

incremented prior to providing the authentication information to SecOC on the

The Freshness Counter has to be incremented for each outgoing message that is intended to be recognized as an individual incoming message on the receiver side. On the receiver side, the MAC verification of each received message including the

To properly ensure freshness, the Freshness Counter on both sides of the

communication channel should be incremented synchronically.

counter update shall be performed exactly once.

This chapter specifies three use cases (UC\_SecOC\_00200, UC\_SecOC\_00201, UC\_SecOC\_00202) that describe different ways how a freshness value shall be

**C Freshness Value Manager**

constructed.

⌋ ()

Construction

receiver side.

**[UC\_SecOC\_00200]** ⌈

Freshness Value (FV) to SecOC.

Onboard Communication in

<span id="page-132-1"></span>**11.1Overview of freshness value construction**

133 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

The FVM shall increment the Freshness Counter corresponding to

of the Secured I-PDU by calling the PduR for further routing.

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

**[UC\_SecOC\_00201]** ⌈

Freshness Value (FV) to SecOC.

Onboard Communication in

SecOCFreshnessValueID by 1 (CNT ++) only if SecOC has started the transmission

If the transmission of the Secured I-PDU has been cancelled before, FVM should not

increment the Freshness Counter corresponding to SecOCFreshnessValueID.

Please note that when Freshness Counters are used as a FV, the FVM may allow

The FVM module shall construct Freshness Verify Value (i.e. the Freshness Value to

Freshness Value is transmitted in the secured I-PDU, it needs to be verified that the

Freshness Value. If it is not larger than the last stored notion of the Freshness Value,

Otherwise, constructing the Authentication Verify Counter is defined as outlined by

be used for Verification) and provide it to SecOC. In the event the complete

constructed FreshnessVerifyValue is larger than the last stored notion of the

the FVM shall stop the verification and drop the Secured I-PDU.

FreshnessVerifyValue = FreshnessValue parsed from Secured I-PDU;

FreshnessValue corresponding to SecOCFreshnessValueID)

If (FreshnessValue parsed from Secured I-PDU > least significant bits of

SecOCFreshnessValueID | FreshnessValue parsed from Secured I-PDU;

SecOCFreshnessValueID + 1 | FreshnessValue parsed from payload;

FreshnessVerifyValue = most significant bits of FreshnessValue corresponding to

FreshnessVerifyValue = most significant bits of FreshnessValue corresponding to

<span id="page-133-0"></span>**11.3Freshness Value Based on Single Freshness Timestamp**

The Software Component Freshness Value Manager (FVM) shall provide the

If (SecOCFreshnessValueTxLength = FreshnessValueLength)

134 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

AUTOSAR Release 4.2.2 ("AUTOSAR\_SWS\_SecureOnboardCommunication.pdf").

The FV construction is based on Freshness Timestamps (or Timers) and maps the concept described (primarily) in Chapter 7.1.1.3 of the specification of module Secure

The global synchronized time can be used as base for the Freshness Timestamp,.

receivers. Therefore its value can be used as Freshness Value with the advantage that it does not necessarily need to be transmitted within the Secured PDU itself and

The FVM has to consider the resolution and precision of the used global time values.

Please note that when Freshness Timestamps are used as a FV, the FVM may allow

The SecOC module shall construct Freshness Verify Value (i.e. the Freshness Value to be used for Verification) and provide it to SecOC. In case of complete Freshness Value transmission, it needs to be verified that the constructed FreshnessVerifyValue is within the acceptance window defined by SecOCRxAcceptanceWindow. If it is not in that window, the SecOC module shall stop the verification and drop the Secured I-

Otherwise, constructing the Authentication Verify Value is defined as outlined by the

 If ((most significant bits of FreshnessValue corresponding to SecOCFreshnessValueID | FreshnessValue parsed from Secured I-PDU) < (max(0: (most significant bits of FreshnessValue corresponding to SecOCFreshnessValueID | least significant bits of FreshnessValue corresponding to SecOCFreshnessValueID) – SecOCRxAcceptanceWindow)))

FreshnessVerifyBaseValue = most significant bits of FreshnessValue corresponding to

FreshnessVerifyBaseValue = most significant bits of FreshnessValue corresponding to

FreshnessVerifyValue = FreshnessVerifyUpperValue = FreshnessVerifyLowerValue =

FreshnessVerifyBaseValue | FreshnessValue parsed from Secured I-PDU;

This global synchronized time will have the same value at the sender and all

it does not need to be transmitted for every sender and receiver individually.

⌋ ()

Source of global time values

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

Resolution and precision of global time values

the usage of an Acceptance Window mechanism.

If (SecOCFreshnessValueTxLength = FreshnessValueLength)

FreshnessVerifyValue = FreshnessValue parsed from Secured I-PDU;

135 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

<span id="page-135-0"></span>**11.4Freshness Value Based on Multiple Freshness Counters**

The Freshness Value Manager (FVM) (SW-C or CDD) provide the Freshness Value (FV) to SecOC. FVM supports a master-slave synchronization mechanism for FV.

The figure below shows the relationship between FV management master ECU and

FV management master ECU

Sender ECU Receiver ECU

**Figure X19: FvMaster Relationship Sender/Receiver ECU**

Construction of Freshness value from decoupled counters.

**[UC\_SecOC\_00202]** ⌈

slave (Sender / Receiver) ECU.

*Entity Description*

PDU.

Sender ECU (Sender)

Receiver ECU (Receiver)

FV management master ECU (FvMaster)

management master methods.

⌋ ()

136 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

synchronization function. This will make it possible to implement the following two FV

**Table X1 - FvMaster Relationship Sender/Receiver ECU**

Sends a Secured I-PDU to the receiver ECU.

Receives a Secured I-PDU.

all of the sender and receiver ECUs.

FVM shall have a master synchronization function and a slave-transmission

Receives the synchronization message (TripResetSyncMsg) from the FV management master ECU and constructs the freshness value required to send the Secured I-PDU.

Receives the synchronization message (TripResetSyncMsg) from the FV management master ECU and constructs the freshness value required to verify the received Secured I-

Sends the synchronization message (TripResetSyncMsg) to

AUTOSAR CP Release 4.3.1

Slave ECU

In this configuration, the system has only one FV management master ECU. For the system configuration and the entity list, see Figure X19 and Table X1, respectively.

In this configuration, the system has multiple FV management master ECUs for the same number of sender ECUs. It means that a Sender ECU doubles as the FV management master entity ECU for secured I-PDUs which the Sender ECU

manages. The system configuration and the entity list of the multi FV management

**Figure X20: System Configuration for Multi FV Manager Master Method**

**Table X2 - Entity List for Multi FV Manager Master Method**

A receiver ECU receives a synchronization message from a Sender ECU which sends secured I-PDUs which the receiver wants to get. If it receives messages from multiple sender ECUs, then it receives synchronization messages from the multiple

the receiver ECU.

Sender ECU and FV management master ECU M

Sender ECU and FV management master ECU 1

Receives a Secured I-PDU.

Sends a Secured I-PDU to the receiver ECU.

Sends the synchronization message (TripResetSyncMsg) to

Receiver ECU 1

Receiver ECU N

Receives the synchronization message(TripResetSyncMsg).

1. Single FV management master method

2. Multi FV management master method

master method are as follows.

Entity Description

Sender ECU and FV management master

(Sender&FvMaster)

Receiver ECU (Receiver)

sender ECUs.

ECU

Note:

137 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

<span id="page-137-0"></span>**11.4.1 Definition of Freshness Value**

Software Component FVM provides the FV to SecOC constructed from separete

**Figure X21: Structure of FreshnessValue**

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

138 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

receiver ECU. The receiver ECU maintains this value.

"MsgCntLower" refers to the range that is included in the truncated

This flag is updated in synchronization with the reset counter. It is the ResetFlagLength(bit) value from the lower end of the reset

> trip counter reaches the maximum value. Under the erroneous situation such as miss-synchronous counter between FV master and slave around upper limit of trip counter, this window parameter would work

effectively to recover the situation as a robustness. To understand further mechanism, see clause 11.4.1.2.

*Initial value Counter* 

FV management master ECU: **1** Slave ECU: 0

FV management master ECU: **1** Slave ECU: 0

Slave ECU: 0 MsgCntLength

*length*

TripCntLength Max 24 bit

ResetCntLength Max 24bit

Max 48 bit

freshness value for Message Counter transmission (inside

"MsgCntUpper" refers to the range that is not included in the truncated freshness value for Message Counter transmission

**Table X3 - Structure of Freshness Value**

ClearAcceptanceWindow Permissible range for a counter initialization when the

**Table X4 – Abbreviation of FVM variable**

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

139 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

initialized.

(It follows the reset counter, as it is the ResetFlagLength(bit)

**Table X5 - Behavior of counters used to construct freshness value** Note: The Length of Freshness Value (SecOCFreshnessValueLength) cannot exceed 64 bits, so the lengths of each of the three counters (Trip Counter, Reset Counter, Message Counter) and reset flag must be adopted individually, to match this requirement that their total length does not exceed 64 bits.

value from the lower end of the reset counter.)

Reset Flag (ResetFlag)

Note:

longer be detected.

1. FV management master ECU

At the maximum value of the trip counter

-

140 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

When an increment condition of the trip counter occurs at the maximum value of

**Figure X22: Behavior example of freshness value (TripCnt, RstCnt, MsgCnt, ResetFlag)**

Figure X22 shows an example of the case where "ResetFlagLength is 2 bits, and MsgCntLower is 2 bits". Be careful to design the counter values whose maximum is

If each of the counters that constitute the freshness value reaches its maximum value, the following procedures are taken. In addition, the slave ECU notifies the upstream module that the message counter value has reached the maximum value. [Reason] Even when one of the counters that constitute the freshness value reaches

its maximum value, it may still be desirable to continue the communication. [Reason] When any counter reaches its maximum value, replay attacks can no

never reached in order to prevent attacks such as replay.

AUTOSAR CP Release 4.3.1

h Max 2bit

ResetFlagLengt

the trip counter, the trip counter and the reset counter are returned to their initial

When an increment condition of the reset counter occurs at the maximum value

The synchronization message is sent even at the maximum value of the reset counter. Even though FV is still overflowed notifying to upper layer application or

communicate with other ECUs under limited circumstance. For the purpose of synchronization with the Slave ECU, FV Master is fixing the counter value on the upper limit to wait for re-sync from Slave ECU side, thus master ECU periodically

If both Conditions 1 and 2 below are established, the synchronization message is

If the verification result is OK, the latest values of the trip counter and reset counter are updated with the received trip counter and reset counter values. In addition, the previously sent value and previously received value of each

"Maximum value of the trip counter" – "ClearAcceptanceWindow" ≤ "Latest value of the trip counter maintained by the slave ECU"

of the reset counter, the reset counter is fixed to the maximum value.

diagnostic system, there are some use case which wants to continue to

try to send TripResetSyncMsg with fixed RstCnt until re-sync succeeds.

values.

2. Slave ECU

Condition 1:

Condition 2:

maximum value.

with the maximum value.

At the maximum value of the reset counter

At the maximum value of the trip counter

counter are returned to the initial values.

≤ "Maximum value of the trip counter"

≤ "Initial value + ClearAcceptanceWindow"

At the maximum value of the reset counter

"Initial value of the trip counter"

received and authenticator verification is performed.

≤ "Trip counter value in the synchronization message"

141 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

The sender ECU generates an authenticator by fixing the message counter to the

The receiver ECU verifies the authenticator by overwriting the message counter

[Reason] This is to provide a permissible range (ClearAcceptanceWindow), taking into consideration cases where the trip counters of the FV management master ECU and slave ECU deviate from each other around the maximum value.

The sender ECU generates an authenticator by fixing the message counter to the

The receiver ECU verifies the authenticator by overwriting the message counter

The FV management master ECU and slave ECU handle the synchronization

The message used to synchronize the trip counter with the reset counter is sent from the FV management master ECU to the slave ECU. It is desirable to use the same

**Figure X23: Format of the synchronization message (TripResetSyncMsg)**

The FV management master ECU performs the following processes at ECU startup,

Set the trip counter to the initial value at the first startup or when the trip counter value

At the maximum value of the message counter

<span id="page-141-0"></span>**11.4.2 Synchronization Message Format**

messages that comply with the following format.

message for the trip counter and reset counter.

<span id="page-141-1"></span>**11.4.3 Processing of FV Management Master**

Obtain the trip counter value that is stored in the nonvolatile memory.

**11.4.3.1 Processing of Initialization**

Set the reset counter to the initial value.

cannot be read from the nonvolatile memory.

on wakeup or ECU reset.

RAM buffering.

maximum value.

Note:

with the maximum value.

142 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

When the trip counter is incremented, the FV management master ECU stores the incremented value to the nonvolatile memory. It might be better that the trip counter is stored in secure flash to prevent from malicious manipulation as an option, using

Send synchronization message

**11.4.3.2 Sending of Synchronization Message**

sent at startup, it sends them immediately.

<span id="page-142-0"></span>**11.4.4 Processing of Slave ECUs**

Complete reception preparation

following design values for counters:

ECU.

ECU

X21.

Trip Counter (TripCnt)

Communication power ON

Reset Counter (ResetCnt)

Freshness Value (FV)

The FV management master ECU sends the trip counter and reset counter that it manages to the slaveECU periodically (every ResetCycle). However, if they can be

> Send synchronization message

Complete transmission preparation

**Figure X24: Transmission Timing of Synchronization Message**

Software Component Freshness Value Manager [FVM] shall implement and store the

*Design Value Description Update condition*

successfully from FV management master

successfully from FV management master

The structure of FV is according to Figure

Latest Trip Counter value received

Latest Reset Counter value received

Freshness Value maintained for each

Before a Secured I-PDU is sent (when SecOC requests FV to be provided), it holds the value used in the transmission of the previous Secured I-PDU. After it is sent (when SecOC sends a notification of the transmission of the Secured I-PDU), the value is updated with the value provided to

message to be secured.

Transmission message:

SecOC for transmission.

Reception message:

143 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Before a Secured I-PDU is received (when SecOC requests FV to be provided), it

AUTOSAR CP Release 4.3.1

Send synchronization message

Successful reception

TripResetSyncMsg

TripResetSyncMsg

verification

SecOC notification of the start of Secured I-PDU transmission or, SecOC notification of successful MAC

Successful reception

of

of

holds the value used for verification at the reception of the previous Secured I-PDU. After it is received (when SecOC sends a notification of successful MAC verification),

**Table X6 - Design Value for Counter**

Latest Trip Counter or Reset Counter refers to the values received from FV

 Received Reset Flag or Message Counter refers to truncated freshness value used to build the Authentication Information as described by SecOC.

> Reset Counter [ResetCnt] **Latest**

> > Message Counter

Reset Flag [ResetFlag] **Previous**

[MsgCnt] **Previous**

 Previous Trip Counter, Reset Counter, Message Counter and Reset Flag refers to the individual freshness values used for previous authentication

Trip Counter and Reset Counter provided by FV management master ECU and

**Figure X25: Trip Counter and Reset Counter**

Freshness Value for each secured I-PDU that is provided to SecOC by FVM and it

Trip Counter [TripCnt] **Latest**

consists of Trip Counter, Reset Counter, Message Counter, Reset Flag.

Freshness Value [FV] For each secured message. It holds the value used for

**Table X7 – Freshness Value for each secured message**

The slave ECU performs the following processes at ECU startup, on wakeup or ECU

Obtain the trip counter value that is stored in the non-volatile memory, and then

Reset Counter [ResetCntPdu] **Previous**

previous transmission or reception of a secured I-PDU.

**11.4.4.1 Processing of Initialization**

set it to the latest value.

the value is updated with the value provided to SecOC for reception.

.

**Explanation:**

stored by FVM.

Trip Counter [TripCntPdu] **Previous**

reset.

management master ECU

generation or verification.

144 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Set the initial value to the latest value of the trip counter at the first startup, or when the trip counter value cannot be read from the non-volatile memory.

Set the latest value of the reset counter to the initial value.

**11.4.4.2 Receiving of Synchronization Message**

following processes to complete the synchronization process.

(TripResetSyncMsg) are sent and received at full length.

received trip counter value and reset counter value.

notifies the application and discards the reception message.

the non-volatile memory. It is preferable that the value is stored securely.

values.

receiver ECU.

Freshness value".

Note:

Note:

Set all the previously sent values and previously received values to the initial

The latest value of the trip counter has been saved in the non-volatile memory. Both latest and previous trip value in volatile memory are initialized based on the trip counter in the non-volatile memory. In this context, the previous value refers to the previously sent value for the sender ECU, or the previously received value for the

When the synchronization message is received, the slave ECU performs the

1. SecOC obtains the freshness value for verification from FVM. FVM compares the freshness value in the method described in [UC\_SecOC\_00200], and constructs the freshness value for verification, because it is assumed that the trip counter value and reset counter value in the synchronization message

2. SecOC constructs the authentication data, which consists of "Message ID |

**Figure X26: Example of Authentication Data Structure of Synchronization Message (TripResetSyncMsg)**

Add 0-padding to the free space to achieve a full byte unit (4 bits in the case above)

3. SecOC verifies the authenticator and notifies FVM of the verification result. If the verification result is OK, FVM updates the received trip counter value and reset counter value as the latest values. SecOC also notifies the application of the

4. If the verification result fails (NG), SecOC does not perform re-verification, but

145 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

When the trip counter is incremented, the application stores the incremented value to

Message Counter Reset Flag

**Inittial Value +1 The** 

**The** 

**sent value)**

**Previously sent** 

**value +1**

**11.4.4.3 Construction of Freshness Value for Transmission**

Trip Counter | Reset Counter comparison

Latest value= Previously sent value

Latest value ≠ Previously sent value

three results.

(1) Reset flag comparison

Received value

Format 3 Latest value >

Received value

Format 1 Latest value =

Format 1 Latest value-1 =

Construction Format

Trip Counter

**Previously sent value**

**Latest value**

1. Reset flag comparison (see Figure X29) 2. Trip counter and reset counter comparison 3. Message counter (lower end) comparison

> (2) Trip counter | reset counter comparison

Latest value = Previously received value

Format 2 Previously received value >=

Previously received value

Latest value-1 = Previously received value

Format 2 Previously received value >=

The "|" symbol means a connection.

the previously sent value.

(\*1)

constructs the freshness value for transmission according to Table X8.

Reset Counter

**Latest value**

**11.4.4.4 Construction of Freshness Value for Reception**

\*1 - Compare the latest values and previously sent values of the trip counter and reset counter.

**Table X8 - Construction of Freshness Value (FV) for Tx**

When SecOC sends a transmission start notification, FVM maintains the constructed freshness value for transmission (trip counter, reset counter, message counter) as

When SecOC requests to obtain the freshness value for verification, FVM constructs the freshness value for verification according to Table X9, based on the following

Condition Construction of freshness value for verification

Trip Counter

Previously Received value

Previously Received value

> Latest value

Previously Received value

Previously Received value

Reset Counter

Previously Received value

Previously Received value

Latest

Previously Received value

Previously Received value

value <sup>0</sup>

Message Counter (Upper) (\*1)

Previously Received value

Previously received value+1

Previously Received value

Previously received value+1

Message Counter (Lower) (\*2)

Received value

Received value

Received value

Received value

Received value

(3) Message counter (lower end) comparison (\*3)

Previously received value < Received value (no carry)

Received value (with carry)

-

Previously received value < Received value (no carry)

Received value (with carry)

**Previously sent value**

When SecOC requests to obtain the freshness value for transmission, FVM

Construction of Freshness Value for Transmission

146 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

Format 3 Latest value-1 > - Latest Latest 0 Received

AUTOSAR CP Release 4.3.1

**ResetFlagLength(bit) value from the lower end of the reset counter (previously** 

**ResetFlagLength(bit) value from the lower end of the reset counter (latest value)**

Previously Received value

Previously Received value

> Latest value

Previously Received value

Previously Received value

> Latest value

Previously Received value

Previously Received value

> Latest value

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

**Table X9 - Construction of Freshness Value (FV) for Rx**

The sequence for constructing the freshness value for verification, and the reset flag

Format 1 Latest value+1 =

Format 1 Latest value-2 =

Format 1 Latest value+2 =

Note:

produced.

Received value

Format 3 Latest value+1 >

Format 3 Latest value-2 >

Format 3 Latest value+2 >

Received value

Received value

147 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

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

value value-1 value

Previously Received value

Previously received value+1

Previously Received value

Previously received value+1

0

Previously Received value

Previously received value+1

Received value

Received value

Received value

Received value

Received value

Received value

Received value

Received value

Received value

Use X = 0 to perform the flow in Figure X28"

Use X = -1 to perform the flow in Figure X28"

Use X = +1 to perform the flow in Figure X28"

Use X = -2 to perform the flow in Figure X28"

Use X = +2 to perform the flow in Figure X28"

148 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

**Figure X27: Construction Order of Freshness Value for Verification 1**

Latest value +X >

Previously received value Latest value +X <

Construct freshness value for verification (Format 3)

Previously received value

> Return to "Figure X27" and perform the succeeding process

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

**Figure X28: Construction Order of Freshness Value for Verification 2**

Value comparison

Received value

149 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -

**Figure X29: Reset Flag Comparison Method** 

(1) Add +X to the latest value of the reset counter and construct the value for verification

SecOC uses the obtained freshness value for verification to construct authentication data and perform authenticator verification. If the verification result fails (NG), SecOC

For the method of constructing the freshness value for verification, see Figure X27. When SecOC sends a notification of the verification result (verification = OK), FVM maintains the constructed freshness value for verification as the previously received

re-constructs the freshness value for verification and performs re-verification.

(2) Take the bit length specified in [ResetFlagLength] from the LSB of the latest value of the reset counter +X, and compare it with the received value of the reset flag.

value.

<span id="page-149-0"></span>**A Not applicable requirements**

SRS\_BSW\_00470, SRS\_BSW\_00471, SRS\_BSW\_00472)

**[SWS\_SecOC\_00999]**⌈These requirements are not applicable to this specification. ⌋(SRS\_BSW\_00004, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00158, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00172, SRS\_BSW\_00300, SRS\_BSW\_00302, SRS\_BSW\_00304, SRS\_BSW\_00305, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00310, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_00318, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00327, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00346, SRS\_BSW\_00347, SRS\_BSW\_00360, SRS\_BSW\_00361, SRS\_BSW\_00371, SRS\_BSW\_00374, SRS\_BSW\_00375, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00379, SRS\_BSW\_00380, SRS\_BSW\_00383, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00401, SRS\_BSW\_00405, SRS\_BSW\_00406, SRS\_BSW\_00408, SRS\_BSW\_00409, SRS\_BSW\_00410, SRS\_BSW\_00411, SRS\_BSW\_00412, SRS\_BSW\_00413, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00439, SRS\_BSW\_00440, SRS\_BSW\_00441, SRS\_BSW\_00447, SRS\_BSW\_00448, SRS\_BSW\_00451, SRS\_BSW\_00452, SRS\_BSW\_00453, SRS\_BSW\_00454, SRS\_BSW\_00456, SRS\_BSW\_00458, SRS\_BSW\_00459, SRS\_BSW\_00460, SRS\_BSW\_00461, SRS\_BSW\_00462, SRS\_BSW\_00463, SRS\_BSW\_00464, SRS\_BSW\_00465, SRS\_BSW\_00466, SRS\_BSW\_00467, SRS\_BSW\_00469,

150 of 150 Document ID 654: AUTOSAR\_SWS\_SecureOnboardCommunication - AUTOSAR confidential -