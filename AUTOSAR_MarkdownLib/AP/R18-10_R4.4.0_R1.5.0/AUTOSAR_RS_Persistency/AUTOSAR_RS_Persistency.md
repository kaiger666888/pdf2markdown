**Document Title** Requirements on Persistency

**Document Change History**

— AUTOSAR CONFIDENTIAL —

• Restructured document • Added resource handling

• Removed requirement on

authorization

• Initial release

• Added UCM related requirements

• Requirements on Secure Storage • Requirements on Safe Storage

Document ID 857: AUTOSAR\_RS\_Persistency

• Added requirement on configuration

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 857

**Document Status** Final

**Part of Standard Release** 18-10

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 10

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

2 of 10

writing from the publisher.

**Table of Contents**

3 of 10

[1 Scope of this document](#page-3-0) 4

[2 Requirements Specification](#page-3-1) 4

[3 Requirements Tracing](#page-8-1) 9

[4 References](#page-9-0) 10

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

[2.1 Functional overview](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [2.2 Configuration of Persistent Data](#page-3-3) . . . . . . . . . . . . . . . . . . . . . . 4 [2.3 Storage of Persistent Data](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.4 Secure Storage of Persistent Data](#page-5-0) . . . . . . . . . . . . . . . . . . . . 6 [2.5 Safe Storage of Persistent Data](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . 6 [2.6 Installation, Update, Roll-back, and Removal of Persistent Data](#page-6-0) . . . . 7 [2.7 Resource handling for Persistent Data](#page-8-0) . . . . . . . . . . . . . . . . . . 9

<span id="page-3-0"></span>**1 Scope of this document**

<span id="page-3-1"></span>**2 Requirements Specification**

<span id="page-3-2"></span>**2.1 Functional overview**

data and therefore it has to deal with:

• Encryption of persistent data

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00440\)](#page-9-1)*

*Supporting Material:*

4 of 10

• Load data which is persistently stored

• Access data using a unique identifier

• Read and write data from file-like structures

• Error detection and correction of stored data

<span id="page-3-4"></span>**[RS\_PER\_00010] The layout of persistent data shall be configurable** d

*Description:* Persistency shall support configuration of provided key-value data bases and

*Use Case:* An Adaptive Application or a Functional Cluster needs access to persistent data and expects a dedicated interface for each set of data.

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

<span id="page-3-3"></span>**2.2 Configuration of Persistent Data**

file arrays.

*Rationale:* Generation of interfaces

–

This document specifies the requirements of Adaptive Applications to the functional cluster Persistency of the AUTOSAR Adaptive Platform. The motivation is to provide a

The AUTOSAR Adaptive Platform Persistency provides services for Adaptive Applications and other clusters of the AUTOSAR Adaptive Platform. The AUTOSAR Adaptive Platform Persistency is responsible for all aspects which regard the storage/retrieve of

standardized and portable way to store and write data persistently.

• Persistently store data over boot and ignition cycles

<span id="page-4-0"></span>**2.3 Storage of Persistent Data**

*Rationale:* Persistent storage of data

–

**tently stored on a platform instance** d

stored. *Rationale:* Load of persistently stored data

–

value by a key. *Rationale:* Load of persistently stored data

for loading.

–

shut down and restarted.

*Type:* draft

*Dependencies:* –

<span id="page-4-2"></span>c*[\(RS\\_Main\\_00440\)](#page-9-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00440\)](#page-9-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00440\)](#page-9-1)*

*Supporting Material:*

**identifier** d

*Description:*

*Supporting Material:*

5 of 10

*Supporting Material:*

<span id="page-4-1"></span>**[RS\_PER\_00001] Persistency shall support storage of persistent data** d

*Description:* Persistency shall support persistent storage of data on a platform instance over restart cycles of the Adaptive Application or the platform.

*Use Case:* Storage of data which shall be available after an Adaptive Application has been

**[RS\_PER\_00002] Persistency shall support to retrieve data that has been persis-**

*Description:* Persistency shall provide the functionality to load data which is persistently

*Use Case:* An Adaptive Application or Functional Cluster which stores persistent data

<span id="page-4-3"></span>**[RS\_PER\_00003] Persistency shall support identification of data using a unique**

*Use Case:* Storage of a variety of different data objects that can be accessed individually

<span id="page-4-4"></span>**[RS\_PER\_00004] Persistency shall support access to file-like structures** d

— AUTOSAR CONFIDENTIAL —

Data shall be stored in way that it can be accessed from an Adaptive

Application or a Functional Cluster by using a unique identifier e.g. identify a

Document ID 857: AUTOSAR\_RS\_Persistency

needs to restore it after a restart of the Adaptive Application or the platform.

Persistency shall provide a standardized way to access file-like structures. Adaptive Applications and Functional Clusters shall be able to read and write

Persistent data can be represented in multiple ways, e.g. human-readable format or binary. Every format of data needs to be accessible by the

<span id="page-5-3"></span>**[RS\_PER\_00005] Persistency shall support encryption/decryption of persistent**

*Description:* Persistency shall provide a standardized way to encrypt/decrypt persistent data.

<span id="page-5-2"></span>**[RS\_PER\_00008] Persistency shall support detection of data corruption in per-**

*Description:* Persistency shall support detection of data corruption in persistently stored

5

— AUTOSAR CONFIDENTIAL —

data. The corruption may be caused by systematic or random failures.

Document ID 857: AUTOSAR\_RS\_Persistency

*Use Case:* Storage of persistent data that shall be encrypted for security reasons.

data from file-like structures.

Persistency cluster.

<span id="page-5-0"></span>**2.4 Secure Storage of Persistent Data**

*Rationale:* Support of data encryption

<span id="page-5-1"></span>**2.5 Safe Storage of Persistent Data**

*Rationale:* Support detection of data corruption

–

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00440\)](#page-9-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-9-2)*

**sistent memory** d

*Type:* draft

*Dependencies:* –

6 of 10

*Supporting Material:*

*Rationale:* Filesystem abstraction

–

*Description:*

*Use Case:*

*Supporting Material:*

**data** d

4

**[RS\_PER\_00009] Persistency shall support data recovery mechanisms if persis-**

*Description:* Persistency shall support a recovery mechanism if corruption of persistently

<span id="page-6-0"></span>**2.6 Installation, Update, Roll-back, and Removal of Persistent**

<span id="page-6-2"></span>**[RS\_PER\_00012] Persistency shall support installation of persistent data** d

*Description:* Persistency shall allow for installation of pre-configured values in key-value databases and pre-configured files in a file-proxy.

*Use Case:* Providing initial or fixed content for key-value databases and file-proxies.

<span id="page-6-3"></span>**[RS\_PER\_00013] Persistency shall support update of persistent data** d

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

*Rationale:* It shall be possible to install an application with a preset.

If corruption of persistent data was detected it shall be possible for safety reasons to recover corrupted data (e.g. by usage of redundant data or error

stored data was detected.

*Rationale:* Support of data recovery mechanism

correcting codes).

–

necessary to support data recovery mechanisms.

Notification to an Adaptive Application or Functional Cluster in case of corrupted data in persistent memory. The detection of data corruption is also

*Use Case:*

*Supporting Material:*

<span id="page-6-1"></span>c*[\(RS\\_Main\\_00011\)](#page-8-2)*

**tent data was corrupted** d

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-8-2)*

**Data**

*Type:* draft

*Dependencies:* –

–

c*[\(RS\\_Main\\_00150,](#page-9-3) [RS\\_Main\\_00503\)](#page-9-4)*

*Supporting Material:*

7 of 10

*Use Case:*

*Supporting Material:*

–

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

8 of 10

*Supporting Material:*

**data** d

*Supporting Material:*

files in a file-proxy.

–

<span id="page-7-0"></span>c*[\(RS\\_Main\\_00150,](#page-9-3) [RS\\_Main\\_00503\)](#page-9-4)*

–

<span id="page-7-2"></span>c*[\(RS\\_Main\\_00150,](#page-9-3) [RS\\_Main\\_00503\)](#page-9-4)*

–

c*[\(RS\\_Main\\_00150,](#page-9-3) [RS\\_Main\\_00503\)](#page-9-4)*

previous state.

*Description:* Persistency shall allow for an update of values in key-value databases and of

*Rationale:* It shall be possible to update an application and set a new preset.

*Use Case:* Providing updated content for key-value databases and file-proxies.

**[RS\_PER\_00014] Persistency shall support roll-back of persistent data** d

in a file-proxy to the state before an update.

*Use Case:* Reverting the content of key-value databases and file-proxies.

*Description:* Persistency shall allow for a roll-back of values in key-value databases and files

**[RS\_PER\_00016] Persistency shall support finalization of an update of persistent**

*Description:* Persistency shall allow for a finalization of an update of values in key-value

*Rationale:* It shall be possible to finalize an update of an application and its persisted data.

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

databases and files in a file-proxy.

*Use Case:* Reverting the content of key-value databases and file-proxies.

<span id="page-7-1"></span>**[RS\_PER\_00015] Persistency shall support removal of persistent data** d

*Rationale:* It shall be possible to roll back an application and return persisted data to its

> [\[RS\\_PER\\_00008\]](#page-5-2) [\[RS\\_PER\\_00009\]](#page-6-1) [\[RS\\_PER\\_00011\]](#page-8-3)

Document ID 857: AUTOSAR\_RS\_Persistency

*Type:* draft

*Dependencies:* –

–

c*[\(RS\\_Main\\_00150,](#page-9-3) [RS\\_Main\\_00503\)](#page-9-4)*

**storage used by persisted data** d

–

<span id="page-8-1"></span>**3 Requirements Tracing**

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-8-2)*

ments of these.

9 of 10

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

<span id="page-8-0"></span>**2.7 Resource handling for Persistent Data**

surpasses a configurable limit.

too much storage.

persistently stored data.

<span id="page-8-2"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

*Supporting Material:*

*Description:* Persistency shall allow for removal of all key-value databases and file-proxies. *Rationale:* It shall be possible to uninstall an application together with its persisted data.

<span id="page-8-3"></span>**[RS\_PER\_00011] Persistency shall be able to ensure and limit the amount of**

Persistency shall support monitoring of the storage space allocated by persistently stored data. It shall ensure that a configurable amount of storage space is always available for stored data, and that the stored data never

Avoid situations where applications cannot run reliably because they cannot access the required amount of storage, or because another application uses

Ensuring reliability of the access to the persistently stored data of a single process, and ensuring overall reliability of applications regarding access to

The following table references the requirements specified in [\[1\]](#page-9-5) and links to the fulfill-

— AUTOSAR CONFIDENTIAL —

**Requirement Description Satisfied by**

*Use Case:* Removing all persisted content of key-value databases and file-proxies.

> [\[RS\\_PER\\_00012\]](#page-6-2) [\[RS\\_PER\\_00013\]](#page-6-3) [\[RS\\_PER\\_00014\]](#page-7-0) [\[RS\\_PER\\_00015\]](#page-7-1) [\[RS\\_PER\\_00016\]](#page-7-2)

> [\[RS\\_PER\\_00001\]](#page-4-1) [\[RS\\_PER\\_00002\]](#page-4-2) [\[RS\\_PER\\_00003\]](#page-4-3) [\[RS\\_PER\\_00004\]](#page-4-4) [\[RS\\_PER\\_00010\]](#page-3-4)

> [\[RS\\_PER\\_00012\]](#page-6-2) [\[RS\\_PER\\_00013\]](#page-6-3) [\[RS\\_PER\\_00014\]](#page-7-0) [\[RS\\_PER\\_00015\]](#page-7-1) [\[RS\\_PER\\_00016\]](#page-7-2)

> [\[RS\\_PER\\_00005\]](#page-5-3)

<span id="page-9-3"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

memory

<span id="page-9-0"></span>**4 References**

10 of 10

<span id="page-9-5"></span>[1] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-9-1"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize access to non-volatile

<span id="page-9-4"></span>**[RS\_Main\_00503]** AUTOSAR shall support change of communication and application software at runtime.

<span id="page-9-2"></span>**[RS\_Main\_00514]** AUTOSAR shall support the development of secure systems

reallocation of AUTOSAR Application Software

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency