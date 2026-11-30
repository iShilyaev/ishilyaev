# Livewoman — VK Mini App

[Русская версия](README.md) · [All case studies](../../README.en.md#web-apps)

**Product:** a VK Mini App for preliminary registration for the “Woman Who Lives” program.\
**Industry:** a women's retreat program in Krasnaya Polyana, with program introduction and inquiry collection.\
**My role:** frontend and backend development, user interfaces, questionnaire logic, VK and Resend integrations, and Docker build setup.

I developed Livewoman with Next.js, React, and TypeScript. I built a step-by-step questionnaire that introduces the program, collects participants' needs and readiness to travel, explains the terms, and invites them to leave their contact details for a personal conversation. I connected the interface to server-side submission handling, email notifications, and messages to administrators in VK.

## The challenge

The program runs in small groups, so the organizer speaks personally with prospective participants before inviting them to a retreat. The application needed to prepare for that conversation by explaining the format, presenting the price, and collecting initial information alongside contact details.

I structured the interface around short, sequential steps. Participants needed options to express interest, learn more, or return later. The organizer needed their answers included in each inquiry to provide context for the conversation.

## Questionnaire and branching flows

I implemented a welcome screen, questions, informational steps, a contact form, and a completion screen. A step counter and progress bar show advancement, while the program title button lets participants restart the questionnaire.

The questionnaire collects four groups of answers:

1. The participant's current situation and needs.
2. Interest in the program format.
3. Readiness to travel.
4. Response to the participation cost.

Before asking about price, the application explains what is included: accommodation, meals, practices, and guidance. The price response determines the next screen. Participants ready to continue proceed toward the contact form; those seeking more information receive an additional explanation first. If the price is currently unsuitable, the application offers links to follow the VK community or return later.

This connects the program introduction and inquiry collection in one flow with several possible endings.

## Contact form and submission states

I built a form for the participant's name, phone number, and preferred messaging app. I added client-side required-field validation, inline errors, and error clearing as fields are edited.

For Russian phone numbers, I implemented an input mask and normalization before submission. I handled Backspace and Delete around parentheses, spaces, and hyphens so the form removes the corresponding digit and restores the cursor position. Mobile inputs use the phone keyboard and support name and phone autofill.

The submit button is disabled while a request is in progress. If the request fails, the entered details remain in the form so the participant can retry. After a successful server response, the application shows a thank-you screen explaining that the organizer will review the answers and get in touch.

## Server-side handling and email

I implemented the submission endpoint with Next.js Route Handlers. It checks the basic request structure and prepares a notification containing contact details, questionnaire answers, and the submission time. Email timestamps use Moscow time, and phone numbers are formatted for readability.

I integrated Resend for email delivery with support for multiple recipients. Messages include plain-text and HTML versions, with user-provided values escaped before insertion into HTML. Question labels and answer order are defined on the server to keep notifications consistent.

Email is the primary notification channel. When the VK integration is configured, the server also sends a message to administrators in VK.

## VK Bridge and community messages

I integrated VK Mini App initialization through VK Bridge and built a separate screen for configuring community notifications. It lets users allow messages from the community, request a community token, and inspect the configuration status.

The token is sent to the server, which checks it against the configured community and validates it through the VK API. Configuration supports two sources: environment variables and a server-stored token obtained through Bridge.

Notification recipients can be specified as numeric IDs, IDs with the id prefix, or profile screen names resolved through the VK API. Before sending, the integration checks whether each recipient has allowed messages from the community. Errors are collected per recipient, and failures in the additional VK channel do not interrupt server completion after the email call.

## Interface and responsive layout

I implemented a shared card layout, screen shell, buttons, step indicators, and progress bar. These components keep questions, informational screens, and the contact form visually consistent while allowing each step to have its own content.

The interface uses warm light backgrounds, gold accents, Prata for expressive typography, and Open Sans for body text. I organized SCSS styles with shared variables and separate modules for interface sections.

For mobile screens, I adjusted spacing, heading sizes, and decorative elements. The application shell accounts for the dynamic viewport height, and longer content can scroll within the card. The completion screen has a separate composition with a photograph.

## Architecture and build setup

I centralized flow management in a React reducer covering the active screen, collected answers, submission status, and request errors. Screen transitions and actions use TypeScript types, and screens are connected through a component registry. Answers remain in state during a single questionnaire session.

I separated screen presentation from transition logic, the contact form, and server integrations. Standard React tools and the Fetch API are sufficient for this application's scope.

I prepared a Docker configuration with separate stages for dependency installation, the Next.js build, and the production server. Email and VK settings are supplied through environment variables.

## Technologies

| Area | Tools |
| --- | --- |
| Application | Next.js 16, App Router, React 19, TypeScript |
| Interface | SCSS, CSS variables, responsive layout, Prata, Open Sans |
| State and forms | React reducer, React hooks, client-side validation, phone input mask |
| Server-side logic | Next.js Route Handlers, Node.js, Fetch API |
| VK | VK Mini Apps, VK Bridge, VK API, community messages |
| Email | Resend, plain-text and HTML messages |
| Build and environment | Docker, multi-stage build, environment variables |

## Outcome

I implemented a mini app that guides participants from learning about the program to submitting an inquiry for a personal conversation. The questionnaire combines questions, explanations of the terms, and several continuation paths. Contact details are submitted together with the answers so the organizer can consider each participant's needs and readiness during follow-up.

My contribution covered the client and server: the interface, flow management, contact form, email composition, VK messaging integration, community token setup screen, and Docker build.

## Short portfolio description

Developed Livewoman, a VK Mini App for preliminary registration for a women's retreat program. Built a branching questionnaire, responsive interface, contact form with a phone input mask, and server-side submission handling. Integrated Resend for email and VK community messages for administrator notifications, and created a community token setup screen using VK Bridge. Prepared the Docker build. Stack: Next.js, React, TypeScript, SCSS, Node.js, and VK API.
