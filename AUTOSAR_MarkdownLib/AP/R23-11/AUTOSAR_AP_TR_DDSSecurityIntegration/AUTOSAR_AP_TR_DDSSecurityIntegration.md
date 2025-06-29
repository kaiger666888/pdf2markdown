• ID format updated, model references

[\[TR\\_DDSS\\_00005\]](#page-7-0), [\[TR\\_DDSS\\_00104\]](#page-9-0), [\[TR\\_DDSS\\_00202\]](#page-10-0), [\[TR\\_DDSS\\_00205\]](#page-13-0))

fixed ([\[TR\\_DDSS\\_00204\]](#page-12-0),

• No content changes

• Initial release

**Document Title** Integration of DDS Security

**Document Change History**

1 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1027

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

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

3 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

[1.1 Objectives](#page-3-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [1.2 Scope](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4

[2.1 Acronyms and abbreviations](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2 Definition of terms](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

[3.1 Input documents & related standards and norms](#page-5-1) . . . . . . . . . . . . . 6

[4.1 Configuration workflow](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Provisioning of DDS Security artifacts](#page-7-1) . . . . . . . . . . . . . . . . . . . 8 [4.3 Provisioning of the DDS Security Governance Document](#page-8-0) . . . . . . . . . 9 [4.4 Provisioning of the DDS Security Permissions Document](#page-10-1) . . . . . . . . . 11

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

4 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

Security certificate, governance and permission documents as defined by [\[2\]](#page-5-3).

<span id="page-4-0"></span>**2 Definition of terms and acronyms**

IAM Identity and Access Management

5 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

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

AUTOSAR\_AP\_SWS\_CommunicationManagement

<https://www.omg.org/spec/DDS-SECURITY/1.1>

AUTOSAR\_AP\_TPS\_ManifestSpecification

<span id="page-5-1"></span>**3.1 Input documents & related standards and norms**

6 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

<span id="page-6-0"></span>**4 AUTOSAR Metamodel to DDS Security mappings**

Integrators should not manually manipulate DDS Security artifacts, but rather update related the AUTOSAR design elements, then re-generate and re-deploy the DDS Se-

**Figure 4.1: Workflow for DDS Security artifact generation and deployment**

Although the following sections describe this process in detail, a brief summary is pre-

1. DDS-specific deployment for Service Interfaces and Service Instances is modelled as prescribed in [\[3\]](#page-5-4), including DDS Security Communication Properties [\(](#page-20-0) [DdsSecureComProps](#page-20-0)) and the cryptographic resources associated to them [\(](#page-17-0)

2. Following the detailed procedures shown in the next sections, a set of intermediate DDS Security-specific artifacts are produced for each Provided or Required DDS Service Instance, portraying modelled instance identity, domain governance

3. During deployment, for each service instance, identity certificates, governance and permission documents are signed using secret key material by the host, and deployed alongside relevant crypto certificates (without the private key part) and

7 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

sented here for clarity and ease of understanding:

policies, participant policies and QoS policies

[CryptoCertificate](#page-17-0))

the QoS profiles library

<span id="page-6-1"></span>**4.1 Configuration workflow**

curity artifacts:

4. In run-time, Adaptive Applications load the instance certificates, governance and permission documents referenced by the QoS profile assigned to each service instance in the QoS Profiles Library. Deployed crypto certificates (holding no secret key material at all, only public keys) are used to verify signatures for both

<span id="page-7-5"></span>**[TR\_DDSS\_00001]**{DRAFT} **Artifacts required by Provided or Required Service Instances** dFor each [DdsServiceInstanceToMachineMapping](#page-21-0) referencing a [DdsSecureComProps](#page-20-0) object, the following artifacts shall be uniquely generated and deployed for access by the host [Process](#page-22-0) during runtime along with the processed

• A unique, CA-signed DDS Security Governance Document, with contents accord-

• A unique, CA-signed DDS Security Permissions Document, with contents accord-

• A QoS profile to be referenced from [DdsProvidedServiceInstance](#page-19-0) or [DdsRequiredServiceInstance](#page-20-1) via [qosProfile](#page-20-2), with Domain Participant QoS properties set according to [\[TR\\_DDSS\\_00002\]](#page-7-2), [\[TR\\_DDSS\\_00003\]](#page-7-3), [\[TR\\_DDSS\\_00004\]](#page-7-4), [\[TR\\_DDSS\\_00005\]](#page-7-0), [\[TR\\_DDSS\\_00006\]](#page-8-2) and

<span id="page-7-2"></span>**[TR\_DDSS\_00002]**{DRAFT} **Identity Certificate Authority** dThe dds.sec.auth. identity\_ca property shall be set to the short name path of the [CryptoCertifi](#page-17-0)[cate](#page-17-0) referenced by the [identityCertificateAuthority](#page-21-1) attribute via [gover](#page-20-3)[nance](#page-20-3), or an URI referencing a [CryptoCertificate](#page-17-0) rendition that's supported by

<span id="page-7-3"></span>**[TR\_DDSS\_00003]**{DRAFT} **Identity Certificate** dThe dds.sec.auth.identity\_certificate property shall be set to the short name path of the [CryptoCer](#page-17-0)[tificate](#page-17-0) referenced by [identity](#page-20-4), or an URI referencing a [CryptoCertificate](#page-17-0) rendition that's supported by the DDS Security implementation (e.g. file://...).c*()*

<span id="page-7-4"></span>**[TR\_DDSS\_00004]**{DRAFT} **Private Key** dThe dds.sec.auth.private\_key property shall be set to the short name path of the [CryptoKeySlot](#page-18-0) referenced, via [CryptoCertificateToCryptoKeySlotMapping](#page-18-1), by the [CryptoCertificate](#page-17-0) defined in the dds.sec.auth.identity\_certificate property, or an URI referencing a [CryptoKeySlot](#page-18-0) rendition that's supported by the DDS Security implemen-

<span id="page-7-0"></span>**[TR\_DDSS\_00005]**{DRAFT} **Permissions Certificate Authority** dThe dds.sec. [a](#page-17-0)uth.permissions\_ca property shall be set to the short name path of the [Cryp-](#page-17-0)

8 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

own and foreign identity, governance and permission documents

<span id="page-7-1"></span>**4.2 Provisioning of DDS Security artifacts**

the DDS Security implementation (e.g. file://...).c*()*

ing to [\[TR\\_DDSS\\_00101\]](#page-8-1)

ing to [\[TR\\_DDSS\\_00201\]](#page-10-2)

[\[TR\\_DDSS\\_00007\]](#page-8-3)

tation (e.g. file://...).c*()*

manifest:

c*()*

[toCertificate](#page-17-0) referenced by the [permissionCertificateAuthority](#page-21-2) attribute via [governance](#page-20-3), or an URI referencing a [CryptoCertificate](#page-17-0) rendition that's sup-

<span id="page-8-2"></span>**[TR\_DDSS\_00006]**{DRAFT} **Governance Document** dThe dds.sec.access.governance property shall be set to the short name path or URI of the CA-signed DDS

<span id="page-8-3"></span>**[TR\_DDSS\_00007]**{DRAFT} **Permissions Document** dThe dds.sec.access.permissions property shall be set to the short name path or URI of the CA-signed DDS

The dual nature (short name paths or URIs) of these properties allows sensitive crypto resources and related documents to be addressed from sources of various kinds, such as filesystems (e.g. file://...) or AUTOSAR CryptoAPI key slot specifiers (e.g.

Security Governance Document created in the context of [\[TR\\_DDSS\\_00001\]](#page-7-5).c*()*

Security Permissions Document created in the context of [\[TR\\_DDSS\\_00001\]](#page-7-5).c*()*

<span id="page-8-0"></span>**4.3 Provisioning of the DDS Security Governance Document**

In DDS Security, all Domain Participants communicating in the same secure domain operate under an authentic set of governance rules described in governance docu-

<span id="page-8-1"></span>**[TR\_DDSS\_00101]**{DRAFT} **Governance Document** dIn the DDS Security Governance Document associated to each Service Instance through [governance](#page-20-3) via [se](#page-21-4)[cureComPropsForDds](#page-21-4) in the context of [\[TR\\_DDSS\\_00001\]](#page-7-5), a domain\_rule element shall be incorporated under the domain\_access\_rules element as follows:

• The allow\_unauthenticated\_participants element is set to the value of

• The enable\_join\_access\_control element is set to the value of [enable-](#page-21-6)

• The discovery\_protection\_kind element is set to the value of [discov-](#page-21-7)

• The liveliness\_protection\_kind element is set to the value of [liveli-](#page-21-8)

• The rtps\_protection\_kind element is set to the value of [rtpsProtec-](#page-21-9)

• One topic\_access\_rules element as described by [\[TR\\_DDSS\\_00102\]](#page-9-1),

9 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

[allowUnauthenticatedParticipants](#page-21-5) (via [governance](#page-20-3))

ported by the DDS Security implementation (e.g. file://...).c*()*

/CryptoCertiticates/Identity).

ments modelled via [DdsSecureGovernance](#page-21-3).

[JoinAccessControl](#page-21-6) (via [governance](#page-20-3))

[eryProtectionKind](#page-21-7) (via [governance](#page-20-3))

[nessProtectionKind](#page-21-8) (via [governance](#page-20-3))

[\[TR\\_DDSS\\_00103\]](#page-9-2) and [\[TR\\_DDSS\\_00104\]](#page-9-0)

[tionKind](#page-21-9) (via [governance](#page-20-3))

c*()*

<span id="page-9-1"></span>**[TR\_DDSS\_00102]**{DRAFT} **Generic topic access rules** dAt least one single "catchall" topic access rule with topic expression ara.com://services/\* shall be added under the topic\_access\_rules element of the domain\_rule element defined by [\[TR\\_DDSS\\_00101\]](#page-8-1). Finer-grained sets of topic access rules (e.g., per Service Interface or Service Interface element) are acceptable as long as they follow rules ex-

<span id="page-9-2"></span>**[TR\_DDSS\_00103]**{DRAFT} **Detailed topic access rules Service Discovery** dOne single topic access rule with topic expression ara.com://services/discovery shall be added under the topic\_access\_rules element of the domain\_rule element defined by [\[TR\\_DDSS\\_00101\]](#page-8-1). Specific access parameters for this topic are

<span id="page-9-0"></span>**[TR\_DDSS\_00104]**{DRAFT} **Detailed topic access rules for Service Interfaces** dFor each [DdsServiceInstanceToMachineMapping](#page-21-0) referencing a [DdsSecure-](#page-20-0)[ComProps](#page-20-0) object, each associated [DdsServiceInterfaceDeployment](#page-22-1) may extend the associated (in the context of [\[TR\\_DDSS\\_00101\]](#page-8-1)) Governance Document

• Add one topic\_rule element for each [DdsEventDeployment](#page-19-1) associated to the DdsServiceInterfaceDeployment, with a set of sub-elements mirroring the TopicAccessRule values referenced by [eventTopicAccessRule](#page-19-2), and a topic\_expression sub-element set to ara.com://services/<Servi-

**–** <ServiceInterface> takes the value of [serviceInterfaceId](#page-22-2)

• Add one topic\_rule element, similar to the aforementioned DdsEventDeployment element, for each DdsFieldDeployment referencing a field with

• Add two topic\_rule elements, each with a set of sub-elements mirroring the TopicAccessRule referenced by [methodTopicsAccessRule](#page-22-4), and topic\_expression sub-elements respectively set to ara.com:// services/<ServiceInterface>/\*/<MethodRequestTopicName> and ara.com://services/<ServiceInterface>/\*/<MethodReplyTopic-

**–** <ServiceInterface> takes the value of [serviceInterfaceId](#page-22-2)

**–** <MethodRequestTopicName> takes the value of [methodRequest-](#page-22-5)

**–** <MethodReplyTopicName> takes the value of [methodReplyTopicName](#page-22-6)

• Add two topic\_rule elements, each with a set of sub-elements mirroring the TopicAccessRule referenced by [fieldTopicsAccessRule](#page-22-7), and topic\_expression sub-elements respectively set to ara.com:// services/<ServiceInterface>/\*/<FieldRequestTopicName> and

10 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

topic\_access\_rules element with topic\_rule elements as follows:

**–** <EventTopicName> takes the value of [topicName](#page-19-3)

ceInterface>/\*/<EventTopicName>, where:

[hasNotifier](#page-22-3) set to True via [field](#page-23-0)

Name>, where:

[TopicName](#page-22-5)

pressed by [\[TR\\_DDSS\\_00103\]](#page-9-2) and [\[TR\\_DDSS\\_00104\]](#page-9-0).c*()*

implementation dependent.c*()*

ara.com://services/<ServiceInterface>/\*/<FieldReplyTopic-

**–** <ServiceInterface> takes the value of [serviceInterfaceId](#page-22-2)

<span id="page-10-1"></span>**4.4 Provisioning of the DDS Security Permissions Document**

In DDS Security, all Domain Participants communicating in the same secure domain operate under an authentic set of ACL-like policies applicable to domains, partitions, topics and topic instances, described in permissions documents modelled via [Com-](#page-17-1)

<span id="page-10-2"></span>**[TR\_DDSS\_00201]**{DRAFT} **Permissions file contents for DDS IAM Remote Subjects** dIn the DDS Security Permissions Document associated to each Service Instance via [secureComPropsForDds](#page-21-4)in the context of [\[TR\\_DDSS\\_00001\]](#page-7-5), a grant element

• A subject\_name element set to the subject name field of the certificate refer-

**–** A publish element with contents for provided and required service instances according to [\[TR\\_DDSS\\_00202\]](#page-10-0) and [\[TR\\_DDSS\\_00204\]](#page-12-0), respec-

**–** A subscribe element with contents for provided and required service instances according to [\[TR\\_DDSS\\_00203\]](#page-12-1) and [\[TR\\_DDSS\\_00205\]](#page-13-0), respec-

<span id="page-10-0"></span>**[TR\_DDSS\_00202]**{DRAFT} **Allow/publish rules for Provided Service Instances** dFor each [DdsServiceInstanceToMachineMapping](#page-21-0) referencing a [DdsSecure-](#page-20-0)[ComProps](#page-20-0) object, each associated [DdsProvidedServiceInstance](#page-19-0) shall extend the associated (in the context of [\[TR\\_DDSS\\_00201\]](#page-10-2)) Permissions Document publish

11 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

**–** A domains element mirroring [domainId](#page-21-10) through [governance](#page-20-3)

shall added under the permissions element, including:

**–** <FieldRequestTopicName> takes the value of [fieldRequestTopic-](#page-22-8)

**–** <FieldReplyTopicName> takes the value of [fieldReplyTopicName](#page-22-9)

Name>, where:

[Name](#page-22-8)

enced by [identity](#page-20-4).

tively

tively

element as follows:

c*()*

• An allow\_rule element, including:

• A default element set to DENY

• Under the partitions element:

c*()*

[Grant](#page-17-1)s.

**–** Add, if it doesn't exist yet, an empty partition element (for updating the

**–** Add an additional partition element with value ara.com:// services/<ServiceInterface>/<ServiceInstance>, where:

∗ ServiceInstance takes the value of [serviceInstanceId](#page-19-4)

**–** Add, if it doesn't exist yet, a topic element with value ara.com://-

**–** Add two topic elements for each [ComEventGrant](#page-16-2) referencing the current [DdsProvidedServiceInstance](#page-19-0) via [serviceInstance](#page-17-2) with values ara.com://services/<ServiceInterface>/<Service-Instance>/<EventTopicName> and ara.com://services/<Servi-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-22-2)

∗ Major and Minor takes the value of [majorVersion](#page-24-0) and [minorVer-](#page-24-1)

∗ EventTopicName takes the value of [topicName](#page-19-3) (through [ser-](#page-16-3)

**–** Add two topic elements, similar to the aforementioned [ComEventGrant](#page-16-2) elements, for each [ComFieldGrant](#page-17-3) referencing a field with [hasNotifier](#page-22-3)

**–** Add four topic elements with values ara.com://services/<ServiceInterface>/<ServiceInstance>/<MethodsTopicName>, ara.com://services/<ServiceInterface>/<Major>.<Minor> /<MethodsTopicName>, ara.com://services/<ServiceInterface>/<ServiceInstance>/<FieldsTopicName>, ara.com:/- /services/<ServiceInterface>/<Major>.<Minor>/<Field-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-22-2)

∗ Major and Minor takes the value of [majorVersion](#page-24-0) and [minorVer-](#page-24-1)

∗ ServiceInstance takes the value of [serviceInstanceId](#page-19-4)

12 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

ceInterface>/<Major>.<Minor>/<EventTopicName> where:

∗ ServiceInstance takes the value of [serviceInstanceId](#page-19-4)

(through [serviceInterfaceDeployment](#page-16-1))

services/discovery (for updating the discovery topic)

(through [serviceInterfaceDeployment](#page-16-1))

[sion](#page-24-1) (via [serviceInterfaceDeployment](#page-16-1))

(through [serviceInterfaceDeployment](#page-16-1))

[sion](#page-24-1) (via [serviceInterfaceDeployment](#page-16-1))

[viceDeployment](#page-16-3))

sTopicName> where:

set to True via [serviceDeployment](#page-17-4)

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-22-2)

discovery topic)

• Under the topics element:

∗ MethodsTopicName takes the value of [methodReplyTopicName](#page-22-6)

∗ FieldsTopicName takes the value of [fieldReplyTopicName](#page-22-9)

(through [serviceInterfaceDeployment](#page-16-1))

(through [serviceInterfaceDeployment](#page-16-1))

ceInterface>/<ServiceInstance>, where:

(through [serviceInterfaceDeployment](#page-16-1))

(through [serviceInterfaceDeployment](#page-16-1))

[sion](#page-24-1) (via [serviceInterfaceDeployment](#page-16-1))

(through [serviceInterfaceDeployment](#page-16-1))

(through [serviceInterfaceDeployment](#page-16-1))

<span id="page-12-0"></span>**[TR\_DDSS\_00204]**{DRAFT} **Allow/publish rules for Required Service Instances** dFor each [DdsServiceInstanceToMachineMapping](#page-21-0) referencing a [DdsSecure-](#page-20-0)[ComProps](#page-20-0) object, each associated [DdsRequiredServiceInstance](#page-20-1) shall extend

13 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

<span id="page-12-1"></span>**[TR\_DDSS\_00203]**{DRAFT} **Allow/subscribe rules for Provided Service Instances** dFor each [DdsServiceInstanceToMachineMapping](#page-21-0) referencing a [DdsSecure-](#page-20-0)[ComProps](#page-20-0) object, each associated [DdsProvidedServiceInstance](#page-19-0) shall extend the associated (in the context of [\[TR\\_DDSS\\_00201\]](#page-10-2)) Permissions Document sub-

**–** Add a partition element with value ara.com://services/<Servi-

∗ ServiceInstance takes the value of [serviceInstanceId](#page-19-4)

**–** Add four topic elements with values ara.com://services/<ServiceInterface>/<ServiceInstance>/<MethodsTopicName>, ara.com://services/<ServiceInterface>/<Major>.<Minor> /<MethodsTopicName>, ara.com://services/<ServiceInterface>/<ServiceInstance>/<FieldsTopicName>, ara.com:/- /services/<ServiceInterface>/<Major>.<Minor>/<Field-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-22-2)

∗ Major and Minor takes the value of [majorVersion](#page-24-0) and [minorVer-](#page-24-1)

∗ MethodsTopicName takes the value of [methodRequestTopicName](#page-22-5)

∗ FieldsTopicName takes the value of [fieldRequestTopicName](#page-22-8)

∗ ServiceInstance takes the value of [serviceInstanceId](#page-19-4)

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-22-2)

c*()*

c*()*

scribe element as follows:

• Under the partitions element:

• Under the topics element:

sTopicName> where:

the associated (in the context of [\[TR\\_DDSS\\_00201\]](#page-10-2)) Permissions Document publish

(through [serviceInterfaceDeployment](#page-16-1))

(through [serviceInterfaceDeployment](#page-16-1))

[sion](#page-24-1) (via [serviceInterfaceDeployment](#page-16-1))

(through [serviceInterfaceDeployment](#page-16-1))

(through [serviceInterfaceDeployment](#page-16-1))

<span id="page-13-0"></span>**[TR\_DDSS\_00205]**{DRAFT} **Allow/subscribe rules for Required Service Instances** dFor each [DdsServiceInstanceToMachineMapping](#page-21-0) referencing a [DdsSecure-](#page-20-0)[ComProps](#page-20-0) object, each associated [DdsRequiredServiceInstance](#page-20-1) shall extend the associated (in the context of [\[TR\\_DDSS\\_00201\]](#page-10-2)) Permissions Document sub-

14 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

**–** Add, if it doesn't exist yet, an empty partition element (for monitoring the

**–** Add an additional partition element with value ara.com:// services/<ServiceInterface>/<ServiceInstance>, where:

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-22-2)

∗ ServiceInstance takes the value of [requiredServiceInstan-](#page-20-5)

**–** Add four topic elements with values ara.com://services/<ServiceInterface>/<ServiceInstance>/<MethodsTopicName>, ara.com://services/<ServiceInterface>/<Major>.<Minor> /<MethodsTopicName>, ara.com://services/<ServiceInterface>/<ServiceInstance>/<FieldsTopicName>, ara.com:/- /services/<ServiceInterface>/<Major>.<Minor>/<Field-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-22-2)

∗ ServiceInstance takes the value of [requiredServiceInstan-](#page-20-5)

∗ Major and Minor takes the value of [majorVersion](#page-24-0) and [minorVer-](#page-24-1)

∗ MethodsTopicName takes the value of [methodRequestTopicName](#page-22-5)

∗ FieldsTopicName takes the value of [fieldRequestTopicName](#page-22-8)

element as follows:

• Under the partitions element:

[ceId](#page-20-5)

• Under the topics element:

sTopicName> where:

[ceId](#page-20-5)

scribe element as follows:

• Under the partitions element:

discovery topic)

c*()*

**–** Add an additional partition element with value ara.com:// services/<ServiceInterface>/<ServiceInstance>, where:

(through [serviceInterfaceDeployment](#page-16-1))

services/discovery (for monitoring the discovery topic)

(through [serviceInterfaceDeployment](#page-16-1))

[sion](#page-24-1) (via [serviceInterfaceDeployment](#page-16-1))

(through [serviceInterfaceDeployment](#page-16-1))

[sion](#page-24-1) (via [serviceInterfaceDeployment](#page-16-1))

15 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

[ceId](#page-20-5)

[ceId](#page-20-5)

[viceDeployment](#page-16-3))

sTopicName> where:

[ceId](#page-20-5)

set to True via [serviceDeployment](#page-17-4)

• Under the topics element:

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-22-2)

∗ ServiceInstance takes the value of [requiredServiceInstan-](#page-20-5)

**–** Add, if it doesn't exist yet, a topic element with value ara.com://-

**–** Add two topic elements for each [ComEventGrant](#page-16-2) referencing the current [DdsRequiredServiceInstance](#page-20-1) via [serviceInstance](#page-17-2) with values ara.com://services/<ServiceInterface>/<Service-Instance>/<EventTopicName> and ara.com://services/<Servi-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-22-2)

∗ ServiceInstance takes the value of [requiredServiceInstan-](#page-20-5)

∗ Major and Minor takes the value of [majorVersion](#page-24-0) and [minorVer-](#page-24-1)

∗ EventTopicName takes the value of [topicName](#page-19-3) (through [ser-](#page-16-3)

**–** Add two topic elements, similar to the aforementioned [ComEventGrant](#page-16-2) elements, for each [ComFieldGrant](#page-17-3) referencing a field with [hasNotifier](#page-22-3)

**–** Add four topic elements with values ara.com://services/<ServiceInterface>/<ServiceInstance>/<MethodsTopicName>, ara.com://services/<ServiceInterface>/<Major>.<Minor> /<MethodsTopicName>, ara.com://services/<ServiceInterface>/<ServiceInstance>/<FieldsTopicName>, ara.com:/- /services/<ServiceInterface>/<Major>.<Minor>/<Field-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-22-2)

∗ ServiceInstance takes the value of [requiredServiceInstan-](#page-20-5)

∗ Major and Minor takes the value of [majorVersion](#page-24-0) and [minorVer-](#page-24-1)

ceInterface>/<Major>.<Minor>/<EventTopicName> where:

∗ MethodsTopicName takes the value of [methodReplyTopicName](#page-22-6)

∗ FieldsTopicName takes the value of [fieldReplyTopicName](#page-22-9)

(through [serviceInterfaceDeployment](#page-16-1))

(through [serviceInterfaceDeployment](#page-16-1))

16 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

c*()*

<span id="page-16-0"></span>**A Mentioned Class Tables**

*Class AdaptivePlatformServiceInstance* (abstract)

an abstract way.

End2EndEvent ProtectionProps

End2EndMethod ProtectionProps

ServiceInterface ElementSecureCom

<span id="page-16-1"></span>ServiceInterface Deployment

Config

*Class* **ComEventGrant**

**Tags:**

*Aggregated by* ARPackage.element

<span id="page-16-3"></span>ServiceEvent Deployment

atp.Status=candidate

atp.recommendedPackage=Grants

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

e2eEvent ProtectionProps

e2eMethod ProtectionProps

secureCom Config

service Deployment

serviceInterface Deployment

meta-classes mentioned in the context of this document.

*Subclasses ProvidedApServiceInstance*, *RequiredApServiceInstance*

*Attribute Type Mult. Kind Note*

For the sake of completeness, this chapter contains a set of class tables representing

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a service instance in

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-16-4"></span>\* aggr This aggregation allows to protect an event or a field

\* aggr This aggregation allows to protect a method or a field

\* aggr Configuration settings to secure the communication of

0..1 ref Reference to a ServiceInterfaceDeployment that identifies

Interface.

Instance.

<span id="page-16-2"></span>**Table A.1: AdaptivePlatformServiceInstance**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::IdentityAccessManagement

*Base ARElement*, *ARObject*, *CollectableElement*, *[ComGrant](#page-17-1)*, *Grant*, *Identifiable*, *MultilanguageReferrable*,

design ComEventGrantDesign 0..1 ref This reference identifies the ComEventGrantDesign that

**Table A.2: ComEventGrant**

17 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

*PackageableElement*, *Referrable*, *UploadableDeploymentElement*, *UploadablePackageElement*

*Note* This meta-class represents the ability to grant access to a ServiceInterface.event.

role serviceInterface

ServiceInterface elements.

notifier that is defined inside of the ServiceInterface that is referenced by the ServiceInstance in the role service

getter or a field setter that is defined inside of the Service Interface that is referenced by the ServiceInstance in the

the ServiceInterface that is represented by the Service

the enclosing ComEventGrant was created from.

the context of an AdaptivePlatformServiceInstance for

0..1 ref This reference identifies the applicable deployment within

**Stereotypes:** atpUriDef **Tags:**atp.Status=candidate

which the grant applies. **Tags:**atp.Status=candidate

the enclosing ComFieldGrant was created from.

the context of an AdaptivePlatformServiceInstance for

**Stereotypes:** atpUriDef **Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

which the grant applies. **Tags:**atp.Status=candidate

access to the ServiceInterface.field.

0..1 ref This reference identifies the applicable deployment within

\* ref This optional reference defines the remoteSubject that is

0..1 ref This reference identifies the applicable AdaptivePlatform ServiceInstance for which the grant applies.

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

allowed to access the defined Object via the Grant.

*Class* **ComFieldGrant**

<span id="page-17-3"></span>**Tags:**

*Aggregated by* ARPackage.element

<span id="page-17-4"></span>[ServiceField](#page-23-1) [Deployment](#page-23-1)

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Class ComGrant* (abstract)

*Aggregated by* ARPackage.element

remoteSubject AbstractIamRemote Subject

serviceInstance [AdaptivePlatform](#page-16-4)

*Class* **CryptoCertificate**

<span id="page-17-2"></span>[ServiceInstance](#page-16-4)

service Deployment atp.Status=candidate

atp.recommendedPackage=Grants

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::IdentityAccessManagement

*Base ARElement*, *ARObject*, *CollectableElement*, *[ComGrant](#page-17-1)*, *Grant*, *Identifiable*, *MultilanguageReferrable*,

design ComFieldGrantDesign 0..1 ref This reference identifies the ComFieldGrantDesign that

role FieldAccessEnum 0..1 attr This attribute provides the ability to further specify the

<span id="page-17-1"></span>**Table A.3: ComFieldGrant**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::IdentityAccessManagement

*Base ARElement*, *ARObject*, *CollectableElement*, *Grant*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *UploadableDeploymentElement*, *UploadablePackageElement*

<span id="page-17-0"></span>**Table A.4: ComGrant**

5

18 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

*Note* This meta-class represents the ability to model a cryptographic certificate.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Aggregated by* CryptoModuleInstantiation.cryptoCertificate

*Attribute Type Mult. Kind Note*

*Note* This meta-class serves as the abstract base class for defining specific ComGrants

*Subclasses* [ComEventGrant,](#page-16-2) [ComFieldGrant,](#page-17-3) ComMethodGrant, ComTriggerGrant

*PackageableElement*, *Referrable*, *UploadableDeploymentElement*, *UploadablePackageElement*

*Note* This meta-class represents the ability to grant access to a ServiceInterface.field.

of the CryptoCertificateSlot by Find() interfaces of the

Slot shall be allocated to enable rollback of a failed Key Slot update campaign (see interface BeginTransaction).

Any means without restriction). The algorithm can be specified partially: family & length, mode, padding. Future Crypto Providers can support some crypto algorithms that are not well known/ standardized today, therefore AUTOSAR doesn't provide a concrete list of crypto algorithms' identifiers and doesn't suppose usage of numerical identifiers. Instead of this a provider supplier should provide string names of supported algorithms in accompanying documentation. The name of a crypto algorithm shall follow the rules defined in the specification

of cryptography for Adaptive Platform.

\* aggr Restriction of allowed usage of a key stored to the slot.

provided and larger then 0. **Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

0..1 aggr Restricts how this keySlot may be used **Tags:**atp.Status=candidate

contains "Undefined" then mSlotCapacity must be

4

isPrivate Boolean 0..1 attr This attribute controls the possibility to access the content

**Table A.5: CryptoCertificate**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment *Note* This meta-class represents the ability to define a mapping between a CryptoKeySlot and a Crypto

cryptoKeySlot [CryptoKeySlot](#page-18-0) 0..2 ref This reference represents the mapped cryptoKeySlot. **Table A.6: CryptoCertificateToCryptoKeySlotMapping**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment *Note* This meta-class represents the ability to define a concrete key to be used for a crypto operation.

<span id="page-18-1"></span>X509 Provider.

<span id="page-18-0"></span>[CryptoCertificate](#page-17-0) 0..1 ref This reference represents the mapped cryptoCertificate.

Boolean 0..1 attr This attribute defines whether a shadow copy of this Key

CryptoObjectTypeEnum 0..1 attr Object type that can be stored in the slot. If this field

cryptoAlgId String 0..1 attr This attribute defines a crypto algorithm restriction (kAlgId

5

19 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

*Class* **CryptoCertificate**

*Class* **CryptoCertificateToCryptoKeySlotMapping**

*Aggregated by* CryptoModuleInstantiation.certificateToKeySlotMapping *Attribute Type Mult. Kind Note*

**Tags:**atp.ManifestKind=MachineManifest *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

CryptoKeySlotAllowed

CryptoKeySlotContent AllowedUsage

Modification

Certificate.

*Base ARObject*

*Class* **CryptoKeySlot**

*Aggregated by* CryptoProvider.keySlot

crypto Certificate

allocateShadow

cryptoObject Type

keySlotAllowed Modification

keySlotContent AllowedUsage

Copy

vendor. One use case is to define this value in case that the cryptoObjectType is undefined and the slot size can not be deduced from cryptoObjectType and cryptoAlgId. "0" means slot size can be deduced from cryptoObject

used by the Application; or whether it is used by Stack Services and managed by a Key Manager Application.

Type and cryptoAlgId.

**Tags:**atp.Status=candidate

0..1 attr This attribute defines whether the keySlot is exclusively

used for the service interface event.

provided by the Service Instance.

provided by the Service Instance.

DomainParticipants associated with an instance of the

0..1 attr Type of resource identification scheme.

Protocol(s) this event is intended to be sent.

4

slotCapacity PositiveInteger 0..1 attr Capacity of the slot in bytes to be reserved by the stack

<span id="page-19-1"></span>**Table A.7: CryptoKeySlot**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment

<span id="page-19-3"></span>topicName String 0..1 attr Name of the DDS Topic associated with the Event.

<span id="page-19-0"></span>**Table A.8: DdsEventDeployment**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a provided service

*Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-16-4)*, *CollectableElement*, *[DdsQosProps](#page-20-6)*, *Dds*

*Instance*, *Referrable*, *UploadableDesignElement*, *UploadablePackageElement*

eventQosProps DdsEventQosProps \* aggr List of configuration properties for the Events that are

**Table A.9: DdsProvidedServiceInstance**

20 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

<span id="page-19-2"></span>DdsTopicAccessRule 0..1 ref DDS Security access rule applicable to the DDS Topics

*ServiceInstanceProps*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *ProvidedApService*

DdsFieldQosProps \* aggr List of configuration properties for Field notifiers that are

PositiveInteger 0..1 attr Identification number that is used by DDS to identify

service.

0..1 attr Discovery protocol.

String \* attr This attribute defines over which Transport Layer

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *ServiceEventDeployment*

*Aggregated by* DdsFieldDeployment.notifier, *ServiceInterfaceDeployment*.eventDeployment

instance in a concrete implementation on top of DDS. **Tags:**atp.recommendedPackage=ServiceInstances

*Class* **CryptoKeySlot**

slotType CryptoKeySlotType Enum

*Class* **DdsEventDeployment**

eventTopic AccessRule

transport Protocol

*Note* DDS configuration settings for an Event.

*Class* **DdsProvidedServiceInstance**

*Aggregated by* ARPackage.element

discoveryType DdsServiceInstance

Enum

fieldNotifierQos Props

serviceInstance

resource IdentifierType

<span id="page-19-4"></span>Id

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

DiscoveryTypeEnum

DdsServiceInstance ResourceIdentifierType

entities associated with the event, method, field, or the

<span id="page-20-6"></span>*Class DdsQosProps* (abstract)

*Class* **DdsRequiredServiceInstance**

*Aggregated by* ARPackage.element

discoveryType DdsServiceInstance

*Class* **DdsSecureComProps**

*Aggregated by* ARPackage.element

blocklisted Version

fieldNotifierQos Props

requiredService InstanceId

*Base ARObject*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* QoS configuration properties for the DDS entities associated with an event, method, or field provided by or requested from a Service Instance using DDS as the underlying network binding.

<span id="page-20-2"></span>qosProfile String 0..1 attr Identifies a group of QoS Policies that apply to the DDS

<span id="page-20-1"></span>**Table A.10: DdsQosProps**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a required service

*Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-16-4)*, *CollectableElement*, *[DdsQosProps](#page-20-6)*, *Dds*

DdsServiceVersion \* aggr Collection of blocklisted versions.

eventQosProps DdsEventQosProps \* aggr List of configuration properties for the Events that are

<span id="page-20-0"></span>**Table A.11: DdsRequiredServiceInstance**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceMapping

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

<span id="page-20-3"></span>governance [DdsSecureGovernance](#page-21-3) 0..1 ref This attribute defines general DDS Security

<span id="page-20-4"></span>identity [CryptoCertificate](#page-17-0) 0..1 ref This attribute defines the cryptographic identity of the

**Table A.12: DdsSecureComProps**

21 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

*Note* Identity and governance information of participants in case of DDS Security. **Tags:**atp.recommendedPackage=SecureComProps

*ServiceInstanceProps*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *RequiredApServiceInstance*, *UploadableDesignElement*, *UploadablePackageElement*

0..1 attr Discovery protocol.

DdsFieldQosProps \* aggr List of configuration properties for Field notifiers that are

<span id="page-20-5"></span>AnyServiceInstanceId 0..1 attr This attribute represents the ability to describe the

*Element*, *Referrable*, *SecureComProps*, *UploadableDesignElement*, *UploadablePackageElement*

subject.

required by the Service Instance.

required by the Service Instance.

communication properties applicable to the DDS domain(s) in which the subject operates.

required service instance ID.

**Tags:**atp.Status=candidate

service instance.

*Subclasses* DdsEventQosProps, DdsFieldQosProps, *DdsServiceInstanceProps*

instance in a concrete implementation on top of DDS. **Tags:**atp.recommendedPackage=ServiceInstances

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

DiscoveryTypeEnum

*Class* **DdsSecureGovernance**

<span id="page-21-3"></span>**Tags:**

*Aggregated by* ARPackage.element

<span id="page-21-7"></span>Enum

allowUnauthenticated Participants

discovery ProtectionKind

enableJoin AccessControl

<span id="page-21-1"></span>identity Certificate Authority

liveliness ProtectionKind

<span id="page-21-2"></span>permission Certificate Authority

<span id="page-21-9"></span>rtpsProtection Kind

secureCom PropsForDds atp.Status=candidate

DdsProtectionKind

DdsProtectionKind

DdsProtectionKind

*Class* **DdsServiceInstanceToMachineMapping**

*PackageElement*

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

<span id="page-21-8"></span>Enum

Enum

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::SecureCommunication *Note* Configuration of DDS Security for all applications joining a specific set of DDS Domains.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-21-10"></span>domainId DdsDomainRange \* aggr Set of domains to be covered by this property set.

<span id="page-21-5"></span>Boolean 0..1 attr Defines whether unauthenticated participants can join this domain.

<span id="page-21-6"></span>Boolean 0..1 attr Defines whether access control is to be enforced upon

[CryptoCertificate](#page-17-0) 0..1 ref Certificate representing the identity certificate authority

[CryptoCertificate](#page-17-0) 0..1 ref Certificate representing the permissions certificate

*Element*, *Referrable*, *ServiceInstanceToMachineMapping*, *UploadableDesignElement*, *Uploadable*

<span id="page-21-4"></span>[DdsSecureComProps](#page-20-0) 0..1 ref Reference to SecureComProps applicable to the service instance.

**Table A.13: DdsSecureGovernance**

**Table A.14: DdsServiceInstanceToMachineMapping**

22 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceMapping *Note* This meta-class allows to map DdsServiceInstances to a CommunicationConnector of a Machine. **Tags:**atp.recommendedPackage=ServiceInstanceToMachineMappings *Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

domainsIds.

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

<span id="page-21-0"></span>to whole DDS RTPS. **Tags:**atp.Status=candidate

0..1 attr Defines the kind of cryptographic transformation to apply in DDS liveliness communication. **Tags:**atp.Status=candidate

0..1 attr Defines the kind of cryptographic transformation to apply

joining this domain. **Tags:**atp.Status=candidate

0..1 attr Defines the kind of cryptographic transformation to apply in DDS discovery communication. **Tags:**atp.Status=candidate

applicable to the domain(s) specified by domainsIds.

authority applicable to the domain(s) specified by

atp.recommendedPackage=DdsSecureGovernances

used for service interface field access methods (Get, Set).

DDS. This Identifier is encoded in the USER\_DATA QoS of the DomainParticipant associated with the Service Instance and its value is propagated by DDS Discovery

Protocol(s) this Method is intended to be sent.

*Class* **DdsServiceInterfaceDeployment**

*Aggregated by* ARPackage.element

<span id="page-22-9"></span>fieldReplyTopic Name

fieldRequest TopicName

fieldTopics AccessRule

methodReply TopicName

methodRequest TopicName

methodTopics AccessRule

serviceInterface

*Class* **Field**

*Class* **Process**

<span id="page-22-2"></span>Id

transport Protocol

*Note* DDS configuration settings for a ServiceInterface.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*,

*Referrable*, *ServiceInterfaceDeployment*, *UploadableDesignElement*, *UploadablePackageElement*

String 0..1 attr Name of the DDS Reply Topic associated with the Field.

<span id="page-22-8"></span>String 0..1 attr Name of the DDS Request Topic associated with the Field.

<span id="page-22-7"></span>DdsTopicAccessRule 0..1 ref DDS Security access rule applicable to the DDS Topics

<span id="page-22-6"></span>String 0..1 attr Name of the DDS Reply Topic associated with the Method.

<span id="page-22-5"></span>String 0..1 attr Name of the DDS Request Topic associated with the Method.

<span id="page-22-4"></span>DdsTopicAccessRule 0..1 ref DDS Security access rule applicable to the DDS Topics

String 0..1 attr Unique Identifier that identifies the ServiceInterface in

String \* attr This attribute defines over which Transport Layer

<span id="page-22-10"></span>**Table A.15: DdsServiceInterfaceDeployment**

*Note* This meta-class represents the ability to define a piece of data that can be accessed with read and/or

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *Identifiable*, *Multilanguage*

hasGetter Boolean 0..1 attr This attribute controls whether read access is foreseen to

<span id="page-22-3"></span>hasNotifier Boolean 0..1 attr This attribute controls whether a notification semantics is

hasSetter Boolean 0..1 attr This attribute controls whether write access is foreseen to

**Table A.16: Field**

5

23 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

write semantics. It is also possible to generate a notification if the value of the data changes.

this field.

this field.

foreseen to this field.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Aggregated by* ApplicationInterface.attribute, *AtpClassifier*.atpFeature, [ServiceInterface](#page-24-2)[.field](#page-24-3)

*Referrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

<span id="page-22-0"></span>**Tags:**atp.recommendedPackage=Processes

*Note* This meta-class provides information required to execute the referenced executable.

messages.

used for service interface methods.

<span id="page-22-1"></span>**Tags:**atp.recommendedPackage=ServiceInterfaceDeployments

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

numberOfRestartAttempts = "1", start a second time

4

*MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDeploymentElement*, *Uploadable*

reference.

String 0..1 attr This attribute specifies which functional cluster the

PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Tags:**

**Stereotypes:** atpUriDef

process is affiliated with.

restarted if the start fails.

preloaded into the memory.

atp.Splitkey=securityEvent atp.Status=candidate

\* aggr Applicable startup configurations.

transport layer.

**Stereotypes:** atpUriDef

0..1 aggr Set of Process States that are defined for the process.

that can be reported by the Process. **Stereotypes:** atpSplitable; atpUriDef

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

design ProcessDesign 0..1 ref This reference represents the identification of the

preMapping Boolean 0..1 attr This attribute describes whether the executable is

securityEvent SecurityEventDefinition \* ref The reference identifies the collection of SecurityEvents

<span id="page-23-1"></span>**Table A.17: Process**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment *Note* This abstract meta-class represents the ability to specify a deployment of a Field to a middleware

<span id="page-23-0"></span>field [Field](#page-22-10) 0..1 ref Reference to a Field that is deployed to a middleware

**Table A.18: ServiceFieldDeployment**

24 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

executable Executable \* ref Reference to executable that is executed in the process.

*Class* **Process**

functionCluster Affiliation

numberOf RestartAttempts

processState Machine

stateDependent StartupConfig

*Aggregated by* ARPackage.element

*PackageElement*

*Attribute Type Mult. Kind Note*

ModeDeclarationGroup

StateDependentStartup

*Class ServiceFieldDeployment* (abstract)

transport layer.

*Aggregated by ServiceInterfaceDeployment*.fieldDeployment *Attribute Type Mult. Kind Note*

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Subclasses* DdsFieldDeployment, SomeipFieldDeployment, UserDefinedFieldDeployment

Prototype

Config

*Class* **ServiceInterface**

*Aggregated by* ARPackage.element

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

**Tags:**atp.recommendedPackage=ServiceInterfaces

<span id="page-24-2"></span>methods, events and fields.

*Attribute Type Mult. Kind Note*

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous collection of

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

event VariableDataPrototype \* aggr This represents the collection of events defined in the

<span id="page-24-3"></span>field [Field](#page-22-10) \* aggr This represents the collection of fields defined in the

method ClientServerOperation \* aggr This represents the collection of methods defined in the

trigger Trigger \* aggr This represents the collection of triggers defined in the

**Table A.19: ServiceInterface**

25 of 25 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

<span id="page-24-0"></span>majorVersion PositiveInteger 0..1 attr Major version of the service contract.

<span id="page-24-1"></span>minorVersion PositiveInteger 0..1 attr Minor version of the service contract.

**Tags:**

Label

**Tags:**

Label

**Tags:**

**Tags:**

Point.shortLabel

xml.sequenceOffset=60

Point.shortLabel

xml.sequenceOffset=50

**Tags:**xml.sequenceOffset=20

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=trigger.shortName, trigger.variation

vh.latestBindingTime=blueprintDerivationTime

context of a ServiceInterface.

xml.sequenceOffset=30

xml.sequenceOffset=40

**Tags:**xml.sequenceOffset=10

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=method.shortName, method.variation

vh.latestBindingTime=blueprintDerivationTime

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=event.shortName, event.variationPoint.short

atp.Splitkey=field.shortName, field.variationPoint.short