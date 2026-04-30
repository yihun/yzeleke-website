# Yihun Zeleke Personal Website

Professional portfolio website built with R, Ambiorix, htmltools, Bootstrap, htmx, and renv.

This version is personalized for Yihun Zeleke and focused on healthcare analytics, clinical research data, dashboards, reproducible reporting, REDCap workflows, and automation.

## What was finalized

1. Rebranded the site from Kennedy Mwavu / Mwavu to **Yihun Zeleke / Yihun**.
2. Updated the homepage headline for a healthcare data analyst portfolio.
3. Rewrote the About page around statistics, MPH training, healthcare analytics, R, Python, SQL, Power BI, Quarto, REDCap, and workflow automation.
4. Removed the Testimonials section and any testimonials navigation.
5. Reworked the Services page around healthcare analytics, dashboards/reporting, and workflow automation.
6. Reworked the Resume page around UTSW data analyst experience, clinical research support, dashboards, REDCap, automation, and selected analytics projects.
7. Updated page titles, meta tags, social links, footer, and contact details.
8. Replaced the console-only contact handler with a simple CSV backend.
9. Cleaned up the resume download label and filename.
10. Kept the backend intentionally simple so it can be upgraded later without changing the public website structure.

## Project structure

```text
.
├── index.R
├── controllers/
│   ├── home.R
│   ├── about.R
│   ├── resume.R
│   ├── services.R
│   └── contact/
│       ├── handlers.R
│       ├── validations.R
│       └── send_message.R
├── store/
│   ├── home.R
│   ├── about.R
│   ├── services.R
│   ├── resume.R
│   ├── contact.R
│   └── header.R
├── public/
│   ├── css/
│   ├── img/
│   ├── js/
│   └── vendor/
├── data/
│   └── contact_messages.csv   # created after first form submission
├── templates/
├── renv.lock
├── Dockerfile
└── docker-compose.yml
```

## Run locally

```r
renv::restore()
```

Then run:

```bash
Rscript index.R
```

Open:

```text
http://localhost:8000
```

## Contact form backend

The contact form validates submissions and saves messages to:

```text
data/contact_messages.csv
```

This is a practical first backend for local testing and small deployment. For production, the next best options are:

1. Email service such as Resend, SendGrid, or Mailgun.
2. Google Sheets for simple contact capture.
3. Neon/Postgres for a real database table.
4. Airtable for lightweight CRM-style tracking.
5. A custom API if the site later becomes part of a larger app.

## Resume PDF

The route `/download-resume` serves:

```text
controllers/resume.pdf
```

Replace that file with your most current resume PDF whenever you want the live download to match your latest resume.

## Deployment notes

This app is an R web app, so it is different from a static HTML site. Best deployment options:

- Docker-based hosting
- Posit Connect
- DigitalOcean App Platform
- Render
- Railway
- A VPS running R and Ambiorix

For Docker:

```bash
docker build -t yihun-portfolio .
docker run -p 8000:8000 yihun-portfolio
```

Then open `http://localhost:8000`.
