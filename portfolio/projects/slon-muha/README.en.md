# Slon i Mukha: migrating from Tilda to WordPress and expanding an agency website

[Русская версия](README.md) · [All case studies](../../README.en.md#wordpress)

**Project:** the Slon i Mukha marketing agency website.\
**Industry:** online advertising, website development, and lead generation.\
**My role:** Tilda migration, responsive frontend and backend development, custom WordPress theme development, website expansion, and content management setup.

I migrated the Slon i Mukha agency website from Tilda to WordPress, preserving its visual identity and expanding its functionality. I developed a custom theme and added a portfolio with detailed case studies, a blog, service and specialist pages, inquiry forms, and CMS controls for core website information.

## The challenge

The agency needed to move its existing website to WordPress and prepare it for further development: publishing project work, expert articles, and additional pages. The migration needed to maintain visual continuity and connect services, case studies, and team members within a shared structure.

I organized the website so visitors could explore a service, review relevant work, learn about the specialists, and submit an inquiry. For the agency, I provided content management through the WordPress administration panel.

## Tilda migration and responsive interface

I recreated the original website's presentation in a custom WordPress theme, carrying over the composition of its main sections, typography, imagery, brand accents, and interface elements. I adapted the pages for desktop and mobile screens, refining navigation, cards, forms, and content layouts.

I implemented carousels, tabs, expandable FAQ sections, and inquiry modals. I integrated PhotoSwipe for viewing project screenshots, certificates, and diplomas. Shared interface elements keep the home page and internal pages visually consistent as the website grows.

## Structure and user journeys

I expanded the website and connected its main sections:

- **Home page:** an introduction to the agency, services, team, portfolio, and reviews.
- **Services:** dedicated pages with offers, pricing, process descriptions, case studies, and inquiry forms.
- **Portfolio:** a case study catalog, categories, and detailed project pages.
- **Blog:** topic sections and articles with authors, a table of contents, and inquiry forms.
- **Specialists:** individual profiles with experience, education, descriptions, and certificates.
- **Contact and legal pages:** agency information and documents related to website use and data processing.

The main journey starts with a service or a piece of content relevant to the visitor. Service pages present related work and team members. Articles connect readers with the author's profile and provide forms for requesting recommendations or an advertising audit. Inquiry forms are available at several points along this journey.

## Portfolio and detailed case studies

I added a portfolio system with sections for different services, case study categories and subcategories, project cards, and detailed pages. The catalog provides category navigation, while service pages display carousels of relevant work.

I created card layouts for project stories, websites, and logos. Each case study can include a cover, a short card description, a full article, a link to the client's website, and a screenshot gallery. Longer articles receive a table of contents generated from their headings.

I connected portfolio sections to services and project collections to case study categories. This allows a project to appear in both the catalog and the relevant service section without maintaining separate copies of its content.

## Blog and expert content

I developed a blog with topic navigation and article cards. Article pages display the author, publication date, cover image, and estimated reading time. I added an automatic table of contents with section links and related articles from the same category.

I connected article authors to agency specialist profiles. Their photos and professional information appear in article cards and author sections, bringing publications and team profiles into the same content structure.

For articles about marketing and Yandex Direct, I added inline forms for requesting recommendations and advertising audits. Their visibility depends on the article category, placing these forms in the relevant topic sections.

## Custom WordPress theme and content management

I developed a custom theme with dedicated templates for the main page types. I registered custom post types for services, specialists, portfolio sections, and case studies, with taxonomies for classifying projects. Additional fields and relationships use Advanced Custom Fields.

I added custom Gutenberg blocks for the portfolio, reviews, team, specialist banners, inquiry forms, and audit offers. Dynamic blocks retrieve their information from the CMS, allowing specialist and project details to be updated centrally.

I moved contact details, social links, and company information into shared settings. Separate controls manage promotions and audit offers: offer text, deadlines, and prices are reused in the relevant home page and service page blocks. This reduces repeated edits when shared information changes.

## Inquiry forms and technical setup

I integrated Contact Form 7 and prepared separate forms for the home page, services, consultations, articles, footer, and callback requests. Each scenario has its own fields and email subject, and submissions include the URL of the originating page.

I implemented Schema.org structured data for the organization, articles, services, and specialists. I also added compatibility with Yoast SEO: when the plugin is enabled, the theme extends its graph with website-specific information and disables its standalone markup output to prevent duplication.

For local development, I prepared a Docker Compose environment with WordPress, MySQL, phpMyAdmin, and WP-CLI. I added initial content scripts for pages, services, case studies, and other content to reproduce the website structure in the development environment.

## Technologies used

| Area | Tools |
| --- | --- |
| CMS and backend | WordPress, PHP |
| Interface | HTML, CSS, JavaScript, responsive layouts |
| Content management | Gutenberg, custom blocks, Custom Post Types, taxonomies, Advanced Custom Fields |
| Forms | Contact Form 7 |
| Galleries | PhotoSwipe |
| SEO | Schema.org JSON-LD, Yoast SEO integration |
| Local environment | Docker Compose, MySQL, phpMyAdmin, WP-CLI |

## Outcome

The agency received a WordPress website with its visual identity preserved and its content structure expanded. The portfolio supports project work and detailed case studies, the blog supports expert publications, and service and specialist pages provide more room to present the agency's offer and team.

Services, projects, and authors are connected, while shared information and reusable sections are managed through the CMS. The website provides a foundation for ongoing publishing: new case studies, articles, and specialist information can be added through the administration panel.

My contribution covered the Tilda migration, custom WordPress theme and responsive interface development, new sections, content organization, form integration, and technical preparation for further website development.

## Short description for a portfolio card

Migrated the Slon i Mukha marketing agency website from Tilda to WordPress, preserving its visual identity and expanding its functionality. Developed a custom responsive theme and added a portfolio with detailed case studies and galleries, a blog with authors and a table of contents, and service and specialist pages. Set up content management with Gutenberg and ACF, inquiry forms, and structured data with Yoast SEO support.
