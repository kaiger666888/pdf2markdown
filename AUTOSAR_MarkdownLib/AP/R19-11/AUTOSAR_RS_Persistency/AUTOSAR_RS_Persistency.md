**Document Title** Requirements on Persistency

**Document Change History**

• Statistic data

• Initialization/De-initialization • Changed Document Status from

• Information on wear leveling • Finalization was removed

• Added UCM related requirements

• Requirements on Secure Storage • Requirements on Safe Storage

Document ID 857: AUTOSAR\_RS\_Persistency

• Added requirement on configuration

Final to published

• Updated introduction

• Restructured document • Added resource handling

• Removed requirement on

authorization

• Initial release

— AUTOSAR CONFIDENTIAL —

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 857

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

2 of 11

writing from the publisher.

**Table of Contents**

3 of 11

[1 Scope of this document](#page-3-0) 4

[2 Conventions to be used](#page-3-1) 4

[3 Acronyms and Abbreviations](#page-3-2) 4

[4 Requirements Specification](#page-3-3) 4

[5 Requirements Tracing](#page-9-0) 10

[6 References](#page-10-0) 11

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

[4.1 Functional overview](#page-3-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [4.2 Configuration of Persistent Data](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . 5 [4.3 Storage of Persistent Data](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . 5 [4.4 Secure Storage of Persistent Data](#page-6-0) . . . . . . . . . . . . . . . . . . . . 7 [4.5 Safe Storage of Persistent Data](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . 7 [4.6 Installation, Update, Roll-back, and Removal of Persistent Data](#page-7-0) . . . . 8 [4.7 Resource handling for Persistent Data](#page-8-0) . . . . . . . . . . . . . . . . . . 9

<span id="page-3-0"></span>**1 Scope of this document**

<span id="page-3-1"></span>**2 Conventions to be used**

<span id="page-3-2"></span>**3 Acronyms and Abbreviations**

<span id="page-3-3"></span>**4 Requirements Specification**

• Persistently storing data over boot and ignition cycles.

• Accessing data which has been stored persistently.

• Using a unique identifier to access data.

• Error detection and correction of stored data.

• Reading and writing data from/to files.

included in the AUTOSAR Glossary [\[2\]](#page-10-2).

<span id="page-3-4"></span>**4.1 Functional overview**

data, and therefore it has to deal with:

• Encryption of persistent data.

• Monitoring storage space.

4 of 11

Traceability.

for Traceability.

This document specifies the requirements of Adaptive Applications to the functional cluster Persistency of the AUTOSAR Adaptive Platform. The motivation is to provide a

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-10-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-10-1), chapter Support

There are no acronyms and abbreviations relevant within this document that are not

The AUTOSAR Adaptive Platform Persistency provides services for Adaptive Applications and other clusters of the AUTOSAR Adaptive Platform. The AUTOSAR Adaptive Platform Persistency is responsible for all aspects which regard the storage/retrieval of

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

standardized and portable way to store and write data persistently.

<span id="page-4-0"></span>**4.2 Configuration of Persistent Data**

file arrays.

*Rationale:* Generation of interfaces

–

<span id="page-4-1"></span>**4.3 Storage of Persistent Data**

*Rationale:* Persistent storage of data

–

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00440\)](#page-10-3)*

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

**shutdown** d

*Description:*

5 of 11

<span id="page-4-2"></span>c*[\(RS\\_Main\\_00440\)](#page-10-3)*

*Type:* draft

*Supporting Material:*

<span id="page-4-4"></span>**[RS\_PER\_00010]**{DRAFT} **The layout of persistent data shall be configurable** d

*Description:* Persistency shall support configuration of provided key-value data bases and

*Use Case:* An Adaptive Application or a Functional Cluster needs access to persistent data and expects a dedicated interface for each set of data.

<span id="page-4-3"></span>**[RS\_PER\_00001]**{DRAFT} **Persistency shall support storage of persistent data** d

*Description:* Persistency shall support persistent storage of data on a platform instance over restart cycles of the Adaptive Application or the platform.

**[RS\_PER\_00018]**{DRAFT} **Persistency shall support central initialization and**

*Rationale:* Preparation and cleanup of the in-memory structures of Persistency is required

5

— AUTOSAR CONFIDENTIAL —

of Persistency needs to take care of wear leveling.

interfaces to the application.

to ensure a reliable life cycle handling.

Storage of data which shall be available after an Adaptive Application has been shut down and restarted. In case of direct storage to flash memory or other storage hardware that has a limited number of write cycles, the implementation

By using a central mechanism, an application developer shall be able to control the life cycle of Persistency together with other functional clusters with direct

Document ID 857: AUTOSAR\_RS\_Persistency

4

<span id="page-5-0"></span>**[RS\_PER\_00002]**{DRAFT} **Persistency shall support to retrieve data that has**

*Description:* Persistency shall provide the functionality to load data which is persistently

*Use Case:* An Adaptive Application or Functional Cluster which stores persistent data

<span id="page-5-1"></span>**[RS\_PER\_00003]**{DRAFT} **Persistency shall support identification of data using**

*Use Case:* Storage of a variety of different data objects that can be accessed individually

<span id="page-5-2"></span>**[RS\_PER\_00004]**{DRAFT} **Persistency shall support access to file-like struc-**

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

Data shall be stored in way that it can be accessed from an Adaptive

Application or a Functional Cluster by using a unique identifier e.g. identify a

needs to restore it after a restart of the Adaptive Application or the platform.

be persisted and the structures cleaned up.

The manifest configuration of Persistency needs to be parsed before any storage can be accessed, and before shutdown, all data of Persistency should

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-9-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00440\)](#page-10-3)*

**a unique identifier** d

*Dependencies:* –

c*[\(RS\\_Main\\_00440\)](#page-10-3)*

*Description:*

*Supporting Material:*

**tures** d

6 of 11

*Type:* draft

*Supporting Material:*

–

**been persistently stored on a platform instance** d

stored. *Rationale:* Load of persistently stored data

–

value by a key. *Rationale:* Load of persistently stored data

for loading.

–

*Use Case:*

*Supporting Material:*

Persistency shall provide a standardized way to access file-like structures. Adaptive Applications and Functional Clusters shall be able to read and write

Persistent data can be represented in multiple ways, e.g. human-readable format or binary. Every format of data needs to be accessible by the

<span id="page-6-3"></span>**[RS\_PER\_00005]**{DRAFT} **Persistency shall support encryption/decryption of**

*Description:* Persistency shall provide a standardized way to encrypt/decrypt persistent data.

<span id="page-6-2"></span>**[RS\_PER\_00008]**{DRAFT} **Persistency shall support detection of data corruption**

*Description:* Persistency shall support detection of data corruption in persistently stored

5

— AUTOSAR CONFIDENTIAL —

data. The corruption may be caused by systematic or random failures.

Document ID 857: AUTOSAR\_RS\_Persistency

*Use Case:* Storage of persistent data that shall be encrypted for security reasons.

data from file-like structures.

Persistency cluster.

<span id="page-6-0"></span>**4.4 Secure Storage of Persistent Data**

*Rationale:* Support of data encryption

<span id="page-6-1"></span>**4.5 Safe Storage of Persistent Data**

*Rationale:* Support detection of data corruption

–

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00440\)](#page-10-3)*

**persistent data** d

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-10-4)*

**in persistent memory** d

*Type:* draft

*Dependencies:* –

7 of 11

*Supporting Material:*

*Rationale:* Filesystem abstraction

–

*Description:*

*Use Case:*

*Supporting Material:*

4

**[RS\_PER\_00009]**{DRAFT} **Persistency shall support data recovery mechanisms**

*Description:* Persistency shall support a recovery mechanism if corruption of persistently

<span id="page-7-0"></span>**4.6 Installation, Update, Roll-back, and Removal of Persistent**

<span id="page-7-2"></span>**[RS\_PER\_00012]**{DRAFT} **Persistency shall support installation of persistent**

*Description:* Persistency shall allow for installation of pre-configured values in key-value databases and pre-configured files in a file-proxy.

*Use Case:* Providing initial or fixed content for key-value databases and file-proxies.

<span id="page-7-3"></span>**[RS\_PER\_00013]**{DRAFT} **Persistency shall support update of persistent data** d

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

*Rationale:* It shall be possible to install an application with a preset.

If corruption of persistent data was detected it shall be possible for safety reasons to recover corrupted data (e.g. by usage of redundant data or error

stored data was detected.

*Rationale:* Support of data recovery mechanism

correcting codes).

necessary to support data recovery mechanisms.

Notification to an Adaptive Application or Functional Cluster in case of corrupted data in persistent memory. The detection of data corruption is also

*Use Case:*

*Supporting Material:*

<span id="page-7-1"></span>c*[\(RS\\_Main\\_00011\)](#page-9-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-9-1)*

**Data**

*Type:* draft

*Dependencies:* –

–

c*[\(RS\\_Main\\_00150,](#page-9-2) [RS\\_Main\\_00503\)](#page-10-5)*

*Supporting Material:*

8 of 11

**data** d

*Use Case:*

*Supporting Material:*

–

**if persistent data was corrupted** d

–

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

9 of 11

*Supporting Material:*

*Supporting Material:*

d

files in a file-proxy.

–

<span id="page-8-2"></span>c*[\(RS\\_Main\\_00150,](#page-9-2) [RS\\_Main\\_00503\)](#page-10-5)*

–

c*[\(RS\\_Main\\_00150,](#page-9-2) [RS\\_Main\\_00503\)](#page-10-5)*

–

c*[\(RS\\_Main\\_00150,](#page-9-2) [RS\\_Main\\_00503\)](#page-10-5)*

<span id="page-8-0"></span>**4.7 Resource handling for Persistent Data**

**amount of storage used by persisted data** d

previous state.

*Description:* Persistency shall allow for an update of values in key-value databases and of

**[RS\_PER\_00014]**{DRAFT} **Persistency shall support roll-back of persistent data**

*Description:* Persistency shall allow for a roll-back of values in key-value databases and files

<span id="page-8-3"></span>**[RS\_PER\_00015]**{DRAFT} **Persistency shall support removal of persistent data** d

*Description:* Persistency shall allow for removal of all key-value databases and file-proxies. *Rationale:* It shall be possible to uninstall an application together with its persisted data.

<span id="page-8-1"></span>**[RS\_PER\_00011]**{DRAFT} **Persistency shall be able to ensure and limit the**

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

*Use Case:* Removing all persisted content of key-value databases and file-proxies.

*Rationale:* It shall be possible to roll back an application and return persisted data to its

in a file-proxy to the state before an update.

*Use Case:* Reverting the content of key-value databases and file-proxies.

*Rationale:* It shall be possible to update an application and set a new preset.

*Use Case:* Providing updated content for key-value databases and file-proxies.

[\[RS\\_PER\\_00008\]](#page-6-2) [\[RS\\_PER\\_00009\]](#page-7-1) [\[RS\\_PER\\_00011\]](#page-8-1) [\[RS\\_PER\\_00018\]](#page-4-2)

[\[RS\\_PER\\_00012\]](#page-7-2) [\[RS\\_PER\\_00013\]](#page-7-3) [\[RS\\_PER\\_00014\]](#page-8-2) [\[RS\\_PER\\_00015\]](#page-8-3)

Document ID 857: AUTOSAR\_RS\_Persistency

Persistency shall support monitoring of the storage space allocated by persistently stored data. It shall ensure that a configurable amount of storage space is always available for stored data, and that the stored data never

Avoid situations where applications cannot run reliably because they cannot access the required amount of storage, or because another application uses

Ensuring reliability of the access to the persistently stored data of a single process, and ensuring overall reliability of applications regarding access to

<span id="page-9-3"></span>**[RS\_PER\_00017]**{DRAFT} **Persistency shall be able to report the amount of cur-**

*Description:* Persistency shall support querying the amount of storage currently allocated by

The following table references the requirements specified in [\[3\]](#page-10-6) and links to the fulfill-

**Requirement Description Satisfied by**

reallocation of AUTOSAR Application Software

— AUTOSAR CONFIDENTIAL —

<span id="page-9-1"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

<span id="page-9-2"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

*Rationale:* It shall be possible to acquire information about persistent storage.

*Use Case:* Polling of the current size of persisted data using a diagnostic service.

surpasses a configurable limit.

too much storage.

persisted data.

–

–

<span id="page-9-0"></span>**5 Requirements Tracing**

persistently stored data.

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-9-1)*

**rently used storage** d

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00440\)](#page-10-3)*

ments of these.

10 of 11

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

[\[RS\\_PER\\_00001\]](#page-4-3) [\[RS\\_PER\\_00002\]](#page-5-0) [\[RS\\_PER\\_00003\]](#page-5-1) [\[RS\\_PER\\_00004\]](#page-5-2) [\[RS\\_PER\\_00010\]](#page-4-4) [\[RS\\_PER\\_00017\]](#page-9-3)

[\[RS\\_PER\\_00012\]](#page-7-2) [\[RS\\_PER\\_00013\]](#page-7-3) [\[RS\\_PER\\_00014\]](#page-8-2) [\[RS\\_PER\\_00015\]](#page-8-3)

[\[RS\\_PER\\_00005\]](#page-6-3)

<span id="page-10-3"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize access to non-volatile

<span id="page-10-5"></span>**[RS\_Main\_00503]** AUTOSAR shall support change of communication and application software at runtime.

<span id="page-10-4"></span>**[RS\_Main\_00514]** AUTOSAR shall support the development of secure systems

AUTOSAR\_TPS\_StandardizationTemplate

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

memory

<span id="page-10-0"></span>**6 References**

<span id="page-10-2"></span>[2] Glossary

11 of 11

<span id="page-10-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-10-6"></span>[3] Main Requirements

AUTOSAR\_RS\_Main