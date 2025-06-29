• Replaced chapter Conventions by

• Changed document name to include

• Added handling of authentication

• Removed support of removal of

• Improved formal aspects of

• Added support for file meta-data

• Added up-traces to RS Safety

• Added requirement history

• Improved tracing RS Safety and RS

• Re-introduced support of finalization of

• Harmonized names between SWS and

• Adapted to common document structure

• Rewrote the document according to new

external artifact

requirements style

persistent data

persistent data

requirements

"AP"

Main

RS

5

1 of 23 Document ID 857: AUTOSAR\_AP\_RS\_Persistency

**Document Title** Requirements on Persistency

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 857

4

• Statistic data

published

• Updated introduction

• Initialization/De-initialization

• Information on wear leveling

• Finalization was removed

• Added resource handling

• Added UCM related requirements

• Requirements on Secure Storage

• Requirements on Safe Storage

• Initial release

2 of 23 Document ID 857: AUTOSAR\_AP\_RS\_Persistency

• Added requirement on configuration

• Removed requirement on authorization

• Restructured document

• Changed Document Status from Final to

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 23 Document ID 857: AUTOSAR\_AP\_RS\_Persistency

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-5-0) 6

[2 Conventions to be Used](#page-6-0) 7

[3 Acronyms and Abbreviations](#page-7-0) 8

[4 Requirements Specification](#page-8-0) 9

[5 Requirements Tracing](#page-15-0) 16

[6 References](#page-16-0) 17

[A History of Requirements](#page-17-0) 18

[lease 17-03](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [A.1.1 Added Requirements in 17-03](#page-17-2) . . . . . . . . . . . . . . . . . . 18 [A.1.2 Changed Requirements in 17-03](#page-17-3) . . . . . . . . . . . . . . . . . 18 [A.1.3 Deleted Requirements in 17-03](#page-17-4) . . . . . . . . . . . . . . . . . . 18

[lease 17-10](#page-17-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [A.2.1 Added Requirements in 17-10](#page-17-6) . . . . . . . . . . . . . . . . . . 18 [A.2.2 Changed Requirements in 17-10](#page-17-7) . . . . . . . . . . . . . . . . . 18 [A.2.3 Deleted Requirements in 17-10](#page-17-8) . . . . . . . . . . . . . . . . . . 18

[lease 18-03](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [A.3.1 Added Requirements in 18-03](#page-18-1) . . . . . . . . . . . . . . . . . . 19 [A.3.2 Changed Requirements in 18-03](#page-18-2) . . . . . . . . . . . . . . . . . 19 [A.3.3 Deleted Requirements in 18-03](#page-18-3) . . . . . . . . . . . . . . . . . . 19

[lease 18-10](#page-18-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [A.4.1 Added Requirements in 18-10](#page-18-5) . . . . . . . . . . . . . . . . . . 19 [A.4.2 Changed Requirements in 18-10](#page-18-6) . . . . . . . . . . . . . . . . . 19 [A.4.3 Deleted Requirements in 18-10](#page-18-7) . . . . . . . . . . . . . . . . . . 19

[lease 19-03](#page-18-8) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[A.1 Requirement History of this Document According to AUTOSAR Re-](#page-17-1)

[A.2 Requirement History of this Document According to AUTOSAR Re-](#page-17-5)

[A.3 Requirement History of this Document According to AUTOSAR Re-](#page-18-0)

[A.4 Requirement History of this Document According to AUTOSAR Re-](#page-18-4)

[A.5 Requirement History of this Document According to AUTOSAR Re-](#page-18-8)

4 of 23 Document ID 857: AUTOSAR\_AP\_RS\_Persistency

[4.1 Functional Overview](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Functional Requirements](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.2.1 Configuration of Persistent Data](#page-9-0) . . . . . . . . . . . . . . . . . 10 [4.2.2 Storage of Persistent Data](#page-9-1) . . . . . . . . . . . . . . . . . . . . 10 [4.2.3 Secure Storage of Persistent Data](#page-11-0) . . . . . . . . . . . . . . . . 12 [4.2.4 Safe Storage of Persistent Data](#page-12-0) . . . . . . . . . . . . . . . . . 13 [4.2.5 Installation, Update, Roll-back, and Clean-Up of Persistent Data1](#page-13-0)4 [4.2.6 Resource handling for Persistent Data](#page-14-0) . . . . . . . . . . . . . . 15 [4.3 Non-Functional Requirements](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . 15

[2.1 Requirements Guidelines](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

[A.5.1 Added Requirements in 19-03](#page-18-9) . . . . . . . . . . . . . . . . . . 19 [A.5.2 Changed Requirements in 19-03](#page-19-0) . . . . . . . . . . . . . . . . . 20 [A.5.3 Deleted Requirements in 19-03](#page-19-1) . . . . . . . . . . . . . . . . . . 20

[lease R19-11](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [A.6.1 Added Requirements in R19-11](#page-19-3) . . . . . . . . . . . . . . . . . 20 [A.6.2 Changed Requirements in R19-11](#page-19-4) . . . . . . . . . . . . . . . . 20 [A.6.3 Deleted Requirements in R19-11](#page-19-5) . . . . . . . . . . . . . . . . . 20

[lease R20-11](#page-19-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [A.7.1 Added Requirements in R20-11](#page-19-7) . . . . . . . . . . . . . . . . . 20 [A.7.2 Changed Requirements in R20-11](#page-19-8) . . . . . . . . . . . . . . . . 20 [A.7.3 Deleted Requirements in R20-11](#page-19-9) . . . . . . . . . . . . . . . . . 20

[lease R21-11](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [A.8.1 Added Requirements in R21-11](#page-20-1) . . . . . . . . . . . . . . . . . 21 [A.8.2 Changed Requirements in R21-11](#page-20-2) . . . . . . . . . . . . . . . . 21 [A.8.3 Deleted Requirements in R21-11](#page-20-3) . . . . . . . . . . . . . . . . . 21

[lease R22-11](#page-20-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [A.9.1 Added Requirements in R22-11](#page-20-5) . . . . . . . . . . . . . . . . . 21 [A.9.2 Changed Requirements in R22-11](#page-20-6) . . . . . . . . . . . . . . . . 21 [A.9.3 Deleted Requirements in R22-11](#page-20-7) . . . . . . . . . . . . . . . . . 21

[lease R23-11](#page-20-8) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [A.10.1 Added Requirements in R23-11](#page-20-9) . . . . . . . . . . . . . . . . . 21 [A.10.2 Changed Requirements in R23-11](#page-21-0) . . . . . . . . . . . . . . . . 22 [A.10.3 Deleted Requirements in R23-11](#page-21-1) . . . . . . . . . . . . . . . . . 22

[lease R24-11](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [A.11.1 Added Requirements in R24-11](#page-21-3) . . . . . . . . . . . . . . . . . 22 [A.11.2 Changed Requirements in R24-11](#page-21-4) . . . . . . . . . . . . . . . . 22 [A.11.3 Deleted Requirements in R24-11](#page-21-5) . . . . . . . . . . . . . . . . . 22

[A.6 Requirement History of this Document According to AUTOSAR Re-](#page-19-2)

[A.7 Requirement History of this Document According to AUTOSAR Re-](#page-19-6)

[A.8 Requirement History of this Document According to AUTOSAR Re-](#page-20-0)

[A.9 Requirement History of this Document According to AUTOSAR Re-](#page-20-4)

[A.10 Requirement History of this Document According to AUTOSAR Re-](#page-20-8)

[A.11 Requirement History of this Document According to AUTOSAR Re-](#page-21-2)

[B Not Applicable Requirements](#page-22-0) 23

5 of 23 Document ID 857: AUTOSAR\_AP\_RS\_Persistency

<span id="page-5-0"></span>**1 Scope of Document**

This document specifies the requirements of Adaptive Applications to the functional cluster Persistency of the AUTOSAR Adaptive Platform. The motivation is to provide a

6 of 23 Document ID 857: AUTOSAR\_AP\_RS\_Persistency

standardized and portable way to store and write data persistently.

<span id="page-6-0"></span>**2 Conventions to be Used**

<span id="page-6-1"></span>**2.1 Requirements Guidelines**

([\[1\]](#page-16-1)).

Traceability ([\[1\]](#page-16-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

There are no special guidelines for requirements for the functional cluster Persistency.

7 of 23 Document ID 857: AUTOSAR\_AP\_RS\_Persistency

<span id="page-7-0"></span>**3 Acronyms and Abbreviations**

included in the [\[2,](#page-16-2) AUTOSAR Glossary].

There are no acronyms and abbreviations relevant within this document that are not

8 of 23 Document ID 857: AUTOSAR\_AP\_RS\_Persistency

<span id="page-8-0"></span>**4 Requirements Specification**

age/retrieval of data, and therefore it has to deal with:

• Using a unique identifier to access data.

• Error detection and correction of stored data.

Persistency shall fulfill the following functional requirements.

• Reading and writing data from/to files.

• Encryption of persistent data.

• Monitoring storage space.

<span id="page-8-2"></span>**4.2 Functional Requirements**

• Persistently storing data over boot and ignition cycles.

• Accessing data which has been stored persistently.

Persistency.

of this document.

<span id="page-8-1"></span>**4.1 Functional Overview**

This chapter describes all requirements driving the work to define the functional cluster

The functional cluster Persistency will be referenced as "Persistency" in the remainder

The AUTOSAR Adaptive Platform Persistency provides services for Adaptive Applications and other functional clusters of the AUTOSAR Adaptive Platform. The AUTOSAR Adaptive Platform Persistency is responsible for all aspects which regard the stor-

9 of 23 Document ID 857: AUTOSAR\_AP\_RS\_Persistency

<span id="page-9-0"></span>**4.2.1 Configuration of Persistent Data**

*Upstream requirements:* [RS\\_Main\\_00440](#page-15-1)

<span id="page-9-1"></span>**4.2.2 Storage of Persistent Data**

*Upstream requirements:* [RS\\_Main\\_00011](#page-15-2)

<span id="page-9-2"></span>**[RS\_PER\_00018] Initialization and Shutdown**

**Additional Information:**

d

c

d

c

*Description:*

*Description:*

<span id="page-9-3"></span>**[RS\_PER\_00010] Configurable Layout of Persistent Data**

and file storages.

**Additional Information:**

Persistency shall support the configuration of the available key-value storages

This configuration includes mandatory parts like the identifiers and location of the storages, and may also include optional parts like pre-configured storage

redundancy, encryption, and additional information about necessary updates.

elements (key-value pairs and their data types, and files) as well as

Persistency shall support central initialization and shutdown.

10 of 23 Document ID 857: AUTOSAR\_AP\_RS\_Persistency

Application developers control the life cycle of all functional clusters using a central mechanism. This mechanism helps Persistency to prepare and clean up its environment in order to ensure a reliable behavior. E.g. the available storages need to be read from the manifest before any storage can be

accessed. And before shutdown, all data of Persistency needs to be persisted.

Persistency shall support persistent storage of data of an Adaptive Application

There are different possibilities for an implementation of Persistency to store data. Persistency could use a file system, in which case it does not have full control over the actual storage on the physical device. Alternatively, it could use a physical device directly, in which case it might have to take care of wear leveling, because these devices have a limited number of write cycles, and

Persistency shall support retrieval of persisted data of an Adaptive Application

An Adaptive Application or another functional cluster which stores persistent data needs to restore it after a restart of an Adaptive Application, another

Persistency shall support identification of a value by using a unique key.

unique identifier. The values are characterized by their data type.

11 of 23 Document ID 857: AUTOSAR\_AP\_RS\_Persistency

Data needs to be stored in way that it can be easily be accessed by using a

some devices don't feature wear leveling in hardware. *Rationale:* Applications need to preserve data from one run-time to the next. This data

could be settings, diagnostic data, calibration data, or error logs.

<span id="page-10-0"></span>**[RS\_PER\_00001] Storage of Persistent Data**

<span id="page-10-1"></span>**[RS\_PER\_00002] Retrieval of Persistent Data**

*Upstream requirements:* [RS\\_Main\\_00440](#page-15-1)

<span id="page-10-2"></span>**[RS\_PER\_00003] Key-Value Storage** *Upstream requirements:* [RS\\_Main\\_00440](#page-15-1)

or of another Functional Cluster.

or of another Functional Cluster.

functional cluster, or of the whole platform.

**Additional Information:**

**Additional Information:**

**Additional Information:**

*Upstream requirements:* [RS\\_Main\\_00440](#page-15-1)

d

c

d

c

d

c

*Description:*

*Description:*

*Description:*

<span id="page-11-1"></span>**[RS\_PER\_00004] File Storage**

d

c

d

c

d

c

*Description:*

*Description:*

*Description:*

*Upstream requirements:* [RS\\_Main\\_00440](#page-15-1)

**Additional Information:**

*Rationale:* PSE51 does not contain file system support.

text or binary data.

<span id="page-11-0"></span>**4.2.3 Secure Storage of Persistent Data**

*Upstream requirements:* [RS\\_Main\\_00514](#page-15-3)

<span id="page-11-3"></span>**[RS\_PER\_00019] Authentication**

*Upstream requirements:* [RS\\_Main\\_00514](#page-15-3)

<span id="page-11-2"></span>**[RS\_PER\_00005] Encryption and Decryption**

**Additional Information:**

**Additional Information:**

functional cluster using Persistency.

The algorithm and key are subject to configuration.

Persistency shall support authentication of persistent data.

and check authenticity of persistent data using a MAC.

12 of 23 Document ID 857: AUTOSAR\_AP\_RS\_Persistency

Persistency shall support access to file-like structures.

Data needs to be read and written from files inside folders, and associated meta data (e.g. access time) needs to be available. Files can contain UTF-8

Persistency shall support encryption and decryption of persistent data.

The encryption and decryption are not visible to the adaptive application or the

Persistency shall provide a standardized way to authenticate persistent data

<span id="page-12-0"></span>**4.2.4 Safe Storage of Persistent Data**

d

c

d

c

*Description:*

*Description:*

<span id="page-12-1"></span>**[RS\_PER\_00008] Detection of Data Corruption** *Upstream requirements:* [RS\\_Main\\_00011,](#page-15-2) [RS\\_SAF\\_10039](#page-15-4)

configuration.

<span id="page-12-2"></span>**[RS\_PER\_00009] Recovery of Corrupted Data**

data recovery.

configuration.

*Upstream requirements:* [RS\\_Main\\_00011,](#page-15-2) [RS\\_SAF\\_10040](#page-15-5)

**Additional Information:**

**Additional Information:**

Persistency shall be able to detect data corruption in persistent memory.

register for receiving information about data corruption.

Persistency shall be able to recover data that was corrupted.

13 of 23 Document ID 857: AUTOSAR\_AP\_RS\_Persistency

The corruption may be caused by systematic or random failures. To be able to detect corrupted data, some redundancy is needed, which can be anything from a checksum to a full copy. Additionally, an adaptive application can

The actual mechanisms used for ensuring data consistency are subject to

To be able to recover corrupted data, a redundant copy of the data is needed. Additionally, an adaptive application can register for receiving information about

The actual mechanisms and the granularity of redundancy are subject to

<span id="page-13-0"></span>**4.2.5 Installation, Update, Roll-back, and Clean-Up of Persistent Data**

Persistency shall support installation of persistent data.

Persistency shall support updates of persistent data.

Persistency shall support rollback of persistent data.

failed. Downgrade to a previous version is not supported.

14 of 23 Document ID 857: AUTOSAR\_AP\_RS\_Persistency

Persistent storages can be installed with pre-configured values for keys in a key-value storage and pre-configured files in a file storage. The pre-configured

Persistent storages can be updated, including values in a key-value storage and files in a file storage. The update strategy and updated data is provided by

Persistent storages can be reset to the previous content in case an update

<span id="page-13-1"></span>**[RS\_PER\_00012] Installation**

<span id="page-13-2"></span>**[RS\_PER\_00013] Update**

<span id="page-13-3"></span>**[RS\_PER\_00014] Rollback**

d

c

d

c

d

c

*Description:*

*Description:*

*Description:*

*Upstream requirements:* [RS\\_Main\\_00150,](#page-15-6) [RS\\_Main\\_00503](#page-15-7)

**Additional Information:**

*Upstream requirements:* [RS\\_Main\\_00150,](#page-15-6) [RS\\_Main\\_00503](#page-15-7)

**Additional Information:**

*Upstream requirements:* [RS\\_Main\\_00150,](#page-15-6) [RS\\_Main\\_00503](#page-15-7)

**Additional Information:**

the manifest.

data is provided by the manifest.

<span id="page-14-3"></span>**[RS\_PER\_00016] Cleanup**

d

c

d

c

d

c

*Description:*

*Description:*

*Upstream requirements:* [RS\\_Main\\_00150,](#page-15-6) [RS\\_Main\\_00503](#page-15-7)

**Additional Information:**

<span id="page-14-0"></span>**4.2.6 Resource handling for Persistent Data**

**Additional Information:**

*Rationale:* Reliable access to data storages.

similar to a file system quota.

*Description:* Persistency shall be able to report the amount of currently used storage.

15 of 23 Document ID 857: AUTOSAR\_AP\_RS\_Persistency

Persistency currently does not have any non-functional requirements.

<span id="page-14-2"></span>**[RS\_PER\_00011] Storage Quota**

<span id="page-14-4"></span>**[RS\_PER\_00017] Storage Size**

*Upstream requirements:* [RS\\_Main\\_00440](#page-15-1)

<span id="page-14-1"></span>**4.3 Non-Functional Requirements**

*Upstream requirements:* [RS\\_Main\\_00011](#page-15-2)

during an update for a potential rollback.

Persistency shall support cleanup after an update of persistent data.

After an update was finalized, it is possible to clean up the backup data created

Persistency shall be able to limit the amount of storage used by persistent data.

The storage space allocated by persistent data is monitored continuously,

[\[RS\\_PER\\_00011\]](#page-14-2) [\[RS\\_PER\\_00018\]](#page-9-2)

[\[RS\\_PER\\_00012\]](#page-13-1) [\[RS\\_PER\\_00013\]](#page-13-2) [\[RS\\_PER\\_00014\]](#page-13-3) [\[RS\\_PER\\_00016\]](#page-14-3)

[\[RS\\_PER\\_00001\]](#page-10-0) [\[RS\\_PER\\_00002\]](#page-10-1) [\[RS\\_PER\\_00003\]](#page-10-2) [\[RS\\_PER\\_00004\]](#page-11-1) [\[RS\\_PER\\_00010\]](#page-9-3) [\[RS\\_PER\\_00017\]](#page-14-4)

[\[RS\\_PER\\_00012\]](#page-13-1) [\[RS\\_PER\\_00013\]](#page-13-2) [\[RS\\_PER\\_00014\]](#page-13-3) [\[RS\\_PER\\_00016\]](#page-14-3)

[\[RS\\_PER\\_00008\]](#page-12-1)

[\[RS\\_PER\\_00009\]](#page-12-2)

<span id="page-15-0"></span>**5 Requirements Tracing**

<span id="page-15-6"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-15-1"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize access

<span id="page-15-7"></span>**[RS\_Main\_00503]** AUTOSAR shall support change of

<span id="page-15-4"></span>**[RS\_SAF\_10039]** AUTOSAR shall support mechanisms

data.

<span id="page-15-5"></span>**[RS\_SAF\_10040]** AUTOSAR shall support data

**Requirement Description Satisfied by**

deployment and reallocation of AUTOSAR Application Software

communication and application

to detect unintended alteration of

to non-volatile memory

software at runtime.

recovery mechanisms.

<span id="page-15-2"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_PER\\_00008\]](#page-12-1) [\[RS\\_PER\\_00009\]](#page-12-2)

<span id="page-15-3"></span>**[RS\_Main\_00514]** System Security Support [\[RS\\_PER\\_00005\]](#page-11-2) [\[RS\\_PER\\_00019\]](#page-11-3)

**Table 5.1: Requirements Tracing**

16 of 23 Document ID 857: AUTOSAR\_AP\_RS\_Persistency

ments of these.

The following table references the requirements specified in the [\[3,](#page-16-3) AUTOSAR Main Requirements] and the [\[4,](#page-16-4) AUTOSAR Safety Requirements], and links to the fulfill-

<span id="page-16-0"></span>**6 References**

<span id="page-16-2"></span>[2] Glossary

Platform

<span id="page-16-1"></span>[1] Standardization Template

<span id="page-16-3"></span>[3] Main Requirements

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_Main

AUTOSAR\_FO\_RS\_Safety

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-16-4"></span>[4] Safety Requirements for AUTOSAR Adaptive Platform and AUTOSAR Classic

17 of 23 Document ID 857: AUTOSAR\_AP\_RS\_Persistency

<span id="page-17-0"></span>**A History of Requirements**

**AUTOSAR Release 17-03**

<span id="page-17-2"></span>**A.1.1 Added Requirements in 17-03**

<span id="page-17-3"></span>**A.1.2 Changed Requirements in 17-03**

<span id="page-17-4"></span>**A.1.3 Deleted Requirements in 17-03**

**AUTOSAR Release 17-10**

<span id="page-17-6"></span>**A.2.1 Added Requirements in 17-10**

<span id="page-17-7"></span>**A.2.2 Changed Requirements in 17-10**

<span id="page-17-8"></span>**A.2.3 Deleted Requirements in 17-10**

none

none

none

as hyperlinks in the document.

Please note that the lists in this chapter also include requirements that have been removed from the specification in a later version. These requirements do not appear

<span id="page-17-1"></span>**A.1 Requirement History of this Document According to**

<span id="page-17-5"></span>**A.2 Requirement History of this Document According to**

18 of 23 Document ID 857: AUTOSAR\_AP\_RS\_Persistency

[\[RS\\_PER\\_00005\]](#page-11-2) [RS\_PER\_00007] [\[RS\\_PER\\_00008\]](#page-12-1) [\[RS\\_PER\\_00009\]](#page-12-2)

[\[RS\\_PER\\_00001\]](#page-10-0) [\[RS\\_PER\\_00002\]](#page-10-1) [\[RS\\_PER\\_00003\]](#page-10-2) [\[RS\\_PER\\_00004\]](#page-11-1)

[\[RS\\_PER\\_00001\]](#page-10-0) [\[RS\\_PER\\_00002\]](#page-10-1) [\[RS\\_PER\\_00003\]](#page-10-2) [\[RS\\_PER\\_00004\]](#page-11-1)

<span id="page-18-0"></span>**A.3 Requirement History of this Document According to**

<span id="page-18-4"></span>**A.4 Requirement History of this Document According to**

[\[RS\\_PER\\_00011\]](#page-14-2) [\[RS\\_PER\\_00012\]](#page-13-1) [\[RS\\_PER\\_00013\]](#page-13-2) [\[RS\\_PER\\_00014\]](#page-13-3) [RS\_PER\_-

<span id="page-18-8"></span>**A.5 Requirement History of this Document According to**

19 of 23 Document ID 857: AUTOSAR\_AP\_RS\_Persistency

[\[RS\\_PER\\_00002\]](#page-10-1) [\[RS\\_PER\\_00003\]](#page-10-2) [\[RS\\_PER\\_00004\]](#page-11-1) [\[RS\\_PER\\_00008\]](#page-12-1)

**AUTOSAR Release 18-03**

<span id="page-18-1"></span>**A.3.1 Added Requirements in 18-03**

<span id="page-18-2"></span>**A.3.2 Changed Requirements in 18-03**

<span id="page-18-3"></span>**A.3.3 Deleted Requirements in 18-03**

**AUTOSAR Release 18-10**

<span id="page-18-5"></span>**A.4.1 Added Requirements in 18-10**

<span id="page-18-6"></span>**A.4.2 Changed Requirements in 18-10**

<span id="page-18-7"></span>**A.4.3 Deleted Requirements in 18-10**

**AUTOSAR Release 19-03**

<span id="page-18-9"></span>**A.5.1 Added Requirements in 19-03**

00015] [\[RS\\_PER\\_00016\]](#page-14-3)

none

none

none

[\[RS\\_PER\\_00010\]](#page-9-3)

[RS\_PER\_00007]

<span id="page-19-0"></span>**A.5.2 Changed Requirements in 19-03**

<span id="page-19-1"></span>**A.5.3 Deleted Requirements in 19-03**

**AUTOSAR Release R19-11**

<span id="page-19-3"></span>**A.6.1 Added Requirements in R19-11**

<span id="page-19-4"></span>**A.6.2 Changed Requirements in R19-11**

<span id="page-19-5"></span>**A.6.3 Deleted Requirements in R19-11**

**AUTOSAR Release R20-11**

<span id="page-19-7"></span>**A.7.1 Added Requirements in R20-11**

<span id="page-19-8"></span>**A.7.2 Changed Requirements in R20-11**

<span id="page-19-9"></span>**A.7.3 Deleted Requirements in R20-11**

[\[RS\\_PER\\_00017\]](#page-14-4) [\[RS\\_PER\\_00018\]](#page-9-2)

<span id="page-19-2"></span>**A.6 Requirement History of this Document According to**

<span id="page-19-6"></span>**A.7 Requirement History of this Document According to**

20 of 23 Document ID 857: AUTOSAR\_AP\_RS\_Persistency

[\[RS\\_PER\\_00001\]](#page-10-0)

[\[RS\\_PER\\_00016\]](#page-14-3)

none

none

none

none

[\[RS\\_PER\\_00004\]](#page-11-1)

<span id="page-20-0"></span>**A.8 Requirement History of this Document According to**

[\[RS\\_PER\\_00001\]](#page-10-0) [\[RS\\_PER\\_00004\]](#page-11-1) [\[RS\\_PER\\_00008\]](#page-12-1) [\[RS\\_PER\\_00009\]](#page-12-2) [\[RS\\_PER\\_-](#page-13-1)

<span id="page-20-4"></span>**A.9 Requirement History of this Document According to**

<span id="page-20-8"></span>**A.10 Requirement History of this Document According to**

21 of 23 Document ID 857: AUTOSAR\_AP\_RS\_Persistency

**AUTOSAR Release R21-11**

<span id="page-20-1"></span>**A.8.1 Added Requirements in R21-11**

<span id="page-20-2"></span>**A.8.2 Changed Requirements in R21-11**

<span id="page-20-3"></span>**A.8.3 Deleted Requirements in R21-11**

**AUTOSAR Release R22-11**

<span id="page-20-5"></span>**A.9.1 Added Requirements in R22-11**

<span id="page-20-6"></span>**A.9.2 Changed Requirements in R22-11**

<span id="page-20-7"></span>**A.9.3 Deleted Requirements in R22-11**

<span id="page-20-9"></span>**A.10.1 Added Requirements in R23-11**

**AUTOSAR Release R23-11**

[\[RS\\_PER\\_00016\]](#page-14-3)

[RS\_PER\_00015]

[\[RS\\_PER\\_NA\]](#page-22-1)

none

none

[\[RS\\_PER\\_00019\]](#page-11-3)

[00012\]](#page-13-1) [\[RS\\_PER\\_00013\]](#page-13-2)

<span id="page-21-0"></span>**A.10.2 Changed Requirements in R23-11**

<span id="page-21-1"></span>**A.10.3 Deleted Requirements in R23-11**

<span id="page-21-3"></span>**A.11.1 Added Requirements in R24-11**

<span id="page-21-4"></span>**A.11.2 Changed Requirements in R24-11**

<span id="page-21-5"></span>**A.11.3 Deleted Requirements in R24-11**

**AUTOSAR Release R24-11**

[00017\]](#page-14-4) [\[RS\\_PER\\_00018\]](#page-9-2)

none

none

none

none

[\[RS\\_PER\\_00001\]](#page-10-0) [\[RS\\_PER\\_00002\]](#page-10-1) [\[RS\\_PER\\_00003\]](#page-10-2) [\[RS\\_PER\\_00004\]](#page-11-1) [\[RS\\_PER\\_-](#page-11-2) [00005\]](#page-11-2) [\[RS\\_PER\\_00008\]](#page-12-1) [\[RS\\_PER\\_00009\]](#page-12-2) [\[RS\\_PER\\_00010\]](#page-9-3) [\[RS\\_PER\\_00011\]](#page-14-2) [\[RS\\_PER\\_00012\]](#page-13-1) [\[RS\\_PER\\_00013\]](#page-13-2) [\[RS\\_PER\\_00014\]](#page-13-3) [\[RS\\_PER\\_00016\]](#page-14-3) [\[RS\\_PER\\_-](#page-14-4)

<span id="page-21-2"></span>**A.11 Requirement History of this Document According to**

22 of 23 Document ID 857: AUTOSAR\_AP\_RS\_Persistency

<span id="page-22-0"></span>**B Not Applicable Requirements**

dThese requirements are not applicable to this specification.c

*Upstream requirements:* RS\_Main\_00049, RS\_Main\_00050, RS\_Main\_00106, RS\_Main\_00650,

23 of 23 Document ID 857: AUTOSAR\_AP\_RS\_Persistency

RS\_Main\_01002, RS\_Main\_01004, RS\_Main\_01005, RS\_Main\_01007, RS\_SAF\_00007, RS\_SAF\_10027, RS\_SAF\_10041, RS\_SAF\_10042

<span id="page-22-1"></span>**[RS\_PER\_NA]**