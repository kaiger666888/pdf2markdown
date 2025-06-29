• Requirements on Secure Storage • Requirements on Safe Storage

Document ID 857: AUTOSAR\_RS\_Persistency

• Initial release

**Document Title** Requirements on Persistency

**Document Change History**

— AUTOSAR CONFIDENTIAL —

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 857

**Document Status** Final

**Part of Standard Release** 17-10

2017-10-27 17-10

2017-03-31 17-03

1 of 12

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 12

writing from the publisher.

**Table of Contents**

3 of 12

[1 Scope of this document](#page-3-0) 4

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Functional overview](#page-6-0) 7

[4 Requirements Tracing](#page-7-0) 8

[5 Requirements specification](#page-8-0) 9

[5.1 Storage of Persistent Data](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . 9 [\[RS\\_PER\\_00001\] Persistency shall support storage of persistent data](#page-8-2) . 9

[\[RS\\_PER\\_00002\] Persistency shall support to retrieve data that has](#page-8-3)

[\[RS\\_PER\\_00003\] Persistency shall support identification of data using](#page-8-4)

[\[RS\\_PER\\_00007\] Persistency shall allow access to persistent data only](#page-9-2)

[5.3 Safe Storage of Persistent Data](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . 10 [\[RS\\_PER\\_00008\] Persistency shall support detection of data corruption](#page-9-4)

[\[RS\\_PER\\_00009\] Persistency shall support data recovery mechanisms](#page-10-0)

[6 References](#page-11-0) 12

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

[\[RS\\_PER\\_00004\] Persistency shall support access to file-like structures](#page-8-5) 9 [5.2 Secure Storage of Persistent Data](#page-9-0) . . . . . . . . . . . . . . . . . . . . 10 [\[RS\\_PER\\_00005\] Persistency shall support encryption/decryption of](#page-9-1)

[been persistently stored on a platform instance](#page-8-3) . . . . . . . . 9

[a unique identifier](#page-8-4) . . . . . . . . . . . . . . . . . . . . . . . . 9

[persistent data](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[to authorized Adaptive Applications](#page-9-2) . . . . . . . . . . . . . . 10

[in persistent memory](#page-9-4) . . . . . . . . . . . . . . . . . . . . . . 10

[if persistent data was corrupted](#page-10-0) . . . . . . . . . . . . . . . . 11

[1.1 Document Conventions](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

<span id="page-3-0"></span>**1 Scope of this document**

4 of 12

This document specifies the requirements of Adaptive Applications to the functional cluster Persistency of the AUTOSAR Adaptive Platform. The motivation is to provide a

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

standardized and portable way to store and write data persistently.

<span id="page-4-0"></span>**1.1 Document Conventions**

([\[1\]](#page-11-1)).

5 of 12

Traceability ([\[1\]](#page-11-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

– –

6 of 12

The glossary below includes acronyms and abbreviations relevant to

**Table 2.1: Acronyms and abbreviations**

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

AP\_RS\_Persistency that are not included in the AUTOSAR Glossary [\[2\]](#page-11-2).

<span id="page-6-0"></span>**3 Functional overview**

data and therefore it has to deal with:

• Encryption of persistent data

7 of 12

• Load data which is persistently stored

• Access data using a unique identifier

• Read and write data from file-like structures

• Error detection and correction of stored data

• Persistently store data over boot and ignition cycles

The AUTOSAR Adaptive Platform Persistency provides services for Adaptive Applications and other clusters of the AUTOSAR Adaptive Platform. The AUTOSAR Adaptive Platform Persistency is responsible for all aspects which regard the storage/retrieve of

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

> [\[RS\\_PER\\_00008\]](#page-9-4) [\[RS\\_PER\\_00009\]](#page-10-0)

> [\[RS\\_PER\\_00001\]](#page-8-2) [\[RS\\_PER\\_00002\]](#page-8-3) [\[RS\\_PER\\_00003\]](#page-8-4) [\[RS\\_PER\\_00004\]](#page-8-5)

> [\[RS\\_PER\\_00005\]](#page-9-1) [\[RS\\_PER\\_00007\]](#page-9-2)

<span id="page-7-0"></span>**4 Requirements Tracing**

ments of these.

8 of 12

The following table references the requirements specified in [\[3\]](#page-11-3) and links to the fulfill-

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

**Requirement Description Satisfied by**

<span id="page-7-3"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

<span id="page-7-2"></span>**[RS\_Main\_00514]** AUTOSAR shall support the development of secure systems

memory

<span id="page-7-1"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize access to non-volatile

<span id="page-8-0"></span>**5 Requirements specification**

<span id="page-8-2"></span>**[RS\_PER\_00001] Persistency shall support storage of persistent data** d

*Description:* Persistency shall support persistent storage of data on a platform instance over restart cycles of the Adaptive Application or the platform.

*Use Case:* Storage of data which shall be available after an Adaptive Application has been

<span id="page-8-3"></span>**[RS\_PER\_00002] Persistency shall support to retrieve data that has been persis-**

*Description:* Persistency shall provide the functionality to load data which is persistently

*Use Case:* An Adaptive Application which stores persistent data needs to restore it after a

<span id="page-8-4"></span>**[RS\_PER\_00003] Persistency shall support identification of data using a unique**

*Use Case:* Storage of a variety of different data objects that can be accessed individually

<span id="page-8-5"></span>**[RS\_PER\_00004] Persistency shall support access to file-like structures** d

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

Application by using a unique identifier e.g. identify a value by a key.

restart of the Adaptive Application or the platform.

*Description:* Data shall be stored in way that it can be accessed from an Adaptive

<span id="page-8-1"></span>**5.1 Storage of Persistent Data**

*Rationale:* Persistent storage of data

**tently stored on a platform instance** d

stored. *Rationale:* Load of persistently stored data

*Rationale:* Load of persistently stored data

for loading.

shut down and restarted.

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00440\)](#page-7-1)*

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00440\)](#page-7-1)*

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00440\)](#page-7-1)*

*Type:* draft

*Supporting*

**identifier** d

*Supporting*

9 of 12

*Supporting*

Persistency shall provide a standardized way to access file-like structures. Adaptive Applications shall be able to read and write data from file-like

Persistent data can be represented in multiple ways, e.g. human-readable format or binary. Every format of data needs to be accessible by the

<span id="page-9-1"></span>**[RS\_PER\_00005] Persistency shall support encryption/decryption of persistent**

*Description:* Persistency shall provide a standardized way to encrypt/decrypt persistent data.

<span id="page-9-2"></span>**[RS\_PER\_00007] Persistency shall allow access to persistent data only to autho-**

provision of credentials for the validation of access rights.

<span id="page-9-4"></span>**[RS\_PER\_00008] Persistency shall support detection of data corruption in per-**

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

*Use Case:* Not every persistent data or database shall be accessible by all Adaptive Applications for security and privacy reasons.

Access to persistent storage shall only be granted to Adaptive Applications that are allowed to do so. The Adaptive Platform shall support the enforcement and

*Use Case:* Storage of persistent data that shall be encrypted for security reasons.

*Description:*

*Use Case:*

*Supporting*

**data** d

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00440\)](#page-7-1)*

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-7-2)*

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00514\)](#page-7-2)*

**sistent memory** d

10 of 12

**rized Adaptive Applications** d

*Supporting*

*Description:*

*Supporting*

structures.

Persistency cluster.

<span id="page-9-0"></span>**5.2 Secure Storage of Persistent Data**

*Rationale:* Support of access right for persistent data

<span id="page-9-3"></span>**5.3 Safe Storage of Persistent Data**

*Rationale:* Support of data encryption

*Rationale:* Filesystem abstraction

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-7-3)*

**tent data was corrupted** d

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00011\)](#page-7-3)*

*Use Case:*

*Supporting*

11 of 12

*Use Case:*

*Supporting*

*Description:* Detection of data corruption in persistently stored data. The corruption may be

<span id="page-10-0"></span>**[RS\_PER\_00009] Persistency shall support data recovery mechanisms if persis-**

*Description:* Persistency shall support a recovery mechanism if corruption of persistently

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

Notification to an Adaptive Application in case of corrupted data in persistent memory. The detection of data corruption is also necessary to support data

If corruption of persistent data was detected it shall be possible for safety reasons to recover corrupted data (e.g. by usage of redundant data or error

caused by systematic or random failures.

*Rationale:* Support detection of data corruption

recovery mechanisms.

stored data was detected.

*Rationale:* Support of data recovery mechanism

correcting codes).

<span id="page-11-0"></span>**6 References**

<span id="page-11-2"></span>[2] Glossary

12 of 12

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

<span id="page-11-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-11-3"></span>[3] Main Requirements

AUTOSAR\_RS\_Main

AUTOSAR\_TPS\_StandardizationTemplate