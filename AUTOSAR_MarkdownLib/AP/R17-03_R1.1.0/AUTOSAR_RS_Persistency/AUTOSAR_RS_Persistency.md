**Document Title** Requirements on Persistency

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 857

**Document Status** Final

**Part of Standard Release** 17-03

2017-03-31 17-03

1 of 11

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

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Functional overview](#page-6-0) 7

[4 Requirements Tracing](#page-7-0) 8

[5 Requirements specification](#page-8-0) 9

[5.1 Persistent Storage of Data](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . 9 [\[RS\\_PER\\_00001\] Adaptive Applications shall be able to store data on a](#page-8-2)

[\[RS\\_PER\\_00002\] Adaptive Applications shall be able to retrieve data](#page-8-3)

[\[RS\\_PER\\_00003\] Adaptive Applications shall be able to access data](#page-8-4)

[\[RS\\_PER\\_00004\] Adaptive Applications shall be able to access file-like](#page-8-5)

[6 References](#page-10-0) 11

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

[platform instance persistently over boot and ignition cycles.](#page-8-2) . 9

[persistently stored on a platform instance.](#page-8-3) . . . . . . . . . . . 9

[identified by a unique identifier](#page-8-4) . . . . . . . . . . . . . . . . . 9

[structures.](#page-8-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[1.1 Document Conventions](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

<span id="page-3-0"></span>**1 Scope of this document**

4 of 11

This document specifies the requirements of Adaptive Applications to the functional cluster persistency of the AUTOSAR Adaptive Platform. The motivation is to provide a

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

standardized and portable way to store and write data persistently.

<span id="page-4-0"></span>**1.1 Document Conventions**

([\[1\]](#page-10-1)).

5 of 11

Traceability ([\[1\]](#page-10-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

– –

6 of 11

The glossary below includes acronyms and abbreviations relevant to

**Table 2.1: Acronyms and abbreviations**

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

AP\_RS\_Persistency that are not included in the AUTOSAR Glossary [\[2\]](#page-10-2).

<span id="page-6-0"></span>**3 Functional overview**

date and therefor it has to deal with:

7 of 11

• Load data which is persistently stored

• Access data using a unique identifier

• Read and write data from file-like structures

• Persistently store data over boot and ignition cycles

The AUTOSAR Adaptive Platform Persistency provides services for Adaptive Applications and other clusters of the AUTOSAR Adaptive Platform. The AUTOSAR Adaptive Platform Persistency is responsible for all aspects which regard the storage/retrieve of

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

> [\[RS\\_PER\\_00001\]](#page-8-2) [\[RS\\_PER\\_00002\]](#page-8-3) [\[RS\\_PER\\_00003\]](#page-8-4) [\[RS\\_PER\\_00004\]](#page-8-5)

<span id="page-7-0"></span>**4 Requirements Tracing**

memory

ments of these.

8 of 11

The following table references the requirements specified in [\[3\]](#page-10-3) and links to the fulfill-

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

**Requirement Description Satisfied by**

<span id="page-7-1"></span>**[RS\_Main\_00440]** AUTOSAR shall standardize access to non-volatile

<span id="page-8-0"></span>**5 Requirements specification**

**instance persistently over boot and ignition cycles.** d

shut down and restarted.

which is persistently stored.

*Rationale:* Load of persistently stored data

ignition cycle.

*Rationale:* Load of persistently stored data

for loading.

<span id="page-8-2"></span>**[RS\_PER\_00001] Adaptive Applications shall be able to store data on a platform**

*Description:* The functional cluster persistency shall provide the functionality to persistently

*Use Case:* Storage of data which shall be available after an Adaptive Application has been

<span id="page-8-3"></span>**[RS\_PER\_00002] Adaptive Applications shall be able to retrieve data persistently**

*Description:* The functional cluster persistency shall provide the functionality to load data

*Use Case:* An application which stores persistent data needs to restore it in a new boot or

<span id="page-8-4"></span>**[RS\_PER\_00003] Adaptive Applications shall be able to access data identified by**

*Use Case:* Storage of a variety of different data objects that can be accessed individually

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

Application by using a unique identifier e.g. identify a value by a key.

*Description:* Data shall be stored in way that it can be accessed from an Adaptive

store data over boot and ignition cycles.

<span id="page-8-1"></span>**5.1 Persistent Storage of Data**

*Rationale:* Persistent storage of data

**stored on a platform instance.** d

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00440\)](#page-7-1)*

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00440\)](#page-7-1)*

**a unique identifier** d

*Dependencies:* –

*Material:* –

<span id="page-8-5"></span>c*[\(RS\\_Main\\_00440\)](#page-7-1)*

*Supporting*

9 of 11

*Type:* draft

*Supporting*

*Supporting*

**[RS\_PER\_00004] Adaptive Applications shall be able to access file-like struc-**

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

The Adaptive Platform shall provide a standardized way to access file-like structures. Adaptive Applications shall be able to read and write data from

Persistent data can be represented in multiple ways, e.g. human-readable format or binary. Every format of data needs to be accessible by the

**tures.** d

*Description:*

*Use Case:*

*Supporting*

10 of 11

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00440\)](#page-7-1)*

file-like structures.

Persistency cluster.

*Rationale:* Filesystem abstraction

<span id="page-10-0"></span>**6 References**

<span id="page-10-2"></span>[2] Glossary

11 of 11

— AUTOSAR CONFIDENTIAL —

Document ID 857: AUTOSAR\_RS\_Persistency

<span id="page-10-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-10-3"></span>[3] Main Requirements

AUTOSAR\_RS\_Main

AUTOSAR\_TPS\_StandardizationTemplate