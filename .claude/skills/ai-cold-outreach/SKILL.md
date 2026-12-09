---
name: ai-cold-outreach
description: Find businesses that actually need what the user sells, write each one a short personalised cold email built on a specific gap you can see, then read the replies, flag who is interested and draft the answer for the user to approve. Use when the user says "جيبلي زباين", "عايز عملاء جداد", "find me clients / leads", "write cold emails", "outreach campaign", "رد على العميل ده", or asks about Sellbird. Learned from 1 video by @islam_fawzy.1.
---

# AI cold outreach: find → write → reply (you approve)

## The core idea
Don't blast a list. Start from what the user sells, find businesses with a visible, specific gap that the offer fixes, and open every email with that gap and a small free offer. Then let Claude read replies, sort interested from not, and draft the next message — the user approves every send.

## When to use it / when not to
- Use: the user wants new B2B clients, cold emails, or help handling replies to outreach.
- Don't use: mass email to people who never had a relationship with the user and no clear gap to point to; consumer (B2C) spam; buying email lists.

## The method (do it in this order)
1. **"You sell"** — get the offer in one line, the kind of business it is for, and the area. Ask if missing. Example from the video: "حجز أونلاين لعيادات" (online booking for clinics).
2. **"Find"** — search for businesses of that kind in that area and check each one for the exact gap the offer fixes. Keep only those that show the gap. For each, record: name, area, contact, *the evidence* (what you saw, where), and the need in one line.
   - Example: «عيادة سمايل للأسنان · مدينة نصر · الحجز بالتليفون بس» → «محتاجاك: مفيش حجز أونلاين».
   - Use the tools available: web search, Firecrawl to read their site, maps listings. See the `claude-connectors-stack` skill if research tools are missing.
3. **"Write"** — one email per business, written for it alone (template in references/templates.md):
   - First line: what you noticed about *them*, concretely.
   - One small, free, useful offer (e.g. a short written plan), "yours to keep".
   - One easy question. Short. No attachments, no hype.
   - A line that lets them opt out.
4. **Approve before sending** — show the user every draft with the reason this business was picked. Send nothing without a yes; send only through a channel the user connected (e.g. their Gmail).
5. **"Replies"** — read each reply and label it: **interested** (asks details, proposes a time), **not now**, **not interested**, **wrong person**. Draft the next message for the interested ones and ask for approval. Example: reply «تمام، ابعتلي التفاصيل.. الخميس ينفع؟» → draft «أهلًا أحمد، الخميس الساعة 2 مناسب جدًا. بعتلك الخطة مرفقة.» → user taps approve.
6. **Report** — a short daily summary: businesses found, emails sent, replies by label, what waits for the user.

## Rules
- **Every email names a real, checked gap**: generic emails get ignored and look like spam.
- **Human approves every send**: the video's own design ("وانت بس توافق"); protects the user's name and domain.
- **Stop when asked**: anyone who says no or asks to stop is never emailed again.
- **Follow the law where the recipient is**: cold-email rules differ by country (identify the sender, give a way to opt out, no misleading subject lines). My addition, not from the video.
- **Low volume, high fit**: a few well-picked businesses a day beats hundreds of blind sends, and keeps the sending account healthy. My addition.

## Sellbird (the tool in the video)
The video shows **Sellbird** (github.com/ethanplusai/sellbird): a free, open-source (AGPL-3.0, Python) outreach agent that runs inside Claude on the user's existing Claude Pro/Max plan, doing steps 1–6 around the clock. Not reviewed or verified here: before installing it, read its code and README, and ask the user — it gets access to their email account. The method above works without it.

## Mistakes to avoid
- Picking businesses that don't show the gap "just in case".
- Writing about the user's product instead of the prospect's situation.
- Sending or replying automatically without the user's approval.
- Inventing facts about a business; only use what you actually saw.

## Sources
- Instagram reel by @islam_fawzy.1 (Islam Fawzy) about Sellbird (local copy, 0:47): offer input 00:10–00:13, find + example clinic 00:13–00:16, personalised email 00:16–00:20, replies + approve 00:20–00:31, runs on Claude Pro/Max 00:31–00:36. The link offered for comments ("اكتب كلود") was not used.
