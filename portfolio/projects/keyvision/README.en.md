# Keyvision — SaaS property management platform

**Industry:** PropTech, SaaS for residential and commercial property management.\
**Geography:** Australia, the UAE, Japan, Indonesia, and New Zealand.\
**Product:** an administrative dashboard and a web portal for residents and building occupants.\
**My role:** frontend development within a team, implementing and maintaining business features, API integration, and UI automation tests.\
**Period covered by this case study:** March 2021–July 2025.

I developed the frontend of Keyvision, a SaaS platform connecting property management operations with everyday building services. My contribution covered facility and locker bookings, calendars and events, payment methods, user onboarding, electronic access interfaces, and branded portal variants for individual properties.

A defining aspect of the project was working on both sides of the same workflow. A manager configures a resource and handles requests in the dashboard; an occupant selects an available time and submits a booking in the portal. I worked on both interfaces, taking each property's rules and backend API data into account.

## The challenge

Property management teams need to manage buildings, communicate with residents and tenants, handle requests, and oversee access and shared facilities. Building occupants need straightforward ways to book a facility, find events, order a key, or use a service.

These workflows depend on property settings: enabled modules, facility schedules, pricing plans, booking restrictions, and branding. The platform needs to support residential and commercial properties with different feature sets.

My work involved translating these rules into forms, calendars, lists, status displays, input validation, and user actions.

## Two frontend applications

The administrative dashboard uses React, JavaScript, and MobX, with React Router and Webpack. The web portal uses Next.js App Router, React, and TypeScript, with Tailwind CSS and SCSS for styling.

I developed business features in both applications, following their existing conventions. The dashboard organizes data through MobX stores; the portal uses React Context and API modules, with TanStack Query in some sections. My work included adapting screens to API changes, handling errors, and aligning displayed statuses with server data.

Changes to shared workflows required considering both interfaces: settings available to a manager needed to be reflected correctly in the portal's user actions.

## Facility bookings

I implemented and refined general and reserved bookings, including lists, detail views, creation forms, calendars, cancellation, and reporting screens.

In the portal, users select a facility, date, start time, duration, and additional services. The form accounts for operating hours, occupied intervals, blocked dates, minimum and maximum duration, capacity, and minimum booking notice. I also refined same-day availability and date presentation using the property's time zone.

For paid workflows, I worked on the cost summary, bond display, payment method selection, and acceptance of booking terms. When a card is required, the interface directs the user to add a payment method in their profile.

On the management side, I developed lists and calendars, booking details, logs, filters, counters, and pagination. This connects a user's request with its subsequent handling in the dashboard.

## Lockers and booking plans

I developed and refined locker management, including locker types, settings, assignment of individual lockers, booking plans, request lists, and detail views.

In the portal, I worked on selecting a locker type, pricing plan, and booking period. This differs from booking a facility for a few hours: a plan defines a price and duration in days, while availability depends on the selected period and blocked dates. The interface includes a summary, payment method, request statuses, and cancellation.

I worked on checking booking periods against holidays and blocked dates, displaying prices, and handling booking states. I also refined the related dashboard settings and reporting views.

## Payment methods and Stripe

I implemented and developed the profile's payment method section: adding a card, viewing saved methods, and selecting a default. Payment details are entered through Stripe Elements, including card and billing address fields.

The client creates a payment method through Stripe and submits its identifier to the backend API. Saved methods are then used in booking interfaces. The Stripe publishable key comes from the current property's settings.

My contribution included connecting profile settings with booking forms: displaying available cards, checking that a method exists when required, and using the selected method. Server-side payment processing is a separate part of the system.

## Calendars, events, and community

I developed project and event calendars, including forms, lists, filters, sorting, reports, and attendance displays. I worked on recurring events, recurrence rules, deletion of series entries, and calendar-format exports.

For events, I refined RSVP workflows, associated counters, and reporting views. In the portal, I worked on calendar pages, filters, and event data presentation.

I also contributed to Groups & Clubs, Local Area, the newsfeed, and service sections: creating and editing posts, group membership, reactions, categories, and featured content. These features complement building operations with everyday community communication.

## Electronic keys and access integrations

I worked on SafeTrust interfaces for electronic credentials, user assignment, statuses, integration settings, and reports. I refined related user-profile data, counters, and pagination.

For Salto, I contributed to reporting interfaces and property-level Salto KS connection settings. I also developed interfaces for physical key and fob orders, order history, and related documents.

This work covered the client side of the integrations: settings, forms, and data presentation through the platform API. User actions were connected to credential and order states returned by the server.

## Onboarding and branded portals

I developed and refined onboarding, including step navigation, additional information, emergency contacts, interests, pets, and vehicles. The flow accounts for property type, with different steps for commercial and residential buildings.

I worked on branded portal variants, including login, registration, introductory screens, button colors, and onboarding adaptations. A shared codebase supports property-specific styling through application variant configuration.

The product also supports property-level feature configuration. When developing booking sections, I accounted for enabled modules so that navigation and available actions matched the building's configuration.

## UI automation and maintenance

I added Cypress checks for bookings, calendars, lockers, and SafeTrust. These checks cover opening pages, switching tabs, displaying key interface elements, and navigating to record details.

These are smoke checks for navigation and interface availability. They help detect basic regressions in operational sections; actual payment collection and physical access require separate integration scenarios.

My long-term work on the project also included fixing dates, filters, counters, pagination, and status handling, as well as adapting sections to updated API contracts.

## Technologies

| Area | Tools |
| --- | --- |
| Administrative dashboard | JavaScript, React 16, MobX, React Router, Webpack |
| Web portal | TypeScript, React 18, Next.js 14 App Router |
| Styling | SCSS, Tailwind CSS, Reactstrap |
| State and API | MobX, React Context, TanStack Query, Axios, Fetch, REST API |
| Forms | React Hook Form |
| Dates and calendars | Moment.js, Moment Timezone, RRule, react-big-calendar, ICS |
| Payment interfaces | Stripe.js, React Stripe.js, Stripe Elements |
| Access integrations through the API | SafeTrust, Salto KS |
| UI checks | Cypress |

## Outcome

As part of the team, I implemented and developed connected workflows in the dashboard and user portal: from configuring facilities and lockers to submitting a booking, selecting a payment method, and handling the request on the management side.

My contribution also covered calendars, electronic keys, onboarding, and branded portal variants. Working across both frontend applications required keeping property rules, user actions, and API data presentation aligned across interfaces.

The project demonstrates my experience in sustained product development: implementing business logic, maintaining an existing React application, developing features with Next.js and TypeScript, and supporting integrations as the product evolves.

## Short portfolio description

Developed the frontend of Keyvision, a SaaS platform for residential and commercial property management with connected properties in Australia, the UAE, Japan, Indonesia, and New Zealand. Worked within a team on the React and MobX dashboard and the Next.js and TypeScript user portal. Implemented and refined facility and locker bookings, Stripe payment methods, calendars, SafeTrust and Salto KS interfaces, onboarding, and branded portal variants. Added Cypress checks for key sections.
