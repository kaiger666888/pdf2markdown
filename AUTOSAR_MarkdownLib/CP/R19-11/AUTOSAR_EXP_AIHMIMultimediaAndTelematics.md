Interfaces of the HMI,

Multimedia and Telematics

No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Initial release

by "Complex Driver"

Changed Document Status from

Replaced "Complex Device Driver"

**Document Title** Explanation of Application

Domain

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

**Document Identification No** 272

1 of 18 Document ID 272: AUTOSAR\_EXP\_AIHMIMultimediaAndTelematics - AUTOSAR confidential -

Multimedia and Telematics Domain

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

2 of 18 Document ID 272: AUTOSAR\_EXP\_AIHMIMultimediaAndTelematics - AUTOSAR confidential -

Multimedia and Telematics Domain

1 Purpose of this Document [...................................................................................](#page-3-0) 4

2 Acronyms and abbreviations [...............................................................................](#page-4-0) 5

3 [Introduction..........................................................................................................](#page-5-0) 6

4 Basic Architecture [...............................................................................................](#page-6-0) 7

5 [Description of Software Compositions and Components...................................](#page-11-0) 12

6 Glossary [............................................................................................................](#page-16-0) 17

7 References [........................................................................................................](#page-17-0) 18

5.1 Button Panel Component [............................................................................](#page-13-0) 14 5.1.1 Simple button interface [.........................................................................](#page-14-0) 15 5.1.2 Toggle state interface [...........................................................................](#page-14-1) 15 5.1.3 [Multi state button interface....................................................................](#page-14-2) 15 5.1.4 [Multi state output interface....................................................................](#page-14-3) 15 5.1.5 [Boundless rotary knob interface............................................................](#page-15-0) 16 5.2 [InterDomainController Composition.............................................................](#page-15-1) 16

4.1.1 [Application Service SWC........................................................................](#page-7-0) 8 4.1.2 [Application Controller SWC.....................................................................](#page-8-0) 9 4.1.3 UI Devices SWCs [...................................................................................](#page-8-1) 9 4.1.4 [Example: AUTOSAR PDC application](#page-9-0) .................................................. 10

**Table of Contents**

3 of 18 Document ID 272: AUTOSAR\_EXP\_AIHMIMultimediaAndTelematics - AUTOSAR confidential -

Multimedia and Telematics Domain

The purpose of this document is to provide explanations on the ports and interfaces standardized for the Multimedia (MM), Telematics (T) and Human-Machine-Interface

Up to this version only some simple UI(User Interface)-Device (e.g. buttons, knobs

Chapter [3](#page-5-0) gives a brief introduction to the structure and characteristics of the MM/T/HMI domain. Besides that high-level requirements towards the MM/T/HMI are described in the same chapter. Chapter [4](#page-6-0) gives an overview of the domain architecture for the MM/T/HMI domain. In chapter [5](#page-11-0) the standardized MM/T/HMI ports

etc.) interfaces for the HMI sub-domain have been standardized.

<span id="page-3-0"></span>**1 Purpose of this Document**

(HMI) sub-domains.

and interfaces are explained.

4 of 18 Document ID 272: AUTOSAR\_EXP\_AIHMIMultimediaAndTelematics - AUTOSAR confidential -

Multimedia and Telematics Domain

<span id="page-4-0"></span>**2 Acronyms and abbreviations**

*Description:*

MM/T/HMI Multimedia / Telematics / Human Machine Interface

HMI Human Machine Interface LED Light Emitting Diode

PDC Park Distance Control SWC Software Component

UI User Interface

*Abbreviation / Acronym:*

5 of 18 Document ID 272: AUTOSAR\_EXP\_AIHMIMultimediaAndTelematics - AUTOSAR confidential -

Multimedia and Telematics Domain

The MM/T/HMI domain is complex and fairly large, with many interactions between SW components of different types fulfilling various purposes. The MM/T/HMI domain includes SW components of different application types, such as Multimedia, Telematics or HMI applications. Moreover, some SW components can be shared by two or more application types. For example, the video display and its associate SW components are shared by Multimedia and HMI applications. The HMI domain by

Approaches and requirements for the HMI are heterogeneous. Some systems are very simple, while others are very complex. Some system designs desire to maintain full control of the HMI logic. Other system designs require a generic approach where the bulk of the HMI core software is easily reusable across systems (i.e.: different car models). The later approach requires powerful HMI core software that is unaware of the HMI design flow and which is instructed by other components to execute the HMI design flow. Of course, both approaches are valid and should be covered by the suggested architecture. Each approach calls for different type of HMI application interfaces. The domain complexity as well as the different views and requirements on the domain architecture calls for a well defined layered and flexible architecture approach. The aim of the architecture is to provide access to most demanded functionalities and allow different architecture designs for the HMI without imposing a

itself is also complex and, is designed and handled differently by car OEM's.

<span id="page-5-0"></span>**3 Introduction**

particular design.

The architecture aims to:

Separate "functional core" world from HMI world

Separate HMI logic from HMI presentation

Abstract the physical devices (e.g. Keyboard)

6 of 18 Document ID 272: AUTOSAR\_EXP\_AIHMIMultimediaAndTelematics - AUTOSAR confidential -

Centralize the management of HMI resources (e.g.: audio and display)

Multimedia and Telematics Domain

This section describes the architecture of a simple system and the terminology used

The basic principle for the architecture is **separation of HMI parts from non-HMI** 

A typical architecture includes the following types of SWCs as depicted in the

**Figure 4-1: Three SWC types and their dependencies**

Implementation of the main functionality, e.g. PDC (Park Distance Control), CD/Media Player or mirror adjustment. This functionality is independent of the

Representation of all User Interface (UI) devices (input and output devices). The UI-Device definition should be unaware of the functionality it is connected to. A button SWC switching the PDC functionality on/off should, for example, **only** deliver pressed/not pressed information, **not** PDC on/off information (for the button to be reusable).Examples of input devices are buttons, joysticks, microphones, touch screens.Examples of output devices are screens, LEDs,

The three types of SWCs have the following responsibilities:

**1. Application Service SWC**

buzzers, vibration devices.

HMI (Look & Feel)

**2. UI-Device SWC**

to differentiate different types of application components (SWC).

**parts** and of OEM-specific parts from non-OEM-specific parts.

<span id="page-6-0"></span>**4 Basic Architecture**

overview shown next.

7 of 18 Document ID 272: AUTOSAR\_EXP\_AIHMIMultimediaAndTelematics - AUTOSAR confidential -

Multimedia and Telematics Domain

The Application Controller maps the Application Services to UI-Devices. It is responsible for both the behavior (HMI logic) and the connection to the UI-Devices (HMI). This component will in most cases be highly OEM specific.

This architecture enables the reuse of the Application Services in different HMI scenarios (e.g. HMIs with or without displays, speech recognition etc.). This way the

The encapsulation of the HMI- and OEM-specific aspects in the Application Controller allows the reuse of both the Application Services and the UI-Devices – only the Application Controller needs to be changed to give the desired behavior.

The following overview shows the data flow for Application Service / Application Controller / UI-Device system. Note that there should *never* be a data flow directly between the Application Service and the UI-Device, since a basic principle is that the UI-Device should be generic and not know anything about the Application Service.

**3. Application Controller**

<span id="page-7-0"></span>**4.1.1 Application Service SWC**

 AM/FM tuner application Navigation application

Park distance control application

**Data Flow** 

Application Services are independent of the HMI.

8 of 18 Document ID 272: AUTOSAR\_EXP\_AIHMIMultimediaAndTelematics - AUTOSAR confidential -

**Figure 4-2: Data flow between the three SWC types**

Application services are the SWCs implementing the functionality of an HMI related

application. There are a lot of examples for HMI related applications:

Multimedia and Telematics Domain

Application services do not have to be specific to the MM/T/HMI domain, but can also be derived from any other domain interacting with the user, e.g. driving dynamics functionality. The ports and interfaces of some of these applications are standardized within AUTOSAR, others maybe standardized in different Standardization Groups,

The HMI basic architecture defined in this document has to be able to cope with this

Decide which data provided by the Application Service has to be presented to

Interpret the user input and control the functionality of the Application Service

Decide at which point in time the Application Service wants to be active

Each OEM will define its specific HMI behavior (especially for each vehicle variant).

UI Device SWCs provide input from and output to the user. The components are the access points to the input and output hardware devices. Such devices are for

Please note there are some domain specific UI devices which are not handled by this WP like the accelerator pedal. These domain specific UI devices are strongly coupled

Input UI Device SWCs retrieve the input signals via the I/O Abstraction Layer or Complex Driver from the input hardware. They then convert the received input signals and provide them via standardized application interfaces to other (potentially

Output UI Device SWCs are used to provide output to the user via output hardware devices. The UI Device SWC converts the output data received from other SWCs

and passes it via the I/O Abstraction Layer to the output hardware device.

Therefore the Application Controller will be different for each HMI system.

instance buttons, joysticks, microphones, screens, LEDs, buzzers or others.

to the specific application service and are hardly reusable.

requirement. Therefore the application controller SWC type is introduced.

The Application Controller can be seen as the HMI specific wrapper of the Application Services. The HMI specific parts of the application realized by the

Climate control application

<span id="page-8-0"></span>**4.1.2 Application Controller SWC**

("request for the focus")

<span id="page-8-1"></span>**4.1.3 UI Devices SWCs**

remote) SWCs.

Application Controller include the following aspects:

the user in which way (audio, video, etc.)

e.g. the MOST cooperation.

9 of 18 Document ID 272: AUTOSAR\_EXP\_AIHMIMultimediaAndTelematics - AUTOSAR confidential -

Multimedia and Telematics Domain

<span id="page-9-0"></span>**4.1.4 Example: AUTOSAR PDC application** 

PDC functionality is realized using the following SWCs:

1. PDC application service SWC 2. PDC application controller SWC

Domain" document [\[1\].](#page-17-1)

3. PDC Button SWC 4. PDC LED SWC

application service.

 PDC Service Interface PDC Status Interface

(PDC Button SWC )

off. (PDC LED SWC)

functionality.

from the user interface provided to the user.

channels to communicate with the user interface.

This section explains the usage of UI device interfaces based on a Park Distance Control (PDC) application example. This is only an example and is **not related** in anyway to the actually standardized AUTOSAR PDC ports and interfaces which are explained in the "Explanation of Application Interfaces of the Body and Comfort

Based on the MM/T/HMI architecture introduced in the previous section the example

The PDC application service provides the basic functionality of the PDC (handle sensors, compute distance to obstacles, etc.). The main purpose of the PDC Controller is to realize the communication between the application specific PDC

The PDC application controller uses two interfaces to communicate with the PDC

These interfaces are provided by the PDC domain experts and must be independent

In order to keep the example simple the distance feedback to the user is being omitted in this example. The example PDC application controller only uses two

A LED to give feedback to the driver if the PDC functionality is switched on or

[Figure 4-3](#page-10-0) depicts the specification of the PDC functionality with introduced SWCs. The Simple Button Interface realizes the communication channel for the PDC hard button. The data field "pressed" uses a one bit encoding to express if the button was pressed / released. The Toggle State Interface realizes the LED feedback communication channel. The data field "active" uses a one bit encoding to express if the LED is active / inactive. Both UI devices are independent from the PDC

A simple hard button to switch the PDC functionality on or off.

application service SWC and the PDC application service agnostic UI devices.

10 of 18 Document ID 272: AUTOSAR\_EXP\_AIHMIMultimediaAndTelematics - AUTOSAR confidential -

Both interfaces use the AUTOSAR sender/receiver communication paradigm.

Multimedia and Telematics Domain

The Simple Button Interface and the Toggle State Interface could easily be connected to other application controllers without having to change the UI device

<span id="page-10-0"></span>**Figure 4-3: Example PDC application using UI device interfaces**

interfaces.

11 of 18 Document ID 272: AUTOSAR\_EXP\_AIHMIMultimediaAndTelematics - AUTOSAR confidential -

Multimedia and Telematics Domain

<span id="page-11-0"></span>**5 Description of Software Compositions and Components**

This chapter introduces the parts of the basic architecture that are standardized

[Figure 5-1](#page-11-1) depicts which parts of the HMI basic architecture are defined by AUTOSAR. The interfaces and ports of some of the application services are standardized within AUTOSAR. The Application Controllers are OEM specific and are therefore not standardized within AUTOSAR. Some of the UI Device interfaces

within AUTOSAR.

Interfaces.

will be standardized within AUTOSAR.

12 of 18 Document ID 272: AUTOSAR\_EXP\_AIHMIMultimediaAndTelematics - AUTOSAR confidential -

<span id="page-11-1"></span>**Figure 5-1: Overview of the proposed HMI architecture and the standardized components**

[Figure 5-2](#page-12-0) shows an example of a real-world system using the standardized AUTOSAR Application Service Interfaces and Ports and the standardized UI Device

Multimedia and Telematics Domain

13 of 18 Document ID 272: AUTOSAR\_EXP\_AIHMIMultimediaAndTelematics - AUTOSAR confidential -

<span id="page-12-0"></span>**Figure 5-2: Standardized AUTOSAR Ports and Interfaces used in a real-world system**

The presentation of the application behavior to the user (HMI behavior) is always vendor and even vehicle variant specific (hard buttons vs. touch-screen). Standardizing a mapping from Application Services to UI Devices is not in the scope of AUTOSAR. Therefore, no Application Controller ports are standardized as they

Two "virtual helper compositions" which act as placeholders for the Application Controllers and UI Device SWCs of real-world systems are used in the AUTOSAR Application Interface model. The virtual ButtonPanel SWC is a placeholder for the UI Device SWCs and the InterDomainController replaces the Application Controllers

define a system's UI Device mapping.

(see [Figure 5-3\)](#page-13-1).

Multimedia and Telematics Domain

14 of 18 Document ID 272: AUTOSAR\_EXP\_AIHMIMultimediaAndTelematics - AUTOSAR confidential -

**Figure 5-3: Architecture with the InterDomainController and ButtonPanel**

The ButtonPanel is a "virtual helper SWC" acting as a placeholder for all the system specific UI Device SWCs which a real-world system would include (see [Figure 5-3\)](#page-13-1). The ButtonPanel aggregates a set of standardized Ports and Interfaces for simple UI

 A UI-Device interface should never be specific to certain functionality. A UI-Device interface should be standardized on the most fundamental level possible. If more advanced functionality is required (e.g. a hold long signal after N ms), then that functionality must be layered on top of the UI-

Please Note: The Button Panel Component is not intended to be taken as is for a real system. It is only a virtual example SWC used to group the standardized input and

The UI-Device Interfaces are standardized with the following principles in mind:

<span id="page-13-1"></span><span id="page-13-0"></span>**5.1 Button Panel Component**

Device.

output interfaces.

Devices like hard buttons, switches, LEDs etc.

Multimedia and Telematics Domain

button that supports the two different values "pressed" and "not pressed". (e.g. turn Park Distance Control functionality on/off).

realization is a LED that shows if the according functionality is active or inactive (e.g. Park distance control functionality state is

according SWC when the button/switch/knob etc. has more than

The range for the state information may differ from small to large

multiple possible states. As for the multi state buttons, state value information with different ranges (see Multi State Button description) is used. (e.g. seat heating adjustment with value range

values. State values are always discrete values.

**Description** Used to send a simple user request. This request is provided by a

**Description** Accept simple value information (activated / deactivated). A typical

**Description** Used to send a user request with multiple value information to the

The multi state button can also be used for slider / gauge UI devices, especially if these UI

The current state value should represent a physical position of the button / slider / gauge etc.

**Description** Accept state value information for UI hardware devices with

two physical positions.

devices have a fixed physical state (state is not being handled in software)

turned on/off).

<span id="page-14-0"></span>**5.1.1 Simple button interface**

<span id="page-14-1"></span>**5.1.2 Toggle state interface**

<span id="page-14-2"></span>**5.1.3 Multi state button interface**

<span id="page-14-3"></span>**5.1.4 Multi state output interface**

Multi state output interface

Multi state button interface

Toggle state interface

 Long press handling is not a part of simple button. Output value reflects physical position of button.

Other states (e.g. blinking state) are not supported.

"0" (zero) state value should represent state "off".

"0" (zero) state value should represent state "off".

Simple button interface

Comments:

Comments:

Comments:

Comments:

15 of 18 Document ID 272: AUTOSAR\_EXP\_AIHMIMultimediaAndTelematics - AUTOSAR confidential -

0-3 as state information.

Multimedia and Telematics Domain

distinct user-recognizable physical positions. (e.g. knob/wheel

The movement (e.g. 1 step clockwise) influences the function (e.g.

increase volume), not the physical position of the device.

**Description** Used to send state output for input devices which does not have

without start/stop position).

The value transmitted is the number of steps/moves since the last transmitted value.

the user to turn the knob further and thereby making more steps.

Controllers a real-world system would include (see [Figure 5-2\)](#page-12-0).

<span id="page-15-1"></span>**5.2 InterDomainController Composition**

 Note that the selected value depth (e.g. 5 bit for +/- 15 steps) is not correlated to the number of physical positions. It rather limits how many steps the user can apply when turning the

The selected value depth is correlated to the update interval. A large update interval enables

The InterDomainController is a "virtual helper composition" (see chapter [5\)](#page-11-0). It is not intended for usage within real-world AUTOSAR systems. It is merely a placeholder taking the role of the various proprietary and highly system specific Application

The InterDomainController composition is responsible for handling all communication between the standardized AUTOSAR application service ports and the Ports of the

For all the user input required by the standardized AUTOSAR application services it provides a Port which provides the required user input. For the feedback to the user which is being provided by the standardized AUTOSAR application service Ports it

A real-world application controller would map the application services' user in- and output to UI-Devices. As mentioned in chapter [5](#page-11-0) standardizing such a mapping is not in the scope of AUTOSAR. Therefore, the InterDomainController does not have a corresponding UI-Device attached to it for each and every required/provided user input/output. It only has one port for each standardized UI-Device interface to

<span id="page-15-0"></span>**5.1.5 Boundless rotary knob interface**

Boundless rotary knob interface

Comments:

rotary knob.

ButtonPanel (see [5.1\)](#page-13-0).

provides corresponding RequiredPorts.

indicate which role it takes in the overall architecture.

16 of 18 Document ID 272: AUTOSAR\_EXP\_AIHMIMultimediaAndTelematics - AUTOSAR confidential -

Multimedia and Telematics Domain

a problem of an end user requiring information processing

An Application has a functional part (Application Service) and an HMI / Behaviour part (Application Controller).

certain semantic homogeneity. In AUTOSAR, there are 5

components, their static and dynamic relationships to each other, and to the environment, and the principles guiding

functional domains: Body and comfort, power train, chassis, P&P safety, HMI/Telematics/Multimedia. A

domain may be divided into sub domains.

between various applications in the system.

Several widely used terminologies need to have a unique and shared definition in the

**Application** A software (or program) that is specified to the solution of

**Domain** Set of vehicle functions put together with reference to a

**Architecture** The fundamental organization of a system embodied in its

its design and evolution.

**HMI logic** The allowed and desired sequence of user interactions.

**Global HMI Logic** The allowed and desired sequence of user interactions

**Specific HMI Logic** The allowed and desired sequence of user interactions within a given application.

**Modality** The type of output channel to the user, e.g. audio or video

output.

for its solution.

<span id="page-16-0"></span>**6 Glossary**

scope of this document.

17 of 18 Document ID 272: AUTOSAR\_EXP\_AIHMIMultimediaAndTelematics - AUTOSAR confidential -

Multimedia and Telematics Domain

<span id="page-17-0"></span>**7 References**

AUTOSAR\_EXP\_AIBodyAndComfort.pdf

<span id="page-17-1"></span>[1] Explanation of Application Interfaces of the Body and Comfort Domain

18 of 18 Document ID 272: AUTOSAR\_EXP\_AIHMIMultimediaAndTelematics - AUTOSAR confidential -

Multimedia and Telematics Domain