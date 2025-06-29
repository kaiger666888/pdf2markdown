List of known Issues of

Secure Hardware

Extensions

No content changes

No content changes

No content changes

No content changes

Initial release.

10-16 applicable to

This is a republication of "Errata and

amendments to SHE v1.1, rev439" from 2009-

AUTOSAR\_TR\_SecureHardwareExtensions

Document ID 971:

SecureHardwareExtensions

AUTOSAR\_FO\_TR\_ListOfKnownIssues

AUTOSAR AUTOSAR

published Foundation R23-11

971

Document Change History

Date Release Changed by Change Description

Release Management

Release Management

Release Management

Release Management

Release Management

2023-11-23 R23-11 AUTOSAR

Part of AUTOSAR Standard Part of Standard Release

Document Responsibility Document Identification No

Document Title

Document Owner

Document Status

2022-11-24 R22-11 AUTOSAR

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

1

AUTOSAR FO R23-11

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual

companies that have contributed to it shall not be liable for any use of the work.

property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

Disclaimer

writing from the publisher.

2

AUTOSAR FO R23-11

Document ID 971:

SecureHardwareExtensions

No. Date Severity Problem Description Location

code ERC\_KEY\_NOT\_AVAILABLE.

Note: The description of the command and the

ERC\_KEY\_NOT\_AVAILABLE since key protection

Note: The description of the command and the overview table indicate an error code that cannot

Note: The command also needs to access the UID to calculate the messages. The referenced table is missing the corresponding information (X = used

set if the secure boot failed, see Figure1 of this

errata sheet for a corrected flow chart.

overview table were missing the information.

1 2009-07-31 erratum CMD\_EXPORT\_RAM\_KEY can also issue error

2 2009-07-31 erratum CMD\_GET\_ID may not issue error code

3 2009-07-31 erratum CMD\_EXPORT\_RAM\_KEY reads UID

3

by function).

4 2009-07-31 erratum The flag SREG.EXT\_DEBUGGER has not to be

flags are not evaluated

be emitted by the command.

AUTOSAR FO R23-11

Section 4.7.9 Table 4.6

Section 4.7.17 Table

Table 4.4

Figure 4.10

Document ID 971:

SecureHardwareExtensions

AUTOSAR\_FO\_TR\_ListOfKnownIssues

4.6

No. Date Severity Problem Description Location

modes, e.g., power gating, non-local clock gating etc.: whenever the CPU, a memory or SHE enters a power saving mode, the status register bit SREG.BOOT\_OK has to be cleared (Figure 4.10:

Note: The specification defines a non-standard boot flow as every boot method where the secure boot mechanism is not started due to special configurations. This includes boot strap over external interfaces, special reset vectors etc. This issue specifically classifies power down modes as non-standard boot flows, and names the critical parts of the system to provide detailed understanding which parts of the system need to

be protected by the secure boot mechanism.

5 2009-08-28 detailing Behavior of secure boot status in power saving

4

non-standard boot flow)

AUTOSAR FO R23-11

Section 4.10

Document ID 971:

SecureHardwareExtensions

No. Date Severity Problem Description Location

flag has to be one-time-programmable.

wake-up monitor to its intended scope.

security of the secure boot mechanism.

described in Section 4.10.

5

enable/disable another secure boot process when waking up from power saving modes. Default behavior is to not do a secure boot upon wakeup. The flag has to be stored outside of SHE, similar to the flag to configure sequential/parallel boot measurement (cf. Section 4.10.2). If the enforcement of authentic software is implemented and configured (cf. Section 4.10.5) the

Note: To allow a flexible usage of SHE this flag may optionally be introduced to allow for secure booting after power saving modes. However, implementing this flag means to always execute the CPU's ROM code after wake-up and perform a regular secure boot as

If the microcontroller implements the enforcement of authentic software (cf. Section 4.10.5) and it is intended to be used in scenarios with periodically executed software checking for wake-up of the complete system, the microcontroller should provide a memory protection unit capable to limit the system access of executed

Using the power-down modes in systems that enforce the execution of authentic software (cf. Section 4.10.5) requires a careful system design to not undermine the

6 2009-08-28 amendment The system may provide an optional configuration bit to

AUTOSAR FO R23-11

Section 4.10

Document ID 971:

SecureHardwareExtensions

No. Date Severity Problem Description Location

security flaws by simply adding it to a microcontroller. It has to be supported by the application software and processes." has to be "Beware that SHE will not solve all security flaws by simply adding it to a microcontroller but it can help to increase the security level. For this it has to be supported by the application software and

7 2009-10-13 erratum The statement "Beware that SHE will not solve all

processes."

6

AUTOSAR FO R23-11

Section 4.1

Document ID 971:

SecureHardwareExtensions

No. Date Severity Problem Description Location

Figure 1

7

AUTOSAR FO R23-11

Document ID 971:

SecureHardwareExtensions