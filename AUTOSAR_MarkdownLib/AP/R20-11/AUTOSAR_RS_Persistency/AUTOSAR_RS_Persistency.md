• Added support for file meta-data • Added up-traces to RS Safety • Adapted to common document

• Added requirement history

• Initialization/De-initialization • Changed Document Status from

• Information on wear leveling • Finalization was removed

• Added UCM related requirements

• Requirements on Secure Storage • Requirements on Safe Storage

• Added requirement on configuration

Final to published

• Updated introduction

• Restructured document • Added resource handling

• Removed requirement on

authorization

• Initial release

1 of 19 Document ID 857: AUTOSAR\_RS\_Persistency

**Document Title** Requirements on Persistency

**Document Change History**

structure

• Statistic data

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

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

2 of 19 Document ID 857: AUTOSAR\_RS\_Persistency

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

**Table of Contents**

[1 Scope of Document](#page-4-0) 5

[2 Conventions to be Used](#page-5-0) 6

[3 Acronyms and Abbreviations](#page-6-0) 7

[4 Requirements Specification](#page-7-0) 8

[5 Requirements Tracing](#page-14-0) 15

[6 References](#page-15-0) 16

[A History of Requirements](#page-16-0) 17

[lease 17-03](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [A.1.1 Added Traceables in 17-03](#page-16-2) . . . . . . . . . . . . . . . . . . . 17 [A.1.2 Changed Traceables in 17-03](#page-16-3) . . . . . . . . . . . . . . . . . . 17 [A.1.3 Deleted Traceables in 17-03](#page-16-4) . . . . . . . . . . . . . . . . . . 17

[lease 17-10](#page-16-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [A.2.1 Added Traceables in 17-10](#page-16-6) . . . . . . . . . . . . . . . . . . . 17 [A.2.2 Changed Traceables in 17-10](#page-16-7) . . . . . . . . . . . . . . . . . . 17 [A.2.3 Deleted Traceables in 17-10](#page-16-8) . . . . . . . . . . . . . . . . . . 17

[lease 18-03](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [A.3.1 Added Traceables in 18-03](#page-17-1) . . . . . . . . . . . . . . . . . . . 18 [A.3.2 Changed Traceables in 18-03](#page-17-2) . . . . . . . . . . . . . . . . . . 18 [A.3.3 Deleted Traceables in 18-03](#page-17-3) . . . . . . . . . . . . . . . . . . 18

[lease 18-10](#page-17-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [A.4.1 Added Traceables in 18-10](#page-17-5) . . . . . . . . . . . . . . . . . . . 18 [A.4.2 Changed Traceables in 18-10](#page-17-6) . . . . . . . . . . . . . . . . . . 18 [A.4.3 Deleted Traceables in 18-10](#page-17-7) . . . . . . . . . . . . . . . . . . 18

[lease 19-03](#page-17-8) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[A.1 Requirement History of this Document According to AUTOSAR Re-](#page-16-1)

[A.2 Requirement History of this Document According to AUTOSAR Re-](#page-16-5)

[A.3 Requirement History of this Document According to AUTOSAR Re-](#page-17-0)

[A.4 Requirement History of this Document According to AUTOSAR Re-](#page-17-4)

[A.5 Requirement History of this Document According to AUTOSAR Re-](#page-17-8)

3 of 19 Document ID 857: AUTOSAR\_RS\_Persistency

[4.1 Functional Overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Functional Requirements](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.1 Configuration of Persistent Data](#page-7-3) . . . . . . . . . . . . . . . . 8 [4.2.2 Storage of Persistent Data](#page-8-0) . . . . . . . . . . . . . . . . . . . 9 [4.2.3 Secure Storage of Persistent Data](#page-10-0) . . . . . . . . . . . . . . . 11 [4.2.4 Safe Storage of Persistent Data](#page-10-1) . . . . . . . . . . . . . . . . 11 [4.2.5 Installation, Update, Roll-back, and Removal of Persistent Data](#page-11-0) 12 [4.2.6 Resource handling for Persistent Data](#page-12-0) . . . . . . . . . . . . . 13 [4.3 Non-Functional Requirements](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . 14

[2.1 Requirements Guidelines](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . 6

[A.5.1 Added Traceables in 19-03](#page-17-9) . . . . . . . . . . . . . . . . . . . 18 [A.5.2 Changed Traceables in 19-03](#page-18-0) . . . . . . . . . . . . . . . . . . 19 [A.5.3 Deleted Traceables in 19-03](#page-18-1) . . . . . . . . . . . . . . . . . . 19

[lease R19-11](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [A.6.1 Added Traceables in R19-11](#page-18-3) . . . . . . . . . . . . . . . . . . 19 [A.6.2 Changed Traceables in R19-11](#page-18-4) . . . . . . . . . . . . . . . . . 19 [A.6.3 Deleted Traceables in R19-11](#page-18-5) . . . . . . . . . . . . . . . . . 19

[lease R20-11](#page-18-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [A.7.1 Added Traceables in R20-11](#page-18-7) . . . . . . . . . . . . . . . . . . 19 [A.7.2 Changed Traceables in R20-11](#page-18-8) . . . . . . . . . . . . . . . . . 19 [A.7.3 Deleted Traceables in R20-11](#page-18-9) . . . . . . . . . . . . . . . . . 19

[A.6 Requirement History of this Document According to AUTOSAR Re-](#page-18-2)

[A.7 Requirement History of this Document According to AUTOSAR Re-](#page-18-6)

4 of 19 Document ID 857: AUTOSAR\_RS\_Persistency

<span id="page-4-0"></span>**1 Scope of Document**

This document specifies the requirements of Adaptive Applications to the functional cluster Persistency of the AUTOSAR Adaptive Platform. The motivation is to provide a

5 of 19 Document ID 857: AUTOSAR\_RS\_Persistency

standardized and portable way to store and write data persistently.

<span id="page-5-0"></span>**2 Conventions to be Used**

<span id="page-5-1"></span>**2.1 Requirements Guidelines**

for Traceability.

Support for Traceability.

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see AUTOSAR Standardization Template [\[1\]](#page-15-1), chapter Support

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see AUTOSAR Standardization Template [\[1\]](#page-15-1), chapter

There are no special guidelines for requirements for the Persistency functional cluster.

6 of 19 Document ID 857: AUTOSAR\_RS\_Persistency

<span id="page-6-0"></span>**3 Acronyms and Abbreviations**

included in the AUTOSAR Glossary [\[2\]](#page-15-2).

There are no acronyms and abbreviations relevant within this document that are not

7 of 19 Document ID 857: AUTOSAR\_RS\_Persistency

<span id="page-7-0"></span>**4 Requirements Specification**

<span id="page-7-1"></span>**4.1 Functional Overview**

data, and therefore it has to deal with:

• Encryption of persistent data.

• Monitoring storage space.

<span id="page-7-2"></span>**4.2 Functional Requirements**

<span id="page-7-3"></span>**4.2.1 Configuration of Persistent Data**

file arrays.

*Rationale:* Generation of interfaces

*Type:* draft

*Dependencies:* –

• Persistently storing data over boot and ignition cycles.

• Accessing data which has been stored persistently.

• Using a unique identifier to access data.

• Error detection and correction of stored data.

• Reading and writing data from/to files.

tional cluster.

This chapter describes all requirements driving the work to define the Persistency func-

The AUTOSAR Adaptive Platform Persistency provides services for Adaptive Applications and other clusters of the AUTOSAR Adaptive Platform. The AUTOSAR Adaptive Platform Persistency is responsible for all aspects which regard the storage/retrieval of

The Persistency functional cluster shall fulfill the following functional requirements.

<span id="page-7-4"></span>**[RS\_PER\_00010]**{DRAFT} **The layout of persistent data shall be configurable** d

*Description:* Persistency shall support configuration of provided key-value data bases and

*Use Case:* An Adaptive Application or a Functional Cluster needs access to persistent data and expects a dedicated interface for each set of data. 5

8 of 19 Document ID 857: AUTOSAR\_RS\_Persistency

4

<span id="page-8-2"></span>**[RS\_PER\_00001]**{DRAFT} **Persistency shall support storage of persistent data** d

*Description:* Persistency shall support persistent storage of data on a platform instance over restart cycles of the Adaptive Application or the platform.

<span id="page-8-1"></span>**[RS\_PER\_00018]**{DRAFT} **Persistency shall support central initialization and**

*Rationale:* Preparation and cleanup of the in-memory structures of Persistency is required

<span id="page-8-3"></span>**[RS\_PER\_00002]**{DRAFT} **Persistency shall support to retrieve data that has**

9 of 19 Document ID 857: AUTOSAR\_RS\_Persistency

of Persistency needs to take care of wear leveling.

interfaces to the application.

**been persistently stored on a platform instance** d

to ensure a reliable life cycle handling.

be persisted and the structures cleaned up.

Storage of data which shall be available after an Adaptive Application has been shut down and restarted. In case of direct storage to flash memory or other storage hardware that has a limited number of write cycles, the implementation

By using a central mechanism, an application developer shall be able to control the life cycle of Persistency together with other functional clusters with direct

The manifest configuration of Persistency needs to be parsed before any storage can be accessed, and before shutdown, all data of Persistency should

*Supporting Material:*

c*[\(RS\\_Main\\_00440\)](#page-14-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00440\)](#page-14-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-14-2)*

*Use Case:*

*Supporting Material:*

**shutdown** d

*Description:*

*Use Case:*

*Supporting Material:*

–

<span id="page-8-0"></span>**4.2.2 Storage of Persistent Data**

*Rationale:* Persistent storage of data

–

–

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00440\)](#page-14-1)*

**a unique identifier** d

*Dependencies:* –

c*[\(RS\\_Main\\_00440\)](#page-14-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00440\)](#page-14-1)*

*Type:* draft

*Supporting Material:*

*Description:*

*Supporting Material:*

**tures** d

*Description:*

*Use Case:*

*Supporting Material:*

stored. *Rationale:* Load of persistently stored data

–

value by a key. *Rationale:* Load of persistently stored data

for loading.

–

*Rationale:* Filesystem abstraction

–

Persistency cluster.

*Description:* Persistency shall provide the functionality to load data which is persistently

*Use Case:* An Adaptive Application or Functional Cluster which stores persistent data

<span id="page-9-0"></span>**[RS\_PER\_00003]**{DRAFT} **Persistency shall support identification of data using**

*Use Case:* Storage of a variety of different data objects that can be accessed individually

<span id="page-9-1"></span>**[RS\_PER\_00004]**{DRAFT} **Persistency shall support access to file-like struc-**

10 of 19 Document ID 857: AUTOSAR\_RS\_Persistency

Persistency shall provide a standardized way to access file-like structures. Adaptive Applications and Functional Clusters shall be able to read and write data from file-like structures, and read associated meta data (e.g. access time).

Persistent data can be represented in multiple ways, e.g. human-readable format or binary. Every format of data needs to be accessible by the

Data shall be stored in way that it can be accessed from an Adaptive

Application or a Functional Cluster by using a unique identifier e.g. identify a

needs to restore it after a restart of the Adaptive Application or the platform.

<span id="page-10-0"></span>**4.2.3 Secure Storage of Persistent Data**

*Rationale:* Support of data encryption

–

<span id="page-10-1"></span>**4.2.4 Safe Storage of Persistent Data**

–

**if persistent data was corrupted** d

*Type:* draft

*Dependencies:* –

*Rationale:* Support detection of data corruption

c*[\(RS\\_Main\\_00011,](#page-14-2) [RS\\_SAF\\_21501,](#page-14-4) [RS\\_SAF\\_21502\)](#page-14-5)*

stored data was detected.

*Rationale:* Support of data recovery mechanism

**persistent data** d

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-14-3)*

**in persistent memory** d

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*Supporting Material:*

<span id="page-10-4"></span>**[RS\_PER\_00005]**{DRAFT} **Persistency shall support encryption/decryption of**

*Description:* Persistency shall provide a standardized way to encrypt/decrypt persistent data.

<span id="page-10-2"></span>**[RS\_PER\_00008]**{DRAFT} **Persistency shall support detection of data corruption**

*Description:* Persistency shall support detection of data corruption in persistently stored

necessary to support data recovery mechanisms.

<span id="page-10-3"></span>**[RS\_PER\_00009]**{DRAFT} **Persistency shall support data recovery mechanisms**

*Description:* Persistency shall support a recovery mechanism if corruption of persistently

5

11 of 19 Document ID 857: AUTOSAR\_RS\_Persistency

data. The corruption may be caused by systematic or random failures.

Notification to an Adaptive Application or Functional Cluster in case of corrupted data in persistent memory. The detection of data corruption is also

*Use Case:* Storage of persistent data that shall be encrypted for security reasons.

4

<span id="page-11-0"></span>**4.2.5 Installation, Update, Roll-back, and Removal of Persistent Data**

*Rationale:* It shall be possible to install an application with a preset.

<span id="page-11-1"></span>**[RS\_PER\_00012]**{DRAFT} **Persistency shall support installation of persistent**

*Description:* Persistency shall allow for installation of pre-configured values in key-value databases and pre-configured files in a file-proxy.

*Use Case:* Providing initial or fixed content for key-value databases and file-proxies.

<span id="page-11-2"></span>**[RS\_PER\_00013]**{DRAFT} **Persistency shall support update of persistent data** d

*Description:* Persistency shall allow for an update of values in key-value databases and of

<span id="page-11-3"></span>**[RS\_PER\_00014]**{DRAFT} **Persistency shall support roll-back of persistent data**

12 of 19 Document ID 857: AUTOSAR\_RS\_Persistency

*Rationale:* It shall be possible to update an application and set a new preset.

*Use Case:* Providing updated content for key-value databases and file-proxies.

correcting codes).

–

c*[\(RS\\_Main\\_00011,](#page-14-2) [RS\\_SAF\\_21501\)](#page-14-4)*

–

c*[\(RS\\_Main\\_00150,](#page-14-6) [RS\\_Main\\_00503\)](#page-14-7)*

–

c*[\(RS\\_Main\\_00150,](#page-14-6) [RS\\_Main\\_00503\)](#page-14-7)*

files in a file-proxy.

If corruption of persistent data was detected it shall be possible for safety reasons to recover corrupted data (e.g. by usage of redundant data or error

*Use Case:*

*Supporting Material:*

**data** d

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

d

*Supporting Material:*

*Description:* Persistency shall allow for a roll-back of values in key-value databases and files

<span id="page-12-2"></span>**[RS\_PER\_00015]**{DRAFT} **Persistency shall support removal of persistent data** d

*Description:* Persistency shall allow for removal of all key-value databases and file-proxies. *Rationale:* It shall be possible to uninstall an application together with its persisted data.

<span id="page-12-1"></span>**[RS\_PER\_00011]**{DRAFT} **Persistency shall be able to ensure and limit the**

Persistency shall support monitoring of the storage space allocated by persistently stored data. It shall ensure that a configurable amount of storage space is always available for stored data, and that the stored data never

Avoid situations where applications cannot run reliably because they cannot access the required amount of storage, or because another application uses

Ensuring reliability of the access to the persistently stored data of a single process, and ensuring overall reliability of applications regarding access to

5

13 of 19 Document ID 857: AUTOSAR\_RS\_Persistency

*Use Case:* Removing all persisted content of key-value databases and file-proxies.

*Rationale:* It shall be possible to roll back an application and return persisted data to its

in a file-proxy to the state before an update.

*Use Case:* Reverting the content of key-value databases and file-proxies.

previous state.

–

c*[\(RS\\_Main\\_00150,](#page-14-6) [RS\\_Main\\_00503\)](#page-14-7)*

–

c*[\(RS\\_Main\\_00150,](#page-14-6) [RS\\_Main\\_00503\)](#page-14-7)*

<span id="page-12-0"></span>**4.2.6 Resource handling for Persistent Data**

**amount of storage used by persisted data** d

surpasses a configurable limit.

too much storage.

persistently stored data.

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Supporting Material:*

4

<span id="page-13-1"></span>**[RS\_PER\_00017]**{DRAFT} **Persistency shall be able to report the amount of cur-**

*Description:* Persistency shall support querying the amount of storage currently allocated by

The Persistency functional cluster currently does not have any non-functional require-

14 of 19 Document ID 857: AUTOSAR\_RS\_Persistency

*Rationale:* It shall be possible to acquire information about persistent storage.

*Use Case:* Polling of the current size of persisted data using a diagnostic service.

*Supporting Material:*

c*[\(RS\\_Main\\_00011\)](#page-14-2)*

**rently used storage** d

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00440\)](#page-14-1)*

*Supporting Material:*

ments.

–

–

<span id="page-13-0"></span>**4.3 Non-Functional Requirements**

persisted data.

[\[RS\\_PER\\_00008\]](#page-10-2) [\[RS\\_PER\\_00009\]](#page-10-3) [\[RS\\_PER\\_00011\]](#page-12-1) [\[RS\\_PER\\_00018\]](#page-8-1)

[\[RS\\_PER\\_00012\]](#page-11-1) [\[RS\\_PER\\_00013\]](#page-11-2) [\[RS\\_PER\\_00014\]](#page-11-3) [\[RS\\_PER\\_00015\]](#page-12-2)

[\[RS\\_PER\\_00001\]](#page-8-2) [\[RS\\_PER\\_00002\]](#page-8-3) [\[RS\\_PER\\_00003\]](#page-9-0) [\[RS\\_PER\\_00004\]](#page-9-1) [\[RS\\_PER\\_00010\]](#page-7-4) [\[RS\\_PER\\_00017\]](#page-13-1)

[\[RS\\_PER\\_00012\]](#page-11-1) [\[RS\\_PER\\_00013\]](#page-11-2) [\[RS\\_PER\\_00014\]](#page-11-3) [\[RS\\_PER\\_00015\]](#page-12-2)

[\[RS\\_PER\\_00005\]](#page-10-4)

[\[RS\\_PER\\_00008\]](#page-10-2) [\[RS\\_PER\\_00009\]](#page-10-3)

[\[RS\\_PER\\_00008\]](#page-10-2)

<span id="page-14-0"></span>**5 Requirements Tracing**

of these.

The following table references the requirements specified in the AUTOSAR Main Requirements [\[3\]](#page-15-3) and the AUTOSAR Safety Requirements [\[4\]](#page-15-4), and links to the fulfillments

**Requirement Description Satisfied by**

reallocation of AUTOSAR Application Software

persistent data if such a mechanism does not

data when reading it if this is not already done by

15 of 19 Document ID 857: AUTOSAR\_RS\_Persistency

already exist in the operating system.

<span id="page-14-2"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

<span id="page-14-6"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

memory

<span id="page-14-1"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize access to non-volatile

<span id="page-14-7"></span>**[RS\_Main\_00503]** AUTOSAR shall support change of communication and application software at runtime.

<span id="page-14-3"></span>**[RS\_Main\_00514]** AUTOSAR shall support the development of secure systems

<span id="page-14-4"></span>**[RS\_SAF\_21501]** Persistency shall add integrity information to the

<span id="page-14-5"></span>**[RS\_SAF\_21502]** Persistency shall check the integrity of persistent

the operating system.

<span id="page-15-0"></span>**6 References**

<span id="page-15-2"></span>[2] Glossary

Platform

<span id="page-15-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-15-3"></span>[3] Main Requirements

AUTOSAR\_RS\_Main

AUTOSAR\_RS\_Safety

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-15-4"></span>[4] Safety Requirements for AUTOSAR Adaptive Platform and AUTOSAR Classic

16 of 19 Document ID 857: AUTOSAR\_RS\_Persistency

<span id="page-16-0"></span>**A History of Requirements**

**AUTOSAR Release 17-03**

<span id="page-16-2"></span>**A.1.1 Added Traceables in 17-03**

<span id="page-16-3"></span>**A.1.2 Changed Traceables in 17-03**

<span id="page-16-4"></span>**A.1.3 Deleted Traceables in 17-03**

<span id="page-16-6"></span>**A.2.1 Added Traceables in 17-10**

<span id="page-16-7"></span>**A.2.2 Changed Traceables in 17-10**

<span id="page-16-8"></span>**A.2.3 Deleted Traceables in 17-10**

**AUTOSAR Release 17-10**

none

none

none

as hyperlinks in the document.

Please note that the lists in this chapter also include requirements that have been removed from the specification in a later version. These requirements do not appear

<span id="page-16-1"></span>**A.1 Requirement History of this Document According to**

<span id="page-16-5"></span>**A.2 Requirement History of this Document According to**

17 of 19 Document ID 857: AUTOSAR\_RS\_Persistency

[\[RS\\_PER\\_00005\]](#page-10-4) [RS\_PER\_00007] [\[RS\\_PER\\_00008\]](#page-10-2) [\[RS\\_PER\\_00009\]](#page-10-3)

[\[RS\\_PER\\_00001\]](#page-8-2) [\[RS\\_PER\\_00002\]](#page-8-3) [\[RS\\_PER\\_00003\]](#page-9-0) [\[RS\\_PER\\_00004\]](#page-9-1)

[\[RS\\_PER\\_00001\]](#page-8-2) [\[RS\\_PER\\_00002\]](#page-8-3) [\[RS\\_PER\\_00003\]](#page-9-0) [\[RS\\_PER\\_00004\]](#page-9-1)

<span id="page-17-0"></span>**A.3 Requirement History of this Document According to**

<span id="page-17-4"></span>**A.4 Requirement History of this Document According to**

[\[RS\\_PER\\_00011\]](#page-12-1) [\[RS\\_PER\\_00012\]](#page-11-1) [\[RS\\_PER\\_00013\]](#page-11-2) [\[RS\\_PER\\_00014\]](#page-11-3) [\[RS\\_PER\\_-](#page-12-2)

<span id="page-17-8"></span>**A.5 Requirement History of this Document According to**

18 of 19 Document ID 857: AUTOSAR\_RS\_Persistency

[\[RS\\_PER\\_00002\]](#page-8-3) [\[RS\\_PER\\_00003\]](#page-9-0) [\[RS\\_PER\\_00004\]](#page-9-1) [\[RS\\_PER\\_00008\]](#page-10-2)

**AUTOSAR Release 18-03**

<span id="page-17-1"></span>**A.3.1 Added Traceables in 18-03**

<span id="page-17-2"></span>**A.3.2 Changed Traceables in 18-03**

<span id="page-17-3"></span>**A.3.3 Deleted Traceables in 18-03**

<span id="page-17-5"></span>**A.4.1 Added Traceables in 18-10**

<span id="page-17-6"></span>**A.4.2 Changed Traceables in 18-10**

<span id="page-17-7"></span>**A.4.3 Deleted Traceables in 18-10**

<span id="page-17-9"></span>**A.5.1 Added Traceables in 19-03**

**AUTOSAR Release 19-03**

[00015\]](#page-12-2) [RS\_PER\_00016]

none

none

none

**AUTOSAR Release 18-10**

[\[RS\\_PER\\_00010\]](#page-7-4)

[RS\_PER\_00007]

<span id="page-18-0"></span>**A.5.2 Changed Traceables in 19-03**

<span id="page-18-1"></span>**A.5.3 Deleted Traceables in 19-03**

<span id="page-18-3"></span>**A.6.1 Added Traceables in R19-11**

[\[RS\\_PER\\_00017\]](#page-13-1) [\[RS\\_PER\\_00018\]](#page-8-1)

<span id="page-18-4"></span>**A.6.2 Changed Traceables in R19-11**

<span id="page-18-5"></span>**A.6.3 Deleted Traceables in R19-11**

<span id="page-18-7"></span>**A.7.1 Added Traceables in R20-11**

<span id="page-18-8"></span>**A.7.2 Changed Traceables in R20-11**

<span id="page-18-9"></span>**A.7.3 Deleted Traceables in R20-11**

**AUTOSAR Release R20-11**

**AUTOSAR Release R19-11**

<span id="page-18-2"></span>**A.6 Requirement History of this Document According to**

<span id="page-18-6"></span>**A.7 Requirement History of this Document According to**

19 of 19 Document ID 857: AUTOSAR\_RS\_Persistency

[\[RS\\_PER\\_00001\]](#page-8-2)

[RS\_PER\_00016]

none

none

none

none

[\[RS\\_PER\\_00004\]](#page-9-1)