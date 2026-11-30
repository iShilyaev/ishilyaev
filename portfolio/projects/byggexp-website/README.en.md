# ByggExp — Public website

[Русская версия](README.md) · [All case studies](../../README.en.md#byggexp) · [Admin dashboard](../byggexp-admin-dashboard/README.en.md) · [Mobile app](../byggexp-app/README.en.md)

**Website:** [byggexp.se](https://byggexp.se/)\
**Industry:** public website for construction SaaS in Sweden and Scandinavia.\
**My role:** frontend development within a team, API integration, blog and content management, technical SEO, and deployment configuration.\
**My contribution period:** May–July 2026.

I developed the ByggExp public website, introducing the product and connecting visitors to its construction-company management platform. My contribution covered login and company registration, integrating the landing page into Next.js, a multilingual blog, article and SEO administration, and automated VPS deployment.

## The challenge

The public website needed to explain ByggExp's capabilities and help visitors start using the service: explore its features, register a company, or sign in to the dashboard.

The team also needed a way to publish articles and manage how pages appear in search results and social shares. I connected public pages to the product API and built interfaces for managing blog content and metadata without code changes for each publication.

## Login and company registration

I implemented and refined login and registration pages and connected them to the authentication API. The login form includes email and password fields, error feedback, and a submission state that prevents repeated requests while a call is in progress.

I simplified company registration to three fields: company name, user name, and email. I added required-field checks, API response handling, and a redirect to the admin dashboard through an authentication callback.

This connected the public website to the product journey, allowing visitors to move from learning about the service to creating a company account and entering the dashboard.

## Landing page integration in Next.js

I moved the updated landing page into the Next.js project, integrating TypeScript components, Sass styles, and visual assets. I connected the product introduction, features, pricing, calls to action, and contact sections into the main page.

I organized language-prefixed pages and connected Swedish, English, and Russian translation dictionaries. Shared header and footer components also served the blog, maintaining a consistent presentation across the website.

This brought the marketing pages and subsequent website features into one Next.js application.

## Multilingual blog

I built the public blog index and individual article pages. Article cards include a cover image, title, excerpt, tag, and date; article pages provide navigation, a cover image, and formatted content.

Content is fetched from the API on the server according to the page language. Unsupported languages and unavailable articles return a 404, while an index without articles displays an empty state. Dates are formatted for the visitor's language.

I connected the blog to the site's shared navigation and added links between the homepage, article index, and individual posts. I also provided redirects from blog addresses without a language prefix to a localized version.

## Article administration

I developed a dedicated content administration interface with login, a shared layout, a paginated article list, and separate creation and editing pages. The list shows each article's language, draft or published status, and update date.

I integrated Quill for headings, text formatting, lists, quotations, links, and images. The form includes the article title, slug, language, excerpt, tag, cover image, and publication status. Editors can save drafts and publish them later.

I connected creation, updates, and deletion to the API, adding loading and saving states, error messages, and deletion confirmation. The API layer refreshes the session after a `401` response and retries the original request.

Separate list and editor pages provide a straightforward workflow: find an article, open it, make changes, and save.

## SEO management

I implemented homepage SEO settings for each language. Administrators can edit the title, description, canonical URL, social-share image, and indexing preference.

I added corresponding fields for articles and connected public pages to metadata, canonical links, Open Graph, and Twitter Cards. When article-specific SEO fields are empty, the page uses its title, excerpt, and cover image.

I added BlogPosting structured data in JSON-LD, including publication and modification dates. I also implemented robots.txt and an XML sitemap containing localized homepages and published articles fetched from the API.

Homepage SEO settings are fetched during server-side rendering, allowing saved metadata changes to take effect without rebuilding the website after each administrative edit.

## Automated deployment

I configured and refined the GitHub Actions workflow for VPS deployment. The application is built on the CI runner, uploaded into a separate release directory, and run through PM2.

I added active-release switching, shared environment configuration, and an HTTP availability check after startup. If the check fails, the workflow restores the previous release and marks the deployment as failed.

This gave the deployment process an automated result check and a recovery mechanism for startup failures.

## Technologies

| Area | Tools |
| --- | --- |
| Application | Next.js Pages Router, React, JavaScript, TypeScript |
| Styling | Sass, CSS, shared website components |
| Integration | Fetch API, REST API, server-side data fetching |
| Content | Quill, article administration, drafts and publishing |
| Languages | Swedish, English, Russian, translation dictionaries |
| SEO | Metadata, canonical links, Open Graph, Twitter Cards, JSON-LD, XML sitemap |
| Deployment | GitHub Actions, VPS, SSH, PM2, availability checks, and rollback |

## Outcome

Within the development team, I connected ByggExp's public presentation to registration and login and built a multilingual blog with publication management. The team gained an interface for creating articles, saving drafts, and configuring SEO settings.

My contribution combined user-facing workflows, content management, technical SEO, and application delivery. The website gained a foundation for further content development and automated deployment with startup verification.

## Short portfolio description

Developed the ByggExp public website with Next.js as part of a team. Implemented login and company registration, integrated the multilingual landing page, and built a multilingual blog with Quill-based article administration, drafts, and publishing. Added homepage and article SEO management, social metadata, JSON-LD, and an XML sitemap. Configured VPS deployment through GitHub Actions with availability checks and automatic rollback.
