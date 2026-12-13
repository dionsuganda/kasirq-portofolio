# KasirQ – Full-Stack Portfolio Preview

Simple project preview for portfolio platforms such as Upwork, Behance or LinkedIn. Open `index.html` in a browser.

```
portfolio-fullstack/
├── index.html          ← preview page (click any image to enlarge)
├── images/             ← upload these to the portfolio platform, in this order
│   ├── 1-architecture.png      (cover)
│   ├── 2-database-schema.png
│   ├── 3-api-endpoints.png
│   ├── 4-request-response.png
│   ├── 5-code-sample.png
│   ├── 6-dashboard.png         (real app screenshot)
│   └── 7-storefront.png        (real app screenshot)
├── slides/slides.html  ← source of images 1–5 (1600×1000, edit text here)
└── render-images.sh    ← regenerates images/ with headless Google Chrome
```

## Before publishing

In `index.html`, search for `EDIT` and replace:
- the two `href="#"` links with your live demo URL and repository URL;
- `[EMAIL DEMO]` / `[PASSWORD DEMO]` with your demo account.

After changing `slides/slides.html`, run `bash render-images.sh`.

## Copy-paste text

**Title:** KasirQ – Full-Stack Marketplace & POS App

**Role:** Full-Stack Developer

**Description:**
A multi-role marketplace and point-of-sale web app for small merchants. I designed and built both
the Angular front-end and the NestJS REST API, from the database schema to the responsive UI.

- JWT auth with refresh-token rotation and 3 roles: customer, merchant, super admin
- Multi-merchant cart and checkout (COD / QRIS) with coupons and oversell-proof stock
- Merchant back-office: products, stock opname, profit analytics, CSV reports, store themes
- QRIS quota system: packages, admin approvals, gifted quota and refund requests
- 79 REST endpoints documented with Swagger / OpenAPI 3

**Skills:** Angular, TypeScript, NestJS, Prisma, RxJS, Tailwind CSS, REST API, JWT, Swagger, PostgreSQL / SQLite
