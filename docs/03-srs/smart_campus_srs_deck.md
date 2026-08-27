---
marp: true
theme: custom-theme
title: Smart Campus Logistics — User Stories
description: User stories for the Smart Campus Logistics System
author: BSCPE 3C - Group 2-1
style: |
  :root {
    --bg-start: #161224;
    --bg-end: #0a0812;
    --text-color: #e2dfeb;
    --primary-color: #ff9f89;
    --secondary-color: #b392ac;
    --accent-color: #b392ac;
    --link-color: #a29bfe;
    --code-bg: #261f35;
    --card-bg: #1f1832;
    --card-alt-bg: #141326;
    --border-color: #3d2f5a;
    --border-alt-color: #4b3d73;
  }
  .us-col h3 {
    margin-bottom: 1.1em !important;
  }
  .us-block + .us-block {
    margin-top: 1.6em;
    padding-top: 1.4em;
    border-top: 1px solid var(--border-color);
  }
  .us-kicker {
    display: block;
    font-size: 0.7em;
    font-weight: 600;
    letter-spacing: 0.08em;
    text-transform: uppercase;
    color: var(--secondary-color);
    margin-bottom: 0.2em;
  }
  .us-kicker.goal {
    margin-top: 0.65em;
    color: var(--primary-color);
  }
  .us-line {
    margin: 0;
    font-size: 0.95em;
    line-height: 1.35;
  }
---

<!-- _backgroundColor: #0c0915 -->
<!-- _color: #ffffff -->

# <p class="tag">User Stories</p>

**Smart Campus Logistics System**

<br>
<br>

**Presented by Group 2-1 (BSCPE - 3C)**
*Francis Benedict Roque · Cyrus Angelo Lopez · John Carlo Santos · Mark Kean Santos*

<!--
Script: Introduce the group and the Smart Campus Logistics System.
Say this deck covers the user stories that drive the SRS — problem to goal, two stories per stakeholder.
Keep it short. Hand off to the first user-stories slide.
-->

---

# User Stories

<div class="grid-50-50">
<div class="us-col">

### Document Requester

<div class="us-block">
<span class="us-kicker">Problem</span>
<p class="us-line">No status after submit; must call offices.</p>
<span class="us-kicker goal">Goal</span>
<p class="us-line">Track by ID: status, custodian, approver.</p>
</div>

<div class="us-block">
<span class="us-kicker">Problem</span>
<p class="us-line">No alerts when a file moves or stalls.</p>
<span class="us-kicker goal">Goal</span>
<p class="us-line">Email / dashboard alerts on change.</p>
</div>

</div>
<div class="us-col">

### Approving Officer

<div class="us-block">
<span class="us-kicker">Problem</span>
<p class="us-line">Files wait with no arrival notice.</p>
<span class="us-kicker goal">Goal</span>
<p class="us-line">Waiting queue + availability dashboard.</p>
</div>

<div class="us-block">
<span class="us-kicker">Problem</span>
<p class="us-line">Absence stalls the chain; no backup path.</p>
<span class="us-kicker goal">Goal</span>
<p class="us-line">Escalate to backup after >24h away.</p>
</div>

</div>
</div>

<!--
Script: Start with the Document Requester.
US1: After submit, they lose the paper trail and call offices — so we give live tracking by ID.
US2: Status changes are silent — so we add email and dashboard alerts.

Then Approving Officer.
US1: Files sit with no notice — so they get a waiting queue and availability view.
US2: Travel stalls the chain — so we escalate to a backup after more than 24 hours away.
Emphasize: visibility and backup routing, not a new signing policy.
-->

---

# User Stories

<div class="grid-50-50">
<div class="us-col">

### Office Administrator

<div class="us-block">
<span class="us-kicker">Problem</span>
<p class="us-line">Handoffs leave no custody record.</p>
<span class="us-kicker goal">Goal</span>
<p class="us-line">Immutable log: office + timestamp.</p>
</div>

<div class="us-block">
<span class="us-kicker">Problem</span>
<p class="us-line">Signer availability unknown across offices.</p>
<span class="us-kicker goal">Goal</span>
<p class="us-line">Daily availability sync at 6 AM.</p>
</div>

</div>
<div class="us-col">

### Backup Approver

<div class="us-block">
<span class="us-kicker">Problem</span>
<p class="us-line">Primary away leaves documents stranded.</p>
<span class="us-kicker goal">Goal</span>
<p class="us-line">Auto-receive escalations under existing authority.</p>
</div>

<div class="us-block">
<span class="us-kicker">Problem</span>
<p class="us-line">Escalated files lack delay context.</p>
<span class="us-kicker goal">Goal</span>
<p class="us-line">See reason + custody; keep signing rules.</p>
</div>

</div>
</div>

<!--
Script: Office Administrator keeps the system honest.
US1: Every handoff writes an immutable custody log — office plus timestamp.
US2: Availability is unknown today — so offices sync status daily at 6 AM.

Backup Approver closes the stall.
US1: When the primary is away, escalations arrive automatically under existing authority.
US2: They also see why it escalated and the custody trail — without changing signing rules.
Bridge to conclusion: these eight stories define who we serve and what "done" means.
-->

---

# Conclusion

<div style="font-size: 1.25em; line-height: 1.55; margin-top: 2.5em; padding: 0 1em;">

Four roles. Eight stories. One contract: track custody, show who is available, alert on change, and escalate when a signer is away.

We add visibility and backup routing. We do not rewrite signing authority.

</div>

<!--
Script: Close the loop.
Four roles and eight problem-goal pairs turn the three-day delay into a clear contract.
Track custody, show availability, alert on change, escalate when signers are away.
We add visibility and backup routing — we do not rewrite signing authority.
That is what we take into design and build. Hand off to thank-you.
-->

---

<!-- _backgroundColor: #0c0915 -->
<!-- _color: #ffffff -->

# The End


Group 2-1

<!--
Script: Thank the audience. Offer questions on the user stories or the full SRS document.
-->
