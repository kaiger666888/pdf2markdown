• Improved tracing RS Safety and RS

• Re-introduced support of finalization

• Removed support of removal of

• Improved formal aspects of

• Added requirement history

• Initialization/De-initialization • Changed Document Status from

• Information on wear leveling • Finalization was removed

• Added UCM related requirements

Final to published

• Updated introduction

• Restructured document • Added resource handling

• Harmonized names between SWS

• Added support for file meta-data • Added up-traces to RS Safety • Adapted to common document

**Document Title** Requirements on Persistency

**Document Change History**

Main

of persistent data

persistent data

requirements

and RS

structure

• Statistic data

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 23 Document ID 857: AUTOSAR\_RS\_Persistency

**Document Identification No** 857

• Added requirement on configuration

• Requirements on Secure Storage • Requirements on Safe Storage

• Removed requirement on

authorization

• Initial release

2 of 23 Document ID 857: AUTOSAR\_RS\_Persistency

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 23 Document ID 857: AUTOSAR\_RS\_Persistency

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

[6 References](#page-17-0) 18

[A History of Requirements](#page-18-0) 19

[lease 17-03](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [A.1.1 Added Traceables in 17-03](#page-18-2) . . . . . . . . . . . . . . . . . . . 19 [A.1.2 Changed Traceables in 17-03](#page-18-3) . . . . . . . . . . . . . . . . . . 19 [A.1.3 Deleted Traceables in 17-03](#page-18-4) . . . . . . . . . . . . . . . . . . 19

[lease 17-10](#page-18-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [A.2.1 Added Traceables in 17-10](#page-18-6) . . . . . . . . . . . . . . . . . . . 19 [A.2.2 Changed Traceables in 17-10](#page-18-7) . . . . . . . . . . . . . . . . . . 19 [A.2.3 Deleted Traceables in 17-10](#page-18-8) . . . . . . . . . . . . . . . . . . 19

[lease 18-03](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [A.3.1 Added Traceables in 18-03](#page-19-1) . . . . . . . . . . . . . . . . . . . 20 [A.3.2 Changed Traceables in 18-03](#page-19-2) . . . . . . . . . . . . . . . . . . 20 [A.3.3 Deleted Traceables in 18-03](#page-19-3) . . . . . . . . . . . . . . . . . . 20

[lease 18-10](#page-19-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [A.4.1 Added Traceables in 18-10](#page-19-5) . . . . . . . . . . . . . . . . . . . 20 [A.4.2 Changed Traceables in 18-10](#page-19-6) . . . . . . . . . . . . . . . . . . 20 [A.4.3 Deleted Traceables in 18-10](#page-19-7) . . . . . . . . . . . . . . . . . . 20

[lease 19-03](#page-19-8) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[A.1 Requirement History of this Document According to AUTOSAR Re-](#page-18-1)

[A.2 Requirement History of this Document According to AUTOSAR Re-](#page-18-5)

[A.3 Requirement History of this Document According to AUTOSAR Re-](#page-19-0)

[A.4 Requirement History of this Document According to AUTOSAR Re-](#page-19-4)

[A.5 Requirement History of this Document According to AUTOSAR Re-](#page-19-8)

4 of 23 Document ID 857: AUTOSAR\_RS\_Persistency

[4.1 Functional Overview](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Functional Requirements](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.1 Configuration of Persistent Data](#page-8-3) . . . . . . . . . . . . . . . . 9 [4.2.2 Storage of Persistent Data](#page-9-0) . . . . . . . . . . . . . . . . . . . 10 [4.2.3 Secure Storage of Persistent Data](#page-11-0) . . . . . . . . . . . . . . . 12 [4.2.4 Safe Storage of Persistent Data](#page-11-1) . . . . . . . . . . . . . . . . 12 [4.2.5 Installation, Update, and Roll-back of Persistent Data](#page-12-0) . . . . 13 [4.2.6 Resource handling for Persistent Data](#page-13-0) . . . . . . . . . . . . . 14 [4.3 Non-Functional Requirements](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . 15

[2.1 Requirements Guidelines](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

[A.5.1 Added Traceables in 19-03](#page-19-9) . . . . . . . . . . . . . . . . . . . 20 [A.5.2 Changed Traceables in 19-03](#page-20-0) . . . . . . . . . . . . . . . . . . 21 [A.5.3 Deleted Traceables in 19-03](#page-20-1) . . . . . . . . . . . . . . . . . . 21

[lease R19-11](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [A.6.1 Added Traceables in R19-11](#page-20-3) . . . . . . . . . . . . . . . . . . 21 [A.6.2 Changed Traceables in R19-11](#page-20-4) . . . . . . . . . . . . . . . . . 21 [A.6.3 Deleted Traceables in R19-11](#page-20-5) . . . . . . . . . . . . . . . . . 21

[lease R20-11](#page-20-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [A.7.1 Added Traceables in R20-11](#page-20-7) . . . . . . . . . . . . . . . . . . 21 [A.7.2 Changed Traceables in R20-11](#page-20-8) . . . . . . . . . . . . . . . . . 21 [A.7.3 Deleted Traceables in R20-11](#page-20-9) . . . . . . . . . . . . . . . . . 21

[lease R21-11](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [A.8.1 Added Traceables in R21-11](#page-21-1) . . . . . . . . . . . . . . . . . . 22 [A.8.2 Changed Traceables in R21-11](#page-21-2) . . . . . . . . . . . . . . . . . 22 [A.8.3 Deleted Traceables in R21-11](#page-21-3) . . . . . . . . . . . . . . . . . 22

[lease R22-11](#page-21-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [A.9.1 Added Traceables in R22-11](#page-21-5) . . . . . . . . . . . . . . . . . . 22 [A.9.2 Changed Traceables in R22-11](#page-21-6) . . . . . . . . . . . . . . . . . 22 [A.9.3 Deleted Traceables in R22-11](#page-21-7) . . . . . . . . . . . . . . . . . 22

[A.6 Requirement History of this Document According to AUTOSAR Re-](#page-20-2)

[A.7 Requirement History of this Document According to AUTOSAR Re-](#page-20-6)

[A.8 Requirement History of this Document According to AUTOSAR Re-](#page-21-0)

[A.9 Requirement History of this Document According to AUTOSAR Re-](#page-21-4)

[B Not Applicable Requirements](#page-22-0) 23

5 of 23 Document ID 857: AUTOSAR\_RS\_Persistency

<span id="page-5-0"></span>**1 Scope of Document**

This document specifies the requirements of Adaptive Applications to the functional cluster Persistency of the AUTOSAR Adaptive Platform. The motivation is to provide a

6 of 23 Document ID 857: AUTOSAR\_RS\_Persistency

standardized and portable way to store and write data persistently.

<span id="page-6-0"></span>**2 Conventions to be Used**

<span id="page-6-1"></span>**2.1 Requirements Guidelines**

for Traceability.

Support for Traceability.

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see AUTOSAR Standardization Template [\[1\]](#page-17-1), chapter Support

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see AUTOSAR Standardization Template [\[1\]](#page-17-1), chapter

There are no special guidelines for requirements for the functional cluster Persistency.

7 of 23 Document ID 857: AUTOSAR\_RS\_Persistency

<span id="page-7-0"></span>**3 Acronyms and Abbreviations**

included in the AUTOSAR Glossary [\[2\]](#page-17-2).

There are no acronyms and abbreviations relevant within this document that are not

8 of 23 Document ID 857: AUTOSAR\_RS\_Persistency

<span id="page-8-0"></span>**4 Requirements Specification**

age/retrieval of data, and therefore it has to deal with:

• Using a unique identifier to access data.

• Error detection and correction of stored data.

• Reading and writing data from/to files.

• Encryption of persistent data.

• Monitoring storage space.

<span id="page-8-2"></span>**4.2 Functional Requirements**

<span id="page-8-3"></span>**4.2.1 Configuration of Persistent Data**

storage. *Rationale:* Generation of interfaces

*Dependencies:* –

• Persistently storing data over boot and ignition cycles.

The Persistency shall fulfill the following functional requirements.

<span id="page-8-4"></span>**[RS\_PER\_00010]**{DRAFT} **The layout of persistent data shall be configurable** d

*Description:* Persistency shall support configuration of provided key-value storage and file

*Use Case:* An Adaptive Application or a functional cluster needs access to persistent data and expects a dedicated interface for each set of data. 5

9 of 23 Document ID 857: AUTOSAR\_RS\_Persistency

• Accessing data which has been stored persistently.

Persistency.

of this document.

<span id="page-8-1"></span>**4.1 Functional Overview**

This chapter describes all requirements driving the work to define the functional cluster

The functional cluster Persistency will be referenced as "Persistency" in the remainder

The AUTOSAR Adaptive Platform Persistency provides services for Adaptive Applications and other functional clusters of the AUTOSAR Adaptive Platform. The AUTOSAR Adaptive Platform Persistency is responsible for all aspects which regard the stor-

4

<span id="page-9-2"></span>**[RS\_PER\_00001]**{DRAFT} **Persistency shall support storage of persistent data** d

*Use Case:* Applications have data like settings, diagnostic data, calibration data, or error logs that they want to store on a file system or in a database.

<span id="page-9-1"></span>**[RS\_PER\_00018]**{DRAFT} **Persistency shall support central initialization and**

*Rationale:* Preparation and cleanup of the in-memory structures of Persistency is required

<span id="page-9-3"></span>**[RS\_PER\_00002]**{DRAFT}**Persistency shall support to retrieve data that has been**

5

10 of 23 Document ID 857: AUTOSAR\_RS\_Persistency

*Description:* Persistency shall provide the functionality to load data which is persistently

clusters with direct interfaces to the application.

to ensure a reliable life cycle handling.

be persisted and the structures cleaned up.

*Rationale:* Applications need to preserve data from one run-time to the next.

Persistency shall support persistent storage of data of an Adaptive Application. In case of direct storage to flash memory or other storage hardware that has a limited number of write cycles, the implementation of Persistency shall take

By using a central mechanism, an application developer shall be able to control the life cycle of Persistency together with the life cycle of other functional

The manifest configuration of Persistency needs to be parsed before any storage can be accessed, and before shutdown, all data of Persistency should

*Supporting Material:*

*Description:*

*Supporting Material:*

**shutdown** d

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00440\)](#page-15-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-15-2)*

c*[\(RS\\_Main\\_00440\)](#page-15-1)*

–

<span id="page-9-0"></span>**4.2.2 Storage of Persistent Data**

–

–

**persistently stored on a platform instance** d

stored. *Rationale:* Load of persistently stored data

care of wear leveling.

4

*Use Case:* An Adaptive Application or functional cluster which stores persistent data needs

<span id="page-10-0"></span>**[RS\_PER\_00003]**{DRAFT} **Persistency shall support identification of data using**

*Use Case:* Storage of a variety of different data objects that can be accessed individually

<span id="page-10-1"></span>**[RS\_PER\_00004]**{DRAFT} **Persistency shall support access to file-like structures**

*Rationale:* Persistency shall emulate the basic features of a file system, because PSE51

11 of 23 Document ID 857: AUTOSAR\_RS\_Persistency

does not contain file system support.

*Use Case:* Store information that is not structured as key-value pairs.

Persistency shall provide a standardized way to access file-like structures. Adaptive Applications and the other functional clusters shall be able to read and write data from file-like structures, and read associated meta data (e.g. access time). Persistent data can be represented in multiple ways, e.g.

human-readable format or binary. Every format of data needs to be accessible

to restore it after a restart of the Adaptive Application or the platform.

Data shall be stored in way that it can be accessed from an Adaptive Application or a functional cluster by using a unique identifier e.g. identify a

*Dependencies:* –

c*[\(RS\\_Main\\_00440\)](#page-15-1)*

**a unique identifier** d

*Dependencies:* –

c*[\(RS\\_Main\\_00440\)](#page-15-1)*

–

value by a key. *Rationale:* Load of persistently stored data

for loading.

by Persistency.

–

–

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00440\)](#page-15-1)*

d

<span id="page-11-0"></span>**4.2.3 Secure Storage of Persistent Data**

*Rationale:* Support of data encryption

–

<span id="page-11-1"></span>**4.2.4 Safe Storage of Persistent Data**

**persistent data** d

*Dependencies:* –

c*[\(RS\\_Main\\_00514\)](#page-15-3)*

**in persistent memory** d

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Dependencies:* –

*Dependencies:* –

<span id="page-11-4"></span>**[RS\_PER\_00005]**{DRAFT} **Persistency shall support encryption/decryption of**

*Description:* Persistency shall provide a standardized way to encrypt/decrypt persistent data.

<span id="page-11-2"></span>**[RS\_PER\_00008]**{DRAFT} **Persistency shall support detection of data corruption**

granularity of redundancy are subject to configuration.

<span id="page-11-3"></span>**[RS\_PER\_00009]**{DRAFT} **Persistency shall support data recovery mechanisms**

notification of the application in case recovery took place.

5

12 of 23 Document ID 857: AUTOSAR\_RS\_Persistency

*Rationale:* Applications need to be sure to read valid data.

*Rationale:* Applications want to recover corrupted data.

mechanisms.

–

c*[\(RS\\_Main\\_00011,](#page-15-2) [RS\\_SAF\\_10039\)](#page-15-4)*

**if persistent data was corrupted** d

Persistency shall support detection of data corruption in persistently stored data. The corruption may be caused by systematic or random failures. To be able to detect corrupted data, some redundancy is needed, which can be anything from a checksum to a full copy. The actual mechanisms and the

Notification to an Adaptive Application or functional cluster in case of corrupted

Persistency shall support a recovery mechanism if corruption of persistently stored data was detected. To be able to recover corrupted data, a redundant copy of the data is needed. The actual mechanisms and the granularity of redundancy are subject to configuration. Persistency shall also support a

data in persistent memory, which is essential for safety use cases. The detection of data corruption is also necessary to support data recovery

*Use Case:* Storage of persistent data that shall be encrypted for security reasons.

4

<span id="page-12-1"></span>**[RS\_PER\_00012]**{DRAFT} **Persistency shall support installation of persistent**

*Use Case:* Providing initial or fixed content for key-value storages and file storages.

<span id="page-12-2"></span>**[RS\_PER\_00013]**{DRAFT} **Persistency shall support update of persistent data** d

<span id="page-12-3"></span>**[RS\_PER\_00014]**{DRAFT} **Persistency shall support roll-back of persistent data** d

*Description:* Persistency shall allow for a roll-back of values in key-value storages and files

*Rationale:* It shall be possible to roll back an application and return persisted data to its

5

13 of 23 Document ID 857: AUTOSAR\_RS\_Persistency

*Rationale:* It shall be possible to update an application and set a new preset.

*Use Case:* Providing updated content for key-value storages and file storages.

in a file storage to the state before an update.

*Use Case:* Reverting the content of key-value storages and file storages.

Persistency shall allow for installation of pre-configured values in key-value storages and pre-configured files in a file storage. The pre-configured data is

Persistency shall allow for an update of values in key-value storages and of files in a file storage. The update strategy and updated data is provided by the

*Use Case:* If corruption of persistent data was detected it shall be possible to recover

corrupted data.

<span id="page-12-0"></span>**4.2.5 Installation, Update, and Roll-back of Persistent Data**

provided by the manifest.

*Rationale:* It shall be possible to install an application with a preset.

–

c*[\(RS\\_Main\\_00011,](#page-15-2) [RS\\_SAF\\_10040\)](#page-15-5)*

–

c*[\(RS\\_Main\\_00150,](#page-15-6) [RS\\_Main\\_00503\)](#page-15-7)*

–

c*[\(RS\\_Main\\_00150,](#page-15-6) [RS\\_Main\\_00503\)](#page-15-7)*

previous state.

manifest.

*Supporting Material:*

**data** d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

4

<span id="page-13-2"></span>**[RS\_PER\_00016]**{DRAFT} **Persistency shall support finalization of an update of**

*Rationale:* It shall be possible to finalize an update of an application and its persisted data.

<span id="page-13-1"></span>**[RS\_PER\_00011]**{DRAFT} **Persistency shall be able to ensure and limit the**

<span id="page-13-3"></span>**[RS\_PER\_00017]**{DRAFT} **Persistency shall be able to report the amount of cur-**

*Description:* Persistency shall support querying the amount of storage currently allocated by

5

14 of 23 Document ID 857: AUTOSAR\_RS\_Persistency

*Rationale:* It shall be possible to acquire information about persistent storage.

Persistency shall support monitoring of the storage space allocated by persistently stored data. It shall ensure that a configurable amount of storage space is always available for stored data, and that the stored data never

Avoid situations where applications cannot run reliably because they cannot access the required amount of storage, or because another application uses

Ensuring reliability of the access to the persistently stored data of a single process, and ensuring overall reliability of applications regarding access to

*Description:* Persistency shall allow for a finalization of an update of values in key-value

storages and files in a file storage.

*Use Case:* Finalizing the update of key-value storages and file storages.

*Supporting Material:*

**persistent data** d

*Dependencies:* –

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-15-2)*

**rently used storage** d

–

c*[\(RS\\_Main\\_00150,](#page-15-6) [RS\\_Main\\_00503\)](#page-15-7)*

–

c*[\(RS\\_Main\\_00150,](#page-15-6) [RS\\_Main\\_00503\)](#page-15-7)*

<span id="page-13-0"></span>**4.2.6 Resource handling for Persistent Data**

**amount of storage used by persisted data** d

too much storage.

persisted data.

–

persistently stored data.

surpasses a configurable limit.

4

*Use Case:* Polling of the current size of persisted data using a diagnostic service.

The Persistency currently does not have any non-functional requirements.

15 of 23 Document ID 857: AUTOSAR\_RS\_Persistency

*Dependencies:* –

c*[\(RS\\_Main\\_00440\)](#page-15-1)*

–

<span id="page-14-0"></span>**4.3 Non-Functional Requirements**

*Supporting Material:*

[\[RS\\_PER\\_00009\]](#page-11-3) [\[RS\\_PER\\_00011\]](#page-13-1) [\[RS\\_PER\\_00018\]](#page-9-1)

[\[RS\\_PER\\_NA\]](#page-22-1)

[\[RS\\_PER\\_NA\]](#page-22-1)

[\[RS\\_PER\\_NA\]](#page-22-1)

[\[RS\\_PER\\_00012\]](#page-12-1) [\[RS\\_PER\\_00013\]](#page-12-2) [\[RS\\_PER\\_00014\]](#page-12-3) [\[RS\\_PER\\_00016\]](#page-13-2)

[\[RS\\_PER\\_00001\]](#page-9-2) [\[RS\\_PER\\_00002\]](#page-9-3) [\[RS\\_PER\\_00003\]](#page-10-0) [\[RS\\_PER\\_00004\]](#page-10-1) [\[RS\\_PER\\_00010\]](#page-8-4) [\[RS\\_PER\\_00017\]](#page-13-3)

[\[RS\\_PER\\_00012\]](#page-12-1) [\[RS\\_PER\\_00013\]](#page-12-2) [\[RS\\_PER\\_00014\]](#page-12-3) [\[RS\\_PER\\_00016\]](#page-13-2)

[\[RS\\_PER\\_NA\]](#page-22-1)

[\[RS\\_PER\\_NA\]](#page-22-1)

[\[RS\\_PER\\_NA\]](#page-22-1)

[\[RS\\_PER\\_NA\]](#page-22-1)

[\[RS\\_PER\\_NA\]](#page-22-1)

[\[RS\\_PER\\_NA\]](#page-22-1)

[\[RS\\_PER\\_00008\]](#page-11-2)

[\[RS\\_PER\\_00009\]](#page-11-3)

[\[RS\\_PER\\_NA\]](#page-22-1)

<span id="page-15-0"></span>**5 Requirements Tracing**

<span id="page-15-8"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an Execution

<span id="page-15-9"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an Execution Framework

<span id="page-15-10"></span>**[RS\_Main\_00106]** AUTOSAR shall provide the possibility to extend

<span id="page-15-1"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize access to non-volatile

<span id="page-15-7"></span>**[RS\_Main\_00503]** AUTOSAR shall support change of communication and application software at runtime.

<span id="page-15-11"></span>**[RS\_Main\_00650]** AUTOSAR shall support up - and download of data

the platform foundation

<span id="page-15-6"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

memory

and software

dynamically

<span id="page-15-12"></span>**[RS\_Main\_01002]** AUTOSAR shall support service-oriented communication

<span id="page-15-13"></span>**[RS\_Main\_01004]** AUTOSAR shall support standards for wireless off-board communication

<span id="page-15-14"></span>**[RS\_Main\_01005]** AUTOSAR shall establish communication paths

<span id="page-15-15"></span>**[RS\_Main\_01007]** AUTOSAR communication shall assure quality of service on communication

<span id="page-15-17"></span>**[RS\_SAF\_10027]** AUTOSAR shall provide mechanisms to prevent the loss of a valid configuration.

<span id="page-15-4"></span>**[RS\_SAF\_10039]** AUTOSAR shall support mechanisms to detect unintended alteration of data.

<span id="page-15-18"></span>**[RS\_SAF\_10041]** AUTOSAR shall allow integrators to select and

communication faults.

<span id="page-15-5"></span>**[RS\_SAF\_10040]** AUTOSAR shall support data recovery mechanisms.

application internal control flows

of these.

The following table references the requirements specified in the AUTOSAR Main Requirements [\[3\]](#page-17-3) and the AUTOSAR Safety Requirements [\[4\]](#page-17-4), and links to the fulfillments

<span id="page-15-2"></span>**Requirement Description Satisfied by [RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_PER\\_00008\]](#page-11-2)

Management for running multiple applications

towards applications to implement concurrent

the software with new SWCs without recompiling

reallocation of AUTOSAR Application Software

<span id="page-15-3"></span>**[RS\_Main\_00514]** System Security Support [\[RS\\_PER\\_00005\]](#page-11-4)

<span id="page-15-16"></span>**[RS\_SAF\_00007]** Recovery upon failure [\[RS\\_PER\\_NA\]](#page-22-1)

configure the set of safety mechanisms to detect

16 of 23 Document ID 857: AUTOSAR\_RS\_Persistency

[\[RS\\_PER\\_NA\]](#page-22-1)

[\[RS\\_PER\\_NA\]](#page-22-1)

[\[RS\\_PER\\_NA\]](#page-22-1)

[\[RS\\_PER\\_NA\]](#page-22-1)

<span id="page-16-0"></span>**[RS\_SAF\_10042]** AUTOSAR shall provide mechanisms to detect time synchronization violations.

<span id="page-16-2"></span>**[RS\_SAF\_21402]** The OS shall support resource reservation for

<span id="page-16-3"></span>**[RS\_SAF\_21403]** Operating System shall ensure that only allowed memory accesses are made.

resources).

<span id="page-16-1"></span>**[RS\_SAF\_21401]** The OS shall support a mechanism that prevents

starvation of applications or processes on the basis of CPU usage (under the respect of available

memory in the interval [min,max]. If max is not specified it shall be considered as unlimited.

17 of 23 Document ID 857: AUTOSAR\_RS\_Persistency

<span id="page-17-0"></span>**6 References**

<span id="page-17-2"></span>[2] Glossary

Platform

<span id="page-17-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-17-3"></span>[3] Main Requirements

AUTOSAR\_RS\_Main

AUTOSAR\_RS\_Safety

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-17-4"></span>[4] Safety Requirements for AUTOSAR Adaptive Platform and AUTOSAR Classic

18 of 23 Document ID 857: AUTOSAR\_RS\_Persistency

<span id="page-18-0"></span>**A History of Requirements**

**AUTOSAR Release 17-03**

<span id="page-18-2"></span>**A.1.1 Added Traceables in 17-03**

<span id="page-18-3"></span>**A.1.2 Changed Traceables in 17-03**

<span id="page-18-4"></span>**A.1.3 Deleted Traceables in 17-03**

<span id="page-18-6"></span>**A.2.1 Added Traceables in 17-10**

<span id="page-18-7"></span>**A.2.2 Changed Traceables in 17-10**

<span id="page-18-8"></span>**A.2.3 Deleted Traceables in 17-10**

**AUTOSAR Release 17-10**

none

none

none

as hyperlinks in the document.

Please note that the lists in this chapter also include requirements that have been removed from the specification in a later version. These requirements do not appear

<span id="page-18-1"></span>**A.1 Requirement History of this Document According to**

<span id="page-18-5"></span>**A.2 Requirement History of this Document According to**

19 of 23 Document ID 857: AUTOSAR\_RS\_Persistency

[\[RS\\_PER\\_00005\]](#page-11-4) [RS\_PER\_00007] [\[RS\\_PER\\_00008\]](#page-11-2) [\[RS\\_PER\\_00009\]](#page-11-3)

[\[RS\\_PER\\_00001\]](#page-9-2) [\[RS\\_PER\\_00002\]](#page-9-3) [\[RS\\_PER\\_00003\]](#page-10-0) [\[RS\\_PER\\_00004\]](#page-10-1)

[\[RS\\_PER\\_00001\]](#page-9-2) [\[RS\\_PER\\_00002\]](#page-9-3) [\[RS\\_PER\\_00003\]](#page-10-0) [\[RS\\_PER\\_00004\]](#page-10-1)

<span id="page-19-0"></span>**A.3 Requirement History of this Document According to**

<span id="page-19-4"></span>**A.4 Requirement History of this Document According to**

[\[RS\\_PER\\_00011\]](#page-13-1) [\[RS\\_PER\\_00012\]](#page-12-1) [\[RS\\_PER\\_00013\]](#page-12-2) [\[RS\\_PER\\_00014\]](#page-12-3) [RS\_PER\_-

<span id="page-19-8"></span>**A.5 Requirement History of this Document According to**

20 of 23 Document ID 857: AUTOSAR\_RS\_Persistency

[\[RS\\_PER\\_00002\]](#page-9-3) [\[RS\\_PER\\_00003\]](#page-10-0) [\[RS\\_PER\\_00004\]](#page-10-1) [\[RS\\_PER\\_00008\]](#page-11-2)

**AUTOSAR Release 18-03**

<span id="page-19-1"></span>**A.3.1 Added Traceables in 18-03**

<span id="page-19-2"></span>**A.3.2 Changed Traceables in 18-03**

<span id="page-19-3"></span>**A.3.3 Deleted Traceables in 18-03**

<span id="page-19-5"></span>**A.4.1 Added Traceables in 18-10**

<span id="page-19-6"></span>**A.4.2 Changed Traceables in 18-10**

<span id="page-19-7"></span>**A.4.3 Deleted Traceables in 18-10**

<span id="page-19-9"></span>**A.5.1 Added Traceables in 19-03**

**AUTOSAR Release 19-03**

00015] [\[RS\\_PER\\_00016\]](#page-13-2)

none

none

none

**AUTOSAR Release 18-10**

[\[RS\\_PER\\_00010\]](#page-8-4)

[RS\_PER\_00007]

<span id="page-20-0"></span>**A.5.2 Changed Traceables in 19-03**

<span id="page-20-1"></span>**A.5.3 Deleted Traceables in 19-03**

<span id="page-20-3"></span>**A.6.1 Added Traceables in R19-11**

[\[RS\\_PER\\_00017\]](#page-13-3) [\[RS\\_PER\\_00018\]](#page-9-1)

<span id="page-20-4"></span>**A.6.2 Changed Traceables in R19-11**

<span id="page-20-5"></span>**A.6.3 Deleted Traceables in R19-11**

<span id="page-20-7"></span>**A.7.1 Added Traceables in R20-11**

<span id="page-20-8"></span>**A.7.2 Changed Traceables in R20-11**

<span id="page-20-9"></span>**A.7.3 Deleted Traceables in R20-11**

**AUTOSAR Release R20-11**

**AUTOSAR Release R19-11**

<span id="page-20-2"></span>**A.6 Requirement History of this Document According to**

<span id="page-20-6"></span>**A.7 Requirement History of this Document According to**

21 of 23 Document ID 857: AUTOSAR\_RS\_Persistency

[\[RS\\_PER\\_00001\]](#page-9-2)

[\[RS\\_PER\\_00016\]](#page-13-2)

none

none

none

none

[\[RS\\_PER\\_00004\]](#page-10-1)

<span id="page-21-0"></span>**A.8 Requirement History of this Document According to**

[\[RS\\_PER\\_00001\]](#page-9-2) [\[RS\\_PER\\_00004\]](#page-10-1) [\[RS\\_PER\\_00008\]](#page-11-2) [\[RS\\_PER\\_00009\]](#page-11-3) [\[RS\\_PER\\_-](#page-12-1)

<span id="page-21-4"></span>**A.9 Requirement History of this Document According to**

22 of 23 Document ID 857: AUTOSAR\_RS\_Persistency

**AUTOSAR Release R21-11**

<span id="page-21-1"></span>**A.8.1 Added Traceables in R21-11**

<span id="page-21-2"></span>**A.8.2 Changed Traceables in R21-11**

<span id="page-21-3"></span>**A.8.3 Deleted Traceables in R21-11**

<span id="page-21-5"></span>**A.9.1 Added Traceables in R22-11**

<span id="page-21-6"></span>**A.9.2 Changed Traceables in R22-11**

<span id="page-21-7"></span>**A.9.3 Deleted Traceables in R22-11**

**AUTOSAR Release R22-11**

[\[RS\\_PER\\_00016\]](#page-13-2)

[RS\_PER\_00015]

[\[RS\\_PER\\_NA\]](#page-22-1)

none

none

[00012\]](#page-12-1) [\[RS\\_PER\\_00013\]](#page-12-2)

<span id="page-22-0"></span>**B Not Applicable Requirements**

*[RS\\_SAF\\_21403\)](#page-16-3)*

<span id="page-22-1"></span>**[RS\_PER\_NA]**{DRAFT} dThese requirements are not applicable to this specification.c *[\(RS\\_Main\\_00049,](#page-15-8) [RS\\_Main\\_00050,](#page-15-9) [RS\\_Main\\_00106,](#page-15-10) [RS\\_Main\\_00650,](#page-15-11) [RS\\_Main\\_-](#page-15-12) [01002,](#page-15-12) [RS\\_Main\\_01004,](#page-15-13) [RS\\_Main\\_01005,](#page-15-14) [RS\\_Main\\_01007,](#page-15-15) [RS\\_SAF\\_00007,](#page-15-16) [RS\\_-](#page-15-17) [SAF\\_10027,](#page-15-17) [RS\\_SAF\\_10041,](#page-15-18) [RS\\_SAF\\_10042,](#page-16-0) [RS\\_SAF\\_21401,](#page-16-1) [RS\\_SAF\\_21402,](#page-16-2)*

23 of 23 Document ID 857: AUTOSAR\_RS\_Persistency