List of known Issues of

This is a republication of "Errata and

amendments to SHE v1.1, rev439" from 2009-

AUTOSAR\_TR\_SecureHardwareExtensions

Secure Hardware

Extensions

AUTOSAR AUTOSAR

published Foundation R19-11

Initial release.

10-16 applicable to

971

**Document Change History**

**Date Release Changed by Change Description**

Release Management

2019-11-28 R19-11 AUTOSAR

**Part of AUTOSAR Standard Part of Standard Release**

**Document Responsibility Document Identification No**

**Document Title**

**Document Owner**

**Document Status**

1 - AUTOSAR confidential -

AUTOSAR FO R19-11

Document ID 971:

AUTOSAR\_TR\_ListOfKnownIssues

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual

companies that have contributed to it shall not be liable for any use of the work.

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

property rights. The commercial exploitation of the material contained in this

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

2 - AUTOSAR confidential -

**Disclaimer**

writing from the publisher.

AUTOSAR FO R19-11

Document ID 971:

AUTOSAR\_TR\_ListOfKnownIssues

**No. Date Severity Problem Description Location**

code ERC\_KEY\_NOT\_AVAILABLE.

*Note: The description of the command and the overview table were missing the information.*

ERC\_KEY\_NOT\_AVAILABLE since key protection

*Note: The description of the command and the overview table indicate an error code that cannot*

*Note: The command also needs to access the UID to calculate the messages. The referenced table is missing the corresponding information (X*

set if the secure boot failed, see Figure1 of this

errata sheet for a corrected flow chart.

1 2009-07-31 erratum CMD\_EXPORT\_RAM\_KEY can also issue error

2 2009-07-31 erratum CMD\_GET\_ID may not issue error code

3 2009-07-31 erratum CMD\_EXPORT\_RAM\_KEY reads UID

flags are not evaluated

*= used by function).*

4 2009-07-31 erratum The flag SREG.EXT\_DEBUGGER has not to be

*be emitted by the command.*

3 - AUTOSAR confidential -

AUTOSAR FO R19-11

Section 4.7.9 Table 4.6

Section 4.7.17 Table

Table 4.4

Figure 4.10

4.6

Document ID 971:

AUTOSAR\_TR\_ListOfKnownIssues

modes, e.g., power gating, non-local clock gating etc.: whenever the CPU, a memory or SHE enters a power saving mode, the status register bit SREG.BOOT\_OK has to be cleared (Figure 4.10:

*Note: The specification defines a non-standard boot flow as every boot method where the secure boot mechanism is not started due to special configurations. This includes boot strap over external interfaces, special reset vectors etc. This issue specifically classifies power down modes as non-standard boot flows, and names the critical parts of the system to provide detailed understanding which parts of the system need to be protected by the secure boot mechanism.*

5 2009-08-28 detailing Behavior of secure boot status in power saving

non-standard boot flow)

4 - AUTOSAR confidential -

AUTOSAR FO R19-11

Section 4.10

Document ID 971:

AUTOSAR\_TR\_ListOfKnownIssues

enable/disable another secure boot process when waking up from power saving modes. Default behavior is to not do a secure boot upon wakeup. The flag has to be stored outside of SHE, similar to the flag to configure sequential/parallel boot measurement (cf. Section 4.10.2). If the enforcement of authentic software is implemented and configured (cf. Section 4.10.5) the flag

*Note: To allow a flexible usage of SHE this flag may optionally be introduced to allow for secure booting after power saving modes. However, implementing this flag means to always execute the CPU's ROM code after wake-up and perform a regular secure boot as*

*If the microcontroller implements the enforcement of authentic software (cf. Section 4.10.5) and it is intended to be used in scenarios with periodically executed software checking for wake-up of the complete system, the microcontroller should provide a memory protection unit capable to limit the system access of executed*

*Using the power-down modes in systems that enforce the execution of authentic software (cf. Section 4.10.5) requires a careful system design to not undermine the*

security flaws by simply adding it to a microcontroller. It has to be supported by the application software and processes." has to be "Beware that SHE will not solve all security flaws by simply adding it to a microcontroller but it can help to increase the security level. For this it has to be supported by the application software and

6 2009-08-28 amendment The system may provide an optional configuration bit to

has to be one-time-programmable.

*wake-up monitor to its intended scope.* 

*security of the secure boot mechanism.*

*described in Section 4.10.* 

7 2009-10-13 erratum The statement "Beware that SHE will not solve all

processes."

5 - AUTOSAR confidential -

AUTOSAR FO R19-11

Section 4.10

Document ID 971:

Section 4.1

AUTOSAR\_TR\_ListOfKnownIssues

6 - AUTOSAR confidential -

**Figure 1**

AUTOSAR FO R19-11

Document ID 971:

AUTOSAR\_TR\_ListOfKnownIssues