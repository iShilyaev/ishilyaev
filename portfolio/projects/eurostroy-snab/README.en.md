# Eurostroysnab and PKF ASPECT-STROY from visual concept to website and rebranding

[Русская версия](README.md) · [All case studies](../../README.en.md#eurostroy-snab)

**Website after migration:** [pkf-aspect.ru](http://pkf-aspect.ru/)\
**Previous domain:** [e-stroisnab.ru](http://e-stroisnab.ru/)\
**Industry:** building materials supply for construction companies.\
**My role:** visual concept and logo design, color palette development, UX/UI, frontend and backend development, CMS integration, visual updates, and domain migration.

I developed a website for building materials supplier Eurostroysnab, taking it from a visual concept, logo, and color palette to a responsive interface and a custom WordPress theme with a catalog and estimate request form. I later adapted the project for PKF ASPECT-STROY, redesigning the color scheme, updating the visual presentation and company information, and migrating the website from e-stroisnab.ru to pkf-aspect.ru.

## The challenge

The company needed a website to introduce its business, present its product range, and collect specific supply inquiries. B2B customers need to understand product categories, cooperation terms, manufacturers, and how to request an estimate.

I structured the website around these needs. The opening section combines the company's offer with an estimate request form, while subsequent sections explain the product range, advantages, process, completed projects, and office contacts.

## Concept and visual identity

I developed the visual concept, logo, and color palette. The interface combines dark graphite surfaces, prominent typography, and contrasting accents. Images of construction sites and materials establish the industry context, while highlighted buttons and form elements guide visitors toward an inquiry.

The original version used an orange accent. When the project transitioned to PKF ASPECT-STROY, I redesigned the palette and replaced orange with green. The dark foundation and composition maintained a consistent interface, while the new accent aligned the website with the updated company identity.

Core colors across the two versions:

| Color | Value | Application |
| --- | --- | --- |
| Orange | `#FF6B00` | Primary accent in the original version |
| Green | `#509032` | Primary accent after the visual update |
| Graphite | `#1F2426` | Dark surfaces and contrasting sections |
| Gunmetal | `#353E43` | Main background and composition elements |
| Light gray | `#C5CCD1` | Secondary text on dark backgrounds |

I used Montserrat for headings and Roboto for body text and form controls. Accent colors are defined through CSS variables, with shades, transparency levels, and gradients derived from the base color. This made it possible to update buttons, links, icons, and decorative elements consistently during the palette change.

## Structure and user journeys

I designed a landing page with sections for the company, advantages, product range, cooperation process, completed projects, FAQs, and offices. Product categories appear in a carousel with product lists, while project cards describe completed supply work.

The main journey leads from exploring the product range to requesting an estimate. I placed the form in the opening section and linked to it from calls to action elsewhere on the page. Visitors can select several products, specify quantities, and send the request details alongside their company information.

## Estimate request form and integrations

I developed a form with category and product selection, controls for adding and removing rows, quantity changes, and total cost calculation. Product lists and prices come from WordPress, connecting the catalog and the form to the same data.

I integrated DaData suggestions for Russian tax IDs and company names. Visitors can also attach a company details document in DOC, DOCX, PDF, RTF, or ODT format, up to 15 MB, providing business information alongside their inquiry.

Submissions use the WordPress AJAX API. Server-side handling includes required field, email, and nonce checks, attachment restrictions, and recalculation using prices stored in the CMS. Order items and contact details are sent by email, with the company document attached. I also implemented Telegram notifications for faster follow-up. Notification recipients are managed in theme settings, and Telegram delivery uses a configured bot.

## Custom WordPress theme and content management

I developed the `eurostroysnab` theme with separate PHP section templates, responsive styles, and JavaScript interactions. The home page is assembled from section shortcodes, with a separate template for internal pages.

I registered custom post types for products, projects, offices, and FAQs. Product categories use a taxonomy, and additional fields use Advanced Custom Fields. The CMS supports editing product prices, category images, office details, and project content. Categories can be hidden from the product range section while remaining available in the estimate form.

Theme settings expose the logo, contact details, and notification recipients. Navigation menus are also managed through WordPress, allowing core company information to be updated without editing templates.

## Rebranding and domain migration

After developing the original website, I handled the next stage of the project: the transition from Eurostroysnab to PKF ASPECT-STROY.

This included:

- Redesigning the color scheme and replacing orange accents with green.
- Updating the logo presentation and its appearance in the interface.
- Replacing the company name and information in the relevant website sections.
- Migrating the website from **e-stroisnab.ru** to **pkf-aspect.ru**.

My work therefore covered both the original website development and its subsequent adaptation to a different brand and domain.

## Responsive behavior and technical details

I refined the mobile navigation, opening section form layout, product rows, and section cards. Carousels support touch interaction, and secondary catalog images use lazy loading.

CSS and JavaScript versions are based on file modification times so browsers pick up updated assets after changes are released. For local development, I prepared a Docker Compose environment with WordPress, MySQL, and phpMyAdmin.

## Technology stack

| Area | Tools |
| --- | --- |
| CMS and backend | WordPress, PHP, WordPress AJAX API |
| Frontend | HTML, CSS, JavaScript |
| Content management | Custom Post Types, taxonomies, Advanced Custom Fields, shortcodes, WordPress Customizer |
| Forms and integrations | DaData, WordPress Mail API, Telegram Bot API, document uploads |
| Local environment | Docker Compose, MySQL, phpMyAdmin; PHP 8.2 in the container configuration |
| Visual system | Montserrat, Roboto, SVG icons, CSS variables |
| Version control | Git |

## Outcome

The company gained a website with a custom visual identity, an editable catalog, and a form that gives the sales team selected products, quantities, an estimated total, and customer company details. WordPress brings product, project, office, and FAQ management together.

My contribution covered the concept, logo, initial palette and subsequent color redesign, interface design, responsive development, CMS integration, and external services. In a separate phase, I adapted the website for PKF ASPECT-STROY and migrated it from e-stroisnab.ru to pkf-aspect.ru.

## Short portfolio description

Developed a website for building materials supplier Eurostroysnab, creating the concept, logo, and color palette, designing a responsive interface, and building a custom WordPress theme. Implemented an editable catalog, a multi-product estimate request form, DaData suggestions, and email and Telegram notifications. Later redesigned the color scheme and visual presentation for PKF ASPECT-STROY, updated company information, and migrated the website from e-stroisnab.ru to pkf-aspect.ru.
