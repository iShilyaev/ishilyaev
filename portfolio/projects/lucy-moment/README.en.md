# Lucy Moment — Telegram Mini App

[Русская версия](README.md) · [All case studies](../../README.en.md#web-apps)

**Industry:** an application inside Telegram for expressing a wish, scheduling a moment, and completing a short attention ritual.\
**My role:** fullstack developer, application architecture, user interfaces, server API, Telegram and OpenAI integration, an admin panel, and deployment preparation.\
**Status:** an MVP with the core free flow. Premium and payment logic is implemented on the server; the current interface shows a Premium placeholder, and follow-up is disabled.

I developed Lucy Moment with Next.js, React, and TypeScript as a single fullstack application. My work covered the journey from Telegram sign-in and wish creation to AI refinement, scheduling, bot notifications, and ritual completion. I also built the PostgreSQL data model, time-window calculations, an admin panel for managing AI, and server modules for subscriptions and payments.

## The challenge

Users describe a wish or an internal state, and Lucy offers an alternative wording and schedules a short ritual. The product needed a calm pace: short texts, sequential screens, pauses, and a small number of actions at each step.

The challenge was to connect this experience to server state, the user's time zone, and Telegram notifications. AI integration required keeping the final choice with the user, providing a way to continue when the external service fails, and giving the team tools to adjust prompts and inspect responses.

## Telegram sign-in and restoring the user journey

I integrated the Telegram Mini App SDK, application initialization, viewport expansion, and `initData` in API requests. On the server, I implemented Telegram signature verification and user-profile lookup. During onboarding, users confirm or change their name, while the application detects and saves their time zone.

At launch, the application loads the profile, active wish, and current Moon phase. It uses this data to restore a draft, display a scheduled moment, or open the ritual within its available time window. I added bot links to the ritual, wish creation, and history. A separate configuration supports local development in a regular browser.

## Wish creation and AI refinement

I built the screen sequence for the daily context, wish input, wording checks, variant selection, and scheduling. The daily context and text input have separate screens so each step serves one purpose. Drafts are stored on the server and can be restored on the next visit.

For the free flow, I integrated text classification through OpenAI to distinguish internal states from external events. When a wish describes an event, the interface asks users to shift the focus toward how they want to feel. Once the text is accepted, Lucy offers an alternative; users can keep their original wording, select the AI version, or request another variant within the generation limit.

I implemented local fallbacks for API errors, empty responses, and missing credentials. Classification includes text-pattern checks, and an unsuitable rephrasing can be replaced with a local variant. Requests, responses, errors, and fallback usage are recorded in the database for review.

## Scheduling and the moment lifecycle

I implemented server-side scheduling with `astronomy-engine` and product rules. The algorithm determines one of four Moon phases and its stage, creates a one-hour window in the user's time zone, and stores the assignment. Scheduling runs in application code; AI handles text.

After users confirm their wording, the application shows a separate scheduling screen with an animation and a pause, followed by the date and time. I connected the interface to wish statuses: draft, scheduled, completed, and missed. Creating a new wish includes checking for an existing active process, while elapsed moments are marked as missed.

In the Premium server module, I also implemented matching rules for the selected theme's planet, weekday, and zodiac sign. The resulting level affects a small time adjustment within the configured range. Paid-theme selection is disabled in the current user interface.

## Bot notifications and the ritual

I connected the Telegram Bot API to a scheduler that checks time windows. I implemented a notification when a moment begins, a reminder while its window remains open, and a separate message after a missed moment. Buttons open the ritual or home screen according to the scenario.

I added a delivery log with statuses and errors, together with a check for a previously recorded successful notification before sending. The scheduler also updates wish statuses after their windows close, connecting bot messages to the state displayed in the Mini App.

I built the ritual as a five-phase sequence with pauses, a delayed button, and a press-and-hold interaction. It uses pointer events, `requestAnimationFrame` for progress, and Telegram haptic feedback with changing intensity where available. After the hold, the application sends completion to the server and returns to the home screen. Completed wishes appear in “My moments” with their text and date.

## Admin panel and AI management

I developed a separate admin panel with authentication and viewer, editor, and superadmin roles. Access distinguishes viewing data, editing prompts, and managing administrators.

For prompts, I built a catalog, editing for the main text and additional blocks, warnings for missing variables, and reset to defaults. Changes are stored in PostgreSQL and applied without redeploying the application. The audit history records the author, previous and new text, and a change comment.

The AI request log includes filters by type, user, date, and error presence. Detailed records show the system and final prompts, model response, and fallback usage. User details include wishes and assigned moments, allowing individual journeys to be reviewed alongside generation results.

## Subscription and payment server modules

I implemented YooKassa checkout creation, payment-state persistence, and webhook processing for payments awaiting capture, successful payments, cancellations, and refunds. Payment creation uses an idempotency key, and incoming events are stored with a duplicate-processing check.

I connected successful payments to access periods: a new purchase extends an existing period, and expired subscriptions return users to the free tier. For local verification, I prepared a sandbox checkout and webhook simulation without calling the payment provider.

The current “Precise moments” section displays a placeholder. Server-side follow-up generation and delayed post-ritual notifications are also implemented, but the scheduler invocation and Mini App screen are disabled. These modules form part of the technical scope and require separate verification before the complete user journey is enabled.

## Architecture and deployment preparation

I organized the application around Next.js App Router, with client-side Mini App screens, server Route Handlers, and admin pages in one project. I separated moment calculations, AI, Telegram, subscriptions, and prompt logic. Data uses Prisma and PostgreSQL, while Zod validates request parameters.

I prepared a multi-stage Docker build and Docker Compose configuration with a separate cron service. The configuration targets Timeweb Cloud Apps with an external PostgreSQL database and applies migrations when the application starts. Local development includes PostgreSQL in Docker, hot reload, and support for running the core flow without external AI or payment services.

I added unit tests for time-window calculations, Premium matching rules, subscription periods, delayed-notification timing, and payment helpers. Full integration testing for payments and notifications, scheduler load testing, and ritual checks on real devices remain separate launch-preparation tasks.

## Technologies used

| Area | Tools |
| --- | --- |
| Application | Next.js 14, App Router, React 18, TypeScript |
| Styling | Tailwind CSS, CSS animations, custom UI components |
| Server and data | Next.js Route Handlers, Prisma, PostgreSQL, pg, Zod |
| Telegram | Mini App SDK, initData verification, Bot API, haptic feedback |
| AI | OpenAI, GPT-4o mini, local fallbacks, generation logs |
| Scheduling | astronomy-engine, Intl, time zones, time-window rules |
| Admin panel | Access roles, prompt editor, audit history, AI logs |
| Payment module | YooKassa, webhook events, access periods, local sandbox |
| Checks and deployment | Vitest, ESLint, TypeScript, Docker, Docker Compose, Timeweb Cloud Apps |

## Result

I implemented the fullstack foundation of Lucy Moment: Telegram sign-in, wish creation and AI refinement, scheduling, bot notifications, the ritual, and completed-moment history. The user journey is connected to server state and accounts for time zones, return visits, and missed windows.

A separate part of my contribution was the admin panel, which supports prompt changes without deployment and generation review in the context of individual users. I also prepared monetization server modules, a local payment sandbox, and container deployment configuration. The current MVP focuses on the free flow; enabling Premium and follow-up requires completing their integration verification.

## Short description for a portfolio card

Developed Lucy Moment, a Telegram Mini App built with Next.js, React, and TypeScript, as a fullstack developer. Implemented Telegram sign-in, wish creation and AI refinement, scheduling based on Moon phases and user time zones, bot notifications, a press-and-hold ritual with haptic feedback, and completed-moment history. Built an admin panel with prompt editing and AI logs, plus subscription and YooKassa server modules with a local sandbox. Prepared Docker deployment; the current MVP uses the free flow.
