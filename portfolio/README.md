# Игорь Шиляев — проекты и кейсы

**Русский** · [English version](README.en.md)

Full Stack Developer и Tech Lead с опытом разработки более 12 лет. Работаю с React, Next.js, TypeScript, Node.js, PHP и WordPress: от сайтов и интернет-магазинов до SaaS, административных панелей и мобильных приложений.

Ниже — краткий обзор проектов, моего участия и технологий. По ссылке «Подробнее» можно открыть отдельное описание проекта.

**Связаться:** [Telegram](https://t.me/ishilyaev) · [Email](mailto:ishilyaev4@gmail.com) · [LinkedIn](https://www.linkedin.com/in/igor-shiliaev/)

## Навигация по опыту

- [Бренд и сайт с нуля — Теплозверь](#teplozver).
- [Сайт, ребрендинг и миграция — Евростройснаб / ПКФ АСПЕКТ-СТРОЙ](#eurostroy-snab).
- [SaaS: веб-панель, мобильное приложение и сайт — ByggExp](#byggexp).
- [Веб-приложения — Enplug, Sweetas, Dating — Telegram Mini App, Livewoman — VK Mini App, Lucy Moment, Shipit](#web-apps).
- [WordPress и интернет-магазины — Agapi Boat Club, Papaton, TG Dating Landing, Слон и Муха](#wordpress).

## Подробные кейсы

<a id="teplozver"></a>

### Теплозверь — от бренда до сайта на WordPress

**Продукт:** сайт компании, которая проектирует и монтирует отопление в частных домах.

**Что я сделал:** придумал название, разработал логотип и визуальный стиль, спроектировал интерфейс и реализовал сайт. Создал собственную WordPress-тему, 12 блоков Gutenberg и отдельные плагины для контента и обработки заявок. Добавил пошаговый квиз с загрузкой сметы, галерею с фильтрами, формы, аналитику и техническую SEO-разметку.

**Результат:** компания получила бренд и сайт с управляемым контентом; заявки из квиза содержат данные о доме для подготовки расчёта.

**Стек:** WordPress, PHP, JavaScript, Gutenberg, ACF, REST API, Docker Compose, MySQL.

[Подробнее](projects/teplozver/README.md) · [English case study](projects/teplozver/README.en.md) · [Сайт проекта](https://teplozver.ru/)

<a id="eurostroy-snab"></a>

### Евростройснаб / ПКФ АСПЕКТ-СТРОЙ — от концепции до сайта и смены бренда

**Продукт:** сайт B2B-поставщика строительных материалов с управляемым каталогом и формой расчёта стоимости.

**Что я сделал:** разработал визуальную концепцию, логотип и цветовую схему, спроектировал интерфейс и создал собственную тему WordPress. Реализовал каталог, форму расчёта с несколькими товарами, подсказками DaData и загрузкой реквизитов, отправку заявок по email и в Telegram. Позже обновил оформление и сведения о компании под ПКФ «АСПЕКТ-СТРОЙ» и перенёс сайт с e-stroisnab.ru на pkf-aspect.ru.

**Результат:** компания получила сайт с управляемым ассортиментом; заявки передают менеджеру выбранные товары, количество, расчётную сумму и реквизиты клиента. Проект адаптирован к новому бренду и домену.

**Стек:** WordPress, PHP, JavaScript, ACF, WordPress AJAX API, DaData, Telegram Bot API, Docker Compose, MySQL.

[Подробнее](projects/eurostroy-snab/README.md) · [English case study](projects/eurostroy-snab/README.en.md) · [Сайт проекта](http://pkf-aspect.ru/)

## Краткие описания других проектов

Кейсы ByggExp, Dating — Telegram Mini App, TG Dating Landing, Enplug, Sweetas, Livewoman, Lucy Moment, «Слон и Муха», Shipit и Agapi Boat Club основаны на предоставленных материалах. Остальные описания собраны из карточек моего портфолио на FL.ru и пока имеют статус черновиков: границы личного участия и стек требуют уточнения. Подробности и ссылки на источники — внутри каждого проекта.

<a id="byggexp"></a>

### ByggExp — SaaS для строительных компаний

**Продукт:** система для строительных компаний Швеции и Скандинавии. Включает рабочую веб-панель, общий API, мобильное приложение для сотрудников и публичный сайт.

Три части одного продукта показывают разные направления работы:

| Часть продукта | Участие | Стек | Описание |
| --- | --- | --- | --- |
| Веб-панель | Frontend-разработка в команде, апрель–июль 2026: миграция с Vite на Next.js, архитектура features/shared, UI kit, проекты, задачи, смены, инвойсы, предложения, ролевые маршруты и деплой на VPS | JavaScript, React, Next.js App Router, Ant Design, Zustand, Axios, SCSS, react-calendar-timeline, GitHub Actions, PM2, nginx | [Подробнее](projects/byggexp-admin-dashboard/README.md) |
| Мобильное приложение | Разработка в команде, апрель–июль 2026: проекты, сотрудники, задачи, GPS check-in/out и синхронизация смен, история времени и интерфейс экспорта PDF/Excel, камера, документы, напоминания, чаты, темы и баг-репорты | JavaScript, React Native, Expo, React Navigation, Axios, Expo Location, Expo Notifications, React Native WebView | [Подробнее](projects/byggexp-app/README.md) |
| Публичный сайт | Frontend-разработка в команде, май–июль 2026: вход и регистрация компании, перенос лендинга в Next.js, блог на трёх языках, редактор статей и SEO-настройки, деплой на VPS с проверкой доступности и автоматическим откатом | Next.js Pages Router, React, JavaScript, TypeScript, Sass, Fetch API, Quill, JSON-LD, GitHub Actions, PM2 | [Подробнее](projects/byggexp-website/README.md) |

<a id="web-apps"></a>

### Веб-приложения

| Проект | Что за продукт | Участие | Стек | Описание |
| --- | --- | --- | --- | --- |
| Enplug | Набор приложений для цифровых экранов: недвижимость, каталог компаний, штрихкоды и новости Keyvision | Административные интерфейсы и экранные приложения, публикация через Enplug SDK, внешние API, Domain/REA, XML и Node.js-прокси для REA | React, JavaScript, TypeScript, Next.js, MobX, Redux, Mantine, Enplug SDK, Node.js, Express | [Общий кейс и четыре направления](projects/enplug/README.md) |
| Sweetas / Sweet As Money | Встраиваемый калькулятор платежей и онлайн-заявка на заём в Новой Зеландии | Frontend калькулятора и пошаговой анкеты, условные поля, Google Places, API заявок и маршрутизация по ответу сервера, интеграции Credit Sense и Lead Market | React 16, JavaScript, MobX, React Router 4, Reactstrap, Bootstrap 4, Sass, Axios, Webpack 4 | [Подробнее](projects/sweetas/README.md) |
| Dating — Telegram Mini App | Приложение для знакомств внутри Telegram с анкетами и AI-историями | Основной frontend-разработчик, декабрь 2025 — ноябрь 2026: архитектура, Telegram-вход, онбординг и верификация, лента и фильтры, профили, уведомления, жалобы, клиентский модуль AI Stories и Docker-деплой с production/staging | Next.js 16 App Router, React 19, TypeScript, Tailwind CSS 4, Telegram Mini App SDK, Axios, React Context, Docker, VPS | [Подробнее](projects/dating-mini-app/README.md) |
| Livewoman — VK Mini App | Знакомство с женской выездной программой и заявка на личный разговор с организатором | Frontend и backend: квиз с ветвлением, адаптивный интерфейс, контактная форма и маска телефона, обработка заявок, Resend, сообщения сообщества VK, настройка community token и Docker-сборка | Next.js 16 App Router, React 19, TypeScript, SCSS, React reducer, Node.js, VK Bridge, VK API, Resend, Docker | [Подробнее](projects/livewoman-mini-app/README.md) |
| Lucy Moment — Telegram Mini App | MVP для формулировки желания, подбора времени и короткого ритуала внимания | Fullstack: Telegram-вход, AI-уточнение, расчёт временных окон, бот, ритуал, история, админка промптов и AI-логи, серверные модули подписки и оплаты. MVP использует бесплатный сценарий; Premium и follow-up не включены | Next.js 14 App Router, React 18, TypeScript, Tailwind CSS, Prisma, PostgreSQL, Zod, OpenAI, Telegram Bot API, astronomy-engine, YooKassa, Vitest, Docker | [Подробнее](projects/lucy-moment/README.md) |
| Shipit | Приложение для учёта морских перевозок, автомобилей, документов и счетов | Декабрь 2025: доработка существующего приложения — русская и английская локализация, язык API-запросов и ошибок, проверка и загрузка вложений, частичный успех загрузок, Joi-схемы, toast-уведомления и светлое оформление | Next.js 15 Pages Router, React 19, JavaScript, Tailwind CSS 4, next-i18next, Joi, MongoDB, Mongoose, React Toastify | [Подробнее](projects/shipit/README.md) |

<a id="wordpress"></a>

### WordPress и интернет-магазины

| Проект | Что за продукт | Участие | Стек | Описание |
| --- | --- | --- | --- | --- |
| Agapi Boat Club (Agapi Boating) | Публичный сайт международного лодочного клуба: членство, чартер, флот, локации и продажа лодок | Разработка публичного сайта, страницы на Elementor, шаблон, таксономии, кастомные поля, формы и интерактивный видеослайдер; система бронирования не входила в мою работу | WordPress, Elementor, таксономии, кастомные поля, формы, видеослайдер | [Подробнее](projects/agapi-boating/README.md) |
| Papaton | Интернет-магазин | Разработка магазина на WordPress и WooCommerce | PHP, WordPress, WooCommerce, jQuery | [Подробнее](projects/papaton/README.md) |
| TG Dating Landing | Маркетинговый сайт @Dating с блогом и публичными Stories | WordPress / Frontend developer, январь–сентябрь 2026: кастомная тема, адаптивный лендинг, Gutenberg-блок баннера, блог, roadmap, Stories API с пагинацией и кешированием, переходы в Telegram и события аналитики | WordPress, PHP, JavaScript, SCSS, Bootstrap 5, Gutenberg, WordPress REST/HTTP API, Transients, Yoast SEO, gtag, Gulp, Docker Compose | [Подробнее](projects/datingtg-landing/README.md) |
| Слон и Муха | Сайт маркетингового агентства с портфолио, блогом, услугами и специалистами | Перенос с Tilda с сохранением оформления, собственная адаптивная тема WordPress, подробные кейсы и галереи, блог с авторами и оглавлением, связи контента, Gutenberg-блоки, формы и Schema.org с поддержкой Yoast SEO | WordPress, PHP, HTML, CSS, JavaScript, Gutenberg, ACF, Contact Form 7, PhotoSwipe, Schema.org JSON-LD, Docker Compose, MySQL, WP-CLI | [Подробнее](projects/slon-muha/README.md) |

---

[Профиль на русском](../README.ru.md) · [Profile in English](../README.md)
