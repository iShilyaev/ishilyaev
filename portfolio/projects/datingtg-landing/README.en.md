# TG Dating Landing — the @Dating product website

[Русская версия](README.md) · [All case studies](../../README.en.md#wordpress) · [Telegram Mini App](../dating-mini-app/README.en.md)

**Website:** [datingtg.org](https://datingtg.org/)\
**Industry:** a marketing website for a Telegram product for dating, finding friends, and connecting through stories.\
**My role:** WordPress / Frontend developer, custom theme development, user interfaces, blog, Stories API integration, and analytics events.\
**My contribution period:** January–September 2026.

I developed the @Dating website with WordPress and PHP: a responsive landing page, blog, public stories feed, roadmap, and internal pages. The website introduces the product and guides visitors into the Telegram Mini App through @DatingBot. My work covered interfaces, WordPress editor integration, server-side integration with the stories API, and tracking clicks from articles.

## The challenge

The product needed a public website to explain its approach to meeting people and building friendships through stories, show examples of user content, and help visitors continue the experience inside Telegram.

The website had to bring together marketing pages, a publishing workflow for the blog, and a Stories feed from a separate backend API. Editors needed to manage content through WordPress, while visitors needed a consistent interface on mobile and desktop.

## Landing page and Telegram entry points

I built and refined the homepage, including the main banner, product sections, responsive layout, scroll animations, header, and footer. For mobile navigation, I used a Bootstrap offcanvas menu connected to WordPress menus.

I added @DatingBot links to the header, mobile menu, footer, and blog articles. Visitors can open the application after exploring the product or reading an article without searching for a separate entry page.

## Content editing in WordPress

I implemented a custom Gutenberg banner block with editable title, description, image, message text, and button. Editors manage the content in WordPress, while the public block is rendered on the server using the theme's design.

I added a data-aos field to advanced block settings so editors can configure scroll animations. I also enabled post thumbnails, navigation menus, and footer widget areas.

## Public Stories and API integration

I developed the Stories page, which retrieves stories from an external API through a WordPress server-side integration. The same integration is available through a public REST endpoint and is used to render the page's HTML on the server.

Story cards display the title, text, mood, author's name, location, and avatar. The color gradient and icon reflect the selected mood. Missing avatars or locations use fallback content, and relative avatar paths are converted to media storage URLs.

I connected the response action to Telegram: when the author's identifier is available, the link passes it through the startapp parameter. Visitors can move from a specific story to its author's profile in the Mini App.

## Pagination and Stories API responses

I implemented pagination using limit and offset. When the API provides a total number of stories, the website uses it to calculate pages. When the total is unknown, a full page of results allows browsing to continue; a count field that may represent the current batch size is not treated as the total feed size.

In the server-side integration, I added request parameter bounds, ten-minute caching of successful responses through WordPress Transients, and an IP-based request counter. I handled network failures and invalid JSON without returning the original response body on parsing errors. The upstream API URL can be overridden through configuration.

## Blog and article pages

I developed the blog's main listing, category archives, cards, and pagination. Article pages include a cover image, breadcrumbs, category, publication date, estimated reading time, and content styling. The template supports articles with and without cover images.

I integrated native WordPress comments and styled the list, navigation, and reply form to match the website. Each article ends with an @DatingBot introduction and a link to the application.

## Roadmap, internal pages, and 404

I built and styled the product roadmap and added a shared template for internal text pages, including Privacy Policy, Terms, and other content. These sections use the theme's common header, footer, and styling.

I developed a dedicated 404 page with links to the homepage, blog, and @DatingBot. It gives visitors ways to continue exploring the product when a requested page is unavailable.

## Analytics, SEO, and theme maintenance

I added the open_datingbot event to the link at the end of each article, sent when gtag is available on the page. The event includes the button placement, destination URL, article path and title, and current page context. This allows Telegram entry clicks to be associated with specific publications.

I integrated Yoast SEO and updated the theme's favicon, internal links, external link attributes, and dynamic output escaping. I also added normalization of duplicate slashes in media URLs, content, and responsive image source sets.

I maintained the Gulp pipeline for SCSS, JavaScript, and images, covering Sass compilation, vendor prefixes, minification, and asset optimization. Local development used Docker Compose.

## Technologies used

| Area | Tools |
| --- | --- |
| CMS and server-side logic | WordPress, PHP, custom theme, page and post templates |
| Content editing | Gutenberg, custom banner block, animation settings, menus, and widgets |
| Interfaces | JavaScript, HTML, SCSS, Bootstrap 5, AOS |
| Integrations | WordPress REST API, WordPress HTTP API, Stories API, Telegram deep links |
| API response handling | Transients, caching, request limits, limit/offset |
| SEO and analytics | Yoast SEO, Google Analytics / gtag, open_datingbot event |
| Project plugins | Advanced Custom Fields, GA Google Analytics, Antispam Bee |
| Build and environment | Gulp, Sass, PostCSS, Autoprefixer, Terser, image optimization, Docker Compose |

## Outcome

I implemented a marketing website that brings together the landing page, blog, public Stories, roadmap, and internal pages in one WordPress theme. Visitors can learn about the product, read articles, browse stories, and enter Telegram, including the profile of a selected story's author.

For the team, I provided an editable banner and content page templates. The Stories integration includes server-rendered cards, pagination, caching, and API error handling, while article links send an analytics event with publication context.

## Short description for a portfolio card

Developed the @Dating marketing website with WordPress and PHP. Built a custom theme, responsive landing page, Gutenberg banner block, blog with categories and comments, roadmap, internal pages, and a custom 404 page. Integrated a public Stories feed through a server-side API layer with pagination, caching, and request limits. Connected stories to Telegram Mini App profiles, added analytics events for article entry clicks, and maintained the Gulp asset pipeline.

## Links

- [Product website](https://datingtg.org/)
- [Blog](https://datingtg.org/blog/)
- [User stories](https://datingtg.org/stories/)
- [Application on Telegram](https://t.me/DatingBot)
