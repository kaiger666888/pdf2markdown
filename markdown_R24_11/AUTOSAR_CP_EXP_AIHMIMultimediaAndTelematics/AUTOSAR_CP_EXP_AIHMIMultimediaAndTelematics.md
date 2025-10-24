Interfaces of the HMI, Multimedia

Explanation of Application

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

5

1 of 20 Document ID 272: AUTOSAR\_CP\_EXP\_AIHMIMultimediaAndTelematics

published

• Changed Document Status from Final to

and Telematics Domain

**Document Change History**

**Document Title**

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 272

Multimedia and Telematics Domain

• Replaced "Complex Device Driver" by

• Editorial changes

• Editorial changes

"Complex Driver"

4

Administration • Initial release

2 of 20 Document ID 272: AUTOSAR\_CP\_EXP\_AIHMIMultimediaAndTelematics

AUTOSAR Release Management

AUTOSAR Release Management

Administration

2016-11-30 4.3.0

2014-10-31 4.2.1

2013-03-15 4.1.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

Multimedia and Telematics Domain

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 20 Document ID 272: AUTOSAR\_CP\_EXP\_AIHMIMultimediaAndTelematics

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Multimedia and Telematics Domain

[1 Purpose of this Document](#page-4-0) 5

[2 Acronyms and abbreviations](#page-5-0) 6

[3 Introduction](#page-6-0) 7

[4 Basic Architecture](#page-7-0) 8

[5 Description of Software Compositions and Components](#page-12-0) 13

[6 Glossary](#page-18-0) 19

[7 References](#page-19-0) 20

4 of 20 Document ID 272: AUTOSAR\_CP\_EXP\_AIHMIMultimediaAndTelematics

[5.1 Button Panel Component](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.1.1 Simple button interface](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . 16 [5.1.2 Toggle state interface](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . 16 [5.1.3 Multi state button interface](#page-15-2) . . . . . . . . . . . . . . . . . . . . 16 [5.1.4 Multi state output interface](#page-16-0) . . . . . . . . . . . . . . . . . . . . 17 [5.1.5 Boundless rotary knob interface](#page-16-1) . . . . . . . . . . . . . . . . . 17 [5.2 InterDomainController Composition](#page-16-2) . . . . . . . . . . . . . . . . . . . . . 17

[4.1 Application Service SWC](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Application Controller SWC](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.3 UI Devices SWCs](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.4 Example: AUTOSAR PDC application](#page-10-0) . . . . . . . . . . . . . . . . . . . 11

**Contents**

Multimedia and Telematics Domain

<span id="page-4-0"></span>**1 Purpose of this Document**

(HMI) sub-domains.

interfaces are explained.

The purpose of this document is to provide explanations on the ports and interfaces standardized for the Multimedia (MM), Telematics (T) and Human-Machine-Interface

Up to this version only some simple UI(User Interface)-Device (e.g. buttons, knobs

Chapter [3](#page-6-0) gives a brief introduction to the structure and characteristics of the MM/T/HMI domain. Besides that high-level requirements towards the MM/T/HMI are described in the same chapter. Chapter [4](#page-7-0) gives an overview of the domain architecture for the MM/T/HMI domain. In chapter [5](#page-12-0) the standardized MM/T/HMI ports and

5 of 20 Document ID 272: AUTOSAR\_CP\_EXP\_AIHMIMultimediaAndTelematics

etc.) interfaces for the HMI sub-domain have been standardized.

Multimedia and Telematics Domain

<span id="page-5-0"></span>**2 Acronyms and abbreviations**

HMI Human Machine Interface LED Light Emitting Diode

PDC Park Distance Control SWC Software Component UI User Interface

MM/T/HMI Multimedia / Telematics / Human Machine Interface

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

6 of 20 Document ID 272: AUTOSAR\_CP\_EXP\_AIHMIMultimediaAndTelematics

**Abbreviation / Acronym: Description:**

Multimedia and Telematics Domain

The MM/T/HMI domain is complex and fairly large, with many interactions between SW components of different types fulfilling various purposes. The MM/T/HMI domain includes SW components of different application types, such as Multimedia, Telematics or HMI applications. Moreover, some SW components can be shared by two or more application types. For example, the video display and its associate SW components are shared by Multimedia and HMI applications. The HMI domain by itself is also complex

Approaches and requirements for the HMI are heterogeneous. Some systems are very simple, while others are very complex. Some system designs desire to maintain full control of the HMI logic. Other system designs require a generic approach where the bulk of the HMI core software is easily reusable across systems (i.e.: different car models). The later approach requires powerful HMI core software that is unaware of the HMI design flow and which is instructed by other components to execute the HMI design flow. Of course, both approaches are valid and should be covered by the suggested architecture. Each approach calls for different type of HMI application interfaces. The domain complexity as well as the different views and requirements on the domain architecture calls for a well defined layered and flexible architecture approach. The aim of the architecture is to provide access to most demanded functionalities and allow different architecture designs for the HMI without imposing a particular design.

• Centralize the management of HMI resources (e.g.: audio and display)

7 of 20 Document ID 272: AUTOSAR\_CP\_EXP\_AIHMIMultimediaAndTelematics

and, is designed and handled differently by car OEM's.

• Separate "functional core" world from HMI world

• Separate HMI logic from HMI presentation

• Abstract the physical devices (e.g. Keyboard)

<span id="page-6-0"></span>**3 Introduction**

The architecture aims to:

Multimedia and Telematics Domain

This section describes the architecture of a simple system and the terminology used to

The basic principle for the architecture is **separation of HMI parts from non-HMI**

A typical architecture includes the following types of SWCs as depicted in the overview

**Figure 4.1: Three SWC types and their dependencies**

Implementation of the main functionality, e.g. PDC (Park Distance Control), CD/- Media Player or mirror adjustment. This functionality is independent of the HMI

Representation of all User Interface (UI) devices (input and output devices). The UI-Device definition should be unaware of the functionality it is connected to. A button SWC switching the PDC functionality on/off should, for example, **only** deliver pressed/not pressed information, **not** PDC on/off information (for the button to be reusable).Examples of input devices are buttons, joysticks, microphones, touch screens.Examples of output devices are screens, LEDs, buzzers, vibration

8 of 20 Document ID 272: AUTOSAR\_CP\_EXP\_AIHMIMultimediaAndTelematics

differentiate different types of application components (SWC).

**parts** and of OEM-specific parts from non-OEM-specific parts.

The three types of SWCs have the following responsibilities:

1. **Application Service SWC**

(Look & Feel)

2. **UI-Device SWC**

devices.

3. **Application Controller**

<span id="page-7-0"></span>**4 Basic Architecture**

shown next.

Multimedia and Telematics Domain

The Application Controller maps the Application Services to UI-Devices. It is responsible for both the behavior (HMI logic) and the connection to the UI-Devices

This architecture enables the reuse of the Application Services in different HMI scenarios (e.g. HMIs with or without displays, speech recognition etc.). This way the

The encapsulation of the HMI- and OEM-specific aspects in the Application Controller allows the reuse of both the Application Services and the UI-Devices – only the Appli-

The following overview shows the data flow for Application Service / Application Controller / UI-Device system. Note that there should *never* be a data flow directly between the Application Service and the UI-Device, since a basic principle is that the UI-Device

**Figure 4.2: Data flow between the three SWC types**

Application services are the SWCs implementing the functionality of an HMI related

9 of 20 Document ID 272: AUTOSAR\_CP\_EXP\_AIHMIMultimediaAndTelematics

application. There are a lot of examples for HMI related applications:

(HMI). This component will in most cases be highly OEM specific.

cation Controller needs to be changed to give the desired behavior.

should be generic and not know anything about the Application Service.

Application Services are independent of the HMI.

<span id="page-8-0"></span>**4.1 Application Service SWC**

• Park distance control application

• AM/FM tuner application

**Data Flow**

Multimedia and Telematics Domain

Application services do not have to be specific to the MM/T/HMI domain, but can also be derived from any other domain interacting with the user, e.g. driving dynamics functionality. The ports and interfaces of some of these applications are standardized within AUTOSAR, others maybe standardized in different Standardization Groups, e.g.

The HMI basic architecture defined in this document has to be able to cope with this

The Application Controller can be seen as the HMI specific wrapper of the Application Services. The HMI specific parts of the application realized by the Application

• Decide which data provided by the Application Service has to be presented to the

• Decide at which point in time the Application Service wants to be active ("request

• Interpret the user input and control the functionality of the Application Service

Each OEM will define its specific HMI behavior (especially for each vehicle variant).

UI Device SWCs provide input from and output to the user. The components are the access points to the input and output hardware devices. Such devices are for instance

Please note there are some domain specific UI devices which are not handled by this WP like the accelerator pedal. These domain specific UI devices are strongly coupled

Input UI Device SWCs retrieve the input signals via the I/O Abstraction Layer or Complex Driver from the input hardware. They then convert the received input signals and provide them via standardized application interfaces to other (potentially remote)

Output UI Device SWCs are used to provide output to the user via output hardware devices. The UI Device SWC converts the output data received from other SWCs and

10 of 20 Document ID 272: AUTOSAR\_CP\_EXP\_AIHMIMultimediaAndTelematics

Therefore the Application Controller will be different for each HMI system.

buttons, joysticks, microphones, screens, LEDs, buzzers or others.

passes it via the I/O Abstraction Layer to the output hardware device.

to the specific application service and are hardly reusable.

requirement. Therefore the application controller SWC type is introduced.

• Navigation application

the MOST cooperation.

for the focus")

<span id="page-9-1"></span>**4.3 UI Devices SWCs**

SWCs.

• Climate control application

<span id="page-9-0"></span>**4.2 Application Controller SWC**

Controller include the following aspects:

user in which way (audio, video, etc.)

Multimedia and Telematics Domain

<span id="page-10-0"></span>**4.4 Example: AUTOSAR PDC application**

PDC functionality is realized using the following SWCs:

SWC and the PDC application service agnostic UI devices.

1. PDC application service SWC

3. PDC Button SWC

4. PDC LED SWC

plication service.

• PDC Service Interface

• PDC Status Interface

from the user interface provided to the user.

communicate with the user interface.

(PDC Button SWC )

(PDC LED SWC)

2. PDC application controller SWC

[\[1\]](#page-19-1).

This section explains the usage of UI device interfaces based on a Park Distance Control (PDC) application example. This is only an example and is **not related** in anyway to the actually standardized AUTOSAR PDC ports and interfaces which are explained in the "Explanation of Application Interfaces of the Body and Comfort Domain" document

Based on the MM/T/HMI architecture introduced in the previous section the example

The PDC application service provides the basic functionality of the PDC (handle sensors, compute distance to obstacles, etc.). The main purpose of the PDC Controller is to realize the communication between the application specific PDC application service

The PDC application controller uses two interfaces to communicate with the PDC ap-

These interfaces are provided by the PDC domain experts and must be independent

In order to keep the example simple the distance feedback to the user is being omitted in this example. The example PDC application controller only uses two channels to

• A LED to give feedback to the driver if the PDC functionality is switched on or off.

Figure [4.3](#page-11-0) depicts the specification of the PDC functionality with introduced SWCs. The Simple Button Interface realizes the communication channel for the PDC hard button. The data field "pressed" uses a one bit encoding to express if the button was pressed / released. The Toggle State Interface realizes the LED feedback communication channel. The data field "active" uses a one bit encoding to express if the LED is active /

11 of 20 Document ID 272: AUTOSAR\_CP\_EXP\_AIHMIMultimediaAndTelematics

• A simple hard button to switch the PDC functionality on or off.

inactive. Both UI devices are independent from the PDC functionality.

Both interfaces use the AUTOSAR sender/receiver communication paradigm.

Multimedia and Telematics Domain

The Simple Button Interface and the Toggle State Interface could easily be connected

<span id="page-11-0"></span>**Figure 4.3: Example PDC application using UI device interfaces**

12 of 20 Document ID 272: AUTOSAR\_CP\_EXP\_AIHMIMultimediaAndTelematics

to other application controllers without having to change the UI device interfaces.

Multimedia and Telematics Domain

<span id="page-12-0"></span>**5 Description of Software Compositions and**

This chapter introduces the parts of the basic architecture that are standardized within

Figure [5.1](#page-12-1) depicts which parts of the HMI basic architecture are defined by AUTOSAR. The interfaces and ports of some of the application services are standardized within AUTOSAR. The Application Controllers are OEM specific and are therefore not standardized within AUTOSAR. Some of the UI Device interfaces will be standardized within

<span id="page-12-1"></span>**Figure 5.1: Overview of the proposed HMI architecture and the standardized components**

Figure [5.2](#page-13-0) shows an example of a real-world system using the standardized AUTOSAR Application Service Interfaces and Ports and the standardized UI Device Interfaces.

13 of 20 Document ID 272: AUTOSAR\_CP\_EXP\_AIHMIMultimediaAndTelematics

**Components**

AUTOSAR.

AUTOSAR.

Multimedia and Telematics Domain

<span id="page-13-0"></span>**Figure 5.2: Standardized AUTOSAR Ports and Interfaces used in a real-world system**

The presentation of the application behavior to the user (HMI behavior) is always vendor and even vehicle variant specific (hard buttons vs. touch-screen). Standardizing a mapping from Application Services to UI Devices is not in the scope of AUTOSAR. Therefore, no Application Controller ports are standardized as they define a system's

Two "virtual helper compositions" which act as placeholders for the Application Controllers and UI Device SWCs of real-world systems are used in the AUTOSAR Application Interface model. The virtual ButtonPanel SWC is a placeholder for the UI Device SWCs and the InterDomainController replaces the Application Controllers (see

14 of 20 Document ID 272: AUTOSAR\_CP\_EXP\_AIHMIMultimediaAndTelematics

UI Device mapping.

Figure [5.3\)](#page-14-1).

Multimedia and Telematics Domain

<span id="page-14-1"></span>**Figure 5.3: Architecture with the InterDomainController and ButtonPanel**

The ButtonPanel is a "virtual helper SWC" acting as a placeholder for all the system specific UI Device SWCs which a real-world system would include (see Figure [5.3\)](#page-14-1).

The ButtonPanel aggregates a set of standardized Ports and Interfaces for simple UI

• A UI-Device interface should be standardized on the most fundamental level possible. If more advanced functionality is required (e.g. a hold long signal after N

Please Note: The Button Panel Component is not intended to be taken as is for a real system. It is only a virtual example SWC used to group the standardized input and

15 of 20 Document ID 272: AUTOSAR\_CP\_EXP\_AIHMIMultimediaAndTelematics

The UI-Device Interfaces are standardized with the following principles in mind:

• A UI-Device interface should never be specific to certain functionality.

ms), then that functionality must be layered on top of the UI-Device.

<span id="page-14-0"></span>**5.1 Button Panel Component**

output interfaces.

Devices like hard buttons, switches, LEDs etc.

Multimedia and Telematics Domain

Description Used to send a simple user request. This request is provided by a

• Output value reflects physical position of button.

Description Accept simple value information (activated / deactivated). A typical

Description Used to send a user request with multiple value information to the

values. State values are always discrete values. Comments • The multi state button can also be used for slider / gauge UI devices,

• "0" (zero) state value should represent state "off".

16 of 20 Document ID 272: AUTOSAR\_CP\_EXP\_AIHMIMultimediaAndTelematics

Comments • Long press handling is not a part of simple button.

Comments • Other states (e.g. blinking state) are not supported.

physical positions.

being handled in software)

button / slider / gauge etc.

button that supports the two different values "pressed" and "not pressed". (e.g. turn Park Distance Control functionality on/off).

realization is a LED that shows if the according functionality is active or inactive (e.g. Park distance control functionality state is turned on/off).

according SWC when the button/switch/knob etc. has more than two

especially if these UI devices have a fixed physical state (state is not

• The current state value should represent a physical position of the

The range for the state information may differ from small to large

<span id="page-15-0"></span>**5.1.1 Simple button interface**

<span id="page-15-1"></span>**5.1.2 Toggle state interface**

<span id="page-15-2"></span>**5.1.3 Multi state button interface**

**Multi state button interface**

**Toggle state interface**

**Simple button interface**

Multimedia and Telematics Domain

Description Accept state value information for UI hardware devices with multiple

Description Used to send state output for input devices which does not have

Comments • "0" (zero) state value should represent state "off".

possible states. As for the multi state buttons, state value information with different ranges (see Multi State Button description) is used. (e.g. seat heating adjustment with value range 0-3 as state information.

distinct user-recognizable physical positions. (e.g. knob/wheel without

• Note that the selected value depth (e.g. 5 bit for +/- 15 steps) is not correlated to the number of physical positions. It rather limits how many steps the user can apply when turning the rotary knob.

• The selected value depth is correlated to the update interval. A large update interval enables the user to turn the knob further and thereby

The movement (e.g. 1 step clockwise) influences the function (e.g.

increase volume), not the physical position of the device.

Comments • The value transmitted is the number of steps/moves since the last

The InterDomainController is a "virtual helper composition" (see chapter [5\)](#page-12-0). It is not intended for usage within real-world AUTOSAR systems. It is merely a placeholder taking the role of the various proprietary and highly system specific Application Controllers

The InterDomainController composition is responsible for handling all communication between the standardized AUTOSAR application service ports and the Ports of the

For all the user input required by the standardized AUTOSAR application services it provides a Port which provides the required user input. For the feedback to the user

17 of 20 Document ID 272: AUTOSAR\_CP\_EXP\_AIHMIMultimediaAndTelematics

<span id="page-16-0"></span>**5.1.4 Multi state output interface**

<span id="page-16-1"></span>**5.1.5 Boundless rotary knob interface**

start/stop position).

transmitted value.

making more steps.

<span id="page-16-2"></span>**5.2 InterDomainController Composition**

a real-world system would include (see Figure [5.2\)](#page-13-0).

ButtonPanel (see [5.1\)](#page-14-0).

**Boundless rotary knob interface**

**Multi state output interface**

Multimedia and Telematics Domain

which is being provided by the standardized AUTOSAR application service Ports it

A real-world application controller would map the application services' user in- and output to UI-Devices. As mentioned in chapter [5](#page-12-0) standardizing such a mapping is not in the scope of AUTOSAR. Therefore, the InterDomainController does not have a corresponding UI-Device attached to it for each and every required/provided user input/output. It only has one port for each standardized UI-Device interface to indicate

18 of 20 Document ID 272: AUTOSAR\_CP\_EXP\_AIHMIMultimediaAndTelematics

provides corresponding RequiredPorts.

which role it takes in the overall architecture.

Multimedia and Telematics Domain

Several widely used terminologies need to have a unique and shared definition in the

**Application** A software (or program) that is specified to the solution of a problem of

**Domain** Set of vehicle functions put together with reference to a certain semantic

**Architecture** The fundamental organization of a system embodied in its components,

**Global HMI Logic** The allowed and desired sequence of user interactions between

**Specific HMI Logic** The allowed and desired sequence of user interactions within a

19 of 20 Document ID 272: AUTOSAR\_CP\_EXP\_AIHMIMultimediaAndTelematics

**Modality** The type of output channel to the user, e.g. audio or video output.

An Application has a functional part (Application Service) and an HMI / Behaviour

homogeneity. In AUTOSAR, there are 5 functional domains: Body and comfort, power train, chassis, P&P safety, HMI/Telematics/Multimedia. A domain may be

their static and dynamic relationships to each other, and to the environment, and

an end user requiring information processing for its solution.

<span id="page-18-0"></span>**6 Glossary**

scope of this document.

part (Application Controller).

divided into sub domains.

given application.

the principles guiding its design and evolution.

various applications in the system.

**HMI logic** The allowed and desired sequence of user interactions.

Multimedia and Telematics Domain

<span id="page-19-1"></span>[1] Explanation of Application Interfaces of the Body and Comfort Domain

20 of 20 Document ID 272: AUTOSAR\_CP\_EXP\_AIHMIMultimediaAndTelematics

AUTOSAR\_CP\_EXP\_AIBodyAndComfort

<span id="page-19-0"></span>**7 References**

Multimedia and Telematics Domain