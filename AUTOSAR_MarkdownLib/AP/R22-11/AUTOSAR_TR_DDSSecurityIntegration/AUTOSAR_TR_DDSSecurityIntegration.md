**Document Title** Integration of DDS Security

**Document Change History**

1 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

• No content changes

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1027

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-3-0) 4

[2 Definition of terms and acronyms](#page-4-0) 5

[3 Related Documentation](#page-5-0) 6

[4 AUTOSAR Metamodel to DDS Security mappings](#page-6-0) 7

[A Mentioned Class Tables](#page-16-0) 17

3 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

[1.1 Objectives](#page-3-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [1.2 Scope](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4

[2.1 Acronyms and abbreviations](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2 Definition of terms](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

[3.1 Input documents & related standards and norms](#page-5-1) . . . . . . . . . . . . 6

[4.1 Configuration workflow](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Provisioning of DDS Security artifacts](#page-7-0) . . . . . . . . . . . . . . . . . . 8 [4.3 Provisioning of the DDS Security Governance Document](#page-8-0) . . . . . . . . 9 [4.4 Provisioning of the DDS Security Permissions Document](#page-10-0) . . . . . . . . 11

**Contents**

<span id="page-3-0"></span>**1 Introduction**

form, as defined by [\[1\]](#page-5-2).

<span id="page-3-1"></span>**1.1 Objectives**

<span id="page-3-2"></span>**1.2 Scope**

summary, the following security mechanisms:

configuration for in-band and out-of-band traffic

figuration for in-band and out-of-band traffic

tion configuration for in-band and out-of-band traffic

thentication configuration for in-band and out-of-band traffic

Interface Instance are multiplexed over a limited set of DDS Topics.

This Technical Report provides additional information to the DDS Network Binding of the Communications Management functional cluster of the AUTOSAR Adaptive Plat-

DDS Security, as defined in [\[2\]](#page-5-3), is a complementary standard to DDS, providing transport-independent security measures (authentication, secrecy, non-repudiation, integrity, access control and logging) without requiring changes to application logic.

This document aims at mapping DDS Service Interface and Instance Deployment models, as well as IAM Communications Grant models, to DDS QoS policies, and DDS

This document builds on the DDS Network Binding as specified by [\[1\]](#page-5-2) and supports, in

• Per-instance, per-event access control, along with secrecy and authentication

• Per-instance, per-field notifier access control, along with secrecy and authentica-

• Per instance methods access control along with secrecy and authentication con-

• Per instance field methods (Get/Set) access control along with secrecy and au-

As noted above, fine-grained security controls for independent methods and field methods (Get/Set) are not supported by DDS Security at the moment, due to the specific design of the DDS Network Binding, where all methods belonging to a single Service

4 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

Security certificate, governance and permission documents as defined by [\[2\]](#page-5-3).

<span id="page-4-0"></span>**2 Definition of terms and acronyms**

IAM Identity and Access Management

5 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

URI Uniform Resource Identifier

<span id="page-4-1"></span>**2.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:** ACL Access Control List CA Certificate Authority DDS Data Distribution Service

QoS Quality of Service

<span id="page-4-2"></span>**2.2 Definition of terms**

Not applicable.

<span id="page-5-0"></span>**3 Related Documentation**

<span id="page-5-3"></span>[2] DDS Security, Version 1.1

<span id="page-5-4"></span>[3] Specification of Manifest

<span id="page-5-2"></span>[1] Specification of Communication Management

AUTOSAR\_TPS\_ManifestSpecification

AUTOSAR\_SWS\_CommunicationManagement

<https://www.omg.org/spec/DDS-SECURITY/1.1>

<span id="page-5-1"></span>**3.1 Input documents & related standards and norms**

6 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

<span id="page-6-0"></span>**4 AUTOSAR Metamodel to DDS Security mappings**

Integrators should not manually manipulate DDS Security artifacts, but rather update related the AUTOSAR design elements, then re-generate and re-deploy the DDS Se-

**Figure 4.1: Workflow for DDS Security artifact generation and deployment**

Although the following sections describe this process in detail, a brief summary is pre-

1. DDS-specific deployment for Service Interfaces and Service Instances is modelled as prescribed in [\[3\]](#page-5-4), including DDS Security Communication Properties [\(](#page-21-0) [DdsSecureComProps](#page-21-0)) and the cryptographic resources associated to them [\(](#page-18-0)

2. Following the detailed procedures shown in the next sections, a set of intermediate DDS Security-specific artifacts are produced for each Provided or Required DDS Service Instance, portraying modelled instance identity, domain governance

3. During deployment, for each service instance, identity certificates, governance and permission documents are signed using secret key material by the host, and deployed alongside relevant crypto certificates (without the private key part) and

7 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

sented here for clarity and ease of understanding:

policies, participant policies and QoS policies

[CryptoCertificate](#page-18-0))

the QoS profiles library

<span id="page-6-1"></span>**4.1 Configuration workflow**

curity artifacts:

4. In run-time, Adaptive Applications load the instance certificates, governance and permission documents referenced by the QoS profile assigned to each service instance in the QoS Profiles Library. Deployed crypto certificates (holding no secret key material at all, only public keys) are used to verify signatures for both

<span id="page-7-4"></span>**[TR\_DDSSecurityIntegration\_00001]**{DRAFT} **Artifacts required by Provided or Required Service Instances** dFor each [DdsServiceInstanceToMachineMap](#page-22-0)[ping](#page-22-0) referencing a [DdsSecureComProps](#page-21-0) object, the following artifacts shall be uniquely generated and deployed for access by the host [Process](#page-25-0) during runtime along

• A unique, CA-signed DDS Security Governance Document, with contents accord-

• A unique, CA-signed DDS Security Permissions Document, with contents accord-

• A QoS profile to be referenced from [DdsProvidedServiceInstance](#page-20-0) or [DdsRequiredServiceInstance](#page-21-1) via [qosProfile](#page-20-1), with Domain Participant QoS properties set according to [\[TR\\_DDSSecurityIntegration\\_00002\]](#page-7-1), [\[TR\\_DDSSecurityIntegration\\_00003\]](#page-7-2), [\[TR\\_DDSSecurityIntegration\\_00004\]](#page-7-3), [\[TR\\_DDSSecurityIntegration\\_00005\]](#page-8-2), [\[TR\\_DDSSecurityIntegration\\_00006\]](#page-8-3) and

<span id="page-7-1"></span>**[TR\_DDSSecurityIntegration\_00002]**{DRAFT} **Identity Certificate Authority** dThe dds.sec.auth.identity\_ca property shall be set to the short name path of the [CryptoCertificate](#page-18-0) referenced by the [identityCertificateAuthority](#page-22-1) attribute via [governance](#page-21-2), or an URI referencing a [CryptoCertificate](#page-18-0) rendition

<span id="page-7-2"></span>**[TR\_DDSSecurityIntegration\_00003]**{DRAFT}**Identity Certificate** dThe dds.sec. auth.identity\_certificate property shall be set to the short name path of the [CryptoCertificate](#page-18-0) referenced by [identity](#page-21-3), or an URI referencing a [Crypto-](#page-18-0)[Certificate](#page-18-0) rendition that's supported by the DDS Security implementation (e.g.

<span id="page-7-3"></span>**[TR\_DDSSecurityIntegration\_00004]**{DRAFT} **Private Key** dThe dds.sec.auth. private\_key property shall be set to the short name path of the [CryptoKeySlot](#page-18-1) referenced, via [CryptoCertificateToCryptoKeySlotMapping](#page-18-2), by the [Crypto-](#page-18-0)[Certificate](#page-18-0) defined in the dds.sec.auth.identity\_certificate property, or an URI referencing a [CryptoKeySlot](#page-18-1) rendition that's supported by the DDS Security

8 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

that's supported by the DDS Security implementation (e.g. file://...).c*()*

own and foreign identity, governance and permission documents

<span id="page-7-0"></span>**4.2 Provisioning of DDS Security artifacts**

ing to [\[TR\\_DDSSecurityIntegration\\_00101\]](#page-8-1)

ing to [\[TR\\_DDSSecurityIntegration\\_00201\]](#page-10-1)

[\[TR\\_DDSSecurityIntegration\\_00007\]](#page-8-4)

with the processed manifest:

c*()*

file://...).c*()*

implementation (e.g. file://...).c*()*

<span id="page-8-2"></span>**[TR\_DDSSecurityIntegration\_00005]**{DRAFT} **Permissions Certificate Authority** dThe dds.sec.auth.permissions\_ca property shall be set to the short name path of the [CryptoCertificate](#page-18-0) referenced by the permissionsCertificateAuthority attribute via [governance](#page-21-2), or an URI referencing a [CryptoCertificate](#page-18-0) rendition that's supported by the DDS Security implementation (e.g. file://...).c*()*

<span id="page-8-3"></span>**[TR\_DDSSecurityIntegration\_00006]**{DRAFT} **Governance Document** dThe dds. sec.access.governance property shall be set to the short name path or URI of the CA-signed DDS Security Governance Document created in the context of

<span id="page-8-4"></span>**[TR\_DDSSecurityIntegration\_00007]**{DRAFT}**Permissions Document** dThe dds. sec.access.permissions property shall be set to the short name path or URI of the CA-signed DDS Security Permissions Document created in the context of

The dual nature (short name paths or URIs) of these properties allows sensitive crypto resources and related documents to be addressed from sources of various kinds, such as filesystems (e.g. file://...) or AUTOSAR CryptoAPI key slot specifiers (e.g.

<span id="page-8-0"></span>**4.3 Provisioning of the DDS Security Governance Document**

In DDS Security, all Domain Participants communicating in the same secure domain operate under an authentic set of governance rules described in governance docu-

<span id="page-8-1"></span>**[TR\_DDSSecurityIntegration\_00101]**{DRAFT} **Governance Document** dIn the DDS Security Governance Document associated to each Service Instance through [governance](#page-21-2) via [secureComPropsForDds](#page-22-3) in the context of [\[TR\\_DDSSecurityIntegration\\_00001\]](#page-7-4), a domain\_rule element shall be incorporated

• The allow\_unauthenticated\_participants element is set to the value of

• The enable\_join\_access\_control element is set to the value of [enable-](#page-22-5)

• The discovery\_protection\_kind element is set to the value of [discov-](#page-22-6)

• The liveliness\_protection\_kind element is set to the value of [liveli-](#page-22-7)

• The rtps\_protection\_kind element is set to the value of [rtpsProtec-](#page-22-8)

9 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

[allowUnauthenticatedParticipants](#page-22-4) (via [governance](#page-21-2))

[\[TR\\_DDSSecurityIntegration\\_00001\]](#page-7-4).c*()*

[\[TR\\_DDSSecurityIntegration\\_00001\]](#page-7-4).c*()*

/CryptoCertiticates/Identity).

ments modelled via [DdsSecureGovernance](#page-22-2).

under the domain\_access\_rules element as follows:

[JoinAccessControl](#page-22-5) (via [governance](#page-21-2))

[eryProtectionKind](#page-22-6) (via [governance](#page-21-2))

[nessProtectionKind](#page-22-7) (via [governance](#page-21-2))

[tionKind](#page-22-8) (via [governance](#page-21-2))

• One topic\_access\_rules element as described by [\[TR\\_DDSSecurityIntegration\\_00102\]](#page-9-0), [\[TR\\_DDSSecurityIntegration\\_00103\]](#page-9-1)

<span id="page-9-0"></span>**[TR\_DDSSecurityIntegration\_00102]**{DRAFT} **Generic topic access rules** dAt least one single "catch-all" topic access rule with topic expression ara.com:/- /services/\* shall be added under the topic\_access\_rules element of the domain\_rule element defined by [\[TR\\_DDSSecurityIntegration\\_00101\]](#page-8-1). Finergrained sets of topic access rules (e.g., per Service Interface or Service Interface element) are acceptable as long as they follow rules expressed by [\[TR\\_DDSSecurityIntegration\\_00103\]](#page-9-1) and [\[TR\\_DDSSecurityIntegration\\_00104\]](#page-9-2).c*()*

<span id="page-9-1"></span>**[TR\_DDSSecurityIntegration\_00103]**{DRAFT} **Detailed topic access rules Service Discovery** dOne single topic access rule with topic expression ara.com://services/discovery shall be added under the topic\_access\_rules element of the domain\_rule element defined by [\[TR\\_DDSSecurityIntegration\\_00101\]](#page-8-1). Specific ac-

<span id="page-9-2"></span>**[TR\_DDSSecurityIntegration\_00104]**{DRAFT} **Detailed topic access rules for Service Interfaces** dFor each [DdsServiceInstanceToMa](#page-22-0)[chineMapping](#page-22-0) referencing a [DdsSecureComProps](#page-21-0) object, each associated [DdsServiceInterfaceDeployment](#page-23-0) may extend the associated (in the context of [\[TR\\_DDSSecurityIntegration\\_00101\]](#page-8-1)) Governance Document

• Add one topic\_rule element for each [DdsEventDeployment](#page-19-0) associated to the DdsServiceInterfaceDeployment, with a set of sub-elements mirroring the TopicAccessRule values referenced by [eventTopicAccessRule](#page-19-1), and a topic\_expression sub-element set to ara.com://services/<Servi-

**–** <ServiceInterface> takes the value of [serviceInterfaceId](#page-23-1)

• Add one topic\_rule element, similar to the aforementioned DdsEventDeployment element, for each DdsFieldDeployment referencing a field with

• Add two topic\_rule elements, each with a set of sub-elements mirroring the TopicAccessRule referenced by [methodTopicsAccessRule](#page-23-2), and topic\_expression sub-elements respectively set to ara.com:// services/<ServiceInterface>/\*/<MethodRequestTopicName> and ara.com://services/<ServiceInterface>/\*/<MethodReplyTopic-

**–** <ServiceInterface> takes the value of [serviceInterfaceId](#page-23-1)

10 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

cess parameters for this topic are implementation dependent.c*()*

ceInterface>/\*/<EventTopicName>, where:

hasNotifer set to True via [field](#page-26-0)

Name>, where:

topic\_access\_rules element with topic\_rule elements as follows:

**–** <EventTopicName> takes the value of [topicName](#page-19-2)

and [\[TR\\_DDSSecurityIntegration\\_00104\]](#page-9-2)

c*()*

**–** <MethodRequestTopicName> takes the value of [methodRequest-](#page-23-3)

**–** <MethodReplyTopicName> takes the value of [methodReplyTopicName](#page-23-4)

• Add two topic\_rule elements, each with a set of sub-elements mirroring the TopicAccessRule referenced by [fieldTopicsAccessRule](#page-23-5), and topic\_expression sub-elements respectively set to ara.com://services/<ServiceInterface>/\*/<FieldRequestTopicName> and ara. com://services/<ServiceInterface>/\*/<FieldReplyTopicName>,

**–** <ServiceInterface> takes the value of [serviceInterfaceId](#page-23-1)

<span id="page-10-0"></span>**4.4 Provisioning of the DDS Security Permissions Document**

In DDS Security, all Domain Participants communicating in the same secure domain operate under an authentic set of ACL-like policies applicable to domains, partitions, topics and topic instances, described in permissions documents modelled via [Com-](#page-17-0)

<span id="page-10-1"></span>**[TR\_DDSSecurityIntegration\_00201]**{DRAFT} **Permissions file contents for DDS IAM Remote Subjects** dIn the DDS Security Permissions Document associated to each Service Instance via [secureComPropsForDds](#page-22-3)in the context of [\[TR\\_DDSSecurityIntegration\\_00001\]](#page-7-4), a grant element shall added under the per-

• A subject\_name element set to the subject name field of the certificate refer-

**–** A publish element with contents for provided and required service instances according to [\[TR\\_DDSSecurityIntegration\\_00202\]](#page-11-0) and

**–** A subscribe element with contents for provided and required service instances according to [\[TR\\_DDSSecurityIntegration\\_00203\]](#page-12-0) and

11 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

**–** A domains element mirroring [domainId](#page-22-9) through [governance](#page-21-2)

[\[TR\\_DDSSecurityIntegration\\_00204\]](#page-13-0), respectively

[\[TR\\_DDSSecurityIntegration\\_00205\]](#page-14-0), respectively

**–** <FieldRequestTopicName> takes the value of [fieldRequestTopic-](#page-23-6)

**–** <FieldReplyTopicName> takes the value of [fieldReplyTopicName](#page-23-7)

[TopicName](#page-23-3)

where:

c*()*

[Grant](#page-17-0)s.

[Name](#page-23-6)

missions element, including:

enced by [identity](#page-21-3).

• An allow\_rule element, including:

• A default element set to DENY

<span id="page-11-0"></span>**[TR\_DDSSecurityIntegration\_00202]**{DRAFT} **Allow/publish rules for Provided Service Instances** dFor each [DdsServiceInstanceToMachineMap](#page-22-0)[ping](#page-22-0) referencing a [DdsSecureComProps](#page-21-0) object, each associated [DdsPro](#page-20-0)[videdServiceInstance](#page-20-0) shall extend the associated (in the context of [\[TR\\_DDSSecurityIntegration\\_00201\]](#page-10-1)) Permissions Document publish element

**–** Add, if it doesn't exist yet, an empty partition element (for updating the

**–** Add an additional partition element with value ara.com://ser-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-23-1)

vices/<ServiceInterface>/<ServiceInstance>, where:

∗ ServiceInstance takes the value of [serviceInstanceId](#page-20-2)

**–** Add, if it doesn't exist yet, a topic element with value ara.com://ser-

**–** Add two topic elements for each [ComEventGrant](#page-16-2) referencing the current [DdsProvidedServiceInstance](#page-20-0) via [serviceInstance](#page-17-1) with values ara.com://services/<ServiceInterface>/<Service-Instance>/<EventTopicName> and ara.com://services/<Servi-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-23-1)

∗ Major and Minor takes the value of [majorVersion](#page-26-1) and [minorVer-](#page-27-0)

∗ EventTopicName takes the value of [topicName](#page-19-2) (through [ser-](#page-17-2)

**–** Add two topic elements, similar to the aforementioned [ComEventGrant](#page-16-2) elements, for each [ComFieldGrant](#page-17-3) referencing a field with hasNotifer

**–** Add four topic elements with values ara.com://services/<ServiceInterface>/<ServiceInstance>/<MethodsTopicName>, ara.com://services/<ServiceInterface>/<Major>.<Minor> /<MethodsTopicName>, ara.com://services/<ServiceInterface>/<ServiceInstance>/<FieldsTopicName>, ara.com:/-

12 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

ceInterface>/<Major>.<Minor>/<EventTopicName> where:

∗ ServiceInstance takes the value of [serviceInstanceId](#page-20-2)

(through [serviceInterfaceDeployment](#page-16-1))

vices/discovery (for updating the discovery topic)

(through [serviceInterfaceDeployment](#page-16-1))

[sion](#page-27-0) (via [serviceInterfaceDeployment](#page-16-1))

[viceDeployment](#page-17-2))

set to True via [serviceDeployment](#page-17-4)

c*()*

as follows:

• Under the partitions element:

discovery topic)

• Under the topics element:

/services/<ServiceInterface>/<Major>.<Minor>/<Field-

∗ ServiceInstance takes the value of [serviceInstanceId](#page-20-2)

(through [serviceInterfaceDeployment](#page-16-1))

[sion](#page-27-0) (via [serviceInterfaceDeployment](#page-16-1))

(through [serviceInterfaceDeployment](#page-16-1))

(through [serviceInterfaceDeployment](#page-16-1))

ceInterface>/<ServiceInstance>, where:

(through [serviceInterfaceDeployment](#page-16-1))

(through [serviceInterfaceDeployment](#page-16-1))

[sion](#page-27-0) (via [serviceInterfaceDeployment](#page-16-1))

<span id="page-12-0"></span>**[TR\_DDSSecurityIntegration\_00203]**{DRAFT} **Allow/subscribe rules for Provided Service Instances** dFor each [DdsServiceInstanceToMachineMap](#page-22-0)[ping](#page-22-0) referencing a [DdsSecureComProps](#page-21-0) object, each associated [DdsPro](#page-20-0)[videdServiceInstance](#page-20-0) shall extend the associated (in the context of [\[TR\\_DDSSecurityIntegration\\_00201\]](#page-10-1)) Permissions Document subscribe element as

**–** Add a partition element with value ara.com://services/<Servi-

∗ ServiceInstance takes the value of [serviceInstanceId](#page-20-2)

**–** Add four topic elements with values ara.com://services/<ServiceInterface>/<ServiceInstance>/<MethodsTopicName>, ara.com://services/<ServiceInterface>/<Major>.<Minor> /<MethodsTopicName>, ara.com://services/<ServiceInterface>/<ServiceInstance>/<FieldsTopicName>, ara.com:/- /services/<ServiceInterface>/<Major>.<Minor>/<Field-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-23-1)

∗ Major and Minor takes the value of [majorVersion](#page-26-1) and [minorVer-](#page-27-0)

∗ ServiceInstance takes the value of [serviceInstanceId](#page-20-2)

13 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-23-1)

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-23-1)

∗ Major and Minor takes the value of [majorVersion](#page-26-1) and [minorVer-](#page-27-0)

∗ MethodsTopicName takes the value of [methodReplyTopicName](#page-23-4)

∗ FieldsTopicName takes the value of [fieldReplyTopicName](#page-23-7)

sTopicName> where:

• Under the partitions element:

• Under the topics element:

sTopicName> where:

c*()*

follows:

∗ MethodsTopicName takes the value of [methodRequestTopicName](#page-23-3)

∗ FieldsTopicName takes the value of [fieldRequestTopicName](#page-23-6)

(through [serviceInterfaceDeployment](#page-16-1))

(through [serviceInterfaceDeployment](#page-16-1))

<span id="page-13-0"></span>**[TR\_DDSSecurityIntegration\_00204]**{DRAFT} **Allow/publish rules for Required Service Instances** dFor each [DdsServiceInstanceToMachineMap](#page-22-0)[ping](#page-22-0) referencing a [DdsSecureComProps](#page-21-0) object, each associated [DdsRe](#page-21-1)[quiredServiceInstance](#page-21-1) shall extend the associated (in the context of [\[TR\\_DDSSecurityIntegration\\_00201\]](#page-10-1)) Permissions Document publish element as

**–** Add an additional partition element with value ara.com://ser-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-23-1)

∗ ServiceInstance takes the value of [requiredServiceInstan-](#page-21-4)

**–** Add four topic elements with values ara.com://services/<ServiceInterface>/<ServiceInstance>/<MethodsTopicName>, ara.com://services/<ServiceInterface>/<Major>.<Minor> /<MethodsTopicName>, ara.com://services/<ServiceInterface>/<ServiceInstance>/<FieldsTopicName>, ara.com:/- /services/<ServiceInterface>/<Major>.<Minor>/<Field-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-23-1)

∗ Major and Minor takes the value of [majorVersion](#page-26-1) and [minorVer-](#page-27-0)

∗ MethodsTopicName takes the value of [methodRequestTopicName](#page-23-3)

∗ FieldsTopicName takes the value of [fieldRequestTopicName](#page-23-6)

∗ ServiceInstance takes the value of serviceInstanceId

vices/<ServiceInterface>/<ServiceInstance>, where:

(through [serviceInterfaceDeployment](#page-16-1))

(through [serviceInterfaceDeployment](#page-16-1))

[sion](#page-27-0) (via [serviceInterfaceDeployment](#page-16-1))

(through [serviceInterfaceDeployment](#page-16-1))

(through [serviceInterfaceDeployment](#page-16-1))

14 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

c*()*

follows:

c*()*

• Under the partitions element:

[ceId](#page-21-4)

• Under the topics element:

sTopicName> where:

<span id="page-14-0"></span>**[TR\_DDSSecurityIntegration\_00205]**{DRAFT} **Allow/subscribe rules for Required Service Instances** dFor each [DdsServiceInstanceToMachineMap](#page-22-0)[ping](#page-22-0) referencing a [DdsSecureComProps](#page-21-0) object, each associated [DdsRe](#page-21-1)[quiredServiceInstance](#page-21-1) shall extend the associated (in the context of [\[TR\\_DDSSecurityIntegration\\_00201\]](#page-10-1)) Permissions Document subscribe element as

**–** Add, if it doesn't exist yet, an empty partition element (for monitoring the

**–** Add an additional partition element with value ara.com://ser-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-23-1)

∗ ServiceInstance takes the value of [requiredServiceInstan-](#page-21-4)

**–** Add, if it doesn't exist yet, a topic element with value ara.com://ser-

**–** Add two topic elements for each [ComEventGrant](#page-16-2) referencing the current [DdsRequiredServiceInstance](#page-21-1) via [serviceInstance](#page-17-1) with values ara.com://services/<ServiceInterface>/<Service-Instance>/<EventTopicName> and ara.com://services/<Servi-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-23-1)

∗ ServiceInstance takes the value of [requiredServiceInstan-](#page-21-4)

∗ Major and Minor takes the value of [majorVersion](#page-26-1) and [minorVer-](#page-27-0)

∗ EventTopicName takes the value of [topicName](#page-19-2) (through [ser-](#page-17-2)

**–** Add two topic elements, similar to the aforementioned [ComEventGrant](#page-16-2) elements, for each [ComFieldGrant](#page-17-3) referencing a field with hasNotifer

**–** Add four topic elements with values ara.com://services/<ServiceInterface>/<ServiceInstance>/<MethodsTopicName>, ara.com://services/<ServiceInterface>/<Major>.<Minor> /<MethodsTopicName>, ara.com://services/<ServiceInter-

15 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

ceInterface>/<Major>.<Minor>/<EventTopicName> where:

vices/<ServiceInterface>/<ServiceInstance>, where:

(through [serviceInterfaceDeployment](#page-16-1))

vices/discovery (for monitoring the discovery topic)

(through [serviceInterfaceDeployment](#page-16-1))

[sion](#page-27-0) (via [serviceInterfaceDeployment](#page-16-1))

follows:

• Under the partitions element:

discovery topic)

[ceId](#page-21-4)

[ceId](#page-21-4)

[viceDeployment](#page-17-2))

set to True via [serviceDeployment](#page-17-4)

• Under the topics element:

face>/<ServiceInstance>/<FieldsTopicName>, ara.com:/- /services/<ServiceInterface>/<Major>.<Minor>/<Field-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-23-1)

∗ ServiceInstance takes the value of [requiredServiceInstan-](#page-21-4)

∗ Major and Minor takes the value of [majorVersion](#page-26-1) and [minorVer-](#page-27-0)

∗ MethodsTopicName takes the value of [methodReplyTopicName](#page-23-4)

∗ FieldsTopicName takes the value of [fieldReplyTopicName](#page-23-7)

(through [serviceInterfaceDeployment](#page-16-1))

[sion](#page-27-0) (via [serviceInterfaceDeployment](#page-16-1))

(through [serviceInterfaceDeployment](#page-16-1))

(through [serviceInterfaceDeployment](#page-16-1))

16 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

sTopicName> where:

[ceId](#page-21-4)

c*()*

<span id="page-16-0"></span>**A Mentioned Class Tables**

*Class AdaptivePlatformServiceInstance* (abstract)

<span id="page-16-3"></span>an abstract way. **Tags:**atp.Status=draft

End2EndEvent ProtectionProps

End2EndMethod ProtectionProps

ServiceInterface ElementSecureCom

<span id="page-16-1"></span>ServiceInterface Deployment

Config

*Class* **ComEventGrant**

**Tags:**

*Aggregated by* ARPackage.element

atp.Status=draft

atp.recommendedPackage=Grants

*PackageableElement*, *Referrable*

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

e2eEvent ProtectionProps

e2eMethod ProtectionProps

secureCom Config

serviceInterface Deployment

meta-classes mentioned in the context of this document.

*Element*, *Referrable*, *UploadablePackageElement*

*Subclasses ProvidedApServiceInstance*, *RequiredApServiceInstance*

*Attribute Type Mult. Kind Note*

For the sake of completeness, this chapter contains a set of class tables representing

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a service instance in

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

\* aggr This aggregation allows to protect an event or a field

\* aggr This aggregation allows to protect a method or a field

\* aggr Configuration settings to secure the communication of

0..1 ref Reference to a ServiceInterfaceDeployment that identifies

Interface.

Instance.

<span id="page-16-2"></span>**Table A.1: AdaptivePlatformServiceInstance**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::IdentityAccessManagement

*Base ARElement*, *ARObject*, *CollectableElement*, *[ComGrant](#page-17-0)*, *Grant*, *Identifiable*, *MultilanguageReferrable*,

design ComEventGrantDesign 0..1 ref This reference identifies the ComEventGrantDesign that

5

17 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

*Note* This meta-class represents the ability to grant access to a ServiceInterface.event.

**Tags:**atp.Status=draft

role serviceInterface **Tags:**atp.Status=draft

ServiceInterface elements. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

notifier that is defined inside of the ServiceInterface that is referenced by the ServiceInstance in the role service

getter or a field setter that is defined inside of the Service Interface that is referenced by the ServiceInstance in the

the ServiceInterface that is represented by the Service

the enclosing ComEventGrant was created from.

0..1 ref This reference identifies the applicable deployment within

which the grant applies. **Tags:**atp.Status=draft

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

which the grant applies. **Tags:**atp.Status=draft

access to the ServiceInterface.field.

0..1 ref This reference identifies the applicable deployment within

\* ref This optional reference defines the remoteSubject that is

0..1 ref This reference identifies the applicable AdaptivePlatform ServiceInstance for which the grant applies.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

allowed to access the defined Object via the Grant.

the context of an AdaptivePlatformServiceInstance for

the enclosing ComFieldGrant was created from.

the context of an AdaptivePlatformServiceInstance for

4

<span id="page-17-3"></span>**Table A.2: ComEventGrant**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::IdentityAccessManagement

*Base ARElement*, *ARObject*, *CollectableElement*, *[ComGrant](#page-17-0)*, *Grant*, *Identifiable*, *MultilanguageReferrable*,

design ComFieldGrantDesign 0..1 ref This reference identifies the ComFieldGrantDesign that

role FieldAccessEnum 0..1 attr This attribute provides the ability to further specify the

<span id="page-17-0"></span>**Table A.3: ComFieldGrant**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::IdentityAccessManagement

*Base ARElement*, *ARObject*, *CollectableElement*, *Grant*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

**Table A.4: ComGrant**

18 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

*Note* This meta-class serves as the abstract base class for defining specific ComGrants

*Note* This meta-class represents the ability to grant access to a ServiceInterface.field.

*Class* **ComEventGrant**

*Class* **ComFieldGrant**

**Tags:**

*Aggregated by* ARPackage.element

atp.Status=draft

<span id="page-17-4"></span>[ServiceField](#page-25-1) [Deployment](#page-25-1)

**Tags:**atp.Status=draft

*Element*, *Referrable*

<span id="page-17-1"></span>[ServiceInstance](#page-16-3)

*Subclasses* [ComEventGrant,](#page-16-2) [ComFieldGrant,](#page-17-3) ComMethodGrant

*Attribute Type Mult. Kind Note*

*Class ComGrant* (abstract)

*Aggregated by* ARPackage.element

remoteSubject AbstractIamRemote Subject

serviceInstance [AdaptivePlatform](#page-16-3)

atp.recommendedPackage=Grants

*PackageableElement*, *Referrable*

*Attribute Type Mult. Kind Note*

<span id="page-17-2"></span>ServiceEvent Deployment

service Deployment

service Deployment

of the CryptoCertificateSlot by Find() interfaces of the

*Class* **CryptoCertificate**

<span id="page-18-0"></span>**Tags:**atp.Status=draft

*Aggregated by* CryptoModuleInstantiation.cryptoCertificate

*Class* **CryptoCertificateToCryptoKeySlotMapping**

**Tags:**atp.Status=draft

*Aggregated by* CryptoModuleInstantiation.certificateToKeySlotMapping *Attribute Type Mult. Kind Note*

atp.ManifestKind=MachineManifest

*Attribute Type Mult. Kind Note*

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

Certificate.

*Base ARObject*

*Class* **CryptoKeySlot**

**Tags:**

*Aggregated by* CryptoProvider.keySlot

allocateShadow

Copy

atp.Status=draft

crypto Certificate

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

isPrivate Boolean 0..1 attr This attribute controls the possibility to access the content

**Table A.5: CryptoCertificate**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment *Note* This meta-class represents the ability to define a mapping between a CryptoKeySlot and a Crypto

cryptoKeySlot [CryptoKeySlot](#page-18-1) 0..2 ref This reference represents the mapped cryptoKeySlot.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment *Note* This meta-class represents the ability to define a concrete key to be used for a crypto operation.

<span id="page-18-1"></span>**Table A.6: CryptoCertificateToCryptoKeySlotMapping**

5

19 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

<span id="page-18-2"></span>X509 Provider. **Tags:**atp.Status=draft

[CryptoCertificate](#page-18-0) 0..1 ref This reference represents the mapped cryptoCertificate.

Boolean 0..1 attr This attribute defines whether a shadow copy of this Key

**Tags:**atp.Status=draft

Slot shall be allocated to enable rollback of a failed Key Slot update campaign (see interface BeginTransaction).

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

*Note* This meta-class represents the ability to model a cryptographic certificate.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

Any means without restriction). The algorithm can be specified partially: family & length, mode, padding. Future Crypto Providers can support some crypto algorithms that are not well known/ standardized today, therefore AUTOSAR doesn't provide a concrete list of crypto algorithms' identifiers and doesn't suppose usage of numerical identifiers. Instead of this a provider supplier should provide string names of supported algorithms in accompanying documentation. The name of a crypto algorithm shall follow the rules defined in the specification

of cryptography for Adaptive Platform.

\* aggr Restriction of allowed usage of a key stored to the slot.

0..1 attr This attribute defines whether the keySlot is exclusively

used for the service interface event.

Protocol(s) this event is intended to be sent.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

contains "Undefined" then mSlotCapacity must be

vendor. One use case is to define this value in case that the cryptoObjectType is undefined and the slot size can not be deduced from cryptoObjectType and cryptoAlgId. "0" means slot size can be deduced from cryptoObject

used by the Application; or whether it is used by Stack Services and managed by a Key Manager Application.

**Tags:**atp.Status=draft

0..1 aggr Restricts how this keySlot may be used **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

Type and cryptoAlgId. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

<span id="page-19-1"></span>DdsTopicAccessRule 0..1 ref DDS Security access rule applicable to the DDS Topics

String \* attr This attribute defines over which Transport Layer

**Table A.8: DdsEventDeployment**

20 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

provided and larger then 0. **Tags:**atp.Status=draft

CryptoObjectTypeEnum 0..1 attr Object type that can be stored in the slot. If this field

slotCapacity PositiveInteger 0..1 attr Capacity of the slot in bytes to be reserved by the stack

<span id="page-19-0"></span>**Table A.7: CryptoKeySlot**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment

<span id="page-19-2"></span>topicName String 0..1 attr Name of the DDS Topic associated with the Event.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *ServiceEventDeployment*

*Aggregated by* DdsFieldDeployment.notifier, *ServiceInterfaceDeployment*.eventDeployment

4

cryptoAlgId String 0..1 attr This attribute defines a crypto algorithm restriction (kAlgId

*Class* **CryptoKeySlot**

cryptoObject Type

keySlotAllowed Modification

keySlotContent AllowedUsage

eventTopic AccessRule

transport Protocol

CryptoKeySlotAllowed

CryptoKeySlotContent AllowedUsage

Modification

slotType CryptoKeySlotType Enum

*Class* **DdsEventDeployment**

*Note* DDS configuration settings for an Event. **Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

*Class* **DdsProvidedServiceInstance**

**Tags:**

*Aggregated by* ARPackage.element

discoveryType DdsServiceInstance

fieldNotifierQos Props

<span id="page-20-2"></span>serviceInstance

resource IdentifierType

Id

atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a provided service

*Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-16-3)*, *CollectableElement*, *[DdsQosProps](#page-20-3)*, *Dds*

eventQosProps DdsEventQosProps \* aggr List of configuration properties for the Events that are

*ServiceInstanceProps*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *ProvidedApService*

DdsFieldQosProps \* aggr List of configuration properties for Field notifiers that are

PositiveInteger 0..1 attr Identification number that is used by DDS to identify

<span id="page-20-3"></span>**Table A.9: DdsProvidedServiceInstance**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* QoS configuration properties for the DDS entities associated with an event, method, or field provided by or requested from a Service Instance using DDS as the underlying network binding.

<span id="page-20-1"></span>qosProfile String 0..1 attr Identifies a group of QoS Policies that apply to the DDS

**Table A.10: DdsQosProps**

21 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

service.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

0..1 attr Type of resource identification scheme. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

service instance. **Tags:**atp.Status=draft

provided by the Service Instance.

provided by the Service Instance.

DomainParticipants associated with an instance of the

entities associated with the event, method, field, or the

0..1 attr Discovery protocol.

<span id="page-20-0"></span>instance in a concrete implementation on top of DDS.

atp.recommendedPackage=ServiceInstances

*Attribute Type Mult. Kind Note*

DiscoveryTypeEnum

DdsServiceInstance ResourceIdentifierType

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

*Subclasses* DdsEventQosProps, DdsFieldQosProps, *DdsServiceInstanceProps*

Enum

*Class DdsQosProps* (abstract)

*Base ARObject*

*Instance*, *Referrable*, *UploadablePackageElement*

*Class* **DdsRequiredServiceInstance**

**Tags:**

*Aggregated by* ARPackage.element

discoveryType DdsServiceInstance

*Class* **DdsSecureComProps**

**Tags:**

*Aggregated by* ARPackage.element

atp.Status=draft

blocklisted Version

fieldNotifierQos Props

requiredService InstanceId

atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a required service

*Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-16-3)*, *CollectableElement*, *[DdsQosProps](#page-20-3)*, *Dds*

DdsServiceVersion \* aggr Collection of blocklisted versions.

eventQosProps DdsEventQosProps \* aggr List of configuration properties for the Events that are

*ServiceInstanceProps*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*,

0..1 attr Discovery protocol.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

subject.

DdsFieldQosProps \* aggr List of configuration properties for Field notifiers that are

<span id="page-21-4"></span>AnyServiceInstanceId 0..1 attr This attribute represents the ability to describe the

<span id="page-21-0"></span>**Table A.11: DdsRequiredServiceInstance**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceMapping

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

<span id="page-21-2"></span>governance [DdsSecureGovernance](#page-22-2) 0..1 ref This attribute defines general DDS Security

<span id="page-21-3"></span>identity [CryptoCertificate](#page-18-0) 0..1 ref This attribute defines the cryptographic identity of the

**Table A.12: DdsSecureComProps**

22 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

*Note* Identity and governance information of participants in case of DDS Security.

atp.recommendedPackage=SecureComProps

*Element*, *Referrable*, *SecureComProps*

*Attribute Type Mult. Kind Note*

required by the Service Instance.

required by the Service Instance.

communication properties applicable to the DDS domain(s) in which the subject operates.

required service instance ID. **Tags:**atp.Status=draft

<span id="page-21-1"></span>instance in a concrete implementation on top of DDS.

*RequiredApServiceInstance*, *UploadablePackageElement*

atp.recommendedPackage=ServiceInstances

*Attribute Type Mult. Kind Note*

DiscoveryTypeEnum

*Class* **DdsSecureGovernance**

<span id="page-22-2"></span>**Tags:**

*Aggregated by* ARPackage.element

<span id="page-22-6"></span>Enum

allowUnauthenticated Participants

discovery ProtectionKind

enableJoin AccessControl

<span id="page-22-1"></span>identity Certificate Authority

liveliness ProtectionKind

permission Certificate Authority

<span id="page-22-8"></span>rtpsProtection Kind

secureCom PropsForDds atp.Status=draft

DdsProtectionKind

DdsProtectionKind

DdsProtectionKind

*Class* **DdsServiceInstanceToMachineMapping**

*Attribute Type Mult. Kind Note*

<span id="page-22-7"></span>Enum

Enum

**Tags:**

*Aggregated by* ARPackage.element

atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::SecureCommunication *Note* Configuration of DDS Security for all applications joining a specific set of DDS Domains.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

<span id="page-22-9"></span>domainId DdsDomainRange \* aggr Set of domains to be covered by this property set.

<span id="page-22-4"></span>Boolean 0..1 attr Defines whether unauthenticated participants can join this domain.

<span id="page-22-5"></span>Boolean 0..1 attr Defines whether access control is to be enforced upon

[CryptoCertificate](#page-18-0) 0..1 ref Certificate representing the identity certificate authority

[CryptoCertificate](#page-18-0) 0..1 ref Certificate representing the permissions certificate

**Table A.13: DdsSecureGovernance**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceMapping *Note* This meta-class allows to map DdsServiceInstances to a CommunicationConnector of a Machine.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

*Element*, *Referrable*, *ServiceInstanceToMachineMapping*, *UploadablePackageElement*

**Table A.14: DdsServiceInstanceToMachineMapping**

23 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

<span id="page-22-3"></span>[DdsSecureComProps](#page-21-0) 0..1 ref Reference to SecureComProps applicable to the service instance.

**Tags:**atp.Status=draft

atp.recommendedPackage=ServiceInstanceToMachineMappings

domainsIds.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

joining this domain. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

<span id="page-22-0"></span>to whole DDS RTPS. **Tags:**atp.Status=draft

0..1 attr Defines the kind of cryptographic transformation to apply in DDS discovery communication.

0..1 attr Defines the kind of cryptographic transformation to apply in DDS liveliness communication.

0..1 attr Defines the kind of cryptographic transformation to apply

applicable to the domain(s) specified by domainsIds.

authority applicable to the domain(s) specified by

atp.recommendedPackage=DdsSecureGovernances

*Element*, *Referrable*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Class* **DdsServiceInterfaceDeployment**

atp.Status=draft

<span id="page-23-0"></span>**Tags:**

*Aggregated by* ARPackage.element

<span id="page-23-7"></span>fieldReplyTopic Name

fieldRequest TopicName

fieldTopics AccessRule

methodReply TopicName

methodRequest TopicName

methodTopics AccessRule

serviceInterface

<span id="page-23-1"></span>Id

transport Protocol

*Class* **Field**

*Note* DDS configuration settings for a ServiceInterface.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *ServiceInterfaceDeployment*, *UploadablePackageElement*

String 0..1 attr Name of the DDS Reply Topic associated with the Field.

<span id="page-23-6"></span>String 0..1 attr Name of the DDS Request Topic associated with the Field.

<span id="page-23-5"></span>DdsTopicAccessRule 0..1 ref DDS Security access rule applicable to the DDS Topics

<span id="page-23-4"></span>String 0..1 attr Name of the DDS Reply Topic associated with the Method.

<span id="page-23-3"></span>String 0..1 attr Name of the DDS Request Topic associated with the Method.

<span id="page-23-2"></span>DdsTopicAccessRule 0..1 ref DDS Security access rule applicable to the DDS Topics

String 0..1 attr Unique Identifier that identifies the ServiceInterface in

String \* attr This attribute defines over which Transport Layer

<span id="page-23-8"></span>**Table A.15: DdsServiceInterfaceDeployment**

*Note* This meta-class represents the ability to define a piece of data that can be accessed with read and/or

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *Identifiable*, *Multilanguage*

5

24 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

write semantics. It is also possible to generate a notification if the value of the data changes.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Aggregated by* ApplicationInterface.attribute, *AtpClassifier*.atpFeature, [ServiceInterface](#page-26-2)[.field](#page-26-3)

**Tags:**atp.Status=draft

*Referrable*, *Referrable*

*Attribute Type Mult. Kind Note*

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

atp.recommendedPackage=ServiceInterfaceDeployments

4

hasGetter Boolean 0..1 attr This attribute controls whether read access is foreseen to

hasNotifier Boolean 0..1 attr This attribute controls whether a notification semantics is

hasSetter Boolean 0..1 attr This attribute controls whether write access is foreseen to

**Table A.16: Field**

25 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

this field.

this field.

**Tags:**atp.Status=draft

foreseen to this field. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

*Class* **Field**

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

numberOfRestartAttempts = "1", start a second time

that can be reported by the enclosing SoftwareCluster.

*Class* **Process**

functionCluster Affiliation

numberOf RestartAttempts

processState Machine

stateDependent StartupConfig

<span id="page-25-0"></span>**Tags:**

*Aggregated by* ARPackage.element

atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

atp.recommendedPackage=Processes

*Attribute Type Mult. Kind Note*

ModeDeclarationGroup

StateDependentStartup

*Class ServiceFieldDeployment* (abstract)

transport layer. **Tags:**atp.Status=draft

*Aggregated by ServiceInterfaceDeployment*.fieldDeployment

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Subclasses* DdsFieldDeployment, SomeipFieldDeployment, UserDefinedFieldDeployment

Prototype

Config

*Note* This meta-class provides information required to execute the referenced executable.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

design ProcessDesign 0..1 ref This reference represents the identification of the

preMapping Boolean 0..1 attr This attribute describes whether the executable is

securityEvent SecurityEventDefinition \* ref The reference identifies the collection of SecurityEvents

<span id="page-25-1"></span>**Table A.17: Process**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment *Note* This abstract meta-class represents the ability to specify a deployment of a Field to a middleware

5

26 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

executable Executable 0..1 ref Reference to executable that is executed in the process.

*MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadablePackageElement*

reference.

String 0..1 attr This attribute specifies which functional cluster the

PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Tags:**

**Tags:**atp.Status=draft

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

process is affiliated with. **Tags:**atp.Status=draft

restarted if the start fails.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

atp.Splitkey=securityEvent

atp.Status=draft

\* aggr Applicable startup configurations. **Tags:**atp.Status=draft

preloaded into the memory. **Tags:**atp.Status=draft

0..1 aggr Set of Process States that are defined for the process.

**Stereotypes:** atpSplitable; atpUriDef

4

<span id="page-26-0"></span>field [Field](#page-23-8) 0..1 ref Reference to a Field that is deployed to a middleware

<span id="page-26-2"></span>**Table A.18: ServiceFieldDeployment**

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous collection of

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

event VariableDataPrototype \* aggr This represents the collection of events defined in the

<span id="page-26-3"></span>field [Field](#page-23-8) \* aggr This represents the collection of fields defined in the

method ClientServerOperation \* aggr This represents the collection of methods defined in the

5

27 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

<span id="page-26-1"></span>majorVersion PositiveInteger 0..1 attr Major version of the service contract.

**Tags:**

Label

**Tags:**

Label

**Tags:**

**Tags:**

atp.Status=draft

atp.Status=draft

atp.Status=draft xml.sequenceOffset=10

Point.shortLabel atp.Status=draft

xml.sequenceOffset=50

xml.sequenceOffset=40

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=method.shortName, method.variation

vh.latestBindingTime=blueprintDerivationTime

xml.sequenceOffset=30

context of a ServiceInterface.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=ServiceInterfaces

transport layer.

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=event.shortName, event.variationPoint.short

atp.Splitkey=field.shortName, field.variationPoint.short

*Class ServiceFieldDeployment* (abstract)

*Class* **ServiceInterface**

**Tags:**

*Aggregated by* ARPackage.element

atp.Status=draft

*Attribute Type Mult. Kind Note*

methods, events and fields.

*Attribute Type Mult. Kind Note*

4

trigger Trigger \* aggr This represents the collection of triggers defined in the

**Table A.19: ServiceInterface**

28 of 28 Document ID 1027: AUTOSAR\_TR\_DDSSecurityIntegration

**Tags:**

**Tags:**

atp.Status=draft xml.sequenceOffset=20

Point.shortLabel atp.Status=draft

xml.sequenceOffset=60

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=trigger.shortName, trigger.variation

vh.latestBindingTime=blueprintDerivationTime

<span id="page-27-0"></span>minorVersion PositiveInteger 0..1 attr Minor version of the service contract.

*Class* **ServiceInterface**