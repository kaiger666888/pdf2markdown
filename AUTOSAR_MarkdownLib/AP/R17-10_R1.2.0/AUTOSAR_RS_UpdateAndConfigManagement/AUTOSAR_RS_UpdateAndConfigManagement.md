Configuration Management

**Document Title** Requirements on Update and

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 887

**Document Status** Final

**Part of Standard Release** 17-10

2017-10-27 17-10

1 of 8

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 8

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-3-1) 4

[3 Acronyms and abbreviations](#page-3-2) 4

[4 Constraints and assumptions](#page-3-3) 4

[5 Functional Overview](#page-4-0) 5

[6 Requirements Specification](#page-4-1) 5

[7 Requirements Tracing](#page-6-0) 7

[8 References](#page-7-0) 8

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

[4.1 Limitations](#page-3-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4

**Table of Contents**

3 of 8

This document specifies requirements of the AUTOSAR Adaptive Platform on the Update and Configuration Management (UCM). The motivation of UCM is to provide a standardized way to install, update and uninstall software on the adaptive platform.

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-7-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-7-1), chapter Support

All acronyms and abbreviations relevant for this document are included in the

This chapter lists known limitations of UCM in terms of unimplemented requirements. The intent is to provide an indication how the Adaptive Platform will evolve in future

The following requirements are described within this document but not otherwise con-

The functionality described above is subject to modification and will be considered for

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

<span id="page-3-0"></span>**1 Scope of Document**

<span id="page-3-1"></span>**2 Conventions to be used**

<span id="page-3-2"></span>**3 Acronyms and abbreviations**

<span id="page-3-3"></span>**4 Constraints and assumptions**

Traceability.

for Traceability.

AUTOSAR Glossary [\[2\]](#page-7-2).

<span id="page-3-4"></span>**4.1 Limitations**

sidered in this release:

• [\[RS\\_UCM\\_00004\]](#page-5-0)

• [\[RS\\_UCM\\_00005\]](#page-5-1)

• [\[RS\\_UCM\\_00006\]](#page-5-2)

• [\[RS\\_UCM\\_00007\]](#page-6-1)

• [\[RS\\_UCM\\_00008\]](#page-6-2)

inclusion in a future release of this document.

releases.

4 of 8

One of the declared goals of Adaptive AUTOSAR is the ability to flexibly update the software and its configuration through over-the-air updates. UCM provides services for updating the software and its configuration running on Adaptive Platform. UCM is responsible for updates of Adaptive Platform Applications and changes to the Adaptive Platform itself, including all functional clusters and the underlying OS. Therefore this

document includes requirements on the following functionality:

**–** Remove data created by the software

• Providing information of installed software:

**–** Names of installed software

**–** Versions of installed software

**–** Software dependency check

<span id="page-4-1"></span>**6 Requirements Specification**

Platform.

lifecycle.

c*[\(RS\\_Main\\_00150,](#page-7-3) [RS\\_Main\\_00503\)](#page-7-4)*

**–** Signature verification

**form** d

*Type:* draft

*Dependencies:* –

*Material:* –

*Supporting*

**tive Platform** d

5 of 8

• Security and safety of the update process

**–** Recovery of software after failure during update process

<span id="page-4-2"></span>**[RS\_UCM\_00001] UCM shall support installing new software on Adaptive Plat-**

*Description:* The UCM shall provide functionality to install new software on the Adaptive

*Use Case:* Extend the functionality provided by of software on Adaptive Platform.

*Rationale:* Adaptive Platform shall support keeping software up-to-date through vehicles

<span id="page-4-3"></span>**[RS\_UCM\_00002] UCM shall support reporting software information for an Adap-**

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

<span id="page-4-0"></span>**5 Functional Overview**

• Installation of new software

**–** Remove software

• Update of already installed software

• Uninstallation of installed software:

*Description:* The UCM shall provide functionality to retrieve information describing the

*Rationale:* Adaptive Platform shall support keeping software up-to-date through vehicles

*Use Case:* Retrieve version information of the installed software to determine a software

<span id="page-5-3"></span>**[RS\_UCM\_00003] UCM shall support updating installed software on Adaptive**

*Rationale:* Adaptive Platform shall support keeping software up-to-date through vehicles

*Description:* The UCM shall provide functionality to uninstall already installed software. *Rationale:* Adaptive Platform shall support removing unwanted or malfunctioning software.

<span id="page-5-1"></span>**[RS\_UCM\_00005] UCM shall make sure that data stored by uninstalled software**

*Description:* The UCM shall make sure that also persisted data is deleted with uninstalled

*Use Case:* Make sure install and uninstall cycle does not leave unused data and does not

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

*Rationale:* Make sure the uninstall process does not leave unused data.

*Description:* UCM shall provide functionality to update already installed software.

<span id="page-5-0"></span>**[RS\_UCM\_00004] UCM shall support uninstalling software** d

software installed on Adaptive Platform.

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Use Case: Supporting*

**is deleted** d

*Supporting*

6 of 8

*Supporting*

**Platform** d

*Use Case: Supporting* lifecycle.

c*[\(RS\\_Main\\_00150,](#page-7-3) [RS\\_Main\\_00503\)](#page-7-4)*

lifecycle.

c*[\(RS\\_Main\\_00150,](#page-7-3) [RS\\_Main\\_00503\)](#page-7-4)*

c*[\(RS\\_Main\\_00150,](#page-7-3) [RS\\_Main\\_00503\)](#page-7-4)*

<span id="page-5-2"></span>c*[\(RS\\_Main\\_00150,](#page-7-3) [RS\\_Main\\_00503\)](#page-7-4)*

software.

cause memory issues.

update content.

**[RS\_UCM\_00006] UCM shall validate Software Package during processing** d

<span id="page-6-1"></span>**[RS\_UCM\_00007] UCM shall check dependencies of a Software Package** d

*Rationale:* Adaptive platform shall make sure that the dependencies of the considered

*Use Case:* Assure installed software is able to run with all needed dependencies available

<span id="page-6-2"></span>**[RS\_UCM\_00008] UCM shall support recovering mechanism in case of failed up-**

*Description:* UCM shall ensure that, in case of failed update process, the system will recover to the state it was before the update process started. *Rationale:* A failed update shall not result in a loss of desired functionality of the Adaptive

*Use Case:* After a failed remote update the Adaptive Platform recovers to the previous

The following table references the features specified in [\[3\]](#page-7-5) and links to the fulfillments

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

**Requirement Description Satisfied by**

*Description:* UCM shall check dependencies configured for a Software Package.

*Description:* UCM shall validate whether a package can be installed onto Adaptive Platform. *Rationale:* Adaptive platform shall make sure that the installed package can be safely and

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Supporting*

of these.

7 of 8

*Supporting*

**date process** d

c*[\(RS\\_Main\\_00150,](#page-7-3) [RS\\_Main\\_00503\)](#page-7-4)*

c*[\(RS\\_Main\\_00150,](#page-7-3) [RS\\_Main\\_00503\)](#page-7-4)*

Platform.

<span id="page-6-0"></span>**7 Requirements Tracing**

system state.

c*[\(RS\\_Main\\_00150,](#page-7-3) [RS\\_Main\\_00503,](#page-7-4) [RS\\_Main\\_00011\)](#page-6-3)*

<span id="page-6-3"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

*Use Case: Supporting* securely installed.

package are fulfilled.

on Adaptive Platform.

AUTOSAR AP Release 17-10

[\[RS\\_UCM\\_00008\]](#page-6-2)

<span id="page-7-3"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

<span id="page-7-4"></span>**[RS\_Main\_00503]** AUTOSAR shall provide a Software Platform that

after production

AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_TR\_Glossary

<span id="page-7-0"></span>**8 References**

<span id="page-7-1"></span>[1] System Template

<span id="page-7-5"></span>[3] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-7-2"></span>[2] Glossary

8 of 8

reallocation of AUTOSAR Application Software

supports adaptation of communication topology

— AUTOSAR CONFIDENTIAL —

Document ID 887: AUTOSAR\_RS\_UpdateAndConfigManagement

AUTOSAR AP Release 17-10

[\[RS\\_UCM\\_00001\]](#page-4-2) [\[RS\\_UCM\\_00002\]](#page-4-3) [\[RS\\_UCM\\_00003\]](#page-5-3) [\[RS\\_UCM\\_00004\]](#page-5-0) [\[RS\\_UCM\\_00005\]](#page-5-1) [\[RS\\_UCM\\_00006\]](#page-5-2) [\[RS\\_UCM\\_00007\]](#page-6-1) [\[RS\\_UCM\\_00008\]](#page-6-2)

[\[RS\\_UCM\\_00001\]](#page-4-2) [\[RS\\_UCM\\_00002\]](#page-4-3) [\[RS\\_UCM\\_00003\]](#page-5-3) [\[RS\\_UCM\\_00004\]](#page-5-0) [\[RS\\_UCM\\_00005\]](#page-5-1) [\[RS\\_UCM\\_00006\]](#page-5-2) [\[RS\\_UCM\\_00007\]](#page-6-1) [\[RS\\_UCM\\_00008\]](#page-6-2)