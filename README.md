# 🌐 Ammar Aljamal — Bilingual Online Resume

A fast, dependency-free, **bilingual (English / Arabic, LTR / RTL)** personal resume website with one-click **PDF download**, self-hosted on my own Linux server behind a **Cloudflare Tunnel**.

**🔗 Live:** [ammar-resume.application-site.online](https://ammar-resume.application-site.online) · [Arabic version](https://ammar-resume.application-site.online/?lang=ar)

![Resume — English](docs/hero-en.png)

## ✨ Features

- **Two languages, one page** — instant EN ⇄ AR switch, full RTL layout using CSS logical properties, choice remembered per visitor, shareable `?lang=ar` links.
- **PDF download** — print-optimized A4 layout; PDFs generated from the live page with headless Chromium (`deploy/build-pdf.sh`).
- **Zero dependencies** — single `index.html`, vanilla JS, no framework, no build step.
- **Self-hosted fonts** — Inter + IBM Plex Sans Arabic (`woff2`), no third-party requests.
- **Polished UX** — floating pill navigation with scroll-spy, reveal-on-scroll animations, `prefers-reduced-motion` support, fully responsive.
- **Accessible** — semantic HTML, `aria-current` navigation, visible focus states.
- **One-command deploy** — script auto-detects Apache or Nginx and creates an isolated virtual host.

## 🖼️ Screenshots

| Arabic (RTL) | Mobile |
|---|---|
| ![Arabic](docs/hero-ar.png) | <img src="docs/mobile-ar.png" width="260" alt="Mobile"> |

![Projects section](docs/projects-en.png)

## 🧱 Tech

`HTML5` · `CSS3` (logical properties, print CSS) · `Vanilla JavaScript` · `Apache / Nginx` · `Cloudflare Tunnel` · `Headless Chromium` · `Bash`

## 📁 Structure

```
.
├── index.html                 # the whole site (EN + AR)
├── assets/
│   ├── fonts/                 # self-hosted woff2 fonts
│   └── pdf/                   # generated EN / AR resume PDFs
└── deploy/
    ├── deploy.sh              # copy site + enable Apache/Nginx vhost
    ├── build-pdf.sh           # regenerate PDFs from the live page
    ├── ammar-resume-apache.conf
    └── ammar-resume-nginx.conf
```

## 🚀 Deploy on your own server

```bash
git clone https://github.com/ammaraljamal1991/ammar-resume.git
cd ammar-resume
sudo bash deploy/deploy.sh          # copies to /var/www/ammar-resume and enables the vhost
sudo bash deploy/build-pdf.sh       # optional: rebuild PDFs after editing
```

Exposed publicly through a locally-managed Cloudflare Tunnel ingress rule:

```yaml
ingress:
  - hostname: ammar-resume.application-site.online
    service: http://localhost:80
  - service: http_status:404
```

## 📄 License

Code is released under the MIT License. Resume content (text, PDFs) © Ammar Aljamal — please don't republish it as your own.
