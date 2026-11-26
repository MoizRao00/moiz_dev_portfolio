# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

(Flutter web build of a Flutter project; Android scaffolding exists but the portfolio is published to the web.)

## Users

Two audiences, served equally:

- **Recruiters and hiring managers** deciding whether to interview Moiz for a Flutter developer role. They skim fast, look for real shipped work, then want a CV and a way to make contact.
- **Prospective freelance clients** deciding whether Moiz can build their app. They want proof of delivery and an easy way to start a conversation.

## Product Purpose

Personal portfolio of Moiz Rao, Flutter developer. It exists to turn a visit into a contact: an interview request or a freelance enquiry. Success means a visitor finds a credible shipped project quickly and reaches a working contact route.

## Positioning

Moiz ships real apps, not only practice projects. The work shown should lead with apps that real people use, backed by screenshots and public links.

## Capabilities and Constraints

- Single scrolling page: intro, selected work, experience, about/skills, contact.
- All copy and links live in `lib/content.dart`; an empty link is hidden, never shown as a dead button.
- Outbound links open via `url_launcher`.
- Flutter web renders to canvas, so DOM-based tooling (live element picking, crawlers reading text) does not see the content the way it would on an HTML site.

## Evidence on Hand

- Photo: `assets/images/moiz.png`.
- Real screenshots: SkillSwap (`assets/images/skillswap1-4.jpg`), Build Up (`assets/images/buildup1-3.jpeg`). StudyMate and Pandoo screenshots also exist in `assets/images/` but are not shown yet.
- Public repo: SkillSwap, https://github.com/MoizRao00/SkillSwap. GitHub profile: https://github.com/MoizRao00.

Not yet confirmed (do not present as fact until Moiz confirms):

- InvexTech internship (2025–now) and freelance work (2023–2025).
- Build Up being publicly available on the Play Store.
- Public repos or releases for The Holy Qur'an app and Figma Flutter MCP, and their screenshots (none exist yet; do not reuse other projects' images).
- Contact email, LinkedIn URL, CV link.

Do not fabricate stats (years, client counts, success rates), testimonials or client names.

## Product Principles

1. Shipped work first: lead with real, used apps and the proof behind them.
2. Every claim is checkable: a link, a screenshot or a confirmed fact, or it isn't on the page.
3. Contact is never more than one step away, for both recruiters and clients.
4. Nothing dead: no placeholder links, buttons that do nothing, or borrowed screenshots.
