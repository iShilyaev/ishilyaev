# TeploZver from brand concept to a custom WordPress website

[Русская версия](README.md) · [All case studies](../../README.en.md)

**Website:** [teplozver.ru](https://teplozver.ru/)\
**Industry:** residential heating system design and installation in the Moscow region.\
**My role:** brand development, UX/UI design, frontend and backend development, CMS integration.

I built TeploZver from the ground up, taking it from an initial idea, name, logo, and color palette to a WordPress website with a custom theme, editable content, and an interactive lead questionnaire. The project brought together the company's visual identity, service presentation, and technical implementation.

## The challenge

The company needed a brand and a website to present its heating design and installation services. The website had to explain the offer clearly, demonstrate the team's experience, and help homeowners request an estimate.

Customers in this field need to understand the process: what system design includes, how installation works, which options suit their home, and what information is needed for an estimate. I structured the website around an introduction to the company, completed projects, answers to common questions, and several ways to get in touch.

## Brand development

I started with the name TeploZver, written as «Теплозверь» in Russian. It combines a direct reference to warmth with a memorable association with strength and reliability. I then developed the logo and the website's visual identity.

The palette combines terracotta and copper accents with graphite and light, warm backgrounds. These colors connect domestic comfort with the materials and equipment used in heating systems.

Core interface colors:

| Color | Value | Application |
| --- | --- | --- |
| Terracotta | `#C74B28` | Buttons and primary accents |
| Copper | `#A76E4D` | Secondary accents and details |
| Graphite | `#202321` | Dark surfaces and composition elements |
| Off-white | `#FCFBF8` | Light surfaces and contrasting elements |

I paired Playfair Display for expressive headings with Manrope for body copy and interface elements. The logo, typography, icons, imagery, and colors established a consistent visual language across the website.

## Structure and user journeys

I designed the landing page to guide visitors from understanding the service to requesting an estimate. The opening section introduces the company's offer. Subsequent sections explain its advantages, present the team and completed projects, describe the process, and answer common questions.

I provided separate contact flows for different needs: heating design or installation estimates, callback requests, reviews of existing estimates, and partnership inquiries from interior designers. I also implemented forms for customer reviews and job applications.

The project gallery includes filters by house size and boiler room category, project details, and photo viewing. Reviews and team profiles use carousels, with an enlarged image viewer for review photos.

## A questionnaire that gives inquiries context

I developed a step-by-step questionnaire to collect key information about the property:

1. Construction stage.
2. Floor area.
3. Planned heat source.
4. Heating system type.
5. Equipment availability.

After answering the questions, visitors provide their contact details and choose their preferred contact method. The estimate review flow also accepts PDF, JPG, or PNG uploads up to 10 MB.

The questionnaire gives the specialist useful context alongside the customer's contact details. It collects information for a subsequent estimate; a specialist determines the engineering costs.

I implemented the interface in JavaScript and moved submission handling into a dedicated WordPress plugin with a REST API endpoint. The implementation includes client and server validation, error and submission states, upload restrictions, and an interval between successful submissions from the same IP address. The server composes an email containing the answers, contact details, and a link to the uploaded file.

## Custom WordPress theme and architecture

I developed the TeploZver theme with separate PHP section templates and modules for assets, data access, and SEO markup. Interactive features on the public website use vanilla JavaScript.

I implemented 12 custom Gutenberg blocks for editing the home page. Depending on the section, they expose text, images, and display settings, while dynamic sections render content stored in the CMS. This preserves the overall design and allows the supported fields to be updated through the WordPress editor.

I placed content functionality in the `teplozver-core` plugin. It registers five custom post types: projects, reviews, specialists, work stages, and FAQs. I used Advanced Custom Fields for structured editing and added administration settings and JSON seed imports.

The questionnaire handler lives in a separate plugin, `teplozver-quiz`. This separation keeps presentation, content structure, and lead processing distinct and makes future changes easier to manage.

I integrated standard forms through Contact Form 7 and styled them to match the website. For local development, I prepared a Docker Compose configuration with WordPress, MySQL, phpMyAdmin, and WP-CLI.

## Responsive behavior and technical details

I refined the navigation, opening section, benefit cards, gallery, and questionnaire for mobile screens. Carousels support touch interaction. Dialogs support Escape to close and move focus to form controls when opened.

The main image uses WebP with a separate version for smaller screens and priority loading for the opening section. Selected secondary images use lazy loading. Asset versions based on file modification times help browsers pick up updated CSS, JavaScript, and images when changes are released.

I added page metadata, Open Graph and Twitter Cards for shared links, and Schema.org structured data in JSON-LD format. I also integrated Yandex Metrica and successful form submission goals, including the questionnaire, to provide a basis for analyzing inquiries.

## Technology stack

| Area | Tools |
| --- | --- |
| CMS and backend | WordPress, PHP, WordPress REST API |
| Frontend | HTML, CSS, JavaScript |
| Content management | Gutenberg, custom blocks, Custom Post Types, Advanced Custom Fields |
| Forms | Contact Form 7, custom questionnaire handler, WordPress Mail API |
| Local environment | Docker Compose, MySQL, phpMyAdmin, WP-CLI; PHP 8.3 in the container configuration |
| Analytics and SEO | Yandex Metrica, Schema.org JSON-LD, Open Graph, Twitter Cards |
| Visual system | Playfair Display, Manrope, SVG icons, WebP |
| Version control | Git |

## Outcome

The company gained a name and visual identity, together with a website presenting its services, project portfolio, team, and customer reviews. Several contact flows serve different visitor needs. Content is organized in WordPress, and questionnaire submissions include the information needed to start a customer conversation and prepare an estimate.

My contribution covered the full project lifecycle: brand development, interface design, responsive implementation, a custom theme and plugins, content management, forms, analytics, and technical SEO foundations.

## Short portfolio description

Built TeploZver from the ground up, from the initial idea, name, logo, and color palette to a custom WordPress website. Designed the interface and developed a responsive theme, custom Gutenberg blocks, and plugins for content management and lead processing. Implemented a five-question lead flow with estimate uploads, an interactive project gallery, contact forms, and Yandex Metrica goals, bringing the brand, user journeys, and technical implementation into one product.
