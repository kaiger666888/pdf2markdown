**Document Title** Integration of DDS Security

**Document Change History**

1 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1027

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

**Table of Contents**

[1 Introduction](#page-3-0) 4

[2 Definition of terms and acronyms](#page-3-3) 4

[3 Related Documentation](#page-4-1) 5

[4 AUTOSAR Metamodel to DDS Security mappings](#page-5-0) 6

[A Mentioned Class Tables](#page-14-0) 15

3 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

[1.1 Objectives](#page-3-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [1.2 Scope](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4

[2.1 Acronyms and abbreviations](#page-3-4) . . . . . . . . . . . . . . . . . . . . . . . . 4 [2.2 Definition of terms](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

[3.1 Input documents & related standards and norms](#page-4-2) . . . . . . . . . . . . 5

[4.1 Configuration workflow](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [4.2 Provisioning of DDS Security artifacts](#page-6-0) . . . . . . . . . . . . . . . . . . 7 [4.3 Provisioning of the DDS Security Governance Document](#page-7-0) . . . . . . . . 8 [4.4 Provisioning of the DDS Security Permissions Document](#page-9-0) . . . . . . . . 10

<span id="page-3-0"></span>**1 Introduction**

form, as defined by [\[1\]](#page-4-3).

<span id="page-3-1"></span>**1.1 Objectives**

<span id="page-3-2"></span>**1.2 Scope**

summary, the following security mechanisms:

configuration for in-band and out-of-band traffic

figuration for in-band and out-of-band traffic

<span id="page-3-3"></span>**2 Definition of terms and acronyms**

<span id="page-3-4"></span>**2.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:** ACL Access Control List

tion configuration for in-band and out-of-band traffic

thentication configuration for in-band and out-of-band traffic

Interface Instance are multiplexed over a limited set of DDS Topics.

This Technical Report provides additional information to the DDS Network Binding of the Communications Management functional cluster of the AUTOSAR Adaptive Plat-

DDS Security, as defined in [\[2\]](#page-4-4), is a complementary standard to DDS, providing transport-independent security measures (authentication, secrecy, non-repudiation, integrity, access control and logging) without requiring changes to application logic.

This document aims at mapping DDS Service Interface and Instance Deployment models, as well as IAM Communications Grant models, to DDS QoS policies, and DDS

This document builds on the DDS Network Binding as specified by [\[1\]](#page-4-3) and supports, in

• Per-instance, per-event access control, along with secrecy and authentication

• Per-instance, per-field notifier access control, along with secrecy and authentica-

• Per instance methods access control along with secrecy and authentication con-

• Per instance field methods (Get/Set) access control along with secrecy and au-

As noted above, fine-grained security controls for independent methods and field methods (Get/Set) are not supported by DDS Security at the moment, due to the specific design of the DDS Network Binding, where all methods belonging to a single Service

4 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

Security certificate, governance and permission documents as defined by [\[2\]](#page-4-4).

**Abbreviation / Acronym: Description:** CA Certificate Authority DDS Data Distribution Service

<span id="page-4-1"></span>**3 Related Documentation**

<span id="page-4-3"></span>[1] Specification of Communication Management

AUTOSAR\_TPS\_ManifestSpecification

AUTOSAR\_SWS\_CommunicationManagement

<https://www.omg.org/spec/DDS-SECURITY/1.1>

<span id="page-4-0"></span>**2.2 Definition of terms**

<span id="page-4-4"></span>[2] DDS Security, Version 1.1

<span id="page-4-5"></span>[3] Specification of Manifest

Not applicable.

QoS Quality of Service

IAM Identity and Access Management

<span id="page-4-2"></span>**3.1 Input documents & related standards and norms**

5 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

URI Uniform Resource Identifier

<span id="page-5-0"></span>**4 AUTOSAR Metamodel to DDS Security mappings**

Integrators should not manually manipulate DDS Security artifacts, but rather update related the AUTOSAR design elements, then re-generate and re-deploy the DDS Se-

**Figure 4.1: Workflow for DDS Security artifact generation and deployment**

Although the following sections describe this process in detail, a brief summary is pre-

1. DDS-specific deployment for Service Interfaces and Service Instances is modelled as prescribed in [\[3\]](#page-4-5), including DDS Security Communication Properties [\(](#page-19-0) [DdsSecureComProps](#page-19-0)) and the cryptographic resources associated to them [\(](#page-16-0)

2. Following the detailed procedures shown in the next sections, a set of intermediate DDS Security-specific artifacts are produced for each Provided or Required DDS Service Instance, portraying modelled instance identity, domain governance

3. During deployment, for each service instance, identity certificates, governance and permission documents are signed using secret key material by the host, and deployed alongside relevant crypto certificates (without the private key part) and

6 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

sented here for clarity and ease of understanding:

policies, participant policies and QoS policies

[CryptoCertificate](#page-16-0))

the QoS profiles library

<span id="page-5-1"></span>**4.1 Configuration workflow**

curity artifacts:

4. In run-time, Adaptive Applications load the instance certificates, governance and permission documents referenced by the QoS profile assigned to each service instance in the QoS Profiles Library. Deployed crypto certificates (holding no secret key material at all, only public keys) are used to verify signatures for both

<span id="page-6-4"></span>**[TR\_DDSSecurityIntegration\_00001]**{DRAFT} **Artifacts required by Provided or Required Service Instances** dFor each [DdsServiceInstanceToMachineMap](#page-20-0)[ping](#page-20-0) referencing a [DdsSecureComProps](#page-19-0) object, the following artifacts shall be uniquely generated and deployed for access by the host [Process](#page-22-0) during runtime along

• A unique, CA-signed DDS Security Governance Document, with contents accord-

• A unique, CA-signed DDS Security Permissions Document, with contents accord-

• A QoS profile to be referenced from [DdsProvidedServiceInstance](#page-18-0) or [DdsRequiredServiceInstance](#page-19-1) via [qosProfile](#page-19-2), with Domain Participant QoS properties set according to [\[TR\\_DDSSecurityIntegration\\_00002\]](#page-6-1), [\[TR\\_DDSSecurityIntegration\\_00003\]](#page-6-2), [\[TR\\_DDSSecurityIntegration\\_00004\]](#page-6-3), [\[TR\\_DDSSecurityIntegration\\_00005\]](#page-7-2), [\[TR\\_DDSSecurityIntegration\\_00006\]](#page-7-3) and

<span id="page-6-1"></span>**[TR\_DDSSecurityIntegration\_00002]**{DRAFT} **Identity Certificate Authority** dThe dds.sec.auth.identity\_ca property shall be set to the short name path of the [CryptoCertificate](#page-16-0) referenced by the [identityCertificateAuthority](#page-20-1) attribute via [governance](#page-19-3), or an URI referencing a [CryptoCertificate](#page-16-0) rendition

<span id="page-6-2"></span>**[TR\_DDSSecurityIntegration\_00003]**{DRAFT} **Identity Certificate** dThe dds. sec.auth.identity\_certificate property shall be set to the short name path of the [CryptoCertificate](#page-16-0) referenced by [identity](#page-20-2), or an URI referencing a [Cryp](#page-16-0)[toCertificate](#page-16-0) rendition that's supported by the DDS Security implementation (e.g.

<span id="page-6-3"></span>**[TR\_DDSSecurityIntegration\_00004]**{DRAFT} **Private Key** dThe dds.sec. auth.private\_key property shall be set to the short name path of the [Cryp](#page-16-1)[toKeySlot](#page-16-1) referenced, via [CryptoCertificateToCryptoKeySlotMapping](#page-16-2), by the [CryptoCertificate](#page-16-0) defined in the dds.sec.auth.identity\_certificate property, or an URI referencing a [CryptoKeySlot](#page-16-1) rendition that's supported by the

7 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

that's supported by the DDS Security implementation (e.g. file://...).c*()*

own and foreign identity, governance and permission documents

<span id="page-6-0"></span>**4.2 Provisioning of DDS Security artifacts**

ing to [\[TR\\_DDSSecurityIntegration\\_00101\]](#page-7-1)

ing to [\[TR\\_DDSSecurityIntegration\\_00201\]](#page-9-1)

[\[TR\\_DDSSecurityIntegration\\_00007\]](#page-7-4)

DDS Security implementation (e.g. file://...).c*()*

with the processed manifest:

c*()*

file://...).c*()*

<span id="page-7-2"></span>**[TR\_DDSSecurityIntegration\_00005]**{DRAFT} **Permissions Certificate Authority** dThe dds.sec.auth.permissions\_ca property shall be set to the short name path of the [CryptoCertificate](#page-16-0) referenced by the permissionsCertificateAuthority attribute via [governance](#page-19-3), or an URI referencing a [CryptoCertificate](#page-16-0) rendition that's supported by the DDS Security implementation (e.g. file://...).c*()*

<span id="page-7-3"></span>**[TR\_DDSSecurityIntegration\_00006]**{DRAFT} **Governance Document** dThe dds.sec.access.governance property shall be set to the short name path or URI of the CA-signed DDS Security Governance Document created in the context of

<span id="page-7-4"></span>**[TR\_DDSSecurityIntegration\_00007]**{DRAFT} **Permissions Document** dThe dds.sec.access.permissions property shall be set to the short name path or URI of the CA-signed DDS Security Permissions Document created in the context of

The dual nature (short name paths or URIs) of these properties allows sensitive crypto resources and related documents to be addressed from sources of various kinds, such as filesystems (e.g. file://...) or AUTOSAR CryptoAPI key slot specifiers (e.g.

<span id="page-7-0"></span>**4.3 Provisioning of the DDS Security Governance Document**

In DDS Security, all Domain Participants communicating in the same secure domain operate under an authentic set of governance rules described in governance docu-

<span id="page-7-1"></span>**[TR\_DDSSecurityIntegration\_00101]**{DRAFT} **Governance Document** dIn the DDS Security Governance Document associated to each Service Instance through [governance](#page-19-3) via [secureComPropsForDds](#page-21-0) in the context of [\[TR\\_DDSSecurityIntegration\\_00001\]](#page-6-4), a domain\_rule element shall be incorporated

• The allow\_unauthenticated\_participants element is set to the value of

• The enable\_join\_access\_control element is set to the value of [enable-](#page-20-5)

• The discovery\_protection\_kind element is set to the value of [discov-](#page-20-6)

• The liveliness\_protection\_kind element is set to the value of [liveli-](#page-20-7)

• The rtps\_protection\_kind element is set to the value of [rtpsProtec-](#page-20-8)

8 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

[allowUnauthenticatedParticipants](#page-20-4) (via [governance](#page-19-3))

[\[TR\\_DDSSecurityIntegration\\_00001\]](#page-6-4).c*()*

[\[TR\\_DDSSecurityIntegration\\_00001\]](#page-6-4).c*()*

/CryptoCertiticates/Identity).

ments modelled via [DdsSecureGovernance](#page-20-3).

under the domain\_access\_rules element as follows:

[JoinAccessControl](#page-20-5) (via [governance](#page-19-3))

[eryProtectionKind](#page-20-6) (via [governance](#page-19-3))

[nessProtectionKind](#page-20-7) (via [governance](#page-19-3))

[tionKind](#page-20-8) (via [governance](#page-19-3))

• One topic\_access\_rules element as described by [\[TR\\_DDSSecurityIntegration\\_00102\]](#page-8-0), [\[TR\\_DDSSecurityIntegration\\_00103\]](#page-8-1)

<span id="page-8-0"></span>**[TR\_DDSSecurityIntegration\_00102]**{DRAFT} **Generic topic access rules** dAt least one single "catch-all" topic access rule with topic expression ara.com:/- /services/\* shall be added under the topic\_access\_rules element of the domain\_rule element defined by [\[TR\\_DDSSecurityIntegration\\_00101\]](#page-7-1). Finergrained sets of topic access rules (e.g., per Service Interface or Service Interface element) are acceptable as long as they follow rules expressed by [\[TR\\_DDSSecurityIntegration\\_00103\]](#page-8-1) and [\[TR\\_DDSSecurityIntegration\\_00104\]](#page-8-2).c*()*

<span id="page-8-1"></span>**[TR\_DDSSecurityIntegration\_00103]**{DRAFT} **Detailed topic access rules Service Discovery** dOne single topic access rule with topic expression ara.com:// services/discovery shall be added under the topic\_access\_rules element of the domain\_rule element defined by [\[TR\\_DDSSecurityIntegration\\_00101\]](#page-7-1). Specific

<span id="page-8-2"></span>**[TR\_DDSSecurityIntegration\_00104]**{DRAFT} **Detailed topic access rules for Service Interfaces** dFor each [DdsServiceInstanceToMa](#page-20-0)[chineMapping](#page-20-0) referencing a [DdsSecureComProps](#page-19-0) object, each associated [DdsServiceInterfaceDeployment](#page-21-1) may extend the associated (in the context of [\[TR\\_DDSSecurityIntegration\\_00101\]](#page-7-1)) Governance Document

• Add one topic\_rule element for each [DdsEventDeployment](#page-17-0) associated to the DdsServiceInterfaceDeployment, with a set of sub-elements mirroring the TopicAccessRule values referenced by [eventTopicAccessRule](#page-18-1), and a topic\_expression sub-element set to ara.com://services/<Servi-

**–** <ServiceInterface> takes the value of [serviceInterfaceId](#page-21-2)

• Add one topic\_rule element, similar to the aforementioned DdsEventDeployment element, for each DdsFieldDeployment referencing a field with

• Add two topic\_rule elements, each with a set of sub-elements mirroring the TopicAccessRule referenced by [methodTopicsAccessRule](#page-21-3), and topic\_expression sub-elements respectively set to ara.com:// services/<ServiceInterface>/\*/<MethodRequestTopicName> and ara.com://services/<ServiceInterface>/\*/<MethodReplyTopic-

**–** <ServiceInterface> takes the value of [serviceInterfaceId](#page-21-2)

9 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

access parameters for this topic are implementation dependent.c*()*

topic\_access\_rules element with topic\_rule elements as follows:

**–** <EventTopicName> takes the value of [topicName](#page-18-2)

ceInterface>/\*/<EventTopicName>, where:

hasNotifer set to True via [field](#page-23-0)

Name>, where:

and [\[TR\\_DDSSecurityIntegration\\_00104\]](#page-8-2)

c*()*

**–** <MethodRequestTopicName> takes the value of [methodRequest-](#page-21-4)

**–** <MethodReplyTopicName> takes the value of [methodReplyTopicName](#page-21-5)

• Add two topic\_rule elements, each with a set of sub-elements mirroring the TopicAccessRule referenced by [fieldTopicsAccessRule](#page-21-6), and topic\_expression sub-elements respectively set to ara.com://services/<ServiceInterface>/\*/<FieldRequestTopicName> and ara. com://services/<ServiceInterface>/\*/<FieldReplyTopicName>,

**–** <ServiceInterface> takes the value of [serviceInterfaceId](#page-21-2)

<span id="page-9-0"></span>**4.4 Provisioning of the DDS Security Permissions Document**

In DDS Security, all Domain Participants communicating in the same secure domain operate under an authentic set of ACL-like policies applicable to domains, partitions, topics and topic instances, described in permissions documents modelled via [Com-](#page-16-3)

<span id="page-9-1"></span>**[TR\_DDSSecurityIntegration\_00201]**{DRAFT} **Permissions file contents for DDS IAM Remote Subjects** dIn the DDS Security Permissions Document associated to each Service Instance via [secureComPropsForDds](#page-21-0)in the context of [\[TR\\_DDSSecurityIntegration\\_00001\]](#page-6-4), a grant element shall added under the per-

• A subject\_name element set to the subject name field of the certificate refer-

**–** A publish element with contents for provided and required service instances according to [\[TR\\_DDSSecurityIntegration\\_00202\]](#page-10-0) and

**–** A subscribe element with contents for provided and required service instances according to [\[TR\\_DDSSecurityIntegration\\_00203\]](#page-11-0) and

10 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

**–** A domains element mirroring [domainId](#page-20-9) through [governance](#page-19-3)

[\[TR\\_DDSSecurityIntegration\\_00204\]](#page-12-0), respectively

[\[TR\\_DDSSecurityIntegration\\_00205\]](#page-13-0), respectively

**–** <FieldRequestTopicName> takes the value of [fieldRequestTopic-](#page-21-7)

**–** <FieldReplyTopicName> takes the value of [fieldReplyTopicName](#page-21-8)

[TopicName](#page-21-4)

where:

c*()*

[Grant](#page-16-3)s.

[Name](#page-21-7)

missions element, including:

enced by [identity](#page-20-2).

• An allow\_rule element, including:

• A default element set to DENY

<span id="page-10-0"></span>**[TR\_DDSSecurityIntegration\_00202]**{DRAFT} **Allow/publish rules for Provided Service Instances** dFor each [DdsServiceInstanceToMachineMap](#page-20-0)[ping](#page-20-0) referencing a [DdsSecureComProps](#page-19-0) object, each associated [DdsPro](#page-18-0)[videdServiceInstance](#page-18-0) shall extend the associated (in the context of [\[TR\\_DDSSecurityIntegration\\_00201\]](#page-9-1)) Permissions Document publish element

**–** Add, if it doesn't exist yet, an empty partition element (for updating the

**–** Add an additional partition element with value ara.com://ser-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-21-2)

vices/<ServiceInterface>/<ServiceInstance>, where:

∗ ServiceInstance takes the value of [serviceInstanceId](#page-18-3)

**–** Add, if it doesn't exist yet, a topic element with value ara.com://ser-

**–** Add two topic elements for each [ComEventGrant](#page-15-1) referencing the current [DdsProvidedServiceInstance](#page-18-0) via [serviceInstance](#page-16-4) with values ara.com://services/<ServiceInterface>/<Service-Instance>/<EventTopicName> and ara.com://services/<Servi-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-21-2)

∗ Major and Minor takes the value of [majorVersion](#page-24-0) and [minorVer-](#page-24-1)

∗ EventTopicName takes the value of [topicName](#page-18-2) (through [ser-](#page-15-2)

**–** Add two topic elements, similar to the aforementioned [ComEventGrant](#page-15-1) elements, for each [ComFieldGrant](#page-15-3) referencing a field with hasNotifer

**–** Add four topic elements with values ara.com://services/<ServiceInterface>/<ServiceInstance>/<MethodsTopicName>, ara.com://services/<ServiceInterface>/<Major>.<Minor> /<MethodsTopicName>, ara.com://services/<ServiceInterface>/<ServiceInstance>/<FieldsTopicName>, ara.com:/-

11 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

ceInterface>/<Major>.<Minor>/<EventTopicName> where:

∗ ServiceInstance takes the value of [serviceInstanceId](#page-18-3)

(through [serviceInterfaceDeployment](#page-15-0))

vices/discovery (for updating the discovery topic)

(through [serviceInterfaceDeployment](#page-15-0))

[sion](#page-24-1) (via [serviceInterfaceDeployment](#page-15-0))

[viceDeployment](#page-15-2))

set to True via [serviceDeployment](#page-15-4)

c*()*

as follows:

• Under the partitions element:

discovery topic)

• Under the topics element:

/services/<ServiceInterface>/<Major>.<Minor>/<Field-

∗ ServiceInstance takes the value of [serviceInstanceId](#page-18-3)

(through [serviceInterfaceDeployment](#page-15-0))

[sion](#page-24-1) (via [serviceInterfaceDeployment](#page-15-0))

(through [serviceInterfaceDeployment](#page-15-0))

(through [serviceInterfaceDeployment](#page-15-0))

ceInterface>/<ServiceInstance>, where:

(through [serviceInterfaceDeployment](#page-15-0))

(through [serviceInterfaceDeployment](#page-15-0))

[sion](#page-24-1) (via [serviceInterfaceDeployment](#page-15-0))

<span id="page-11-0"></span>**[TR\_DDSSecurityIntegration\_00203]**{DRAFT} **Allow/subscribe rules for Provided Service Instances** dFor each [DdsServiceInstanceToMachineMap](#page-20-0)[ping](#page-20-0) referencing a [DdsSecureComProps](#page-19-0) object, each associated [DdsPro](#page-18-0)[videdServiceInstance](#page-18-0) shall extend the associated (in the context of [\[TR\\_DDSSecurityIntegration\\_00201\]](#page-9-1)) Permissions Document subscribe element as

**–** Add a partition element with value ara.com://services/<Servi-

∗ ServiceInstance takes the value of [serviceInstanceId](#page-18-3)

**–** Add four topic elements with values ara.com://services/<ServiceInterface>/<ServiceInstance>/<MethodsTopicName>, ara.com://services/<ServiceInterface>/<Major>.<Minor> /<MethodsTopicName>, ara.com://services/<ServiceInterface>/<ServiceInstance>/<FieldsTopicName>, ara.com:/- /services/<ServiceInterface>/<Major>.<Minor>/<Field-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-21-2)

∗ Major and Minor takes the value of [majorVersion](#page-24-0) and [minorVer-](#page-24-1)

∗ ServiceInstance takes the value of [serviceInstanceId](#page-18-3)

12 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-21-2)

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-21-2)

∗ Major and Minor takes the value of [majorVersion](#page-24-0) and [minorVer-](#page-24-1)

∗ MethodsTopicName takes the value of [methodReplyTopicName](#page-21-5)

∗ FieldsTopicName takes the value of [fieldReplyTopicName](#page-21-8)

sTopicName> where:

• Under the partitions element:

• Under the topics element:

sTopicName> where:

c*()*

follows:

∗ MethodsTopicName takes the value of [methodRequestTopicName](#page-21-4)

∗ FieldsTopicName takes the value of [fieldRequestTopicName](#page-21-7)

(through [serviceInterfaceDeployment](#page-15-0))

(through [serviceInterfaceDeployment](#page-15-0))

<span id="page-12-0"></span>**[TR\_DDSSecurityIntegration\_00204]**{DRAFT} **Allow/publish rules for Required Service Instances** dFor each [DdsServiceInstanceToMachineMap](#page-20-0)[ping](#page-20-0) referencing a [DdsSecureComProps](#page-19-0) object, each associated [DdsRe](#page-19-1)[quiredServiceInstance](#page-19-1) shall extend the associated (in the context of [\[TR\\_DDSSecurityIntegration\\_00201\]](#page-9-1)) Permissions Document publish element

**–** Add an additional partition element with value ara.com://ser-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-21-2)

∗ ServiceInstance takes the value of [requiredServiceInstan-](#page-19-4)

**–** Add four topic elements with values ara.com://services/<ServiceInterface>/<ServiceInstance>/<MethodsTopicName>, ara.com://services/<ServiceInterface>/<Major>.<Minor> /<MethodsTopicName>, ara.com://services/<ServiceInterface>/<ServiceInstance>/<FieldsTopicName>, ara.com:/- /services/<ServiceInterface>/<Major>.<Minor>/<Field-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-21-2)

∗ Major and Minor takes the value of [majorVersion](#page-24-0) and [minorVer-](#page-24-1)

∗ MethodsTopicName takes the value of [methodRequestTopicName](#page-21-4)

∗ FieldsTopicName takes the value of [fieldRequestTopicName](#page-21-7)

∗ ServiceInstance takes the value of serviceInstanceId

vices/<ServiceInterface>/<ServiceInstance>, where:

(through [serviceInterfaceDeployment](#page-15-0))

(through [serviceInterfaceDeployment](#page-15-0))

[sion](#page-24-1) (via [serviceInterfaceDeployment](#page-15-0))

(through [serviceInterfaceDeployment](#page-15-0))

(through [serviceInterfaceDeployment](#page-15-0))

13 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

c*()*

c*()*

as follows:

• Under the partitions element:

[ceId](#page-19-4)

• Under the topics element:

sTopicName> where:

<span id="page-13-0"></span>**[TR\_DDSSecurityIntegration\_00205]**{DRAFT} **Allow/subscribe rules for Required Service Instances** dFor each [DdsServiceInstanceToMachineMap](#page-20-0)[ping](#page-20-0) referencing a [DdsSecureComProps](#page-19-0) object, each associated [DdsRe](#page-19-1)[quiredServiceInstance](#page-19-1) shall extend the associated (in the context of [\[TR\\_DDSSecurityIntegration\\_00201\]](#page-9-1)) Permissions Document subscribe element as

**–** Add, if it doesn't exist yet, an empty partition element (for monitoring the

**–** Add an additional partition element with value ara.com://ser-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-21-2)

∗ ServiceInstance takes the value of [requiredServiceInstan-](#page-19-4)

**–** Add, if it doesn't exist yet, a topic element with value ara.com://ser-

**–** Add two topic elements for each [ComEventGrant](#page-15-1) referencing the current [DdsRequiredServiceInstance](#page-19-1) via [serviceInstance](#page-16-4) with values ara.com://services/<ServiceInterface>/<Service-Instance>/<EventTopicName> and ara.com://services/<Servi-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-21-2)

∗ ServiceInstance takes the value of [requiredServiceInstan-](#page-19-4)

∗ Major and Minor takes the value of [majorVersion](#page-24-0) and [minorVer-](#page-24-1)

∗ EventTopicName takes the value of [topicName](#page-18-2) (through [ser-](#page-15-2)

**–** Add two topic elements, similar to the aforementioned [ComEventGrant](#page-15-1) elements, for each [ComFieldGrant](#page-15-3) referencing a field with hasNotifer

**–** Add four topic elements with values ara.com://services/<ServiceInterface>/<ServiceInstance>/<MethodsTopicName>, ara.com://services/<ServiceInterface>/<Major>.<Minor> /<MethodsTopicName>, ara.com://services/<ServiceInter-

14 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

ceInterface>/<Major>.<Minor>/<EventTopicName> where:

vices/<ServiceInterface>/<ServiceInstance>, where:

(through [serviceInterfaceDeployment](#page-15-0))

vices/discovery (for monitoring the discovery topic)

(through [serviceInterfaceDeployment](#page-15-0))

[sion](#page-24-1) (via [serviceInterfaceDeployment](#page-15-0))

follows:

• Under the partitions element:

discovery topic)

[ceId](#page-19-4)

[ceId](#page-19-4)

[viceDeployment](#page-15-2))

set to True via [serviceDeployment](#page-15-4)

• Under the topics element:

face>/<ServiceInstance>/<FieldsTopicName>, ara.com:/- /services/<ServiceInterface>/<Major>.<Minor>/<Field-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-21-2)

∗ ServiceInstance takes the value of [requiredServiceInstan-](#page-19-4)

∗ Major and Minor takes the value of [majorVersion](#page-24-0) and [minorVer-](#page-24-1)

∗ MethodsTopicName takes the value of [methodReplyTopicName](#page-21-5)

∗ FieldsTopicName takes the value of [fieldReplyTopicName](#page-21-8)

<span id="page-14-1"></span>\* aggr This aggregation allows to protect an event or a field

\* aggr This aggregation allows to protect a method or a field

\* aggr Configuration settings to secure the communication of

Interface.

**Tags:**atp.Status=draft

role serviceInterface **Tags:**atp.Status=draft

ServiceInterface elements. **Tags:**atp.Status=draft

notifier that is defined inside of the ServiceInterface that is referenced by the ServiceInstance in the role service

getter or a field setter that is defined inside of the Service Interface that is referenced by the ServiceInstance in the

(through [serviceInterfaceDeployment](#page-15-0))

[sion](#page-24-1) (via [serviceInterfaceDeployment](#page-15-0))

(through [serviceInterfaceDeployment](#page-15-0))

(through [serviceInterfaceDeployment](#page-15-0))

For the sake of completeness, this chapter contains a set of class tables representing

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a service instance in

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

5

15 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

sTopicName> where:

<span id="page-14-0"></span>**A Mentioned Class Tables**

*Class AdaptivePlatformServiceInstance* (abstract)

an abstract way. **Tags:**atp.Status=draft

End2EndEvent ProtectionProps

End2EndMethod ProtectionProps

ServiceInterface ElementSecureCom

Config

meta-classes mentioned in the context of this document.

*Element*, *Referrable*, *UploadablePackageElement*

*Subclasses ProvidedApServiceInstance*, *RequiredApServiceInstance Attribute Type Mult. Kind Note*

[ceId](#page-19-4)

c*()*

e2eEvent ProtectionProps

e2eMethod ProtectionProps

secureCom Config

0..1 ref Reference to a ServiceInterfaceDeployment that identifies

the ServiceInterface that is represented by the Service

the enclosing ComEventGrant was created from.

the context of an AdaptivePlatformServiceInstance for

the enclosing ComFieldGrant was created from.

1 ref This reference identifies the applicable deployment within

4

<span id="page-15-1"></span>**Table A.1: AdaptivePlatformServiceInstance**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::IdentityAccessManagement

*Base ARElement*, *ARObject*, *CollectableElement*, *[ComGrant](#page-16-3)*, *Grant*, *Identifiable*, *MultilanguageReferrable*,

design ComEventGrantDesign 0..1 ref This reference identifies the ComEventGrantDesign that

<span id="page-15-3"></span>**Table A.2: ComEventGrant**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::IdentityAccessManagement

*Base ARElement*, *ARObject*, *CollectableElement*, *[ComGrant](#page-16-3)*, *Grant*, *Identifiable*, *MultilanguageReferrable*,

design ComFieldGrantDesign 0..1 ref This reference identifies the ComFieldGrantDesign that

role FieldAccessEnum 1 attr This attribute provides the ability to further specify the

**Table A.3: ComFieldGrant**

16 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

*Note* This meta-class represents the ability to grant access to a ServiceInterface.field.

*Note* This meta-class represents the ability to grant access to a ServiceInterface.event.

Instance.

**Tags:**atp.Status=draft

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

which the grant applies. **Tags:**atp.Status=draft

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

which the grant applies. **Tags:**atp.Status=draft

access to the ServiceInterface.field.

1 ref This reference identifies the applicable deployment within

the context of an AdaptivePlatformServiceInstance for

*Class AdaptivePlatformServiceInstance* (abstract)

<span id="page-15-0"></span>ServiceInterface Deployment

*Class* **ComEventGrant**

**Tags:**

atp.Status=draft

<span id="page-15-2"></span>ServiceEvent Deployment

*Class* **ComFieldGrant**

**Tags:**

atp.Status=draft

<span id="page-15-4"></span>[ServiceField](#page-23-1) [Deployment](#page-23-1)

atp.recommendedPackage=Grants

*PackageableElement*, *Referrable Attribute Type Mult. Kind Note*

atp.recommendedPackage=Grants

*PackageableElement*, *Referrable Attribute Type Mult. Kind Note*

serviceInterface Deployment

service Deployment

service Deployment

*Class ComGrant* (abstract)

remoteSubject AbstractIamRemote Subject

serviceInstance [AdaptivePlatform](#page-14-1)

*Class* **CryptoCertificate**

<span id="page-16-3"></span>**Tags:**atp.Status=draft

*Element*, *Referrable*

<span id="page-16-4"></span>[ServiceInstance](#page-14-1)

**Tags:**atp.Status=draft

*Class* **CryptoCertificateToCryptoKeySlotMapping**

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

Certificate.

*Base ARObject*

*Class* **CryptoKeySlot**

crypto Certificate

*Subclasses* [ComEventGrant,](#page-15-1) [ComFieldGrant,](#page-15-3) ComMethodGrant *Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::IdentityAccessManagement

*Base ARElement*, *ARObject*, *CollectableElement*, *Grant*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

<span id="page-16-0"></span>**Table A.4: ComGrant**

isPrivate Boolean 0..1 attr This attribute controls the possibility to access the content

**Table A.5: CryptoCertificate**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment *Note* This meta-class represents the ability to define a mapping between a CryptoKeySlot and a Crypto

cryptoKeySlot [CryptoKeySlot](#page-16-1) 0..2 ref This reference represents the mapped cryptoKeySlot.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

<span id="page-16-1"></span>**Table A.6: CryptoCertificateToCryptoKeySlotMapping**

5

17 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

*Note* This meta-class represents the ability to model a cryptographic certificate.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable Attribute Type Mult. Kind Note*

\* ref This optional reference defines the remoteSubject that is

1 ref This reference identifies the applicable AdaptivePlatform ServiceInstance for which the grant applies.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

<span id="page-16-2"></span>X509 Provider. **Tags:**atp.Status=draft

[CryptoCertificate](#page-16-0) 1 ref This reference represents the mapped cryptoCertificate.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

allowed to access the defined Object via the Grant.

of the CryptoCertificateSlot by Find() interfaces of the

*Note* This meta-class serves as the abstract base class for defining specific ComGrants

Slot shall be allocated to enable rollback of a failed Key Slot update campaign (see interface BeginTransaction).

Any means without restriction). The algorithm can be specified partially: family & length, mode, padding. Future Crypto Providers can support some crypto algorithms that are not well known/ standardized today, therefore AUTOSAR doesn't provide a concrete list of crypto algorithms' identifiers and doesn't suppose usage of numerical identifiers. Instead of this a provider supplier should provide string names of supported algorithms in accompanying documentation. The name of a crypto algorithm shall follow the rules defined in the specification

of cryptography for Adaptive Platform.

\* aggr Restriction of allowed usage of a key stored to the slot.

0..1 attr This attribute defines whether the keySlot is exclusively

contains "Undefined" then mSlotCapacity must be

vendor. One use case is to define this value in case that the cryptoObjectType is undefined and the slot size can not be deduced from cryptoObjectType and cryptoAlgId. "0" means slot size can be deduced from cryptoObject

used by the Application; or whether it is used by Stack Services and managed by a Key Manager Application.

4

cryptoAlgId String 0..1 attr This attribute defines a crypto algorithm restriction (kAlgId

Boolean 0..1 attr This attribute defines whether a shadow copy of this Key

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

0..1 aggr Restricts how this keySlot may be used **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

Type and cryptoAlgId. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

provided and larger then 0. **Tags:**atp.Status=draft

CryptoObjectTypeEnum 0..1 attr Object type that can be stored in the slot. If this field

slotCapacity PositiveInteger 0..1 attr Capacity of the slot in bytes to be reserved by the stack

<span id="page-17-0"></span>**Table A.7: CryptoKeySlot**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment

5

18 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *ServiceEventDeployment*

*Note* This meta-class represents the ability to define a concrete key to be used for a crypto operation.

*Class* **CryptoKeySlot**

allocateShadow

cryptoObject Type

keySlotAllowed Modification

keySlotContent AllowedUsage

Copy

**Tags:**

atp.Status=draft

CryptoKeySlotAllowed

CryptoKeySlotContent AllowedUsage

Modification

slotType CryptoKeySlotType Enum

*Class* **DdsEventDeployment**

*Note* DDS configuration settings for an Event. **Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

atp.ManifestKind=MachineManifest

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable Attribute Type Mult. Kind Note*

4

<span id="page-18-2"></span>topicName String 0..1 attr Name of the DDS Topic associated with the Event.

<span id="page-18-1"></span>DdsTopicAccessRule 0..1 ref DDS Security access rule applicable to the DDS Topics

String \* attr This attribute defines over which Transport Layer

<span id="page-18-0"></span>**Table A.8: DdsEventDeployment**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a provided service

*Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-14-1)*, *CollectableElement*, *[DdsQosProps](#page-18-4)*, *Dds*

eventQosProps DdsEventQosProps \* aggr List of configuration properties for the Events that are

*ServiceInstanceProps*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *ProvidedApService*

DdsFieldQosProps \* aggr List of configuration properties for Field notifiers that are

PositiveInteger 0..1 attr Identification number that is used by DDS to identify

<span id="page-18-4"></span>**Table A.9: DdsProvidedServiceInstance**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* QoS configuration properties for the DDS entities associated with an event, method, or field provided by or requested from a Service Instance using DDS as the underlying network binding.

5

19 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

service.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

0..1 attr Type of resource identification scheme. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

provided by the Service Instance.

provided by the Service Instance.

DomainParticipants associated with an instance of the

0..1 attr Discovery protocol.

instance in a concrete implementation on top of DDS.

atp.recommendedPackage=ServiceInstances

*Attribute Type Mult. Kind Note*

*Instance*, *Referrable*, *UploadablePackageElement*

used for the service interface event.

Protocol(s) this event is intended to be sent.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

*Class* **DdsEventDeployment**

*Class* **DdsProvidedServiceInstance**

**Tags:**

discoveryType DdsServiceInstance

fieldNotifierQos Props

serviceInstance

resource IdentifierType

<span id="page-18-3"></span>Id

atp.Status=draft

DiscoveryTypeEnum

DdsServiceInstance ResourceIdentifierType

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

*Subclasses* DdsEventQosProps, DdsFieldQosProps, *DdsServiceInstanceProps*

Enum

*Class DdsQosProps* (abstract)

*Base ARObject*

eventTopic AccessRule

transport Protocol

entities associated with the event, method, field, or the

4

<span id="page-19-2"></span>qosProfile String 0..1 attr Identifies a group of QoS Policies that apply to the DDS

<span id="page-19-1"></span>**Table A.10: DdsQosProps**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a required service

*Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-14-1)*, *CollectableElement*, *[DdsQosProps](#page-18-4)*, *Dds*

DdsServiceVersion \* aggr Collection of blacklisted versions.

eventQosProps DdsEventQosProps \* aggr List of configuration properties for the Events that are

*ServiceInstanceProps*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*,

0..1 attr Discovery protocol.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

DdsFieldQosProps \* aggr List of configuration properties for Field notifiers that are

<span id="page-19-4"></span>AnyServiceInstanceId 0..1 attr This attribute represents the ability to describe the

<span id="page-19-0"></span>**Table A.11: DdsRequiredServiceInstance**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceMapping

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

5

20 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

<span id="page-19-3"></span>governance [DdsSecureGovernance](#page-20-3) 0..1 ref This attribute defines general DDS Security

*Note* Identity and governance information of participants in case of DDS Security.

atp.recommendedPackage=SecureComProps

*Element*, *Referrable*, *SecureComProps Attribute Type Mult. Kind Note*

required by the Service Instance.

required by the Service Instance.

communication properties applicable to the DDS domain(s) in which the subject operates.

required service instance ID. **Tags:**atp.Status=draft

instance in a concrete implementation on top of DDS.

*RequiredApServiceInstance*, *UploadablePackageElement*

atp.recommendedPackage=ServiceInstances

*Attribute Type Mult. Kind Note*

service instance. **Tags:**atp.Status=draft

*Class DdsQosProps* (abstract)

*Class* **DdsRequiredServiceInstance**

**Tags:**

discoveryType DdsServiceInstance

*Class* **DdsSecureComProps**

**Tags:**

atp.Status=draft

blacklisted Version

fieldNotifierQos Props

requiredService InstanceId

atp.Status=draft

DiscoveryTypeEnum

4

<span id="page-20-3"></span>**Table A.12: DdsSecureComProps**

subject.

<span id="page-20-4"></span>Boolean 0..1 attr Defines whether unauthenticated participants can join this domain.

<span id="page-20-5"></span>Boolean 0..1 attr Defines whether access control is to be enforced upon

[CryptoCertificate](#page-16-0) 0..1 ref Certificate representing the identity certificate authority

[CryptoCertificate](#page-16-0) 0..1 ref Certificate representing the permissions certificate

**Table A.13: DdsSecureGovernance**

5

21 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceMapping *Note* This meta-class allows to map DdsServiceInstances to a CommunicationConnector of a Machine.

atp.recommendedPackage=ServiceInstanceToMachineMappings

domainsIds.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

joining this domain. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

<span id="page-20-0"></span>to whole DDS RTPS. **Tags:**atp.Status=draft

0..1 attr Defines the kind of cryptographic transformation to apply in DDS discovery communication.

0..1 attr Defines the kind of cryptographic transformation to apply in DDS liveliness communication.

0..1 attr Defines the kind of cryptographic transformation to apply

applicable to the domain(s) specified by domainsIds.

authority applicable to the domain(s) specified by

**Tags:**atp.Status=draft

<span id="page-20-2"></span>identity [CryptoCertificate](#page-16-0) 0..1 ref This attribute defines the cryptographic identity of the

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::SecureCommunication *Note* Configuration of DDS Security for all applications joining a specific set of DDS Domains.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

<span id="page-20-9"></span>domainId DdsDomainRange \* aggr Set of domains to be covered by this property set.

atp.recommendedPackage=DdsSecureGovernances

*Element*, *Referrable*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Class* **DdsSecureComProps**

*Class* **DdsSecureGovernance**

**Tags:**

<span id="page-20-6"></span>Enum

allowUnauthenticated Participants

discovery ProtectionKind

enableJoin AccessControl

<span id="page-20-1"></span>identity Certificate Authority

liveliness ProtectionKind

permission Certificate Authority

<span id="page-20-8"></span>rtpsProtection Kind

atp.Status=draft

DdsProtectionKind

DdsProtectionKind

DdsProtectionKind

*Class* **DdsServiceInstanceToMachineMapping**

<span id="page-20-7"></span>Enum

Enum

**Tags:**

atp.Status=draft

4

*Element*, *Referrable*, *ServiceInstanceToMachineMapping*, *UploadablePackageElement*

**Table A.14: DdsServiceInstanceToMachineMapping**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *ServiceInterfaceDeployment*, *UploadablePackageElement*

atp.recommendedPackage=ServiceInterfaceDeployments

<span id="page-21-0"></span>[DdsSecureComProps](#page-19-0) 0..1 ref Reference to SecureComProps applicable to the service instance.

String 0..1 attr Name of the DDS Reply Topic associated with the Field.

<span id="page-21-7"></span>String 0..1 attr Name of the DDS Request Topic associated with the Field.

<span id="page-21-6"></span>DdsTopicAccessRule 0..1 ref DDS Security access rule applicable to the DDS Topics

<span id="page-21-5"></span>String 0..1 attr Name of the DDS Reply Topic associated with the Method.

<span id="page-21-4"></span>String 0..1 attr Name of the DDS Request Topic associated with the Method.

<span id="page-21-3"></span>DdsTopicAccessRule 0..1 ref DDS Security access rule applicable to the DDS Topics

String 1 attr Unique Identifier that identifies the ServiceInterface in

String \* attr This attribute defines over which Transport Layer

**Table A.15: DdsServiceInterfaceDeployment**

22 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

messages.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

used for service interface methods.

used for service interface field access methods (Get, Set).

DDS. This Identifier is encoded in the USER\_DATA QoS of the DomainParticipant associated with the Service Instance and its value is propagated by DDS Discovery

Protocol(s) this Method is intended to be sent.

<span id="page-21-1"></span>**Tags:**atp.Status=draft

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

*Class* **DdsServiceInstanceToMachineMapping**

*Class* **DdsServiceInterfaceDeployment**

atp.Status=draft

**Tags:**

secureCom PropsForDds

<span id="page-21-8"></span>fieldReplyTopic Name

fieldRequest TopicName

fieldTopics AccessRule

methodReply TopicName

methodRequest TopicName

methodTopics AccessRule

serviceInterface

<span id="page-21-2"></span>Id

transport Protocol

*Attribute Type Mult. Kind Note*

*Note* DDS configuration settings for a ServiceInterface.

*Attribute Type Mult. Kind Note*

*Class* **Field**

*Class* **Process**

deterministic Client

functionCluster Affiliation

numberOf RestartAttempts <span id="page-22-0"></span>**Tags:**

atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

**Tags:**atp.Status=draft

*Referrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

atp.recommendedPackage=Processes

*Attribute Type Mult. Kind Note*

*Note* This meta-class provides information required to execute the referenced executable.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

design ProcessDesign 0..1 ref This reference represents the identification of the

executable Executable 0..1 ref Reference to executable that is executed in the process.

5

23 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

*MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadablePackageElement*

reference.

DeterministicClient 0..1 ref This reference adds further execution characteristics for

String 0..1 attr This attribute specifies which functional cluster the

PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Tags:**atp.Status=draft

deterministic clients. **Tags:**atp.Status=draft

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

process is affiliated with. **Tags:**atp.Status=draft

restarted if the start fails.

**Tags:**atp.Status=draft

*Note* This meta-class represents the ability to define a piece of data that can be accessed with read and/or

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *Identifiable*, *Multilanguage*

hasGetter Boolean 1 attr This attribute controls whether read access is foreseen to

hasNotifier Boolean 1 attr This attribute controls whether a notification semantics is

hasSetter Boolean 1 attr This attribute controls whether write access is foreseen to

**Table A.16: Field**

<span id="page-22-1"></span>write semantics. It is also possible to generate a notification if the value of the data changes.

this field.

this field.

**Tags:**atp.Status=draft

foreseen to this field. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

numberOfRestartAttempts = "1", start a second time

4

securityEvent SecurityEventDefinition \* ref The reference identifies the collection of SecurityEvents

<span id="page-23-1"></span>**Table A.17: Process**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment *Note* This abstract meta-class represents the ability to specify a deployment of a Field to a middleware

<span id="page-23-0"></span>field [Field](#page-22-1) 1 ref Reference to a Field that is deployed to a middleware

**Table A.18: ServiceFieldDeployment**

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous collection of

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

event VariableDataPrototype \* aggr This represents the collection of events defined in the

5

24 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

**Tags:**

atp.Status=draft

xml.sequenceOffset=30

**Tags:**

preloaded into the memory. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

atp.Splitkey=securityEvent

atp.Status=draft

\* aggr Applicable startup configurations. **Tags:**atp.Status=draft

transport layer.

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

context of a ServiceInterface. **Stereotypes:** atpVariation

vh.latestBindingTime=blueprintDerivationTime

0..1 aggr Set of Process States that are defined for the process.

**Stereotypes:** atpSplitable; atpUriDef

that can be reported by the enclosing SoftwareCluster.

preMapping Boolean 0..1 attr This attribute describes whether the executable is

*Class* **Process**

ModeDeclarationGroup

StateDependentStartup

*Class ServiceFieldDeployment* (abstract)

transport layer. **Tags:**atp.Status=draft

*Class* **ServiceInterface**

**Tags:**

atp.Status=draft

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

methods, events and fields.

*Attribute Type Mult. Kind Note*

*Subclasses* DdsFieldDeployment, SomeipFieldDeployment, UserDefinedFieldDeployment

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=ServiceInterfaces

Prototype

Config

processState Machine

stateDependent StartupConfig

4

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

atp.Status=draft

atp.Status=draft xml.sequenceOffset=10

atp.Status=draft

atp.Status=draft xml.sequenceOffset=20

atp.Status=draft

xml.sequenceOffset=60

xml.sequenceOffset=50

context of a ServiceInterface. **Stereotypes:** atpVariation

xml.sequenceOffset=40

context of a ServiceInterface. **Stereotypes:** atpVariation

context of a ServiceInterface. **Stereotypes:** atpVariation

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

field [Field](#page-22-1) \* aggr This represents the collection of fields defined in the

method ClientServerOperation \* aggr This represents the collection of methods defined in the

trigger Trigger \* aggr This represents the collection of triggers defined in the

**Table A.19: ServiceInterface**

25 of 25 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

<span id="page-24-0"></span>majorVersion PositiveInteger 0..1 attr Major version of the service contract.

<span id="page-24-1"></span>minorVersion PositiveInteger 0..1 attr Minor version of the service contract.

*Class* **ServiceInterface**