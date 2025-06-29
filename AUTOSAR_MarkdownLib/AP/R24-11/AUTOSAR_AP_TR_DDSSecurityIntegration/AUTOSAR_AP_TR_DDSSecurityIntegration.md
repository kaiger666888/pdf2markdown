**Document Title** Integration of DDS Security

**Document Change History**

1 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

• No content changes

• No content changes

• Initial release

• ID format updated, model references

[\[TR\\_DDSS\\_00005\]](#page-8-0), [\[TR\\_DDSS\\_00104\]](#page-9-0), [\[TR\\_DDSS\\_00202\]](#page-11-0), [\[TR\\_DDSS\\_00205\]](#page-14-0))

fixed ([\[TR\\_DDSS\\_00204\]](#page-13-0),

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1027

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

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

[A Mentioned Class Tables](#page-17-0) 18

[B Changed Specification Items](#page-27-0) 28

3 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

[B.1 Release 24-11](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [B.1.1 Added Specification Items in R24-11](#page-27-2) . . . . . . . . . . . . . . . 28 [B.1.2 Changed Specification Items in R24-11](#page-27-3) . . . . . . . . . . . . . 28 [B.1.3 Deleted Specification Items in R24-11](#page-27-4) . . . . . . . . . . . . . . 28

[1.1 Objectives](#page-3-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [1.2 Scope](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4

[2.1 Acronyms and abbreviations](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2 Definition of terms](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

[3.1 Input documents & related standards and norms](#page-5-1) . . . . . . . . . . . . . 6

[4.1 Configuration workflow](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Provisioning of DDS Security artifacts](#page-7-0) . . . . . . . . . . . . . . . . . . . 8 [4.3 Provisioning of the DDS Security Governance Document](#page-8-1) . . . . . . . . . 9 [4.4 Provisioning of the DDS Security Permissions Document](#page-10-0) . . . . . . . . . 11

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

4 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

Security certificate, governance and permission documents as defined by [\[2\]](#page-5-3).

<span id="page-4-0"></span>**2 Definition of terms and acronyms**

IAM Identity and Access Management

5 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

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

AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-5-5"></span>[4] Specification of Execution Management

<span id="page-5-1"></span>**3.1 Input documents & related standards and norms**

6 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

<span id="page-6-0"></span>**4 AUTOSAR Metamodel to DDS Security mappings**

Integrators should not manually manipulate DDS Security artifacts, but rather update related the AUTOSAR design elements, then re-generate and re-deploy the DDS Se-

**Figure 4.1: Workflow for DDS Security artifact generation and deployment**

Although the following sections describe this process in detail, a brief summary is pre-

1. DDS-specific deployment for Service Interfaces and Service Instances is modelled as prescribed in [\[3\]](#page-5-4), including DDS Security Communication Properties [\(](#page-21-0) [DdsSecureComProps](#page-21-0)) and the cryptographic resources associated to them [\(](#page-18-0)

2. Following the detailed procedures shown in the next sections, a set of intermediate DDS Security-specific artifacts are produced for each Provided or Required DDS Service Instance, portraying modelled instance identity, domain governance

3. During deployment, for each service instance, identity certificates, governance and permission documents are signed using secret key material by the host, and deployed alongside relevant crypto certificates (without the private key part) and

7 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

sented here for clarity and ease of understanding:

policies, participant policies and QoS policies

[CryptoCertificate](#page-18-0))

the QoS profiles library

<span id="page-6-1"></span>**4.1 Configuration workflow**

curity artifacts:

4. In run-time, Adaptive Applications load the instance certificates, governance and permission documents referenced by the QoS profile assigned to each service instance in the QoS Profiles Library. Deployed crypto certificates (holding no secret key material at all, only public keys) are used to verify signatures for both

<span id="page-7-3"></span>**[TR\_DDSS\_00001] Artifacts required by Provided or Required Service Instances**

dFor each [DdsServiceInstanceToMachineMapping](#page-23-0) referencing a [DdsSecure-](#page-21-0)[ComProps](#page-21-0) object, the following artifacts shall be uniquely generated and deployed for

• A unique, CA-signed DDS Security Governance Document, with contents accord-

• A unique, CA-signed DDS Security Permissions Document, with contents accord-

• A QoS profile to be referenced from [DdsProvidedServiceInstance](#page-20-0) or [DdsRequiredServiceInstance](#page-21-1) via [qosProfile](#page-21-2), with Domain Participant QoS properties set according to [\[TR\\_DDSS\\_00002\]](#page-7-1), [\[TR\\_DDSS\\_00003\]](#page-7-2), [\[TR\\_DDSS\\_00004\]](#page-8-2), [\[TR\\_DDSS\\_00005\]](#page-8-0), [\[TR\\_DDSS\\_00006\]](#page-8-3) and

dThe dds.sec.auth.identity\_ca property shall be set to the short name path of the [CryptoCertificate](#page-18-0) referenced by the [identityCertificateAuthority](#page-22-0) attribute via [governance](#page-22-1), or an URI referencing a [CryptoCertificate](#page-18-0) rendition

dThe dds.sec.auth.identity\_certificate property shall be set to the short name path of the [CryptoCertificate](#page-18-0) referenced by [identity](#page-22-2), or an URI referencing a [CryptoCertificate](#page-18-0) rendition that's supported by the DDS Security imple-

8 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

that's supported by the DDS Security implementation (e.g. file://...).c

access by the host [Process](#page-24-0) during runtime along with the processed manifest:

own and foreign identity, governance and permission documents

<span id="page-7-0"></span>**4.2 Provisioning of DDS Security artifacts**

*Status:* DRAFT

ing to [\[TR\\_DDSS\\_00101\]](#page-9-1)

ing to [\[TR\\_DDSS\\_00201\]](#page-11-1)

<span id="page-7-1"></span>**[TR\_DDSS\_00002] Identity Certificate Authority**

<span id="page-7-2"></span>**[TR\_DDSS\_00003] Identity Certificate**

mentation (e.g. file://...).c

[\[TR\\_DDSS\\_00007\]](#page-8-4)

*Status:* DRAFT

*Status:* DRAFT

c

<span id="page-8-2"></span>**[TR\_DDSS\_00004] Private Key**

<span id="page-8-0"></span>**[TR\_DDSS\_00005] Permissions Certificate Authority**

<span id="page-8-3"></span>**[TR\_DDSS\_00006] Governance Document**

<span id="page-8-4"></span>**[TR\_DDSS\_00007] Permissions Document**

/CryptoCertiticates/Identity).

ments modelled via [DdsSecureGovernance](#page-22-4).

dThe dds.sec.auth.private\_key property shall be set to the short name path of the [CryptoKeySlot](#page-19-0) referenced, via [CryptoCertificate-](#page-19-1)[ToCryptoKeySlotMapping](#page-19-1), by the [CryptoCertificate](#page-18-0) defined in the dds.sec.auth.identity\_certificate property, or an URI referencing a [CryptoKeySlot](#page-19-0) rendition that's supported by the DDS Security implementation (e.g.

dThe dds.sec.auth.permissions\_ca property shall be set to the short name path of the [CryptoCertificate](#page-18-0) referenced by the [permissionCertificateAuthor](#page-22-3)[ity](#page-22-3) attribute via [governance](#page-22-1), or an URI referencing a [CryptoCertificate](#page-18-0) rendi-

dThe dds.sec.access.governance property shall be set to the short name path or URI of the CA-signed DDS Security Governance Document created in the context

dThe dds.sec.access.permissions property shall be set to the short name path or URI of the CA-signed DDS Security Permissions Document created in the context

The dual nature (short name paths or URIs) of these properties allows sensitive crypto resources and related documents to be addressed from sources of various kinds, such as filesystems (e.g. file://...) or AUTOSAR CryptoAPI key slot specifiers (e.g.

<span id="page-8-1"></span>**4.3 Provisioning of the DDS Security Governance Document**

In DDS Security, all Domain Participants communicating in the same secure domain operate under an authentic set of governance rules described in governance docu-

9 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

tion that's supported by the DDS Security implementation (e.g. file://...).c

*Status:* DRAFT

file://...).c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

of [\[TR\\_DDSS\\_00001\]](#page-7-3).c

of [\[TR\\_DDSS\\_00001\]](#page-7-3).c

<span id="page-9-1"></span>**[TR\_DDSS\_00101] Governance Document**

main\_access\_rules element as follows:

[tionKind](#page-22-9) (via [governance](#page-22-1))

[JoinAccessControl](#page-22-6) (via [governance](#page-22-1))

[eryProtectionKind](#page-22-7) (via [governance](#page-22-1))

[nessProtectionKind](#page-22-8) (via [governance](#page-22-1))

[\[TR\\_DDSS\\_00103\]](#page-9-3) and [\[TR\\_DDSS\\_00104\]](#page-9-0)

<span id="page-9-2"></span>**[TR\_DDSS\_00102] Generic topic access rules**

dIn the DDS Security Governance Document associated to each Service Instance through [governance](#page-22-1) via [secureComPropsForDds](#page-23-1) in the context of [\[TR\\_DDSS\\_00001\]](#page-7-3), a domain\_rule element shall be incorporated under the do-

• The allow\_unauthenticated\_participants element is set to the value of

• The enable\_join\_access\_control element is set to the value of [enable-](#page-22-6)

• The discovery\_protection\_kind element is set to the value of [discov-](#page-22-7)

• The liveliness\_protection\_kind element is set to the value of [liveli-](#page-22-8)

• The rtps\_protection\_kind element is set to the value of [rtpsProtec-](#page-22-9)

• One topic\_access\_rules element as described by [\[TR\\_DDSS\\_00102\]](#page-9-2),

dAt least one single "catch-all" topic access rule with topic expression ara.com: //services/\* shall be added under the topic\_access\_rules element of the domain\_rule element defined by [\[TR\\_DDSS\\_00101\]](#page-9-1). Finer-grained sets of topic access rules (e.g., per Service Interface or Service Interface element) are acceptable as long as they follow rules expressed by [\[TR\\_DDSS\\_00103\]](#page-9-3) and [\[TR\\_DDSS\\_00104\]](#page-9-0).c

dOne single topic access rule with topic expression ara.com://services/discovery shall be added under the topic\_access\_rules element of the domain\_rule element defined by [\[TR\\_DDSS\\_00101\]](#page-9-1). Specific access parameters for this topic are

dFor each [DdsServiceInstanceToMachineMapping](#page-23-0) referencing a [DdsSecure-](#page-21-0)[ComProps](#page-21-0) object, each associated [DdsServiceInterfaceDeployment](#page-23-2) may ex-

10 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

<span id="page-9-3"></span>**[TR\_DDSS\_00103] Detailed topic access rules Service Discovery**

<span id="page-9-0"></span>**[TR\_DDSS\_00104] Detailed topic access rules for Service Interfaces**

[allowUnauthenticatedParticipants](#page-22-5) (via [governance](#page-22-1))

*Status:* DRAFT

c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

implementation dependent.c

tend the associated (in the context of [\[TR\\_DDSS\\_00101\]](#page-9-1)) Governance Document

• Add one topic\_rule element for each [DdsEventDeployment](#page-20-1) associated to the DdsServiceInterfaceDeployment, with a set of sub-elements mirroring the TopicAccessRule values referenced by [eventTopicAccessRule](#page-20-2), and a topic\_expression sub-element set to ara.com://services/<Servi-

**–** <ServiceInterface> takes the value of [serviceInterfaceId](#page-23-3)

• Add one topic\_rule element, similar to the aforementioned DdsEventDeployment element, for each DdsFieldDeployment referencing a field with

• Add two topic\_rule elements, each with a set of sub-elements mirroring the TopicAccessRule referenced by [methodTopicsAccessRule](#page-23-4), and topic\_expression sub-elements respectively set to ara.com://services/<ServiceInterface>/\*/<MethodRequestTopicName> and ara.com://services/<ServiceInterface>/\*/<MethodReplyTopic-

**–** <ServiceInterface> takes the value of [serviceInterfaceId](#page-23-3)

**–** <MethodRequestTopicName> takes the value of [methodRequest-](#page-23-5)

**–** <MethodReplyTopicName> takes the value of [methodReplyTopicName](#page-23-6)

• Add two topic\_rule elements, each with a set of sub-elements mirroring the TopicAccessRule referenced by [fieldTopicsAccessRule](#page-23-7), and topic\_expression sub-elements respectively set to ara.com://services/ <ServiceInterface>/\*/<FieldRequestTopicName> and ara.com: //services/<ServiceInterface>/\*/<FieldReplyTopicName>, where:

**–** <ServiceInterface> takes the value of [serviceInterfaceId](#page-23-3)

<span id="page-10-0"></span>**4.4 Provisioning of the DDS Security Permissions Document**

In DDS Security, all Domain Participants communicating in the same secure domain operate under an authentic set of ACL-like policies applicable to domains, partitions,

11 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

**–** <FieldRequestTopicName> takes the value of [fieldRequestTopic-](#page-23-8)

**–** <FieldReplyTopicName> takes the value of [fieldReplyTopicName](#page-23-9)

topic\_access\_rules element with topic\_rule elements as follows:

**–** <EventTopicName> takes the value of [topicName](#page-20-3)

ceInterface>/\*/<EventTopicName>, where:

[hasNotifier](#page-24-1) set to True via [field](#page-25-0)

Name>, where:

[Name](#page-23-8)

c

[TopicName](#page-23-5)

topics and topic instances, described in permissions documents modelled via [Com-](#page-18-1)

dIn the DDS Security Permissions Document associated to each Service Instance via [secureComPropsForDds](#page-23-1)in the context of [\[TR\\_DDSS\\_00001\]](#page-7-3), a grant element shall

**–** A domains element mirroring [domainId](#page-22-10) through [governance](#page-22-1)

<span id="page-11-0"></span>**[TR\_DDSS\_00202] Allow/publish rules for Provided Service Instances**

<ServiceInterface>/<ServiceInstance>, where:

(through [serviceInterfaceDeployment](#page-17-1))

dFor each [DdsServiceInstanceToMachineMapping](#page-23-0) referencing a [DdsSecure-](#page-21-0)[ComProps](#page-21-0) object, each associated [DdsProvidedServiceInstance](#page-20-0) shall extend the associated (in the context of [\[TR\\_DDSS\\_00201\]](#page-11-1)) Permissions Document publish

**–** Add, if it doesn't exist yet, an empty partition element (for updating the

**–** Add an additional partition element with value ara.com://services/

∗ ServiceInstance takes the value of [serviceInstanceId](#page-21-3)

12 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-23-3)

• A subject\_name element set to the subject name field of the certificate refer-

**–** A publish element with contents for provided and required service instances according to [\[TR\\_DDSS\\_00202\]](#page-11-0) and [\[TR\\_DDSS\\_00204\]](#page-13-0), respec-

**–** A subscribe element with contents for provided and required service instances according to [\[TR\\_DDSS\\_00203\]](#page-13-1) and [\[TR\\_DDSS\\_00205\]](#page-14-0), respec-

<span id="page-11-1"></span>**[TR\_DDSS\_00201] Permissions file contents for DDS IAM Remote Subjects**

added under the permissions element, including:

• An allow\_rule element, including:

• A default element set to DENY

• Under the partitions element:

discovery topic)

• Under the topics element:

[Grant](#page-18-1)s.

*Status:* DRAFT

enced by [identity](#page-22-2).

tively

tively

*Status:* DRAFT

element as follows:

c

**–** Add, if it doesn't exist yet, a topic element with value ara.com://ser-

**–** Add two topic elements for each [ComEventGrant](#page-17-2) referencing the current [DdsProvidedServiceInstance](#page-20-0) via [serviceInstance](#page-18-2) with values ara.com://services/<ServiceInterface>/<Service-Instance>/<EventTopicName> and ara.com://services/<Servi-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-23-3)

∗ Major and Minor takes the value of [majorVersion](#page-25-1) and [minorVer-](#page-25-2)

∗ EventTopicName takes the value of [topicName](#page-20-3) (through [ser-](#page-17-3)

**–** Add two topic elements, similar to the aforementioned [ComEventGrant](#page-17-2) elements, for each [ComFieldGrant](#page-18-3) referencing a field with [hasNotifier](#page-24-1)

**–** Add four topic elements with values ara.com://services/<ServiceInterface>/<ServiceInstance>/<MethodsTopicName>, ara.com://services/<ServiceInterface>/<Major>.<Minor>/ <MethodsTopicName>, ara.com://services/<ServiceInterface>/<ServiceInstance>/<FieldsTopicName>, ara.com: //services/<ServiceInterface>/<Major>.<Minor>/<Field-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-23-3)

∗ Major and Minor takes the value of [majorVersion](#page-25-1) and [minorVer-](#page-25-2)

∗ MethodsTopicName takes the value of [methodReplyTopicName](#page-23-6)

∗ FieldsTopicName takes the value of [fieldReplyTopicName](#page-23-9)

∗ ServiceInstance takes the value of [serviceInstanceId](#page-21-3)

ceInterface>/<Major>.<Minor>/<EventTopicName> where:

∗ ServiceInstance takes the value of [serviceInstanceId](#page-21-3)

vices/discovery (for updating the discovery topic)

(through [serviceInterfaceDeployment](#page-17-1))

[sion](#page-25-2) (via [serviceInterfaceDeployment](#page-17-1))

(through [serviceInterfaceDeployment](#page-17-1))

[sion](#page-25-2) (via [serviceInterfaceDeployment](#page-17-1))

(through [serviceInterfaceDeployment](#page-17-1))

(through [serviceInterfaceDeployment](#page-17-1))

13 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

[viceDeployment](#page-17-3))

sTopicName> where:

c

set to True via [serviceDeployment](#page-18-4)

<span id="page-13-1"></span>**[TR\_DDSS\_00203] Allow/subscribe rules for Provided Service Instances**

ceInterface>/<ServiceInstance>, where:

(through [serviceInterfaceDeployment](#page-17-1))

(through [serviceInterfaceDeployment](#page-17-1))

[sion](#page-25-2) (via [serviceInterfaceDeployment](#page-17-1))

(through [serviceInterfaceDeployment](#page-17-1))

(through [serviceInterfaceDeployment](#page-17-1))

<span id="page-13-0"></span>**[TR\_DDSS\_00204] Allow/publish rules for Required Service Instances**

dFor each [DdsServiceInstanceToMachineMapping](#page-23-0) referencing a [DdsSecure-](#page-21-0)[ComProps](#page-21-0) object, each associated [DdsRequiredServiceInstance](#page-21-1) shall extend the associated (in the context of [\[TR\\_DDSS\\_00201\]](#page-11-1)) Permissions Document publish

14 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

dFor each [DdsServiceInstanceToMachineMapping](#page-23-0) referencing a [DdsSecure-](#page-21-0)[ComProps](#page-21-0) object, each associated [DdsProvidedServiceInstance](#page-20-0) shall extend the associated (in the context of [\[TR\\_DDSS\\_00201\]](#page-11-1)) Permissions Document sub-

**–** Add a partition element with value ara.com://services/<Servi-

∗ ServiceInstance takes the value of [serviceInstanceId](#page-21-3)

**–** Add four topic elements with values ara.com://services/<ServiceInterface>/<ServiceInstance>/<MethodsTopicName>, ara.com://services/<ServiceInterface>/<Major>.<Minor>/ <MethodsTopicName>, ara.com://services/<ServiceInterface>/<ServiceInstance>/<FieldsTopicName>, ara.com: //services/<ServiceInterface>/<Major>.<Minor>/<Field-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-23-3)

∗ Major and Minor takes the value of [majorVersion](#page-25-1) and [minorVer-](#page-25-2)

∗ MethodsTopicName takes the value of [methodRequestTopicName](#page-23-5)

∗ FieldsTopicName takes the value of [fieldRequestTopicName](#page-23-8)

∗ ServiceInstance takes the value of [serviceInstanceId](#page-21-3)

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-23-3)

*Status:* DRAFT

c

*Status:* DRAFT

element as follows:

• Under the partitions element:

scribe element as follows:

• Under the partitions element:

• Under the topics element:

sTopicName> where:

**–** Add an additional partition element with value ara.com://services/

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-23-3)

∗ ServiceInstance takes the value of [requiredServiceInstan-](#page-21-4)

**–** Add four topic elements with values ara.com://services/<ServiceInterface>/<ServiceInstance>/<MethodsTopicName>, ara.com://services/<ServiceInterface>/<Major>.<Minor>/ <MethodsTopicName>, ara.com://services/<ServiceInterface>/<ServiceInstance>/<FieldsTopicName>, ara.com: //services/<ServiceInterface>/<Major>.<Minor>/<Field-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-23-3)

∗ ServiceInstance takes the value of [requiredServiceInstan-](#page-21-4)

∗ Major and Minor takes the value of [majorVersion](#page-25-1) and [minorVer-](#page-25-2)

∗ MethodsTopicName takes the value of [methodRequestTopicName](#page-23-5)

∗ FieldsTopicName takes the value of [fieldRequestTopicName](#page-23-8)

<ServiceInterface>/<ServiceInstance>, where:

(through [serviceInterfaceDeployment](#page-17-1))

(through [serviceInterfaceDeployment](#page-17-1))

[sion](#page-25-2) (via [serviceInterfaceDeployment](#page-17-1))

(through [serviceInterfaceDeployment](#page-17-1))

(through [serviceInterfaceDeployment](#page-17-1))

<span id="page-14-0"></span>**[TR\_DDSS\_00205] Allow/subscribe rules for Required Service Instances**

<ServiceInterface>/<ServiceInstance>, where:

15 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

dFor each [DdsServiceInstanceToMachineMapping](#page-23-0) referencing a [DdsSecure-](#page-21-0)[ComProps](#page-21-0) object, each associated [DdsRequiredServiceInstance](#page-21-1) shall extend the associated (in the context of [\[TR\\_DDSS\\_00201\]](#page-11-1)) Permissions Document sub-

**–** Add, if it doesn't exist yet, an empty partition element (for monitoring the

**–** Add an additional partition element with value ara.com://services/

[ceId](#page-21-4)

• Under the topics element:

sTopicName> where:

[ceId](#page-21-4)

c

*Status:* DRAFT

scribe element as follows:

• Under the partitions element:

discovery topic)

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-23-3)

∗ ServiceInstance takes the value of [requiredServiceInstan-](#page-21-4)

**–** Add, if it doesn't exist yet, a topic element with value ara.com://ser-

**–** Add two topic elements for each [ComEventGrant](#page-17-2) referencing the current [DdsRequiredServiceInstance](#page-21-1) via [serviceInstance](#page-18-2) with values ara.com://services/<ServiceInterface>/<Service-Instance>/<EventTopicName> and ara.com://services/<Servi-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-23-3)

∗ ServiceInstance takes the value of [requiredServiceInstan-](#page-21-4)

∗ Major and Minor takes the value of [majorVersion](#page-25-1) and [minorVer-](#page-25-2)

∗ EventTopicName takes the value of [topicName](#page-20-3) (through [ser-](#page-17-3)

**–** Add two topic elements, similar to the aforementioned [ComEventGrant](#page-17-2) elements, for each [ComFieldGrant](#page-18-3) referencing a field with [hasNotifier](#page-24-1)

**–** Add four topic elements with values ara.com://services/<ServiceInterface>/<ServiceInstance>/<MethodsTopicName>, ara.com://services/<ServiceInterface>/<Major>.<Minor>/ <MethodsTopicName>, ara.com://services/<ServiceInterface>/<ServiceInstance>/<FieldsTopicName>, ara.com: //services/<ServiceInterface>/<Major>.<Minor>/<Field-

∗ ServiceInterface takes the value of [serviceInterfaceId](#page-23-3)

∗ ServiceInstance takes the value of [requiredServiceInstan-](#page-21-4)

∗ Major and Minor takes the value of [majorVersion](#page-25-1) and [minorVer-](#page-25-2)

∗ MethodsTopicName takes the value of [methodReplyTopicName](#page-23-6)

ceInterface>/<Major>.<Minor>/<EventTopicName> where:

(through [serviceInterfaceDeployment](#page-17-1))

vices/discovery (for monitoring the discovery topic)

(through [serviceInterfaceDeployment](#page-17-1))

[sion](#page-25-2) (via [serviceInterfaceDeployment](#page-17-1))

(through [serviceInterfaceDeployment](#page-17-1))

[sion](#page-25-2) (via [serviceInterfaceDeployment](#page-17-1))

(through [serviceInterfaceDeployment](#page-17-1))

16 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

[ceId](#page-21-4)

[ceId](#page-21-4)

[viceDeployment](#page-17-3))

sTopicName> where:

[ceId](#page-21-4)

set to True via [serviceDeployment](#page-18-4)

• Under the topics element:

∗ FieldsTopicName takes the value of [fieldReplyTopicName](#page-23-9)

(through [serviceInterfaceDeployment](#page-17-1))

17 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

c

<span id="page-17-0"></span>**A Mentioned Class Tables**

*Class AdaptivePlatformServiceInstance* (abstract)

an abstract way.

End2EndEvent ProtectionProps

End2EndMethod ProtectionProps

ServiceInterface ElementSecureCom

<span id="page-17-1"></span>ServiceInterface Deployment

Config

*Class* **ComEventGrant**

**Tags:**

*Aggregated by* ARPackage.element

<span id="page-17-3"></span>ServiceEvent Deployment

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

<span id="page-17-4"></span>\* aggr This aggregation allows to protect an event or a field

\* aggr This aggregation allows to protect a method or a field

\* aggr Configuration settings to secure the communication of

0..1 ref Reference to a ServiceInterfaceDeployment that identifies

Interface.

Instance.

<span id="page-17-2"></span>**Table A.1: AdaptivePlatformServiceInstance**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::IdentityAccessManagement

*Base ARElement*, *ARObject*, *CollectableElement*, *[ComGrant](#page-18-1)*, *Grant*, *Identifiable*, *MultilanguageReferrable*,

design ComEventGrantDesign 0..1 ref This reference identifies the ComEventGrantDesign that

**Table A.2: ComEventGrant**

18 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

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

**Stereotypes:** atpUriDef **Tags:** atp.Status=candidate

which the grant applies. **Tags:** atp.Status=candidate

the enclosing ComFieldGrant was created from.

the context of an AdaptivePlatformServiceInstance for

**Stereotypes:** atpUriDef **Tags:** atp.Status=candidate

which the grant applies. **Tags:** atp.Status=candidate

access to the ServiceInterface.field. **Tags:** atp.Status=candidate

0..1 ref This reference identifies the applicable deployment within

\* ref This optional reference defines the remoteSubject that is

0..1 ref This reference identifies the applicable AdaptivePlatform ServiceInstance for which the grant applies.

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

allowed to access the defined Object via the Grant.

*Class* **ComFieldGrant**

<span id="page-18-3"></span>**Tags:**

*Aggregated by* ARPackage.element

<span id="page-18-4"></span>[ServiceField](#page-24-2) [Deployment](#page-24-2)

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Class ComGrant* (abstract)

*Aggregated by* ARPackage.element

remoteSubject AbstractIamRemote Subject

serviceInstance [AdaptivePlatform](#page-17-4)

*Class* **CryptoCertificate**

<span id="page-18-2"></span>[ServiceInstance](#page-17-4)

service Deployment atp.Status=candidate

atp.recommendedPackage=Grants

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::IdentityAccessManagement

*Base ARElement*, *ARObject*, *CollectableElement*, *[ComGrant](#page-18-1)*, *Grant*, *Identifiable*, *MultilanguageReferrable*,

design ComFieldGrantDesign 0..1 ref This reference identifies the ComFieldGrantDesign that

role FieldAccessEnum 0..1 attr This attribute provides the ability to further specify the

<span id="page-18-1"></span>**Table A.3: ComFieldGrant**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::IdentityAccessManagement

*Base ARElement*, *ARObject*, *CollectableElement*, *Grant*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *UploadableDeploymentElement*, *UploadablePackageElement*

<span id="page-18-0"></span>**Table A.4: ComGrant**

5

19 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

*Note* This meta-class represents the ability to model a cryptographic certificate.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Aggregated by* CryptoModuleInstantiation.cryptoCertificate

*Attribute Type Mult. Kind Note*

*Note* This meta-class serves as the abstract base class for defining specific ComGrants

*Subclasses* [ComEventGrant,](#page-17-2) [ComFieldGrant,](#page-18-3) ComMethodGrant, ComTriggerGrant

*PackageableElement*, *Referrable*, *UploadableDeploymentElement*, *UploadablePackageElement*

*Note* This meta-class represents the ability to grant access to a ServiceInterface.field.

of the CryptoCertificateSlot by Find() interfaces of the

Slot shall be allocated to enable rollback of a failed Key Slot update campaign (see interface BeginTransaction).

Any means without restriction). The algorithm can be specified partially: family & length, mode, padding. Future Crypto Providers can support some crypto algorithms that are not well known/ standardized today, therefore AUTOSAR doesn't provide a concrete list of crypto algorithms' identifiers and doesn't suppose usage of numerical identifiers. Instead of this a provider supplier should provide string names of supported algorithms in accompanying documentation. The name of a crypto algorithm shall follow the rules defined in the specification

of cryptography for Adaptive Platform.

provided and larger then 0. **Tags:** atp.Status=candidate

0..1 aggr Restricts how this keySlot may be used **Tags:** atp.Status=candidate

which the referencing CryptoKeySlot was derived.

contains "Undefined" then mSlotCapacity must be

4

isPrivate Boolean 0..1 attr This attribute controls the possibility to access the content

**Table A.5: CryptoCertificate**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment *Note* This meta-class represents the ability to define a mapping between a CryptoKeySlot and a Crypto

cryptoKeySlot [CryptoKeySlot](#page-19-0) 0..2 ref This reference represents the mapped cryptoKeySlot. **Table A.6: CryptoCertificateToCryptoKeySlotMapping**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment *Note* This meta-class represents the ability to define a concrete key to be used for a crypto operation.

<span id="page-19-1"></span>X509 Provider.

<span id="page-19-0"></span>[CryptoCertificate](#page-18-0) 0..1 ref This reference represents the mapped cryptoCertificate.

Boolean 0..1 attr This attribute defines whether a shadow copy of this Key

CryptoKeySlotDesign 0..1 ref This reference identifies the CryptoKeySlotDesign from

CryptoObjectTypeEnum 0..1 attr Object type that can be stored in the slot. If this field

5

20 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

cryptoAlgId String 0..1 attr This attribute defines a crypto algorithm restriction (kAlgId

*Class* **CryptoCertificate**

*Class* **CryptoCertificateToCryptoKeySlotMapping**

*Aggregated by* CryptoModuleInstantiation.certificateToKeySlotMapping *Attribute Type Mult. Kind Note*

**Tags:** atp.ManifestKind=MachineManifest *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

CryptoKeySlotAllowed

Modification

Certificate.

*Base ARObject*

*Class* **CryptoKeySlot**

*Aggregated by* CryptoProvider.keySlot

crypto Certificate

allocateShadow

cryptoKeySlot Design

cryptoObject Type

keySlotAllowed Modification

Copy

\* aggr Restriction of allowed usage of a key stored to the slot.

0..1 attr This attribute defines whether the keySlot is exclusively

used for the service interface event.

provided by the Service Instance.

provided by the Service Instance.

0..1 attr Type of resource identification scheme.

Protocol(s) this event is intended to be sent.

vendor. One use case is to define this value in case that the cryptoObjectType is undefined and the slot size can not be deduced from cryptoObjectType and cryptoAlgId. "0" means slot size can be deduced from cryptoObject

used by the Application; or whether it is used by Stack Services and managed by a Key Manager Application.

**Tags:** atp.Status=candidate

Type and cryptoAlgId.

**Tags:** atp.Status=candidate

4

slotCapacity PositiveInteger 0..1 attr Capacity of the slot in bytes to be reserved by the stack

<span id="page-20-1"></span>**Table A.7: CryptoKeySlot**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment

<span id="page-20-3"></span>topicName String 0..1 attr Name of the DDS Topic associated with the Event.

<span id="page-20-0"></span>**Table A.8: DdsEventDeployment**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a provided service

*Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-17-4)*, *CollectableElement*, *[DdsQosProps](#page-21-5)*, *Dds*

*Instance*, *Referrable*, *UploadableDesignElement*, *UploadablePackageElement*

eventQosProps DdsEventQosProps \* aggr List of configuration properties for the Events that are

5

21 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

<span id="page-20-2"></span>DdsTopicAccessRule 0..1 ref DDS Security access rule applicable to the DDS Topics

*ServiceInstanceProps*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *ProvidedApService*

DdsFieldQosProps \* aggr List of configuration properties for Field notifiers that are

0..1 attr Discovery protocol.

String \* attr This attribute defines over which Transport Layer

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*, *ServiceEventDeployment*

*Aggregated by* DdsFieldDeployment.notifier, *ServiceInterfaceDeployment*.eventDeployment

instance in a concrete implementation on top of DDS. **Tags:** atp.recommendedPackage=ServiceInstances

*Class* **CryptoKeySlot**

slotType CryptoKeySlotType Enum

*Class* **DdsEventDeployment**

*Note* DDS configuration settings for an Event.

*Class* **DdsProvidedServiceInstance**

*Aggregated by* ARPackage.element

discoveryType DdsServiceInstance

Enum

fieldNotifierQos Props

resource IdentifierType

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

DiscoveryTypeEnum

DdsServiceInstance ResourceIdentifierType

CryptoKeySlotContent AllowedUsage

keySlotContent AllowedUsage

eventTopic AccessRule

transport Protocol

DomainParticipants associated with an instance of the

entities associated with the event, method, field, or the

4

<span id="page-21-5"></span>**Table A.9: DdsProvidedServiceInstance**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* QoS configuration properties for the DDS entities associated with an event, method, or field provided by or requested from a Service Instance using DDS as the underlying network binding.

<span id="page-21-2"></span>qosProfile String 0..1 attr Identifies a group of QoS Policies that apply to the DDS

<span id="page-21-1"></span>**Table A.10: DdsQosProps**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a required service

*Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-17-4)*, *CollectableElement*, *[DdsQosProps](#page-21-5)*, *Dds*

DdsServiceVersion \* aggr Collection of blocklisted versions.

eventQosProps DdsEventQosProps \* aggr List of configuration properties for the Events that are

<span id="page-21-0"></span>**Table A.11: DdsRequiredServiceInstance**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceMapping

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

5

22 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

*Note* Identity and governance information of participants in case of DDS Security. **Tags:** atp.recommendedPackage=SecureComProps

*ServiceInstanceProps*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *RequiredApServiceInstance*, *UploadableDesignElement*, *UploadablePackageElement*

0..1 attr Discovery protocol.

DdsFieldQosProps \* aggr List of configuration properties for Field notifiers that are

<span id="page-21-4"></span>AnyServiceInstanceId 0..1 attr This attribute represents the ability to describe the

*Element*, *Referrable*, *SecureComProps*, *UploadableDesignElement*, *UploadablePackageElement*

required by the Service Instance.

required by the Service Instance.

required service instance ID.

*Subclasses* DdsEventQosProps, DdsFieldQosProps, *DdsServiceInstanceProps*

instance in a concrete implementation on top of DDS. **Tags:** atp.recommendedPackage=ServiceInstances

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

DiscoveryTypeEnum

PositiveInteger 0..1 attr Identification number that is used by DDS to identify

service.

service instance.

*Class* **DdsProvidedServiceInstance**

*Class DdsQosProps* (abstract)

*Class* **DdsRequiredServiceInstance**

*Aggregated by* ARPackage.element

discoveryType DdsServiceInstance

*Class* **DdsSecureComProps**

*Aggregated by* ARPackage.element

blocklisted Version

fieldNotifierQos Props

requiredService InstanceId

*Base ARObject*

serviceInstance

<span id="page-21-3"></span>Id

communication properties applicable to the DDS domain(s) in which the subject operates.

**Tags:** atp.Status=candidate

subject.

<span id="page-22-5"></span>Boolean 0..1 attr Defines whether unauthenticated participants can join this domain.

<span id="page-22-6"></span>Boolean 0..1 attr Defines whether access control is to be enforced upon

[CryptoCertificate](#page-18-0) 0..1 ref Certificate representing the identity certificate authority

[CryptoCertificate](#page-18-0) 0..1 ref Certificate representing the permissions certificate

**Table A.13: DdsSecureGovernance**

23 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

domainsIds.

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

to whole DDS RTPS. **Tags:** atp.Status=candidate

0..1 attr Defines the kind of cryptographic transformation to apply in DDS liveliness communication. **Tags:** atp.Status=candidate

0..1 attr Defines the kind of cryptographic transformation to apply

joining this domain.

0..1 attr Defines the kind of cryptographic transformation to apply in DDS discovery communication. **Tags:** atp.Status=candidate

applicable to the domain(s) specified by domainsIds.

authority applicable to the domain(s) specified by

4

<span id="page-22-2"></span>identity [CryptoCertificate](#page-18-0) 0..1 ref This attribute defines the cryptographic identity of the

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::SecureCommunication *Note* Configuration of DDS Security for all applications joining a specific set of DDS Domains.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-22-10"></span>domainId DdsDomainRange \* aggr Set of domains to be covered by this property set.

atp.recommendedPackage=DdsSecureGovernances

<span id="page-22-4"></span>**Table A.12: DdsSecureComProps**

<span id="page-22-1"></span>governance [DdsSecureGovernance](#page-22-4) 0..1 ref This attribute defines general DDS Security

*Class* **DdsSecureComProps**

*Class* **DdsSecureGovernance**

**Tags:**

*Aggregated by* ARPackage.element

<span id="page-22-7"></span>Enum

allowUnauthenticated Participants

discovery ProtectionKind

enableJoin AccessControl

<span id="page-22-0"></span>identity Certificate Authority

liveliness ProtectionKind

<span id="page-22-3"></span>permission Certificate Authority

<span id="page-22-9"></span>rtpsProtection Kind

atp.Status=candidate

DdsProtectionKind

DdsProtectionKind

DdsProtectionKind

<span id="page-22-8"></span>Enum

Enum

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Class* **DdsServiceInstanceToMachineMapping**

*PackageElement*

*Class* **DdsServiceInterfaceDeployment**

*Attribute Type Mult. Kind Note*

*Note* DDS configuration settings for a ServiceInterface.

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

*Aggregated by* ARPackage.element

secureCom PropsForDds

<span id="page-23-9"></span>fieldReplyTopic Name

fieldRequest TopicName

fieldTopics AccessRule

methodReply TopicName

methodRequest TopicName

methodTopics AccessRule

serviceInterface

*Class* **Field**

<span id="page-23-3"></span>Id

transport Protocol

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceMapping *Note* This meta-class allows to map DdsServiceInstances to a CommunicationConnector of a Machine. **Tags:** atp.recommendedPackage=ServiceInstanceToMachineMappings *Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

<span id="page-23-0"></span>*Element*, *Referrable*, *ServiceInstanceToMachineMapping*, *UploadableDesignElement*, *Uploadable*

<span id="page-23-1"></span>[DdsSecureComProps](#page-21-0) 0..1 ref Reference to SecureComProps applicable to the service instance.

<span id="page-23-2"></span>**Table A.14: DdsServiceInstanceToMachineMapping**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*,

*Referrable*, *ServiceInterfaceDeployment*, *UploadableDesignElement*, *UploadablePackageElement*

String 0..1 attr Name of the DDS Reply Topic associated with the Field.

<span id="page-23-8"></span>String 0..1 attr Name of the DDS Request Topic associated with the Field.

<span id="page-23-7"></span>DdsTopicAccessRule 0..1 ref DDS Security access rule applicable to the DDS Topics

<span id="page-23-6"></span>String 0..1 attr Name of the DDS Reply Topic associated with the Method.

<span id="page-23-5"></span>String 0..1 attr Name of the DDS Request Topic associated with the Method.

<span id="page-23-4"></span>DdsTopicAccessRule 0..1 ref DDS Security access rule applicable to the DDS Topics

String 0..1 attr Unique Identifier that identifies the ServiceInterface in

String \* attr This attribute defines over which Transport Layer

<span id="page-23-10"></span>**Table A.15: DdsServiceInterfaceDeployment**

*Note* This meta-class represents the ability to define a piece of data that can be accessed with read and/or

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *Identifiable*, *Multilanguage*

5

24 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

write semantics. It is also possible to generate a notification if the value of the data changes.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Aggregated by* ApplicationInterface.attribute, *AtpClassifier*.atpFeature, [ServiceInterface](#page-25-3)[.field](#page-25-4)

*Referrable*, *Referrable*

*Attribute Type Mult. Kind Note*

messages.

used for service interface methods.

used for service interface field access methods (Get, Set).

DDS. This Identifier is encoded in the USER\_DATA QoS of the DomainParticipant associated with the Service Instance and its value is propagated by DDS Discovery

Protocol(s) this Method is intended to be sent.

**Tags:** atp.recommendedPackage=ServiceInterfaceDeployments

4

hasGetter Boolean 0..1 attr This attribute controls whether read access is foreseen to

<span id="page-24-1"></span>hasNotifier Boolean 0..1 attr This attribute controls whether a notification semantics is

hasSetter Boolean 0..1 attr This attribute controls whether write access is foreseen to

**Table A.16: Field**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

<span id="page-24-0"></span>**Tags:** atp.recommendedPackage=Processes

*PackageElement*

*Attribute Type Mult. Kind Note*

ModeDeclarationGroup

StateDependentStartup

*Class ServiceFieldDeployment* (abstract)

transport layer.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Subclasses* DdsFieldDeployment, SomeipFieldDeployment, UserDefinedFieldDeployment

Prototype

Config

*Aggregated by* ARPackage.element

*Note* This meta-class provides information required to execute the referenced Executable.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

design ProcessDesign 0..1 ref This reference represents the identification of the

preMapping Boolean 0..1 attr This attribute describes whether the executable is

<span id="page-24-2"></span>**Table A.17: Process**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment *Note* This abstract meta-class represents the ability to specify a deployment of a Field to a middleware

5

25 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

executable Executable \* ref Reference to executable that is executed in the process.

this field.

this field.

*MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDeploymentElement*, *Uploadable*

reference.

String 0..1 attr This attribute specifies which functional cluster the

PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Stereotypes:** atpUriDef

Process is affiliated with.

restarted if the start fails.

preloaded into the memory.

\* aggr Applicable startup configurations.

0..1 aggr Set of Process States that are defined for the process.

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

This attribute is used to support the modeling of execution dependencies that utilize the condition of process state. Please note that the process states may not be modeled arbitrarily at any stage of the AUTOSAR workflow because the supported states are standardized in the context of the SWS Execution Management [\[4\]](#page-5-5).

numberOfRestartAttempts = "1", start a second time

foreseen to this field.

*Class* **Field**

*Class* **Process**

functionCluster Affiliation

numberOf RestartAttempts

processState Machine

stateDependent StartupConfig

4

<span id="page-25-0"></span>field [Field](#page-23-10) 0..1 ref Reference to a Field that is deployed to a middleware

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous collection of

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

event VariableDataPrototype \* aggr This represents the collection of events defined in the

<span id="page-25-4"></span>field [Field](#page-23-10) \* aggr This represents the collection of fields defined in the

method ClientServerOperation \* aggr This represents the collection of methods defined in the

5

26 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

<span id="page-25-1"></span>majorVersion PositiveInteger 0..1 attr Major version of the service contract.

<span id="page-25-2"></span>minorVersion PositiveInteger 0..1 attr Minor version of the service contract.

**Tags:**

Label

**Tags:**

Label

**Tags:**

Point.shortLabel

xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=20

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

**Tags:** atp.recommendedPackage=ServiceInterfaces

<span id="page-25-3"></span>**Table A.18: ServiceFieldDeployment**

transport layer.

**Stereotypes:** atpUriDef

context of a ServiceInterface.

xml.sequenceOffset=30

xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=10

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

*Class ServiceFieldDeployment* (abstract)

*Class* **ServiceInterface**

*Aggregated by* ARPackage.element

*Aggregated by ServiceInterfaceDeployment*.fieldDeployment *Attribute Type Mult. Kind Note*

methods, events and fields.

*Attribute Type Mult. Kind Note*

4

**Table A.19: ServiceInterface**

27 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

**Tags:**

Point.shortLabel

xml.sequenceOffset=60

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=trigger.shortName, trigger.variation

vh.latestBindingTime=blueprintDerivationTime

trigger Trigger \* aggr This represents the collection of triggers defined in the

*Class* **ServiceInterface**

<span id="page-27-0"></span>**B Changed Specification Items**

<span id="page-27-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-27-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-27-4"></span>**B.1.3 Deleted Specification Items in R24-11**

28 of 28 Document ID 1027: AUTOSAR\_AP\_TR\_DDSSecurityIntegration

<span id="page-27-1"></span>**B.1 Release 24-11**

none

none

none