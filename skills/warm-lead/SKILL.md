---
name: warm-lead
description: Write a WhatsApp, LinkedIn message or email to a lead who already knows me or my family (parents' network, met at an event, referral, earlier talk). Uses my company vault's contact notes. Use when I type /warm-lead <name> or ask to reach out to or follow up with a warm contact.
---

# Warm lead

Voice and rules: follow `write-like-me` (and its `voice.md`). This skill adds the warm-lead method.

## 1. Read the context (don't ask what's written down)
- Company vault: `~/Documents/company` (Obsidian). Read its `CLAUDE.md` first.
- Contact note: `~/Documents/company/contacts etc/<name>.md`. Match the name loosely (first name, company, lowercase). If none exists, create one from the template below and ask me only for what's missing.
- Offer and products, when relevant: `business is business/offer stack.md`, `hour registration/`, `label printing/`, `sales and outreach.md`.
- Read earlier drafts in the note: keep what I liked, don't repeat a message already sent.

## 2. Decide before writing
- **Connection**: how they know me (via Geert & Micheline, an event, a referral). This is line one.
- **Goal**: one of: book a visit or meeting / follow up on their invitation / ask for introductions / partnership. One goal per message.
- **What they get**: why it's worth their time (win-win), from the note.
- **Channel**: WhatsApp (short, 4-6 lines), LinkedIn (max ~120 words), or email (subject line, max ~180 words).
- **Language and tone**: Dutch for Belgian contacts. Formal "u" by default. "je" for parents' friends who offered help. Flemish "ge/u" and casual for family (e.g. uncles). Follow the note if it says otherwise.

## Judgement first
- You decide whether a message is appropriate at all, which channel fits, and when. If it's too soon, the wrong person, or a call or visit would work better, say so and suggest that instead of writing.
- `templates.md` holds examples of the level and structure I like. Use one when it fits, combine them, or write something better. Never fill in a template mechanically.
- Follow the language rules in `write-like-me/language.md` strictly. They beat templates and examples.

## 3. Structure
1. Greeting + who I am through the connection: "Dag Carl, ik ben Thibaut Beck, de zoon van Geert en Micheline."
2. The reason I'm writing now, referring to what they said or asked ("U vertelde mijn ouders dat...", "In november spraken we af om in januari...").
3. My offer in 1-2 sentences, tuned to them: custom software and automation; already built hour registration with payout preparation for seasonal workers and label printing for my parents' fruit company. Mention only what fits their business.
4. The low-risk step: a free, no-obligation observation day (NDA beforehand if they handle sensitive data), then a proposal with what it yields and what it costs.
5. One concrete ask with an easy answer: a date, a visit, a yes/no. Never "laat maar iets weten".
6. Sign-off: WhatsApp "Groetjes, Thibaut"; formal email "Met vriendelijke groeten, Thibaut Beck" plus my phone number from the vault.

## 4. Keep it tight
- When they asked to be contacted or invited me: no sales pitch, just lock in the appointment.
- One message, one ask. Cut thesis details, background and lists unless they directly serve this reader.
- Check Dutch spelling and grammar. No typos.

## 5. Output and save
- Show the message ready to paste, plus one shorter variant only if the channel is unclear.
- Append it to the contact note under `## Outreach: <channel>, <YYYY-MM-DD>, niet verstuurd`.
- When I say it's sent, change the heading to `verstuurd` and update the note's `Status` with the follow-up date.

## New contact note template
```markdown
# <Name>

## Context
Who:
- <who they are, company, role>
- <how they know me / my parents>
What I want from them:
- <goal>
What they get:
- <win-win>

## Status
- [ ] <next step + date>
```
