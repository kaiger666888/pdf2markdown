• Description and supporting material changed for SWS\_AP\_00001 and

Document ID 715: AUTOSAR\_SWS\_General

SWS\_AP\_00002

• Minor fixes

• Initial release

**Document Title** General Specification of Adaptive Platform

**Document Change History**

— AUTOSAR CONFIDENTIAL —

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 715

**Document Status** Final

**Part of Standard Release** 18-03

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 10

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 715: AUTOSAR\_SWS\_General

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 10

writing from the publisher.

[1 Scope of this document](#page-3-0) 4

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Requirements Tracing](#page-6-0) 7

[4 Requirements specification](#page-7-0) 8

[5 References](#page-9-0) 10

— AUTOSAR CONFIDENTIAL —

Document ID 715: AUTOSAR\_SWS\_General

[4.1 Non-functional Requirements](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . 8 [\[SWS\\_AP\\_00001\] Include folder structure](#page-7-2) . . . . . . . . . . . . . . . . . 8 [\[SWS\\_AP\\_00002\] Prevent multiple inclusion of header file](#page-7-3) . . . . . . . . 8 [\[SWS\\_AP\\_00003\] Coding guidelines](#page-8-0) . . . . . . . . . . . . . . . . . . . . 9

[1.1 Document Conventions](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Table of Contents**

3 of 10

<span id="page-3-0"></span>**1 Scope of this document**

4 of 10

The goal of this document is to define a common set of basic requirements that apply to all functional clusters of the Adaptive Platform. It adds a common part to the

— AUTOSAR CONFIDENTIAL —

Document ID 715: AUTOSAR\_SWS\_General

specifications and it needs to be respected by platform vendors.

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 715: AUTOSAR\_SWS\_General

<span id="page-4-0"></span>**1.1 Document Conventions**

([\[1\]](#page-9-1)).

5 of 10

Traceability ([\[1\]](#page-9-1)).

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

included in the [\[2,](#page-9-2) AUTOSAR glossary].

6 of 10

There are no acronyms and abbreviations relevant within this document that are not

— AUTOSAR CONFIDENTIAL —

Document ID 715: AUTOSAR\_SWS\_General

[\[SWS\\_AP\\_00003\]](#page-8-0)

<span id="page-6-0"></span>**3 Requirements Tracing**

7 of 10

<span id="page-6-2"></span>**[RS\_AP\_00113]** API specification shall comply

The following tables reference the requirements specified in [\[3\]](#page-9-3) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

— AUTOSAR CONFIDENTIAL —

Document ID 715: AUTOSAR\_SWS\_General

ment this means that this requirement is not fulfilled by this document.

with selected coding guidelines.

<span id="page-6-1"></span>**[RS\_AP\_00116]** Header file name [\[SWS\\_AP\\_00001\]](#page-7-2)

**Requirement Description Satisfied by**

All #include directives in header files that refer to ARA libraries shall be written

with "ara" as the first path element, "fc" being the remaining directory path of the implementation's *installed* header file, starting with the Functional Cluster

short name, and "header.h" being the filename of the header file.

Example: Execution Management (short name "exec") provides class

The "..." form of #include statements shall be used, due to the recommendation

While uniqueness can generally not be guaranteed, the likelihood of collisions can be decreased with a naming scheme that is regular and results in long

The following #include guard naming scheme shall be used by implementations

where <PATH> is the relative path name of the header file within the location of the implementation's *installed* header files, starting with the Functional Cluster name (and omitting the file extension), and with all components of <PATH> separated by underscore ("\_") characters and containing only upper-case

Example: The header file included with #include "ara/log/logger.h"

Document ID 715: AUTOSAR\_SWS\_General

shall use the #include guard symbol ARA\_LOG\_LOGGER\_H\_.

— AUTOSAR CONFIDENTIAL —

for all header files that cover symbols within the ara namespace or a

The Functional Cluster short names are defined in AUTOSAR\_TR\_FunctionalClusterShortnames.pdf.

ApplicationClient, which can be accessed with: #include "ara/exec/application\_client.h"

*Description:* All public header files shall prevent multiple inclusion by using #include guards

given in ISO/IEC 14882:2014 section 16.2.7.

<span id="page-7-3"></span>**[SWS\_AP\_00002] Prevent multiple inclusion of header file** d

that are likely to be system-wide unique.

characters of the ASCII character set.

<span id="page-7-0"></span>**4 Requirements specification**

<span id="page-7-1"></span>**4.1 Non-functional Requirements**

<span id="page-7-2"></span>**[SWS\_AP\_00001] Include folder structure** d

in the form

*Rationale:* Harmonized look and feel.

*Rationale:* Common coding guideline

symbol names.

ARA\_<PATH>\_H\_

sub-namespace therein:

#include "ara/fc/header.h"

*Type:* Valid

*Dependencies:* – *Use Case:* –

*Description:*

*Supporting Material:*

c*[\(RS\\_AP\\_00116\)](#page-6-1)*

*Type:* valid

*Dependencies:* – *Use Case:* –

*Supporting Material:*

8 of 10

c*()*

<span id="page-8-0"></span>**[SWS\_AP\_00003] Coding guidelines** d

*Rationale:* Common coding guideline

systems"

*Description:* Adaptive Platform implementation shall conform the "Guidelines for the use of the C++14 language in critical and safety-related systems".

— AUTOSAR CONFIDENTIAL —

Document ID 715: AUTOSAR\_SWS\_General

"Guidelines for the use of the C++14 language in critical and safety-related

*Type:* draft

*Dependencies:* – *Use Case:* –

*Supporting Material:*

9 of 10

c*[\(RS\\_AP\\_00113\)](#page-6-2)*

<span id="page-9-0"></span>**5 References**

<span id="page-9-2"></span>[2] Glossary

10 of 10

<span id="page-9-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_General

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-9-3"></span>[3] General Requirements specific to Adaptive Platform

— AUTOSAR CONFIDENTIAL —

Document ID 715: AUTOSAR\_SWS\_General